import { clientIp } from "./request-metadata.ts";
// Rate limiting for unauthenticated endpoints (security review 2026-10-15).
//
// Counted per caller IP (stored only as an HMAC) with a global ceiling per
// endpoint. Fails OPEN: if the limiter itself errors, the request proceeds,
// because blocking a parent who is trying to pay is worse than briefly losing
// the throttle. The failure is logged.
//
// Limits are deliberately generous. A school or family shares one IP, so the
// per-IP numbers must tolerate a classroom of students; they exist to stop
// scripts, not people.

/**
 * The caller's IP as seen by the platform edge: CF-Connecting-IP, falling back
 * to the first X-Forwarded-For hop. The shared dependency-free helper keeps payment functions
 * from loading the BYOQ module.
 */


async function hmacSha256Hex(key: string, value: string) {
  const cryptoKey = await crypto.subtle.importKey(
    "raw",
    new TextEncoder().encode(key),
    { name: "HMAC", hash: "SHA-256" },
    false,
    ["sign"],
  );
  const sig = await crypto.subtle.sign(
    "HMAC",
    cryptoKey,
    new TextEncoder().encode(value),
  );
  return Array.from(new Uint8Array(sig)).map((b) => b.toString(16).padStart(2, "0")).join("");
}

export type PublicEndpointLimit = {
  endpoint: string;
  perIpPerHour: number;
  globalPerHour: number;
};

export const PUBLIC_ENDPOINT_LIMITS = {
  // A student asks a parent to pay: a handful per hour even on a shared IP.
  createParentPaymentLink: {
    endpoint: "create-parent-payment-link",
    perIpPerHour: 30,
    globalPerHour: 600,
  },
  // One call per parent opening a short link.
  resolveParentLink: {
    endpoint: "resolve-parent-link",
    perIpPerHour: 120,
    globalPerHour: 3000,
  },
  // Polled for a short time after each Stripe redirect.
  // Card-trial quotes and starts (TASK-0077): a free card-saving endpoint
  // attracts card testing, so it is throttled like the parent link.
  trialCheckout: {
    endpoint: "create-checkout-session-trial",
    perIpPerHour: 30,
    globalPerHour: 600,
  },
  // Trial cancel and recovery links opened from email.
  trialLink: {
    endpoint: "trial-link",
    perIpPerHour: 60,
    globalPerHour: 3000,
  },
  // Parent pays by default (DECISION-0140): requests, loads, quotes and
  // checkouts per caller IP; quotes also per student email and parent email
  // (the "used trial" answer must not be harvestable).
  parentOrder: {
    endpoint: "parent-order",
    perIpPerHour: 60,
    globalPerHour: 2000,
  },
  parentOrderQuoteByEmail: {
    endpoint: "parent-order-quote-email",
    perIpPerHour: 10,
    globalPerHour: 2000,
  },
  getCheckoutStatus: {
    endpoint: "get-checkout-status",
    perIpPerHour: 240,
    globalPerHour: 6000,
  },
  // Paywall sample: the anonymous first MCQ (start/answer/status). A
  // classroom shares one NAT, so the per-IP number tolerates a class period;
  // the SQL layer bounds each token to one answered try (spec §3.2).
  // PROPOSED numbers (PAYWALL_BACKEND_DESIGN_SPEC_2026_11_08.md P1).
  sampleTry: {
    endpoint: "sample-try",
    perIpPerHour: 60,
    globalPerHour: 2000,
  },
} as const satisfies Record<string, PublicEndpointLimit>;

export const RATE_LIMIT_WINDOW_SECONDS = 3600;

export type RateLimitRpc = (
  fn: string,
  args: Record<string, unknown>,
) => PromiseLike<{ data: unknown; error: unknown }>;

export type RateLimitResult =
  | { allowed: true }
  | { allowed: false; retryAfterSeconds: number };

export async function checkPublicRateLimit(
  req: Request,
  limit: PublicEndpointLimit,
  deps: { rpc: RateLimitRpc; hmacKey: string },
): Promise<RateLimitResult> {
  try {
    const ip = clientIp(req) ?? "no-ip";
    const keyHmac = await hmacSha256Hex(deps.hmacKey, `public-rl:${ip}`);
    const { data, error } = await deps.rpc("record_public_endpoint_hit", {
      p_endpoint: limit.endpoint,
      p_key_hmac: keyHmac,
      p_per_key_limit: limit.perIpPerHour,
      p_global_limit: limit.globalPerHour,
      p_window_seconds: RATE_LIMIT_WINDOW_SECONDS,
    });
    if (error || !data || typeof data !== "object") {
      console.error(`${limit.endpoint} rate_limit_check_failed`, error);
      return { allowed: true };
    }
    const result = data as { allowed?: unknown; retry_after_seconds?: unknown };
    if (result.allowed === false) {
      const retry = Number(result.retry_after_seconds);
      return {
        allowed: false,
        retryAfterSeconds: Number.isFinite(retry) && retry > 0 ? Math.ceil(retry) : 60,
      };
    }
    return { allowed: true };
  } catch (error) {
    console.error(`${limit.endpoint} rate_limit_check_failed`, error);
    return { allowed: true };
  }
}

/** Production wiring: service-role client plus the env-provided HMAC key. */
export function rateLimitDeps(
  // deno-lint-ignore no-explicit-any
  service: { schema: (name: string) => any },
) {
  const hmacKey = Deno.env.get("PUBLIC_RATE_LIMIT_HMAC_KEY") ??
    Deno.env.get("BYOQ_IP_HMAC_KEY") ??
    Deno.env.get("SUPABASE_SERVICE_ROLE_KEY") ??
    Deno.env.get("SERVICE_ROLE_KEY") ?? "";
  const app = service.schema("app");
  const rpc: RateLimitRpc = (fn, args) => app.rpc(fn, args);
  return { rpc, hmacKey };
}

export function rateLimitedBody(retryAfterSeconds: number) {
  return {
    body: { error: "rate_limited", retry_after_seconds: retryAfterSeconds },
    init: {
      status: 429,
      headers: { "Retry-After": String(retryAfterSeconds) },
    },
  };
}

/**
 * The same counter keyed on something other than the caller's IP (a student
 * or parent email, hashed here), for limits that must hold across IPs
 * (DECISION-0140 item 3). Fails open like the IP limit.
 */
export async function checkKeyedRateLimit(
  limit: PublicEndpointLimit,
  key: string,
  deps: { rpc: RateLimitRpc; hmacKey: string },
): Promise<RateLimitResult> {
  try {
    const keyHmac = await hmacSha256Hex(deps.hmacKey, `public-rl-key:${limit.endpoint}:${key}`);
    const { data, error } = await deps.rpc("record_public_endpoint_hit", {
      p_endpoint: limit.endpoint,
      p_key_hmac: keyHmac,
      p_per_key_limit: limit.perIpPerHour,
      p_global_limit: limit.globalPerHour,
      p_window_seconds: RATE_LIMIT_WINDOW_SECONDS,
    });
    if (error || !data || typeof data !== "object") {
      console.error(`${limit.endpoint} keyed_rate_limit_check_failed`, error);
      return { allowed: true };
    }
    const result = data as { allowed?: unknown; retry_after_seconds?: unknown };
    if (result.allowed === false) {
      const retry = Number(result.retry_after_seconds);
      return {
        allowed: false,
        retryAfterSeconds: Number.isFinite(retry) && retry > 0 ? Math.ceil(retry) : 60,
      };
    }
    return { allowed: true };
  } catch (error) {
    console.error(`${limit.endpoint} keyed_rate_limit_check_failed`, error);
    return { allowed: true };
  }
}
