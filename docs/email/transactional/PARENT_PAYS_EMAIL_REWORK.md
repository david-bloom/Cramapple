# Parent pays by default: email template rework

- **Status:** DRAFT TEMPLATES, NOT APPROVED, NOT IMPORTED. Nothing in Loops, Supabase or Production has changed. Wording is unapproved, and bracketed lines are placeholders.
- **Date:** 2026-12-13. **Owner:** David Bloom. **Tier:** Hard-Gate (payment, email).
- **Design:** `docs/product/PARENT_PAYS_DEFAULT_PURCHASE_DESIGN_2026_11_30.md` (`DECISION-0140`), sections 2, 4.2 and 6. Build authority for Development: `APPROVAL-0289` (Development and Stripe test mode only).
- **Files:** `build_parent_pays_templates.py` (copy lives here; rerun after edits), `loops/21-*.mjml` to `loops/24-*.mjml`, and their `manifest.json` entries (`status: draft`, `wording: not approved`, `replaces`, `secret`).

## 1. What changed and why

The parent order flow changes what four published emails have to say. Each revision is a **new template with its own Loops ID and secret**. The originals stay as they are, because Production still sends them for the old parent links and the card trial.

| New file | Replaces, in the parent order flow only | Why the original no longer fits |
| --- | --- | --- |
| `21-parent-review-request` | `04-parent-payment-request` and `20-parent-trial-request` | The link now opens the parent review page `cramapple.com/p/<code>`, not Stripe. Price and trial are decided on that page after the parent types their own email, so the email can't state an amount or promise a trial; one email covers both. Uses `reviewUrl`, never a Stripe URL. |
| `22-parent-trial-started` | `11-trial-started-payer` | The payer copy assumes the reader is the learner. The parent copy keeps the required charge facts (amount, date, card, how to cancel) and adds who gets access and how to cancel without an account. |
| `23-parent-paid-confirmation` | `06-payment-receipt` (sent beside it, not instead of it) | The receipt is a bare card receipt. A parent paying today also needs to know what was bought and for whom, and the access and refund terms. |
| `24-student-access-ready` | `05-parent-paid-access-unlocked` | `DECISION-0140` item 6: the student is created unconfirmed and gets no Supabase invite. 05 said "Use your usual sign-in", which a brand-new student doesn't have; 24 says how to sign in with an email code. Drops the first name from the heading, since it may be empty. |

**Correction to the 2026-12-13 gap answer:** the student access notice is a revision of 05 (now 24), not a wholly new email. For trials, the student copy `11-trial-started-student` already fits and is reused unchanged.

### Reused unchanged

`11-trial-started-student`; the trial notices `12` to `19` (payer and student copies); `06-payment-receipt`; the sign-in code emails `01` to `03`.

### Not covered here

- **New emails still to write:** the parent invitation to the free trial (path C), and the "confirm today's price" email for an order refused at activation (11-29 design 5.4).
- **`08-parent-payment-reminder`:** not used by the new flow. Links last 24 hours (`DECISION-0140` item 4), and the lifecycle switch is off. If reminders are ever turned on for parent orders, revise 08 the same way as 21: review link, no amount.
- **`09-payment-link-expired`:** still fits P2 ("Send a new request" and "Pay for it yourself"). Check its links point to the new request flow when that is wired.

## 2. Variables each template needs

All values are strings, escaped by the existing helpers in `supabase/functions/_shared/email-template-data.ts`.

| Template | Variables | Notes |
| --- | --- | --- |
| 21 | `studentName`, `subjects`, `reviewUrl`, `expiresOn`, `parentEmail`, `mailingAddress` | `studentName` is the first name, falling back to `your student` (`emailFirstName(name, "your student")`). The copy is written so the fallback reads correctly. `reviewUrl` must be `https://cramapple.com/p/<code>`; refuse anything else. |
| 22 | `studentFirstName`, `subjects`, `amount`, `chargeDate`, `cardLast4`, `cancelUrl`, `termsUrl`, `mailingAddress` | These are the trial notice variables, with one change: today `trial-notices.ts` sends `studentFirstName` as `""` when missing, and this template needs the `your student` fallback. |
| 23 | `studentName`, `subjects`, `amount`, `receiptUrl`, `mailingAddress` | `amount` is the captured amount; `receiptUrl` is Stripe's receipt URL for the charge (`receiptUrl()` in `payer-email.ts` already reads `charge.receipt_url`). |
| 24 | `subjects`, `appUrl`, `mailingAddress` | The same data as 05's builder (`payment-email.ts`). Extra variables are harmless, as the trial brief notes. |

## 3. How to execute the rework

Do the steps in order. Steps 1 and 7 are David's; the rest can be done by a session working on Development under `APPROVAL-0289`.

### Step 1. Approve the wording (David)

1. Read the four drafts: run step 2, or open the preview from the pull request that added this file.
2. Replace the placeholders `[REFUND LINE: NOT APPROVED]` (22, 23) and `[ACCESS TERM: NOT APPROVED]` (23). These are the 11-29 design's open item 6.
3. New trial wording goes to the lawyer if it wasn't in their review (`DECISION-0126` item 27). 22 restates 11-payer's charge terms and adds lines.
4. Edit the copy in `build_parent_pays_templates.py` (never in the `.mjml` files), and set each entry's `wording` in `manifest.json` to `approved <date>` once approved.

### Step 2. Regenerate and validate

From the repository root:

```bash
python3 docs/email/transactional/build_parent_pays_templates.py
```

```bash
for f in docs/email/transactional/loops/2[1-4]-*.mjml; do npx -y mjml@4.17.1 --validate strict "$f" >/dev/null && echo "ok $f"; done
```

```bash
node docs/email/transactional/build-imports.mjs /tmp/cramapple-loops-imports
```

Rerunning `build_trial_templates.py` afterwards must leave `manifest.json` unchanged (both generators keep each other's entries). The four files passed strict validation on 2026-12-13, and their rendering was checked once with sample values.

### Step 3. Import into Loops as new templates

1. Upload each of `21` to `24` from `/tmp/cramapple-loops-imports/*.zip` as a **new** transactional email. **Never upload over 04, 05, 06, 11 or 20.**
2. Set each subject from `manifest.json`.
3. In Review API Details, check the discovered variables match the manifest exactly.
4. Publish, then record each `transactionalId` in `manifest.json` and set `status` to `published`.

### Step 4. Development secrets only

Set the four IDs on Development (`wmgjsdkphcyhngaffbqf`) only, with `--project-ref` always given explicitly. Without `--workdir`, the CLI resolves to Production.

```bash
supabase secrets set --project-ref wmgjsdkphcyhngaffbqf LOOPS_PARENT_REVIEW_REQUEST_TRANSACTIONAL_ID=<id> LOOPS_PARENT_TRIAL_STARTED_TRANSACTIONAL_ID=<id> LOOPS_PARENT_PAID_CONFIRMATION_TRANSACTIONAL_ID=<id> LOOPS_STUDENT_ACCESS_READY_TRANSACTIONAL_ID=<id>
```

Also set `DEV_TEST_EMAIL_TO` to David's address, as recorded in `DECISION-0140` item 5 (PR #698). Code must refuse every other recipient while it is set (step 5.5).

### Step 5. Backend wiring (code change, separate pull request for David)

Only orders that carry a `parent_order_id` use the new templates. Old parent links and the card trial keep today's templates.

1. **21, parent review request.** Send it from `parent-order` action `request` when the student gives a parent email; the placeholder comment there says "Emailing the parent is a later slice". Add `parentReviewRequestVariables` next to `parentRequestVariables` in `email-template-data.ts`. It is the same, minus `amount`, with `reviewUrl` in place of `paymentUrl`, and refuses any URL that isn't `https://cramapple.com/p/`. Queue it through the transactional outbox with dedupe key `parent-review-request:<order id>`.
2. **22, parent trial started.** In `trial-notices.ts` `templateEnvName`, return `LOOPS_PARENT_TRIAL_STARTED_TRANSACTIONAL_ID` for `kind = trial_started`, `role = payer` on a parent order. In the same place, pass `studentFirstName` through `emailFirstName(name, "your student")`. The student copy stays on `LOOPS_TRIAL_TRIAL_STARTED_STUDENT_TRANSACTIONAL_ID`.
3. **24, student access ready.** In `payment-email.ts`, use `LOOPS_STUDENT_ACCESS_READY_TRANSACTIONAL_ID` instead of `LOOPS_PARENT_PAID_TRANSACTIONAL_ID` when the session metadata has `parent_order_id`. The webhook already creates the student unconfirmed with no invite for these orders (`stripe-webhook/index.ts`, the `parent_order_id` branch).
4. **23, parent paid confirmation.** In the same webhook step, queue the parent copy to the payer email with the captured amount and `receiptUrl`. Queue it after 24, because 23 says "emailed them how to sign in". Dedupe key: `parent-paid:<order id>`.
5. **Development recipient guard.** Put the guard at the single send point, `sendLoopsTransactional` in `_shared/loops-transactional.ts`. When `DEV_TEST_EMAIL_TO` is set, refuse to send to any other address, logging the refusal and sending nothing. Add a test. Production never sets this secret.
6. **Order status.** Move `parent_orders.student_notice_status` from `pending` to `sent` or `failed` from the outbox result, so the parent success page and the student waiting screen can read it.
7. **Tests.** The contract tests in `email-template-data_test.ts` and `payer-email_test.ts` read `manifest.json`. Add the same check for 21 to 24, so every variable each template uses is supplied. Run the CI command from `.github/workflows/minimal-ci.yml`.

### Step 6. Test sends on Development

All sends go only to David's address. Use Stripe test mode and test cards.

| # | Walk | Expect |
| --- | --- | --- |
| 1 | P2: student requests with a parent email | 21 arrives; the button opens `/p/<code>`; no amount; expiry shown |
| 2 | P2 or P1, trial: parent completes setup | 22 to the parent (amount, date, card, cancel button works without an account) and `11-trial-started-student` to the student |
| 3 | P1, charged today (student email has used a trial) | 24 to the student, then 23 to the parent; receipt link opens |
| 4 | Same order replayed (duplicate webhook) | No second email |
| 5 | Student first name left empty | "your student" reads correctly in 21, 22 and 23 |
| 6 | Any send to an address other than David's | Refused by the guard, nothing sent |

Check each email in Gmail on the web and on a phone, including dark mode. Note whether it lands in Promotions; the card trial emails did (TASK-0077 open item). Record the results, with screenshots, in `docs/qa/`.

### Step 7. Production (separate approval, David)

Nothing in this file authorizes Production. Going live needs:
- approved wording, with all placeholders gone;
- step 6 passed;
- independent QA;
- a new `APPROVAL-…` record.

Then the four Production secrets are set, and the parent order switches turn on as planned in the design doc. Production must never set `DEV_TEST_EMAIL_TO`.
