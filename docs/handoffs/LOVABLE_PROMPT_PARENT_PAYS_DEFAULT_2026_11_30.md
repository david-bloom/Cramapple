# Lovable prompt: parent pays by default (marketing, Development only)

- **Date:** 2026-11-30. **Project:** marketing `61dd6602-6991-4561-b418-e988bb7c8a0b`. **Draft:** "Parent pays by default (Development only, Nov 30)" (`drft_01m8qaqfsafz9rmy5hh6cgftv5`), base `40b8884`, preview `https://id-preview-3--61dd6602-6991-4561-b418-e988bb7c8a0b.lovable.app`.
- **Authority:** `DECISION-0140`, `APPROVAL-0289` (Development only); David said "Yes, build the draft" on 2026-11-30. **Not for publishing.** The new screens only appear in Development backend mode, so even a publish would not change Production behaviour.
- **Diagnosis before writing (read 2026-11-30):** `src/lib/purchase-api.ts`, `src/lib/backend-mode.ts`, `src/routes/p.$code.tsx`, `src/routes/checkout.success.tsx`, `src/routes/checkout.index.tsx` (survey); backend replayed on Development: `parent-order` request, load, quote (trial and charged today), checkout (both modes, paid in Stripe test mode), status.

## Prompt as sent

```
Build in this draft only. Do not publish. This adds a parent-first purchase flow that must ONLY appear when the site runs in Development backend mode (getBackendMode() === "dev" from src/lib/backend-mode.ts). In Production mode every existing page must behave exactly as it does today. Add one helper `parentOrdersEnabled()` that returns getBackendMode() === "dev" and use it for every gate below.

Backend contract (Supabase Edge Function "parent-order", called with the existing `invoke` helper in src/lib/purchase-api.ts; every call is POST with an `action`). Errors come back as { error: code }.
- request: { action:"request", mode, subject_keys, student_email, student_first_name?, promo_code?, terms_accepted:true, student_ack:{version:"placeholder-student-link-v0"}, return_origin: window.location.origin } -> { status:"ok", order_id, code, short_url, expires_at }
- load: { action:"load", code } -> { status:"ok", order_id, state, initiated_by, student_first_name, subject_keys, billing_mode, charge_amount, currency, charge_date_eastern, access, student_notice, has_promo_code } or 404 { status:"not_found" }
- quote: either { action:"quote", code, parent_email } or { action:"quote", mode, subject_keys, student_email, student_first_name?, promo_code?, parent_email } -> { status:"ok", quote:{ billing_mode:"trial"|"pay_now", charged_today_reason:"trial_used_or_in_use"|"trial_unavailable"|"zero_total"|null, list_amount, discount_amount, charge_amount, charge_date_eastern, quote_version, acceptance_version } } (amounts in cents)
- checkout: same identifying fields as quote plus { action:"checkout", accepted:true, parent_acceptance:{version: quote.acceptance_version}, quote_version: quote.quote_version, return_origin: window.location.origin } -> { status:"ok", order_id, billing_mode, url }. Then window.location.assign(url) (Stripe hosted page).
- status: { action:"status", order_id } or { action:"status", code } -> same shape as load.
- `state` is one of: requested, checkout_open, processing, trial_started, paid, refused, payment_failed, canceled, refunded, expired.
- Error codes to show in plain words: parent_email_same_as_student ("Use your own email, not your student's."), order_unavailable ("We can't complete this order for that email. Contact support@cramapple.com."), link_expired ("This link has expired. Ask your student to send a new one."), order_already_completed ("This order is already complete."), quote_changed ("The price changed. Review it again."), trial_pending_elsewhere ("Another checkout for this student is open. Try again later."), rate_limited ("Too many tries. Wait a few minutes."), not_available ("This isn't available yet."). Anything else: "Something went wrong. Try again."

1) /checkout (src/routes/checkout.index.tsx), only when parentOrdersEnabled():
   - The page is written to a PARENT who is buying for their student. Heading: "Choose subjects for your student". Keep the existing subject picker, plan logic and price display.
   - Then fields: "Your student's email", "Your student's first name (optional)", "Your email". Validate that the two emails differ before calling the server.
   - When subjects, both emails are valid, call quote (debounced, and again when inputs change) and show a review box:
     - billing_mode "trial": large "$0 today", then "Your student gets 7 days free. {charge} on {charge_date_eastern} unless you cancel before then. Cancelling ends your student's access right away."
     - billing_mode "pay_now": large "{charge} today", then the literal placeholder "[TRIAL USED OR IN USE: charged today. NOT APPROVED]" when charged_today_reason is trial_used_or_in_use. Never say whether the student has an account or when a trial happened.
     - Below: "Refunds: [REFUND LINE, NOT APPROVED]" and "Access: [ACCESS TERM, OPEN]".
   - An unchecked checkbox labelled with the literal placeholder "[PARENT PURCHASE ACCEPTANCE: NOT DRAFTED, NOT APPROVED]". The main button is disabled until it is ticked. Button text: "Start the free week" (trial) or "Pay {charge}" (pay_now). On click call checkout, then go to the returned Stripe url.
   - Below the parent flow, a quiet section headed "Are you the student?" with two secondary buttons:
     a) "Send this to my parent": opens the existing parent drawer, but in Development mode the drawer must call `request` instead of create-parent-payment-link. The drawer asks for the student's email and first name, shows the literal "[STUDENT LINK ACKNOWLEDGMENT: NOT APPROVED]" checkbox (required), then shows the short_url with a Copy button. The waiting area polls status by order_id every 4 seconds for 10 minutes, then every 30 seconds, paused while the tab is hidden, and shows: requested -> "Waiting for your parent to open the link"; checkout_open -> "Your parent is checking out"; trial_started -> "Your parent started your free week"; paid -> "Your parent paid"; refused/payment_failed/expired/canceled -> a plain sentence and "Send a new link". Only when access is "ready" show the existing CodeSignIn / Start Studying block. Never show "Access Unlocked" before that. Remove the "Send Parent Email" field in Development mode (emails come later).
     b) "I'll pay myself": switches the page to today's existing student checkout (unchanged: create-checkout-session student_direct, embedded Stripe).
   - Respect `?subject=` / `?subjects=` / `?promo=` preselection as today. `?ask=parent` opens option (a).
2) /p/$code (src/routes/p.$code.tsx): when parentOrdersEnabled(), call load first.
   - If load returns not_found, fall back to the current resolveParentLink behaviour unchanged (old links).
   - If state is "requested" or "checkout_open": render the parent review page: heading "{first name or 'Your student'} asked you to cover AP prep", the subjects (fixed; "Want different subjects? Ask your student to send a new link."), "Your email" field, then the same quote, review box, placeholder acceptance checkbox and button as /checkout step 1, calling quote and checkout with { code, parent_email }. Never show the student's email.
   - Other states: trial_started -> "This free week has already started"; paid -> "This order is already paid"; refused -> "We couldn't start this. You have not been charged."; expired -> today's expired copy; canceled/refunded -> state it plainly.
3) /checkout/success (src/routes/checkout.success.tsx): accept an optional `order` search param (uuid). When present and parentOrdersEnabled(), render a new ParentOrderResult component instead of PaymentResult. It polls status by order_id every 3 seconds up to 20 times and shows:
   - processing / checkout_open: "Confirming…" with a spinner; after polling ends, "Still confirming. Check your email or contact support@cramapple.com." Never offer a second payment.
   - trial_started: heading "7-day free trial confirmed", subjects, "First charge: {charge} on {charge_date_eastern} (Eastern)", "How to cancel: use the link in the email we sent you, or write to support@cramapple.com. Cancelling ends your student's access right away and nothing is charged.", "Refund window starts at the first charge.", and "Your student: access {ready|setting up}".
   - paid: "Payment received", "{charge} charged today", subjects, "Your student: access ready".
   - refused: "We didn't start this. You have not been charged." plus a link back to /checkout.
   - expired / payment_failed / canceled / refunded: one plain sentence each.
   Use first name only; never show any email or account details.
Styling: reuse the existing checkout styles (src/styles/checkout.css), square corners, no animation, 16px minimum text, 44px minimum tap targets, works at 320px with no sideways scroll. Keep all bracketed placeholders exactly as written; they are unapproved wording and must stay visibly bracketed. Add unit tests for parentOrdersEnabled() gating and for the ParentOrderResult state mapping.
```
