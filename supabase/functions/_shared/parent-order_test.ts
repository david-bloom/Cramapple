import { assertEquals } from "https://deno.land/std@0.224.0/assert/mod.ts";
import {
  firstName,
  type ParentOrderRow,
  parentQuoteView,
  placeholderGuard,
  publicState,
  returnOrigin,
} from "./parent-order.ts";

const NOW = new Date("2026-11-30T20:00:00Z");

function order(over: Partial<ParentOrderRow> = {}): ParentOrderRow {
  return {
    id: "po-1",
    initiated_by: "parent",
    request_code: null,
    student_first_name: "Sam",
    offer: "single",
    subject_keys: ["biology"],
    promo_code: null,
    billing_mode: null,
    stage: "requested",
    trial_order_id: null,
    checkout_session_id: null,
    student_notice_status: "not_due",
    expires_at: "2026-12-01T20:00:00Z",
    ...over,
  };
}

const trial = (status: string) => ({ status, charge_amount: 3999, currency: "usd", trial_ends_at: null });
const pay = (over: Record<string, unknown> = {}) => ({
  status: "completed",
  payment_status: "paid",
  amount_total: 3999,
  currency: "usd",
  activeGrants: 1,
  revokedGrants: 0,
  ...over,
});

Deno.test("a request is open until it expires", () => {
  assertEquals(publicState(order(), null, null, NOW), "requested");
  assertEquals(publicState(order({ expires_at: "2026-11-30T19:59:59Z" }), null, null, NOW), "expired");
  assertEquals(publicState(order({ stage: "withdrawn" }), null, null, NOW), "expired");
});

Deno.test("trial outcomes come from the trial order, never 'paid' before conversion", () => {
  const open = order({ stage: "checkout_open", billing_mode: "trial", trial_order_id: "t" });
  assertEquals(publicState(open, null, null, NOW), "checkout_open");
  assertEquals(publicState(open, trial("pending_setup"), null, NOW), "checkout_open");
  assertEquals(publicState(open, trial("trialing"), null, NOW), "trial_started");
  assertEquals(publicState(open, trial("activation_refused"), null, NOW), "refused");
  assertEquals(publicState(open, trial("setup_expired"), null, NOW), "expired");
  assertEquals(publicState(open, trial("converted"), null, NOW), "paid");
  assertEquals(publicState(open, trial("canceled"), null, NOW), "canceled");
  assertEquals(publicState(open, trial("refunded"), null, NOW), "refunded");
  assertEquals(publicState(open, trial("recovery_expired"), null, NOW), "payment_failed");
});

Deno.test("pay-now reads paid only once access is granted", () => {
  const open = order({ stage: "checkout_open", billing_mode: "pay_now", checkout_session_id: "cs" });
  assertEquals(publicState(open, null, null, NOW), "checkout_open");
  assertEquals(publicState(open, null, pay({ activeGrants: 0 }), NOW), "processing");
  assertEquals(publicState(open, null, pay(), NOW), "paid");
  assertEquals(publicState(open, null, pay({ activeGrants: 0, revokedGrants: 1 }), NOW), "refunded");
  assertEquals(publicState(open, null, pay({ status: "expired", payment_status: "unpaid", activeGrants: 0 }), NOW), "expired");
});

Deno.test("the parent quote gives one neutral reason for charging today", () => {
  const base = {
    list_amount: 3999,
    discount_amount: 0,
    charge_amount: 3999,
    quote_version: "qv",
    charge_date_floor: "2026-12-07T20:00:00Z",
    charge_date_floor_eastern: "December 7, 2026",
  };
  const t = parentQuoteView({ ...base, billing_mode: "trial", pay_now_reason: null }, "acc-1");
  assertEquals([t.billing_mode, t.charged_today_reason, t.charge_date_eastern], ["trial", null, "December 7, 2026"]);
  const used = parentQuoteView({ ...base, billing_mode: "pay_now", pay_now_reason: "trial_used" }, "acc-1");
  assertEquals([used.billing_mode, used.charged_today_reason, used.charge_date], ["pay_now", "trial_used_or_in_use", null]);
  const off = parentQuoteView({ ...base, billing_mode: "pay_now", pay_now_reason: "admission_off" }, "acc-1");
  assertEquals(off.charged_today_reason, "trial_unavailable");
});

Deno.test("placeholder wording never runs on a live Stripe key", () => {
  assertEquals(placeholderGuard("sk_live_x", ["placeholder-parent-v0"]), "placeholder_wording_on_live");
  assertEquals(placeholderGuard("sk_live_x", [""]), "placeholder_wording_on_live");
  assertEquals(placeholderGuard("rk_live_x", ["placeholder"]), "placeholder_wording_on_live");
  assertEquals(placeholderGuard("sk_test_x", ["placeholder-parent-v0"]), null);
  assertEquals(placeholderGuard("sk_live_x", ["parent-acceptance-2027-01"]), null);
});

Deno.test("first name is one plain word shown to the parent", () => {
  assertEquals(firstName("  Sam Lee "), "Sam");
  assertEquals(firstName("Zoë"), "Zoë");
  assertEquals(firstName("O'Neil"), "O'Neil");
  assertEquals(firstName("<script>"), null);
  assertEquals(firstName(""), null);
  assertEquals(firstName(42), null);
});

Deno.test("return origin only from the allow list", () => {
  const allowed = ["https://cramapple.com", "https://preview--x.lovable.app/"];
  assertEquals(returnOrigin("https://preview--x.lovable.app", allowed), "https://preview--x.lovable.app");
  assertEquals(returnOrigin("https://evil.example", allowed), "https://cramapple.com");
  assertEquals(returnOrigin(undefined, allowed), "https://cramapple.com");
});
