# Parent pays by default, student can pay: purchase workflow design

- **Status:** DESIGN AGREED for the Development build (`DECISION-0140`, 2026-11-30). Wording, Production and the items in section 9's "still open" list are not decided. Nothing here is deployed.
- **Date:** 2026-11-30. **Owner:** David Bloom. **Tier:** Hard-Gate (payment, sign-in, email, privacy).
- **Builds on:** `PARENT_PURCHASE_AND_TRIAL_INVITATION_DESIGN_2026_11_29.md` (the "11-29 design"; its gap list G1 to G10, success states and wording table W1 to W5 still apply and are not repeated here). Decisions: `DECISION-0138`, `DECISION-0139`. Build authority: `APPROVAL-0289` (Development and Stripe test mode only).
- **Evidence:** backend source at `main` `8259f6cd`; Development (`wmgjsdkphcyhngaffbqf`) read 2026-11-30: latest migration `20261129204724` (matches `main`), no `legal_acceptances` or `parent_invitations` tables, `trial_orders.student_ack_*` still `NOT NULL`. Frontend facts in section 3 come from a read of the live Lovable sources on 2026-11-30.

## 1. What changes from the 11-29 design

The 11-29 design treats the parent routes as additions beside the student's checkout. David's direction on 2026-11-30 is **parent pays is the default; the student paying is an option beside it.** That changes three things:

1. **One parent checkout, two ways in.** A parent who starts on marketing and a parent who opens a student's `/p/<code>` link land on the **same parent review page**. The student's link no longer carries a pre-made Stripe session; it carries a *request* (subjects, student email, first name, any promo code). The Stripe session is made only after the parent has typed their own email and accepted. This closes G1 (parent email collected and must differ), makes path E's disclosure and parent acceptance possible, fixes W5's wrong payer ("unless I cancel"), and lets a link outlive the 24-hour Stripe session.
2. **The checkout assumes the parent is buying** (`DECISION-0140` item 2). Marketing `/checkout` becomes the parent's purchase page; "I'm the student: I'll pay" (pay now, unchanged, `DECISION-0138` item 7) and "I'm the student: send this to my parent" are secondary choices on it.
3. **A parent order record for every parent purchase**, trial or pay-now. Today a pay-now parent purchase (paths B and E) leaves no order row at all, only a Stripe session; the success page, the student's waiting screen and the parent's emails have nothing to read.

Everything else in the 11-29 design stands: card now and charge on day 7 when the student has not used a trial; charged today when they have (or are in one); either can cancel; acceptance by both; wording unapproved; `parent_gift` untouched.

## 2. The flows

| | Starts at | Who pays | Card trial? | Entitlement goes to |
| --- | --- | --- | --- | --- |
| **P1. Parent buys** (the default) | `cramapple.com/checkout` (parent-voiced) | Parent | Yes, unless the student email has used or is using a trial; then charged today | Student account found or created by student email |
| **P2. Student asks, parent pays** (secondary) | Student: "I'm the student, send this to my parent" → link `cramapple.com/p/<code>` → same parent review page as P1, prefilled | Parent | Same rule as P1 | Same |
| **S. Student pays** (secondary) | Student: "I'm the student: I'll pay" | Student | No (pay now, unchanged) | Student |
| C. Parent invites to the free trial | `cramapple.com/checkout`, "Start with the free trial instead" | Nobody | No-card trial after the student verifies | Student (trial grant) |

P1 and P2 are the 11-29 paths A/B and D/E; they now share every screen after the first.

### 2.1 Parent review page (one page, both ways in)

Order of the page, top to bottom (phone first):

1. **What your student gets:** subjects (chips; editable on P1, fixed on P2 with "Ask your student to change it"), student first name. P1 asks for the student's email; P2 never shows it (`DECISION-0090` item 5: first name only).
2. **Your email** (required, must differ from the student's; server-checked).
3. **The quote**, from the server after step 2, one of:
   - *Trial:* "$0 today. $X on <date> unless you cancel. Cancelling ends access right away."
   - *Charged today:* "$X today." plus the used-trial line `[TRIAL USED OR IN USE: charged today. NOT APPROVED]` (one wording for used and in-use, per the 11-29 design 5.1).
   - *Can't complete:* neutral line ("We can't complete this order for that email; contact support"), from the existing paid-access check (`trial_email_has_paid_access`).
4. Refund line, access term line (open item 6 of the 11-29 design).
5. **Acceptance** checkbox `[PARENT PURCHASE ACCEPTANCE: NOT DRAFTED, NOT APPROVED]`, then the button: "Start the free week" (trial) or "Pay $X" (today). The server refuses without the current acceptance version and records a `legal_acceptances` row.
6. Stripe hosted page: **setup** mode for a trial (existing parent setup session, card only, parent email prefilled) or **payment** mode for today. Parent's card is never saved against the student.
7. Success page on marketing: the states table of the 11-29 design 5.3, read from the parent order, never the URL.

### 2.2 The checkout page (marketing `/checkout`, every buy button lands here)

1. Written to the parent: "Choose subjects for your student", then the student's email and first name, then the review page of 2.1 in place. This is P1.
2. Below the main flow, two secondary choices for a student who landed here:
   - **"I'm the student: send this to my parent."** Student keeps the subjects, enters their own email, optionally the parent's email (we send the link) or copies the link. Their acknowledgment `[STUDENT LINK ACKNOWLEDGMENT: NOT APPROVED]` is recorded with the request. Waiting screen (sent / trial started / paid / link expired) reads the order status, never "Access unlocked" before the grant. This is P2.
   - **"I'm the student: I'll pay."** Today's pay-now embedded Stripe checkout, unchanged. This is S.
3. App trial-ended and upgrade buttons keep landing here (`?subject=`). Whether a signed-in student arriving from the app should see the student choices first is a frontend detail to settle in the Lovable prompt; the page's default stays the parent.

### 2.3 Entitlement ownership (unchanged principle, now uniform)

- Access always belongs to the **student account**, found by student email or created **unconfirmed with no email sent** (the card-trial learner rule, `_shared/trial-learner.ts`). The student signs in with an email code.
- Pay-now parent purchases today use `inviteUserByEmail` (a Supabase invite email) instead. Recommendation: move parent pay-now to the same unconfirmed-user rule and send our own student access notice, so both parent routes behave and read alike. (Decision 9.6.)
- The parent never gets an account, a Stripe customer mapping to the student, or learning data. Parent controls are the emailed cancel link and support.

### 2.4 Against the live no-card trial and the dormant card trial

- **One trial per student email**, shared: `app.trial_consumed_emails` is written by both the no-card trial and the card trial, and the quote reads it. A student who self-started the no-card trial → the parent is charged today (P1/P2 "charged today"). A parent trial consumes the email, so the student cannot later self-start one.
- **No-card trial switch (`cardless_trial_enabled`) is unchanged** and remains the public "Start free trial" path on marketing (secondary on parent pages once `DECISION-0139` ends).
- **Card trial for students stays off**: `TRIAL_ADMISSION_ENABLED` stays false; `create-checkout-session` (student direct) is not touched.
- **Parent card trial** uses `PARENT_CARD_TRIAL_ENABLED` (slice 1, on in Development, absent in Production). The day-7 charge, retry, grace, cancel and recovery machinery (`charge-due-trials`, `cancel-trial`, `trial-recovery`) is reused unchanged.
- Remaining free days when a parent buys during a no-card trial: as the 11-29 design 5.1 table (absorbed, no credit).

## 3. Frontend today (read 2026-11-30)

Read-only through the Lovable tools, current `main` of each project; the published builds were not confirmed to match.

**Every purchase screen is on marketing (`61dd6602`).** The app (`56cae479`) has none: its `/checkout/*` and `/ask-parent` routes redirect to `cramapple.com`, and every buy button in the app goes to marketing `/checkout`.

| Where | Today | Change for this design |
| --- | --- | --- |
| Marketing `/checkout` (`src/routes/checkout.index.tsx`) | Student page: subjects, student email, embedded Stripe pay-now. "Ask a parent to pay" is a secondary button that opens `ParentDrawer`. `?ask=parent` opens the drawer. | Parent-voiced purchase page; the two student choices secondary (`DECISION-0140` item 2). |
| `ParentDrawer` (same file, about lines 922 to 1310) | Calls `create-parent-payment-link` (pay-now, or `trial_quote`/`trial_start`), shows a short or Stripe link, "Send Parent Email" via `send-parent-payment-email`, polls `get-checkout-status` by Stripe session id; says "Access Unlocked" on payment. | Calls `parent-order` `request`; polls `status` by order; waits for the grant. |
| Marketing `/p/$code` (`src/routes/p.$code.tsx`) | `resolve-parent-link`: `open` redirects straight to Stripe; `paid`; `trial_started`; everything else reads "expired". | Becomes the parent review page (load, quote, accept, checkout). |
| Marketing `/checkout/success`, `/checkout/return` (`PaymentResult.tsx`) | Polls `get-checkout-status` by session id; parent sees "Payment complete!" or "Free trial started". | Parent success reads `parent-order` `status`. |
| Marketing `/` (`ParentHomepage.tsx`) | "Start free trial" (to app `/start`) primary; "Student? Ask a parent to pay" links to `/ask-parent`. No parent purchase page. | `/checkout` becomes parent-first; homepage order changes only when `DECISION-0139` ends. |
| App `/home` trial bar (`src/lib/trial/cardless.ts` about 125 to 171) | "Keep your access" / "Get access" go to hard-coded `https://cramapple.com/checkout?subject=`, even in Development mode. | Same target; the checkout itself leads with the parent. Fix the hard-coded host so Development testing stays on Development. |
| App `/start` | No-card trial sign-up (`start_subject_trial`). | Unchanged. |

**Testing against Development.** Both projects point at Production by default (`pcntajvbdfqhbeewmdry`, live Stripe key). Both have `src/lib/backend-mode.ts`: `?backend=dev` switches to Development (`wmgjsdkphcyhngaffbqf`) and the test Stripe key, but only on localhost or Lovable preview hosts, never on `cramapple.com`. So the frontend slice can be built and walked in a Lovable preview against Development without any Production service; the open question is only that a Lovable `main` publish would ship it, so the work stays on an unmerged Lovable draft (`APPROVAL-0289`).

**Found in passing, not changed:** marketing `.env` sets `VITE_TRIAL_CHECKOUT_ENABLED="true"` while a code comment assumes it is unset on the live site. Harmless while the server returns `admission_off` (the server decides billing mode), but the client copy gated on it should be checked before any switch changes.

## 4. Server design

### 4.1 Tables (one Development migration)

`app.parent_orders` (service role only):

| Column | Notes |
| --- | --- |
| `id` uuid | |
| `initiated_by` | `parent` (P1) or `student` (P2) |
| `request_code` | short code for P2 links (unique, nullable on P1); replaces `parent_payment_links` for new links |
| `student_email`, `student_email_norm`, `student_first_name` | |
| `offer`, `subject_keys` | quoted again at review; never trusted from the client at checkout |
| `promo_code` | P2: fixed by the student (`DECISION-0126` item 22) |
| `parent_email_norm` | set at review; must differ from the student's |
| `billing_mode` | `trial` or `pay_now`, fixed when the parent accepts |
| `status` | `requested` → `checkout_open` → `trial_started` / `paid` / `refused` / `canceled` / `expired` / `failed` |
| `trial_order_id` | trial path: the existing `app.trial_orders` row |
| `checkout_session_id` | pay-now path: the payment session |
| `student_ack_version`, `student_ack_at` | P2 only |
| `parent_acceptance_id` | `app.legal_acceptances` row |
| `student_notice_status` | `pending` / `sent` / `delayed` / `failed` |
| `expires_at` | requests: 14 days (decision 9.4); checkout: the 24-hour quote |

`app.legal_acceptances`: as the 11-29 design section 7 (append-only, one row per document, actor role, source, order or invitation id).

`app.trial_orders`: add `initiated_by` and `parent_order_id`; allow `student_ack_*` null when `initiated_by = 'parent'` (check constraint).

### 4.2 Functions

One new public function, **`parent-order`**, with actions:

| Action | Caller | Does |
| --- | --- | --- |
| `request` | Student (app/checkout) | Validates subjects and student email, records the student acknowledgment, creates a `requested` order and code, optionally emails the parent the link. Rate-limited per IP and email. |
| `load` | Parent page (`/p/<code>` or a P1 resume) | Returns state, subjects, first name, promo code, nothing else. |
| `quote` | Parent page | Needs parent email; returns `trial` / `pay_now` (with neutral used-trial line) / `order_unavailable`. Reuses `buildTrialQuote`. Rate-limited per IP, parent email and student email. |
| `checkout` | Parent page | Requires the current acceptance version and the quote version; writes the acceptance; trial → `startTrialSetup` (hosted setup session, `initiated_by`, `parent_order_id`, parent email prefilled); pay-now → hosted payment session (metadata `purchase_type=parent_share`, `parent_order_id`). Returns the Stripe URL. |
| `status` | Success page, student waiting screen | Order state, charge date or amount, access and notice status. No emails or account facts. |

Webhook changes: when a session carries `parent_order_id`, move the order to `trial_started` / `paid` / `refused`; pay-now parent learners created unconfirmed (if 9.6 agreed); queue the student access notice and parent confirmation (outbox, test address only in Development).

`create-parent-payment-link` and `resolve-parent-link` stay as they are for links already issued; the app moves to `parent-order` `request`. `create-checkout-session` is unchanged, including `parent_gift` (not used by any new screen).

### 4.3 Abuse and privacy

- The quote necessarily reveals "this student email has used a trial" to whoever types it. Recommended guard (11-29 design open item 2): reveal only after both emails, rate limits per IP and per email, neutral wording that never says whether an account exists, when, or which subject.
- A P2 link reveals the student's first name and subjects to anyone holding it; codes are long and random, expire, and show nothing else.

## 5. Frontend work (after the source read; Lovable prompts drafted only after replaying the backend)

Marketing `61dd6602`: `/checkout` rewritten parent-first with the review page and the two student choices; `/p/:code` (load → same review page); parent success page; invitation option; homepage "Choose subjects for my student" (only when `DECISION-0139` ends, separate approval). Tested only on a Lovable preview with `?backend=dev` (section 3).

The student's choice screen and waiting screen are also on marketing `/checkout` (section 3), not the app.

App `56cae479`: trial-bar links keep the backend mode (Development stays on Development); first-sign-in acceptance gate for parent-path students.

## 6. Emails

Development sends only to a test address David names (`APPROVAL-0289`). Needed: parent link request (from P2), parent confirmation (trial or paid), reminder before day 7 (exists), charged/failed/canceled (exist), student access notice (new, both modes). Wording placeholders until approved.

## 7. Build slices (Development only)

1. Migration: `parent_orders`, `legal_acceptances`, `trial_orders` columns. Rollback-only SQL tests.
2. `parent-order` function (request, load, quote, checkout, status) + webhook updates + Deno tests.
3. Development walk with Stripe test mode, scripted: P1 trial, P1 charged-today (used trial), P2 trial, P2 charged-today, student pays, paid-access refusal, same-email refusal, cancel.
4. Frontend: marketing parent page and `/p/:code`; app checkout choice and waiting screen — on unmerged Lovable branches or a Development-pointed preview only (section 3 decides how).
5. First-sign-in acceptance gate; invitation (path C) last.
6. Records, QA packet, PR for David.

## 8. What this does not do

No Production migration, deploy, secret or switch; no live Stripe; no change to `parent_gift`; no approved wording; no publish; no change to the student no-card trial or the student pay-now checkout.

## 9. Decisions (answered 2026-11-30, `DECISION-0140`)

Outcomes: 1 yes; 2 replaced by "the checkout assumes the parent is buying; student paying or asking a parent are secondary" (student pay stays pay-now); 3 at review with limits; 4 not chosen (24 hours stays); 5 not chosen (invitation stays in the first release); 6 yes; 7 answered 2026-12-13 (see item 7). The questions as asked:


1. **Single parent review page for both ways in** (student links become requests, Stripe session made after the parent accepts). Recommended: yes.
2. **Student checkout leads with "Send this to my parent"; "I'll pay myself" stays pay-now.** Recommended: yes.
3. **When the parent learns of a used or in-use trial:** at review after both emails, with limits (recommended), or only after verifying the parent's email by code.
4. **Student link lifetime:** 14 days (recommended) or 24 hours as today.
5. **Order of build:** purchase paths first, invitation (path C) last (recommended), or invitation in the first slice.
6. **Pay-now parent purchases create the student unconfirmed with no Supabase invite email,** and we send our own access notice (recommended), or keep today's invite email.
7. **Test email address** for Development sends.
   - **Answered 2026-12-13** (relayed by the coordinating session): David, "use my email for dev test sends". Development and Stripe test-mode sends go only to David's own account address. Never Production. The address is kept out of the repo: it goes in a Development-only secret (`DEV_TEST_EMAIL_TO`, to be set when the email slice is built), and Development sends must refuse any other recipient.

Wireframes for 1 to 3 (placeholders marked): Claude Artifact "Parent Pays Checkout", https://claude.ai/artifact/A5h4TeiWxGtLYULVfgAEuv (private to David).

## 10. Build status (Development only, 2026-11-30)

**Backend (branch `claude/parent-pays-default-build-2026-11-30`):**

- Migration `20261130172859_parent_orders_and_acceptances` applied to Development only (rollback-only test passed first: constraints, append-only acceptances, backfill). Rollback: `supabase/migrations/down/parent_orders_and_acceptances_down.sql`.
- `parent-order` deployed to Development with `--no-verify-jwt`; `stripe-webhook`, `create-checkout-session` and `create-parent-payment-link` redeployed from this branch (shared trial setup changed).
- Development secrets added: `PARENT_ORDERS_ENABLED=true`, `PARENT_ACCEPTANCE_VERSION=placeholder-parent-acceptance-v0`, `STUDENT_LINK_ACK_VERSION=placeholder-student-link-v0`, `PARENT_ORDER_RETURN_ORIGINS` (Lovable draft preview first). None exists in Production. The function also refuses to run with placeholder versions on a live Stripe key.
- Tests: 858 Deno tests pass in the CI command (new: 7 parent-order helper tests, 4 trial setup tests).

**Walked on Development with Stripe test mode (`example.com` addresses, reach nobody):**

| Path | Result |
| --- | --- |
| P2 student request → parent quote (trial) → checkout restarted once → Stripe setup with test card | Order `trial_started`; trial order `trialing`, `initiated_by=student`, payer is the parent's email (prefilled and locked on Stripe), `payer_is_learner=false`; student created unconfirmed and not invited; one trial grant; no Stripe customer stored against the student; 3 acceptance rows (student link + 2 parent attempts). |
| P1 parent starts, student email had used a trial → $69.99 charged today → Stripe payment with test card | Order `paid`; two paid grants to the student; student unconfirmed and not invited (`DECISION-0140` item 4); no customer row for the student. |
| Refusals | Parent email = student email → `parent_email_same_as_student`; student already holds paid access → neutral `order_unavailable`; completed link reused → `order_already_completed`; stale acceptance version → `acceptance_version_mismatch`. |
| Unchanged | Old `create-parent-payment-link` quote still answers. |

**Found, not changed:**

- Development has `TRIAL_ADMISSION_ENABLED=true` (Production false), so student pay-now on Development answers `trial_required`; the "student pays" path cannot be walked on Development without flipping that shared switch.
- Hosted pay-now page offers Cash App, Affirm, Klarna and Link (as the old parent pay-now link does). Delayed methods would leave an order in `processing`; consider `payment_method_types: ["card"]`.
- Not built yet: emails (parent request, parent confirmation, student access notice); `student_notice_status` stays `pending`; activation-time paid-access check; first-sign-in acceptance gate; invitation (path C); 11-29 gaps G8 and G9.
