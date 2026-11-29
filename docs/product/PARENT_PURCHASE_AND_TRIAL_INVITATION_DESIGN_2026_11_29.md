# Parent purchase and trial invitation: technical design

- **Status:** DESIGN FOR REVIEW. Nothing here is built, approved or deployed.
- **Date:** 2026-11-29. **Owner:** David Bloom. **Tier:** Hard-Gate (payment, sign-in, email, privacy).
- **Decisions it implements:** `DECISION-0138` (items 1 to 10). **Plan it builds on:** `../marketing/PARENT_FIRST_BRAND_AND_PURCHASE_PLAN_2026_11_11.md` (draft).
- **Evidence:** source read at this repo's `main`; card-trial facts from a delegated read-only code review, with the load-bearing points spot-checked. Production flag and flow state is as last recorded, not re-exercised.

## 1. What is being designed

| Path | Card | Charge | Student trial | Status |
| --- | --- | --- | --- | --- |
| A. Parent purchase, student never used a trial | Parent, now | Day 7 unless cancelled | 7 days from activation | New (`DECISION-0138` 5) |
| B. Parent purchase, student used a trial | Parent, now | **Today** | None | New wording on existing pay-now (8) |
| C. Parent sends no-card invitation | None | None | Existing no-card trial, after the student verifies | New (2) |
| Student direct purchase | Student | Today | None | **Unchanged** (7) |
| Student self-start no-card trial | None | None | Existing | **Unchanged** (7) |
| D. Student "Ask a parent to pay", student never used a trial | Parent, from the link | Day 7 unless cancelled | 7 days from activation | New (`DECISION-0138` 9) |
| E. Student "Ask a parent to pay", student used a trial | Parent, from the link | **Today** | None | New wording on existing pay-now (8) |

Paths A and D share one set of rules, as do B and E. Only the starting screen differs.

## 2. Server-quoted offer (unchanged, `DECISION-0138` 3)

- Prices come from Stripe price IDs in `STRIPE_PRICE_CATALOG_JSON`. Production checkout sessions, 2026-10-02 to 11-12, show subtotals of **$39.99** (1 subject), **$69.99** (2), **$89.99** (3), USD. The live price objects were not read.
- A bundle needs **exactly** 1, 2 or 3 distinct subjects at purchase (`_shared/checkout-offer.ts`). `unlimited` exists in the server but student direct refuses it; marketing's table lists $159.99 and no session was seen.
- Access term: a paid grant has **no end date** (`ends_at: null`). Card-trial conversion is the same.

Copy that disagrees (for David; not changed here):

| Copy | Disagrees with |
| --- | --- |
| Checkout summary "Full year" | No end date. |
| Home "Pick your second subject whenever" and "Choose your subjects anytime" | A bundle requires all subjects at purchase (a separate $30 add-on exists after a single purchase). |
| `/ap-stem-prep` "$39.99 one-time per subject" | Two and three subjects cost less than that per subject. |
| "No card needed… Nothing gets charged automatically" (home and prep FAQ) | True for the no-card trial only; false for path A. Parent pages must not reuse it. |
| Checkout "Total due today $39.99" | Path A is $0 today. |

## 3. What the existing card trial gives us

| Piece | Reuse |
| --- | --- |
| Quote with locked price and `quote_version` | Reuse. |
| Hosted Stripe **setup** session for a parent (card only, parent Customer, required Terms consent) | Reuse. |
| `app.trial_orders` states and `trial_activate` / `trial_convert` | Reuse, with schema changes (section 6). |
| Webhook activation, learner find-or-create, unconfirmed PaymentIntent | Reuse. |
| `charge-due-trials` (day-7 charge, one retry, 24h grace, delayed notice) | Reuse unchanged. |
| `cancel-trial` (parent token, no account), `trial-recovery` (failed charge, token) | Reuse. |
| Notices to payer and student, outbox and retries | Reuse; templates need a wording review. |
| `parent_payment_links`, `resolve-parent-link` | Reuse for resume; fix the false "trial started" state (G5). |
| `start-trial` (retired `trial_v1`) | Do not use. |

**Payer and learner separation holds in part.** For `parent_share` the order stores no parent Customer against the student, parent cards are detached after the order finishes, `app.stripe_customers` is written only for student direct, and payer screens carry no student email. It has these gaps:

| Gap | Effect | Design response |
| --- | --- | --- |
| G1. Nothing stops the Stripe email equalling the student email. | The "payer" is the student; cancel links go to the child. | Collect parent email first, require it to differ, prefill Stripe with it. |
| G2. `student_direct` is asserted by the client. | A parent using direct checkout gets their card mapped to the student. | Parent entry points call a parent-only function; copy routes parents there. Cannot be fully prevented. |
| G3. No check for existing paid access, in trial or pay-now. | A paid student's parent can be trialled and charged again. | Add the check (6.3). |
| G4. If the trial email is consumed between quote and activation, the order is refused: no charge, no notice. | Parent believes they bought; student has nothing. | 5.4. |
| G5. A completed setup session reads as "trial started" even when activation was refused. | False confirmation. | Resolver and success page read the order status. |
| G6. `trial_start` is unauthenticated and keyed on student email. | Anyone knowing the email can retire a pending order. | Never retire another initiator's pending order without its resume secret; rate limit per email. |
| G7. `consent_ip`, user agent and `student_ack` record whoever made the request. | Wrong "who". | Section 7. |
| G8. Parent cancel exists only if the email arrives; payer payment and refund emails are off; whether Stripe sends receipts is unverified. | Parent may have no way to cancel. | Launch blocker: prove delivery; support fallback on the page. |
| G9. A `reconciling` order has no automatic exit; a "pending" cancel whose charge fails is never re-settled (inferred). | Stuck orders. | Monitor and runbook before launch; fix or accept. |
| G10. Learner lookup attaches to any account with that email. | A non-student account could receive access. | Refuse non-student roles. |

## 4. Admission: parent only

`TRIAL_ADMISSION_ENABLED` is read in exactly two places, `create-checkout-session` (student direct) and `create-parent-payment-link` (`parent_share`). It is **false** in Production (`APPROVAL-0213`). Turning it on alone would:

- put student direct onto a card trial (409 `trial_required` on pay-now), breaking decision 7;
- change the student "Ask a parent to pay" drawer (now wanted).

Both parent routes now take the card trial (`DECISION-0138` 5 and 9) and student direct does not (7). So **leave `TRIAL_ADMISSION_ENABLED` false** and split by purchase type:

1. One new switch, `PARENT_CARD_TRIAL_ENABLED` (default off), passed as `admissionEnabled` by **both** parent functions: `create-parent-payment-link` (student asks; change the one line that reads the old variable) and the new `create-parent-order` (parent starts, and invitations).
2. `create-checkout-session` keeps reading the old variable, which stays false. Student direct is untouched.
3. A new column `trial_orders.initiated_by` (`student` or `parent`) for wording and acceptance rules. Keep `purchase_type = 'parent_share'`, so payer-not-learner rules, short links and emails apply without a third type.
4. Webhook, worker, cancel and status ignore admission, so no change there.
5. One switch means both routes turn on together; add a second only if David wants to stage them.

**Marketing:** `VITE_TRIAL_CHECKOUT_ENABLED` is `"true"` in the marketing repo and gates trial wording on `/checkout`, `/ap-stem-prep` and `/checkout/cancel` from the server quote. Parent pages need their own flag and must not rely on it.

## 5. Flows

### 5.1 Parent purchase (paths A and B)

1. **Choose** subjects (subject links arrive preselected; unknown keys show the picker). No record created.
2. **Who:** parent email, then student email (must differ). Optional student first name.
3. **Review:** server quote returns `billing_mode`. Show subjects, price, discount, access term as sold, refund rule as it stands, who gets access, and either:
   - A: "$0 today. $X on <date> unless you cancel before then. Cancelling ends your student's access right away."
   - B: "$X today. This student email has already used a free trial, so there is no 7-day trial." Refund link.
4. **Accept** (section 7), then Stripe: setup session (A) or payment session (B). Parent's email as customer; card not saved for reuse.
5. **Success page** (5.3). Grant only from the webhook.
6. **Student** gets an access notice and signs in with a code; accepts at first sign-in (section 7).

**When the parent learns of a used trial.** The answer differs by student email, so any quote leaks "this email used a trial". Recommendation: reveal only at step 3, after both emails, with per-IP and per-email limits and a bot check; word it as above and say nothing about whether an account, subject or date exists. Alternative: verify the parent's email by code before quoting (more friction, much less enumeration). **For David.**

A student **in an active no-card trial** has consumed it, so path B applies and the parent pays today while free days remain. That follows decision 8 literally; **confirm**.

### 5.1b Student asks a parent (paths D and E)

Much of this exists from the card trial: the drawer already gets a parent quote from `create-parent-payment-link`, shows "Free for 7 days. Then $X…", takes a required Terms tick, fixes any promo code into the link, emails or copies a link, and waits for the result. With the switch on:

1. **Student** picks subjects, enters their email, opens the drawer. The quote decides D or E. In E the student sees why there is no trial.
2. **Link.** The email and the copy button must both give `cramapple.com/p/<code>`. Today the email carries the raw Stripe URL (`PARENT_EMAIL_USE_SHORT_LINKS=false`).
3. **Parent review page (new).** `/p/<code>` today redirects straight to Stripe. It must instead show the same review as 5.1 step 3 (amount and date, or today's charge and why; refund; who gets access), collect the parent's email and acceptance, then continue to Stripe. **Without it, decision 8's disclosure and decision 6's parent acceptance cannot happen on path E**, which has no consent step at all.
4. **Stripe**, then the success page (5.3) for the parent.
5. **Student** waiting screen shows started / charged / refused / expired, then code sign-in and the first-sign-in acceptance.
6. **Link states:** open (review), started, paid, refused (new; today reads "trial started"), canceled (new), expired ("ask your student for a new link"), not found. Links and quotes last 24 hours.

**Expect path E often.** A student whose no-card trial has ended is sent from the app to checkout, and has by then used the trial, so the parent is charged at once. The card trial on path D reaches only students who ask before ever starting a trial.

**Existing copy that becomes wrong:**

| Where | Says | Problem |
| --- | --- | --- |
| Drawer Terms tick (student) | "…the charge of $X on <date> unless **I** cancel." | The parent pays and cancels. |
| Parent success page | "Cancel from the account or the emailed cancel link" | The parent has no account. |
| `/checkout` header and `/checkout/cancel` (parent's cancel return) | "Try for free for 7-days. No credit card needed." | A card is required on D. Path D's cancel return also lands on the student's drawer. |
| Waiting screen after any parent payment | "Access Unlocked" on payment | Must wait for the grant. |

**Cancel on D.** Parent: token link in email, no account. The **student** can also cancel from their account today (`cancel-trial` accepts the signed-in owner). Keep or remove that for parent-paid orders: **for David.** Failed charge and refund as 5.5.

### 5.2 No-card invitation (path C)

1. Parent picks one subject, enters both emails, accepts the parent text.
2. Create `app.parent_invitations` row; email the student a link with a single-use token to app `/start?subject=…&invite=…`. **No account, no trial, nothing consumed.**
3. Student opens it, verifies **their own** email by code, accepts the student text, then the existing `start_subject_trial` runs. If the verified email differs from the invited one, the invitation does not apply.
4. The parent sees only "invitation sent". Never whether the email has an account or used a trial. If the student cannot start a trial, the **student** is told, and offered "ask your parent to buy".
5. Limits: one open invitation per student email and parent; resend cap; 7 to 14 day expiry; unsubscribe/report link.
6. Relation to self-start: the same single trial per email. A student who already self-started is unaffected; an invitation never resets it. A later parent purchase follows path B.

The app's `/start` subject link starts the one-subject trial **without a confirm step**. For invitations, show a confirm step, since a parent chose the subject. **For David.**

### 5.3 Success page states

All values from the server; never from the URL. Used by paths A, B, D and E; on D and E the parent reaches it from the link.

| State | Heading and content |
| --- | --- |
| Processing | "Confirming…" No second payment offered; support link after the poll ends. |
| A: trial started | "7-day free trial confirmed." Subjects; **first charge $X on <date, Eastern>**; **how to cancel** (button in the email just sent to <parent's own address>, or support@cramapple.com) and that cancelling ends access at once; refund window starts at the first charge (Terms 12.3); student access status; student notice status. |
| B: charged now | "Payment received." **$X charged today**; why no trial; refund rule; access status; notice status. |
| Refused at activation | "We didn't start this. You have not been charged." Offer the path B review with today's price. |
| Failed or expired | "Nothing was charged." Retry. |
| Canceled / refunded | State it plainly. |

- **Access status:** setting up / ready. **Notice status:** sent / delayed / couldn't send (support). This needs a server record per order (the card trial creates an unconfirmed learner and sends no invite; only the trial-started notice), added to `get-checkout-status`.
- Never show the student's email back, any account state, or learning data. First name only (`DECISION-0090` item 5).
- Needs `role=parent` on every parent success URL and a parent cancel URL (today `/checkout?ask=parent`, the student's drawer).

### 5.4 Trial used between review and activation

Today the order is refused silently. Design: **do not charge automatically** (the parent agreed to $0 today). Mark `activation_refused`, show the "Refused" state, email the parent a link to confirm paying today. Decision 8's "charged immediately" is met on the review screen in the normal case; **confirm this handling for the race.**

### 5.5 Cancel, failed charge, refund

- **Cancel** before day 7: token link, no account; access ends at once; no charge. A late successful charge is auto-refunded (existing).
- **Failed day-7 charge:** existing rules: access held 24 hours, one retry near the end for a retryable decline, payer notice with a recovery link good for 30 days, then access ends. Student is told. Payer notices cannot currently cancel from the recovery link; add a cancel option.
- **Refund:** by support (Terms 12.1; for card trials the 7 days start at the first charge, 12.3). Full refund ends access.

## 6. Data and server changes (not written)

1. `trial_orders`: add `initiated_by`; make `student_ack_*` nullable when `initiated_by = 'parent'` (today `NOT NULL`); add `student_notice_status`.
2. New `app.parent_invitations`: id, parent email (and hash), student email, subject, token hash, status, parent acceptance reference, sent/expires/claimed timestamps. Service role only. Retention to be set.
3. Existing-access check before quote and inside activation and conversion. Response to the parent is neutral ("We can't complete this order for that email; contact support"), which still leaks a little; accept or route all such cases to support.
4. Duplicate order guard for pay-now (same student and subject).
5. `create-parent-order` (quote, start, invite, resend); `get-checkout-status` and `resolve-parent-link` read order status.
6. `parent_gift`: remove or refuse it before any of this ships (it is public today, treats the student as Stripe payer, and has no limit).

## 7. Recording both acceptances

New append-only `app.legal_acceptances`:

| Column | Notes |
| --- | --- |
| `actor_role` | `parent` or `student` |
| `email_hash`, `user_id` | Parent has no account; student has `user_id` at sign-in |
| `document`, `version` | One row per document: terms, privacy, age/consent. Version identifies stored text |
| `accepted_at` | Server time |
| `source` | `parent_purchase`, `parent_invite`, `stripe_consent`, `student_first_sign_in` |
| `order_id` / `invitation_id` | Link to what was accepted for |
| `ip`, `user_agent` | Same retention rule as `DECISION-0126` item 26 |

- **Parent:** unchecked box on the review or invitation screen, before the button. Server rejects without the current version. Stripe consent is recorded too, with the version shown (today the stored version is whatever is configured at webhook time).
- **Student:** on first sign-in, a blocking screen before any study content; resume to the intended page. Applies to students created by a parent path; **whether existing students must accept is open.**
- Wording is **not drafted here**. Approver open.
- Consequence: access can be granted before the student accepts; study is blocked until they do. This differs from `DECISION-0126` items 11 and 17.

## 7b. Wording David must approve before launch

`DECISION-0138` item 10: David personally approves privacy, age and consent wording. **None is approved. Nothing is drafted here.** Placeholders are not text to ship.

| # | Wording | Where it appears | Paths | Today | Placeholder |
| --- | --- | --- | --- | --- | --- |
| W1a | Parent terms, privacy, age and consent at purchase | Parent review step on marketing (`/parents` flow, new) | A, B | Nothing | `[PARENT PURCHASE ACCEPTANCE: NOT DRAFTED, NOT APPROVED]` |
| W1b | The same, for a parent arriving by link | `/p/<code>` review page (new) | D, E | Stripe Terms tick on D only; nothing on E | `[PARENT LINK ACCEPTANCE: NOT DRAFTED, NOT APPROVED]` |
| W2 | Parent consent to invite the student | Invitation screen, before "Send" | C | Nothing | `[PARENT INVITE ACCEPTANCE: NOT DRAFTED, NOT APPROVED]` |
| W3 | Student terms, privacy, age and consent | Blocking screen at first sign-in (app) | A to E | `/start` shows "By continuing, you agree…" links | `[STUDENT FIRST SIGN-IN ACCEPTANCE: NOT DRAFTED, NOT APPROVED]` |
| W4a | Card mandate | Review page, beside the confirm button | A, D | Nothing on a Cramapple page for the parent | `[CARD MANDATE, REVIEW PAGE: NOT APPROVED]` |
| W4b | Card mandate on Stripe | Stripe setup page (`parentMandateText`, `trial-mandate-v4`) and its Terms tick | A, D | Exists, used since the 10-21 card trial; it has no charge date and says cancel from the confirmation email | Re-approve; any change bumps the version |
| W5 | Student's consent when creating a parent link | Checkout drawer tick | D | "…unless I cancel" (wrong payer) | `[STUDENT LINK ACKNOWLEDGMENT: NOT APPROVED]` |

Also for approval, though not consent text: the used-trial disclosure (review page and drawer, B and E); success page cancel and refund lines; parent and student emails (request, invitation, started, reminder, charged, failed, canceled, refunded); the short data-use explanation beside invitation and payment; and the public Privacy page, still marked draft.

## 8. Email

Needed: parent confirmation (A and B), reminder before day 7, charged, failed, grace ended, canceled, refunded; student access notice (new **and existing** accounts), invitation, reminder. Today: card-trial notices are on; `LOOPS_PAYER_EMAILS_ENABLED`, `LOOPS_PAYMENT_EMAILS_ENABLED` and `PARENT_EMAIL_LIFECYCLE_ENABLED` are **false**; `deliver-transactional-email` runs payment, lifecycle and trial in one block, so an early failure delays trial notices (inferred). Template IDs and real-inbox delivery must be verified. Status page versus emails is **open**; the recommendation is emails plus the success page for the first release.

## 9. Operations and prerequisites

- Switches: new parent switch; existing charge and notice switches; worker secrets, crons and Stripe webhook events as in the TASK-0077 runbook; verify each is still configured.
- Deploy diffs for every function touched. Migrations to Development first; no `db push` (`DECISION-0128`).
- Open TASK-0077 items that affect parents: wallets unverified in Safari, no account-deletion path for ordered students, trial emails landing in Promotions.
- Legal: `DECISION-0126` item 27 sends new wording to the lawyer (review was waived once, at the 10-21 launch).
- **Rollback:** parent switch off (stops new orders; open trials still charge or cancel); marketing flag off; invitations expire.

## 10. Test plan (before any Production step)

Development, test-mode Stripe, parent and student on separate phones: paths A to E, including the parent link review page; used trial; active no-card trial; paid student; race at activation; duplicate order; same email for both; cancel at each moment; failed charge and recovery; refund; delayed webhook; email delivery to the right person; acceptance rows; 320, 375, 768; screen reader. Independent QA, then a separate Production approval.

## 11. Needs David

1. Confirm each conflict in `DECISION-0138` (0135 item 1 and D4; 0136; 0126 items 1, 11, 17, 24; item 22 for parent-started orders only). Recommendation: supersede for parent purchases only.
2. When a parent-started order reveals a used trial: at review with limits (recommended), or after verifying the parent email.
3. Active no-card trial: charge today (literal reading) or something else.
4. Race at activation: ask the parent to confirm today's price (recommended).
5. May a student cancel a parent-paid trial from their account?
6. Confirm step for invited students.
7. Parent status page or emails (recommended: emails first).
8. Approve the wording in 7b once drafted; must existing students accept it?
9. The access-term statement: "Full year" versus no end date.
10. Disable `parent_gift` now, ahead of the build (recommended)?

## 12. Build order after approval

1. `parent_gift` closed; email delivery proven; approved wording. 2. Acceptance table and student gate. 3. `/p/<code>` review page and short links; path E. 4. Switch, success page and path D. 5. `create-parent-order`, paths B and A. 6. Invitation. 7. Marketing parent pages; switch on in Development; QA.
