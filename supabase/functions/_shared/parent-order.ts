// Parent pays by default (DECISION-0140; design
// docs/product/PARENT_PAYS_DEFAULT_PURCHASE_DESIGN_2026_11_30.md §4).
//
// Pure helpers for the parent-order function: input checks, the public state a
// parent or student may see, and the guard that keeps placeholder wording off
// live payments. No network, no Supabase client: unit tested directly.

export type ParentOrderRow = {
  id: string;
  initiated_by: "parent" | "student";
  request_code: string | null;
  student_first_name: string | null;
  offer: "single" | "bundle_2" | "bundle_3";
  subject_keys: string[];
  promo_code: string | null;
  billing_mode: "trial" | "pay_now" | null;
  stage: "requested" | "checkout_open" | "withdrawn";
  trial_order_id: string | null;
  checkout_session_id: string | null;
  student_notice_status: string;
  expires_at: string;
};

export type TrialOrderFacts = {
  status: string;
  charge_amount: number;
  currency: string;
  trial_ends_at: string | null;
} | null;

export type PayNowFacts = {
  // app.stripe_checkout_sessions, written by the webhook.
  status: string | null;
  payment_status: string | null;
  amount_total: number | null;
  currency: string | null;
  // Active paid entitlements created by this session.
  activeGrants: number;
  revokedGrants: number;
} | null;

export type PublicState =
  | "requested" // student link made; parent has not started
  | "checkout_open" // parent accepted; Stripe page open
  | "processing" // Stripe finished; webhook not yet applied
  | "trial_started"
  | "paid"
  | "refused" // trial could not start; nothing charged
  | "payment_failed"
  | "canceled"
  | "refunded"
  | "expired";

const TRIAL_RUNNING = new Set([
  "trialing",
  "charging",
  "payment_failed",
  "requires_action",
  "delayed_notice",
  "reconciling",
]);

/** What anyone holding the order id or link may learn. Never emails. */
export function publicState(
  order: ParentOrderRow,
  trial: TrialOrderFacts,
  payNow: PayNowFacts,
  now: Date,
): PublicState {
  if (order.stage === "withdrawn") return "expired";
  if (order.stage === "requested") {
    return new Date(order.expires_at).getTime() <= now.getTime() ? "expired" : "requested";
  }
  if (order.billing_mode === "trial") {
    const s = trial?.status ?? null;
    if (!s || s === "pending_setup") return "checkout_open";
    if (s === "setup_expired") return "expired";
    if (s === "activation_refused") return "refused";
    if (TRIAL_RUNNING.has(s)) return "trial_started";
    if (s === "converted") return "paid";
    if (s === "canceled") return "canceled";
    if (s === "refunded" || s === "disputed") return "refunded";
    if (s === "recovery_only" || s === "recovery_expired") return "payment_failed";
    return "processing";
  }
  // pay_now
  if (!payNow || !payNow.status) return "checkout_open";
  if (payNow.status === "expired") return "expired";
  if (payNow.status === "async_payment_failed") return "payment_failed";
  if (payNow.revokedGrants > 0 && payNow.activeGrants === 0) return "refunded";
  if (payNow.payment_status === "paid") return payNow.activeGrants > 0 ? "paid" : "processing";
  return "processing";
}

export type ParentQuoteView = {
  billing_mode: "trial" | "pay_now";
  // One neutral reason for "charged today"; never says used vs in use.
  charged_today_reason: "trial_used_or_in_use" | "trial_unavailable" | "zero_total" | null;
  currency: "usd";
  list_amount: number;
  discount_amount: number;
  charge_amount: number;
  charge_date: string | null;
  charge_date_eastern: string | null;
  quote_version: string;
  acceptance_version: string;
};

/** Maps the shared trial quote to what the parent review page shows. */
export function parentQuoteView(
  quote: {
    billing_mode: "trial" | "pay_now" | "pay_now_zero";
    pay_now_reason: "admission_off" | "trial_used" | "zero_total" | null;
    list_amount: number;
    discount_amount: number;
    charge_amount: number;
    quote_version: string;
    charge_date_floor: string;
    charge_date_floor_eastern: string;
  },
  acceptanceVersion: string,
): ParentQuoteView {
  const trial = quote.billing_mode === "trial";
  return {
    billing_mode: trial ? "trial" : "pay_now",
    charged_today_reason: trial
      ? null
      : quote.pay_now_reason === "trial_used"
      ? "trial_used_or_in_use"
      : quote.pay_now_reason === "zero_total"
      ? "zero_total"
      : "trial_unavailable",
    currency: "usd",
    list_amount: quote.list_amount,
    discount_amount: quote.discount_amount,
    charge_amount: quote.charge_amount,
    charge_date: trial ? quote.charge_date_floor : null,
    charge_date_eastern: trial ? quote.charge_date_floor_eastern : null,
    quote_version: quote.quote_version,
    acceptance_version: acceptanceVersion,
  };
}

const PLACEHOLDER = /placeholder/i;

/**
 * APPROVAL-0289: anything carrying placeholder wording must be unable to reach
 * real users. A live Stripe key with placeholder acceptance text refuses.
 */
export function placeholderGuard(stripeSecretKey: string, versions: string[]) {
  const live = stripeSecretKey.startsWith("sk_live_") || stripeSecretKey.startsWith("rk_live_");
  return live && versions.some((v) => !v || PLACEHOLDER.test(v)) ? "placeholder_wording_on_live" : null;
}

export function firstName(value: unknown): string | null {
  if (typeof value !== "string") return null;
  const name = value.trim().split(/\s+/)[0] ?? "";
  if (!name || name.length > 60) return null;
  // Letters, marks, apostrophes and hyphens only: it is shown to the parent.
  return /^[\p{L}\p{M}'’-]+$/u.test(name) ? name : null;
}

/**
 * Where Stripe sends the parent back. Only listed origins; the first is the
 * default (cramapple.com in Production, a preview host in Development).
 */
export function returnOrigin(requested: unknown, allowed: string[]): string {
  const list = allowed.map((o) => o.trim().replace(/\/$/, "")).filter(Boolean);
  if (typeof requested === "string") {
    const want = requested.trim().replace(/\/$/, "");
    if (list.includes(want)) return want;
  }
  return list[0];
}
