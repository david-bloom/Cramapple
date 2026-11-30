// Parent pays by default (DECISION-0140, APPROVAL-0289: Development only).
// Design: docs/product/PARENT_PAYS_DEFAULT_PURCHASE_DESIGN_2026_11_30.md §4.2.
//
// One public endpoint, five actions:
//   request  student asks a parent: a request + cramapple.com/p/<code>; no Stripe yet
//   load     the parent page reads a request by code (first name, subjects)
//   quote    parent email in, trial ($0 today, charge day 7) or charged today out
//   checkout parent accepted: records the acceptance, makes the Stripe page
//   status   outcome for the success page and the student's waiting screen
//
// Entitlements always go to the student (webhook). The parent has no account
// and is never shown the student's email or account state.

import { resolveCheckoutOffer, promotionDiscount } from "../_shared/checkout-offer.ts";
import { clientIp } from "../_shared/request-metadata.ts";
import { requireEnv } from "../_shared/env.ts";
import { emailAddress as asEmail, trimmedNonEmptyString as asString, uuidShape } from "../_shared/input.ts";
import { jsonResponse, readJsonBody } from "../_shared/http.ts";
import { recordGrowthEvent } from "../_shared/growth-events.ts";
import { createServiceClient } from "../_shared/supabase.ts";
import { stripe } from "../_shared/stripe.ts";
import { loadPriceCatalog, type PriceCatalog } from "../_shared/stripe-catalog.ts";
import { generateShortCode, normalizeShortCode, shortLinkUrl } from "../_shared/parent-short-link.ts";
import {
  checkKeyedRateLimit,
  checkPublicRateLimit,
  PUBLIC_ENDPOINT_LIMITS,
  rateLimitDeps,
  rateLimitedBody,
} from "../_shared/public-rate-limit.ts";
import { buildTrialQuote, retireSession, startTrialSetup, type TrialDeps, TrialError } from "../_shared/trial-checkout.ts";
import { easternDate, normalizeEmail } from "../_shared/trial-core.ts";
import {
  firstName,
  type ParentOrderRow,
  parentQuoteView,
  placeholderGuard,
  publicState,
  returnOrigin,
} from "../_shared/parent-order.ts";

type Mode = "single" | "bundle_2" | "bundle_3";
const MODES = new Set<Mode>(["single", "bundle_2", "bundle_3"]);
const PRICE_CATALOG: PriceCatalog = loadPriceCatalog();
const APP_BASE_URL = requireEnv("APP_BASE_URL").replace(/\/$/, "");
const REQUEST_LIFETIME_MS = 24 * 60 * 60 * 1000; // DECISION-0140: links stay 24 hours
const ORDER_COLUMNS =
  "id, initiated_by, request_code, student_email, student_email_norm, student_first_name, offer, subject_keys, promo_code, billing_mode, stage, trial_order_id, checkout_session_id, student_notice_status, expires_at, student_ack_version";

function env(name: string) {
  return Deno.env.get(name) ?? "";
}

function trialDeps(service: ReturnType<typeof createServiceClient>): TrialDeps {
  return {
    stripe,
    service,
    now: () => new Date(),
    admissionEnabled: env("PARENT_CARD_TRIAL_ENABLED") === "true",
    termsVersion: env("TRIAL_TERMS_VERSION"),
  };
}

// deno-lint-ignore no-explicit-any
type Any = any;

class OrderError extends Error {
  constructor(public code: string, public status = 400) {
    super(code);
  }
}

function offerFrom(modeRaw: unknown, keysRaw: unknown) {
  const mode = asString(modeRaw) as Mode | null;
  if (!mode || !MODES.has(mode)) throw new OrderError("invalid_mode");
  try {
    return { mode, ...resolveCheckoutOffer(PRICE_CATALOG, mode, keysRaw) };
  } catch (error) {
    throw new OrderError((error as Error).message);
  }
}

async function loadByCode(service: Any, code: string): Promise<ParentOrderRow & Any | null> {
  const { data, error } = await service.schema("app").from("parent_orders")
    .select(ORDER_COLUMNS).eq("request_code", code).maybeSingle();
  if (error) throw error;
  return data;
}

async function loadById(service: Any, id: string): Promise<ParentOrderRow & Any | null> {
  const { data, error } = await service.schema("app").from("parent_orders")
    .select(ORDER_COLUMNS).eq("id", id).maybeSingle();
  if (error) throw error;
  return data;
}

async function outcomeFacts(service: Any, order: ParentOrderRow) {
  const app = service.schema("app");
  let trial: Any = null;
  let payNow: Any = null;
  if (order.trial_order_id) {
    const { data, error } = await app.from("trial_orders")
      .select("status, charge_amount, currency, trial_ends_at")
      .eq("id", order.trial_order_id).maybeSingle();
    if (error) throw error;
    trial = data;
  }
  if (order.checkout_session_id) {
    const { data, error } = await app.from("stripe_checkout_sessions")
      .select("status, payment_status, amount_total, currency")
      .eq("id", order.checkout_session_id).maybeSingle();
    if (error) throw error;
    const grants = await app.from("subject_entitlements")
      .select("status").eq("stripe_checkout_session_id", order.checkout_session_id);
    if (grants.error) throw grants.error;
    const rows = grants.data ?? [];
    payNow = data
      ? {
        ...data,
        activeGrants: rows.filter((r: Any) => r.status === "active").length,
        revokedGrants: rows.filter((r: Any) => r.status !== "active").length,
      }
      : null;
  }
  return { trial, payNow };
}

async function statusView(service: Any, order: ParentOrderRow) {
  const { trial, payNow } = await outcomeFacts(service, order);
  const state = publicState(order, trial, payNow, new Date());
  return {
    status: "ok",
    order_id: order.id,
    state,
    initiated_by: order.initiated_by,
    student_first_name: order.student_first_name,
    subject_keys: order.subject_keys,
    billing_mode: order.billing_mode,
    charge_amount: trial?.charge_amount ?? payNow?.amount_total ?? null,
    currency: trial?.currency ?? payNow?.currency ?? "usd",
    charge_date_eastern: trial?.trial_ends_at ? easternDate(new Date(trial.trial_ends_at)) : null,
    access: state === "trial_started" || state === "paid" ? "ready" : "not_ready",
    student_notice: order.student_notice_status,
  };
}

async function recordAcceptance(service: Any, row: Record<string, unknown>) {
  const { data, error } = await service.schema("app").from("legal_acceptances")
    .insert(row).select("id").single();
  if (error) throw error;
  return data.id as string;
}

async function emailHash(service: Any, email: string) {
  const { data, error } = await service.schema("app").rpc("trial_email_hash", { p_email: email });
  if (error) throw error;
  return data as string;
}

async function newRequestCode(service: Any) {
  // Codes share cramapple.com/p/<code> with legacy payment links.
  for (let attempt = 0; attempt < 5; attempt++) {
    const code = generateShortCode();
    const { data, error } = await service.schema("app").from("parent_payment_links")
      .select("code").eq("code", code).maybeSingle();
    if (error) throw error;
    if (!data) return code;
  }
  throw new OrderError("code_unavailable", 503);
}

// ---------------------------------------------------------------------------

async function actionRequest(service: Any, req: Request, input: Record<string, unknown>) {
  const offer = offerFrom(input.mode, input.subject_keys);
  const studentEmail = asEmail(input.student_email);
  if (!studentEmail) throw new OrderError("invalid_student_email");
  const ack = input.student_ack as { version?: unknown } | undefined;
  const ackVersion = env("STUDENT_LINK_ACK_VERSION");
  if (input.terms_accepted !== true || typeof ack?.version !== "string") {
    throw new OrderError("terms_acknowledgment_required");
  }
  if (!ackVersion || ack.version !== ackVersion) throw new OrderError("terms_version_mismatch", 409);
  const promo = asString(input.promo_code);
  if (promo) {
    // Fixed into the link (DECISION-0126 item 22): reject a bad code now.
    try {
      await promotionDiscount(stripe, promo);
    } catch {
      throw new OrderError("promo_code_invalid");
    }
  }
  const limit = await checkKeyedRateLimit(
    PUBLIC_ENDPOINT_LIMITS.parentOrderQuoteByEmail,
    `student:${normalizeEmail(studentEmail)}`,
    rateLimitDeps(service),
  );
  if (!limit.allowed) return rateLimitedBody(limit.retryAfterSeconds);

  const now = new Date();
  const code = await newRequestCode(service);
  const { data: order, error } = await service.schema("app").from("parent_orders").insert({
    initiated_by: "student",
    request_code: code,
    student_email: studentEmail,
    student_email_norm: normalizeEmail(studentEmail),
    student_first_name: firstName(input.student_first_name),
    offer: offer.mode,
    subject_keys: offer.subjectKeys,
    promo_code: promo ? promo.toUpperCase() : null,
    student_ack_version: ack.version,
    student_ack_at: now.toISOString(),
    expires_at: new Date(now.getTime() + REQUEST_LIFETIME_MS).toISOString(),
  }).select("id").single();
  if (error) {
    if (error.code === "23505") throw new OrderError("code_unavailable", 503);
    throw error;
  }
  await recordAcceptance(service, {
    actor_role: "student",
    email_hash: await emailHash(service, studentEmail),
    document: "link_acknowledgment",
    version: ack.version,
    source: "student_link",
    parent_order_id: order.id,
    ip: clientIp(req),
    user_agent: req.headers.get("user-agent")?.slice(0, 500) ?? null,
  });
  // Emailing the parent is a later slice (outbox, test address only in
  // Development); the student copies or shares the link for now.
  return {
    body: {
      status: "ok",
      order_id: order.id,
      code,
      short_url: shortLinkUrl(returnOrigin(input.return_origin, allowedOrigins()), code),
      expires_at: new Date(now.getTime() + REQUEST_LIFETIME_MS).toISOString(),
    },
  };
}

async function actionLoad(service: Any, input: Record<string, unknown>) {
  const code = normalizeShortCode(input.code);
  if (!code) return { body: { status: "not_found" }, init: { status: 404 } };
  const order = await loadByCode(service, code);
  if (!order) return { body: { status: "not_found" }, init: { status: 404 } };
  const view = await statusView(service, order);
  return { body: { ...view, has_promo_code: Boolean(order.promo_code) } };
}

/** The order a quote or checkout is for: an existing request, or a new parent one. */
async function resolveSubject(service: Any, input: Record<string, unknown>) {
  const code = normalizeShortCode(input.code);
  if (code) {
    const order = await loadByCode(service, code);
    if (!order) throw new OrderError("not_found", 404);
    return {
      existing: order,
      offer: offerFrom(order.offer, order.subject_keys),
      studentEmail: order.student_email as string,
      studentFirstName: order.student_first_name,
      promoCode: order.promo_code,
    };
  }
  const offer = offerFrom(input.mode, input.subject_keys);
  const studentEmail = asEmail(input.student_email);
  if (!studentEmail) throw new OrderError("invalid_student_email");
  return {
    existing: null,
    offer,
    studentEmail,
    studentFirstName: firstName(input.student_first_name),
    promoCode: asString(input.promo_code),
  };
}

async function quoteFor(service: Any, subject: Awaited<ReturnType<typeof resolveSubject>>) {
  try {
    return await buildTrialQuote(trialDeps(service), {
      purchaseType: "parent_share",
      offer: subject.offer.mode,
      subjectKeys: subject.offer.subjectKeys,
      priceId: subject.offer.priceId,
      promoCode: subject.promoCode,
      studentEmail: subject.studentEmail,
      customerId: null,
    });
  } catch (error) {
    if (error instanceof TrialError) throw new OrderError(error.code, error.status);
    throw error;
  }
}

async function guardQuote(service: Any, studentEmail: string, parentEmail: string) {
  // The answer reveals "this email used a trial": limit it per student email
  // and per parent email as well as per IP (DECISION-0140 item 3).
  for (const key of [`student:${normalizeEmail(studentEmail)}`, `parent:${parentEmail}`]) {
    const limit = await checkKeyedRateLimit(
      PUBLIC_ENDPOINT_LIMITS.parentOrderQuoteByEmail,
      key,
      rateLimitDeps(service),
    );
    if (!limit.allowed) return rateLimitedBody(limit.retryAfterSeconds);
  }
  return null;
}

function requestOpen(order: ParentOrderRow | null) {
  if (!order) return;
  if (order.stage === "withdrawn" || new Date(order.expires_at).getTime() <= Date.now()) {
    throw new OrderError("link_expired", 410);
  }
}

async function actionQuote(service: Any, input: Record<string, unknown>) {
  const parentEmail = asEmail(input.parent_email);
  if (!parentEmail) throw new OrderError("invalid_parent_email");
  const subject = await resolveSubject(service, input);
  requestOpen(subject.existing);
  if (normalizeEmail(parentEmail) === normalizeEmail(subject.studentEmail)) {
    throw new OrderError("parent_email_same_as_student");
  }
  const limited = await guardQuote(service, subject.studentEmail, normalizeEmail(parentEmail));
  if (limited) return limited;
  const quote = await quoteFor(service, subject);
  return { body: { status: "ok", quote: parentQuoteView(quote, env("PARENT_ACCEPTANCE_VERSION")) } };
}

function allowedOrigins() {
  const listed = env("PARENT_ORDER_RETURN_ORIGINS").split(",").filter((o) => o.trim());
  return listed.length ? listed : [APP_BASE_URL];
}

async function actionCheckout(service: Any, req: Request, input: Record<string, unknown>) {
  const parentEmail = asEmail(input.parent_email);
  if (!parentEmail) throw new OrderError("invalid_parent_email");
  const parentNorm = normalizeEmail(parentEmail);
  const acceptance = input.parent_acceptance as { version?: unknown } | undefined;
  const acceptanceVersion = env("PARENT_ACCEPTANCE_VERSION");
  if (input.accepted !== true || typeof acceptance?.version !== "string") {
    throw new OrderError("acceptance_required");
  }
  if (!acceptanceVersion || acceptance.version !== acceptanceVersion) {
    throw new OrderError("acceptance_version_mismatch", 409);
  }
  const subject = await resolveSubject(service, input);
  requestOpen(subject.existing);
  if (parentNorm === normalizeEmail(subject.studentEmail)) {
    throw new OrderError("parent_email_same_as_student");
  }
  if (subject.existing && subject.existing.stage === "checkout_open") {
    // A parent restarting the same link: allowed only while its Stripe page
    // has not completed; startTrialSetup / the new session handle the rest.
    const view = await statusView(service, subject.existing);
    if (view.state !== "checkout_open" && view.state !== "expired") {
      throw new OrderError("order_already_completed", 409);
    }
  }
  const limited = await guardQuote(service, subject.studentEmail, parentNorm);
  if (limited) return limited;

  const quote = await quoteFor(service, subject);
  const quoteVersion = asString(input.quote_version) ?? "";
  if (quoteVersion !== quote.quote_version) throw new OrderError("quote_changed", 409);
  const billingMode = quote.billing_mode === "trial" ? "trial" : "pay_now";
  if (quote.billing_mode === "pay_now_zero") throw new OrderError("zero_total_unsupported", 409);

  const app = service.schema("app");
  const nowIso = new Date().toISOString();
  let orderId: string;
  if (subject.existing) {
    orderId = subject.existing.id;
  } else {
    const { data, error } = await app.from("parent_orders").insert({
      initiated_by: "parent",
      student_email: subject.studentEmail,
      student_email_norm: normalizeEmail(subject.studentEmail),
      student_first_name: subject.studentFirstName,
      offer: subject.offer.mode,
      subject_keys: subject.offer.subjectKeys,
      promo_code: subject.promoCode ? subject.promoCode.toUpperCase() : null,
      expires_at: new Date(Date.now() + REQUEST_LIFETIME_MS).toISOString(),
    }).select("id").single();
    if (error) throw error;
    orderId = data.id;
  }

  await recordAcceptance(service, {
    actor_role: "parent",
    email_hash: await emailHash(service, parentNorm),
    document: "purchase_acceptance",
    version: acceptance.version,
    source: subject.existing ? "parent_link" : "parent_purchase",
    parent_order_id: orderId,
    ip: clientIp(req),
    user_agent: req.headers.get("user-agent")?.slice(0, 500) ?? null,
  });

  const origin = returnOrigin(input.return_origin, allowedOrigins());
  const successUrl = `${origin}/checkout/success?order=${orderId}&role=parent`;
  const cancelUrl = subject.existing
    ? `${origin}/p/${subject.existing.request_code}`
    : `${origin}/checkout?canceled=1`;

  // A restart never leaves an earlier Stripe page payable (one payable page
  // per parent order). A completed one means the order already went through.
  if (subject.existing) {
    try {
      if (subject.existing.checkout_session_id) {
        await retireSession(stripe, subject.existing.checkout_session_id);
      }
      if (subject.existing.trial_order_id && billingMode === "pay_now") {
        const { data: old } = await app.from("trial_orders")
          .select("checkout_session_id, status").eq("id", subject.existing.trial_order_id).maybeSingle();
        if (old?.status === "pending_setup" && old.checkout_session_id) {
          await retireSession(stripe, old.checkout_session_id);
          await app.from("trial_orders")
            .update({ status: "setup_expired", promo_use_state: null, updated_at: nowIso })
            .eq("id", subject.existing.trial_order_id).eq("status", "pending_setup");
        }
      }
    } catch (error) {
      if (error instanceof TrialError) {
        throw new OrderError(error.code === "trial_setup_completing" ? "order_already_completed" : error.code, 409);
      }
      throw error;
    }
  }

  let url: string | null = null;
  let trialOrderId: string | null = null;
  let sessionId: string | null = null;
  if (billingMode === "trial") {
    try {
      const started = await startTrialSetup(trialDeps(service), {
        purchaseType: "parent_share",
        offer: subject.offer.mode,
        subjectKeys: subject.offer.subjectKeys,
        priceId: subject.offer.priceId,
        promoCode: subject.promoCode,
        studentEmail: subject.studentEmail,
        customerId: null,
        quoteVersion,
        studentAck: subject.existing
          ? { version: subject.existing.student_ack_version ?? "", source: "student_link" }
          : null,
        initiatedBy: subject.existing ? "student" : "parent",
        parentOrderId: orderId,
        payerEmail: parentNorm,
        studentName: subject.studentFirstName,
        consentIp: clientIp(req),
        consentUserAgent: req.headers.get("user-agent"),
        adAttribution: null,
        redditClickId: null,
        urls: { successUrl, cancelUrl },
      });
      url = started.url;
      trialOrderId = started.order_id;
      sessionId = started.session_id;
    } catch (error) {
      if (error instanceof TrialError) throw new OrderError(error.code, error.status);
      throw error;
    }
  } else {
    let promotionCodeId: string | null = null;
    try {
      promotionCodeId = await promotionDiscount(stripe, subject.promoCode);
    } catch {
      throw new OrderError("promo_code_invalid");
    }
    const session = await stripe.checkout.sessions.create({
      mode: "payment",
      // The parent's card is never saved for reuse (DECISION-0090).
      customer_creation: "always",
      customer_email: parentNorm,
      line_items: [{ price: subject.offer.priceId, quantity: 1 }],
      ...(promotionCodeId ? { discounts: [{ promotion_code: promotionCodeId }] } : {}),
      success_url: successUrl,
      cancel_url: cancelUrl,
      expires_at: Math.floor(Date.now() / 1000) + 24 * 60 * 60 - 60,
      metadata: {
        mode: subject.offer.mode,
        subject_ids: subject.offer.subjectKeys.join(","),
        purchase_type: "parent_share",
        purchaser_type: "parent_share",
        student_email: normalizeEmail(subject.studentEmail),
        ...(subject.studentFirstName ? { student_name: subject.studentFirstName } : {}),
        parent_order_id: orderId,
      },
    }, { idempotencyKey: `parent-order-pay:${orderId}:${crypto.randomUUID()}` });
    url = session.url;
    sessionId = session.id;
  }

  const { error: linkError } = await app.from("parent_orders").update({
    parent_email_norm: parentNorm,
    billing_mode: billingMode,
    stage: "checkout_open",
    trial_order_id: trialOrderId,
    checkout_session_id: billingMode === "pay_now" ? sessionId : null,
    parent_acceptance_version: acceptance.version,
    parent_accepted_at: nowIso,
    student_notice_status: "pending",
    updated_at: nowIso,
  }).eq("id", orderId);
  if (linkError) throw linkError;

  await recordGrowthEvent(service, {
    eventName: "checkout_started",
    userId: null,
    source: "stripe",
    dedupeKey: `checkout_started:${sessionId}`,
    properties: {
      offer: subject.offer.mode,
      access_tier: billingMode === "trial" ? "trial" : "paid",
      payer: "parent",
      initiated_by: subject.existing ? "student" : "parent",
    },
  });

  if (!url) throw new OrderError("checkout_session_failed", 502);
  return { body: { status: "ok", order_id: orderId, billing_mode: billingMode, url } };
}

async function actionStatus(service: Any, input: Record<string, unknown>) {
  const id = uuidShape(input.order_id);
  const code = normalizeShortCode(input.code);
  const order = id ? await loadById(service, id) : code ? await loadByCode(service, code) : null;
  if (!order) return { body: { status: "not_found" }, init: { status: 404 } };
  return { body: await statusView(service, order) };
}

// ---------------------------------------------------------------------------

Deno.serve(async (req) => {
  const respond = (body: unknown, init: ResponseInit = {}) => jsonResponse(body, init, req);
  if (req.method === "OPTIONS") return respond({ ok: true });
  if (req.method !== "POST") return respond({ error: "method_not_allowed" }, { status: 405 });

  // Off unless switched on (Development only under APPROVAL-0289).
  if (env("PARENT_ORDERS_ENABLED") !== "true") {
    return respond({ error: "not_available" }, { status: 404 });
  }
  const guard = placeholderGuard(env("STRIPE_SECRET_KEY"), [
    env("PARENT_ACCEPTANCE_VERSION"),
    env("STUDENT_LINK_ACK_VERSION"),
  ]);
  if (guard) {
    console.error("parent-order refused", guard);
    return respond({ error: "not_available" }, { status: 503 });
  }

  const service = createServiceClient();
  const limit = await checkPublicRateLimit(req, PUBLIC_ENDPOINT_LIMITS.parentOrder, rateLimitDeps(service));
  if (!limit.allowed) {
    const limited = rateLimitedBody(limit.retryAfterSeconds);
    return respond(limited.body, limited.init);
  }

  const body = await readJsonBody(req);
  if (!body || typeof body !== "object" || Array.isArray(body)) {
    return respond({ error: "invalid_json" }, { status: 400 });
  }
  const input = body as Record<string, unknown>;

  try {
    let result: { body: unknown; init?: ResponseInit };
    switch (asString(input.action)) {
      case "request":
        result = await actionRequest(service, req, input);
        break;
      case "load":
        result = await actionLoad(service, input);
        break;
      case "quote":
        result = await actionQuote(service, input);
        break;
      case "checkout":
        result = await actionCheckout(service, req, input);
        break;
      case "status":
        result = await actionStatus(service, input);
        break;
      default:
        return respond({ error: "invalid_action" }, { status: 400 });
    }
    return respond(result.body, result.init ?? {});
  } catch (error) {
    if (error instanceof OrderError) return respond({ error: error.code }, { status: error.status });
    console.error("parent-order failed", error);
    return respond({ error: "parent_order_failed" }, { status: 502 });
  }
});
