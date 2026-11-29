# Parent-first on a phone: audit, journey map and work order (2026-11-29)

**Outcome this effort is judged on:** on a phone, a parent buys access for their student, and the student reaches and finishes a first useful question.
**Builds on:** [`../marketing/PARENT_FIRST_BRAND_AND_PURCHASE_PLAN_2026_11_11.md`](../marketing/PARENT_FIRST_BRAND_AND_PURCHASE_PLAN_2026_11_11.md), which remains a **draft proposal, not approved**. This file rechecks its observations and maps what exists. It decides nothing.
**Direction:** David, 2026-11-29, relayed by the coordinating session. The student-first findings ([`MOBILE_FIRST_FUNNEL_FINDINGS_2026_11_23.md`](MOBILE_FIRST_FUNNEL_FINDINGS_2026_11_23.md)) are parked.
**Authority:** read-only. No email submitted, no parent link created, no payment, no sign-in, no code, configuration, legal text, analytics, publish or Production change.

## 1. Headline

1. The student-asks-a-parent route is built. A **parent-initiated route does not exist** on the marketing site. "For Parents" opens a screen that speaks to the student.
2. The server already accepts a parent-initiated `parent_gift` purchase that no page calls. As written it should not be wired up (section 4).
3. Most of the 2026-11-11 trust problems are still live.
4. By configuration, Cramapple sends a parent **no receipt or payment confirmation** after paying, and an existing student gets **no notice** that access was bought.

**Update, later 2026-11-29:** David answered most of section 9 (`DECISION-0138`); the design is in `../product/PARENT_PURCHASE_AND_TRIAL_INVITATION_DESIGN_2026_11_29.md`. Also found: `/ap-statistics` gives the 2027 exam as **Friday, May 14**; College Board lists **Tuesday, May 11**. Biology and Chemistry study pages still show May 4, 2026. App subject-link defects have a fix in `ap-prep-blueprint` PR 66 (not merged).

## 2. Recheck of the 2026-11-11 trust problems

Live checks signed out, 2026-11-29. Widths 320, 375 and 768 were measured on 15 pages (home, prep pages, guide pages, four checkout links, terms, privacy, contact); text and link findings are width-independent.

| Obs. (11-11) | Status | What was seen |
| --- | --- | --- |
| 7. Subject to checkout handoff | **Present** | **25 non-Biology guide pages** end in "Start AP Biology prep" to `/checkout?subject=biology`: 14 Statistics, 5 Chemistry, 5 Physics, 1 Calculus AB FRQ page. Source: `CtaBlock` in `SeoArticle.tsx` hard-codes Biology (`01`). Checkout itself preselects correctly for `biology`, `ap-biology`, `ap-statistics`, `ap-physics-1`; an unknown key shows the picker. |
| 8. Stale study-guide details: Physics | **Present, worse** | `/ap-physics-1`, `-2`, `-c-mechanics`, `-c-em` say "Coming **Spring 207**" (`SUBJECTS_ETA`) (`03`); `/ap-physics` says the same live. All four are active and trial-selectable in Production, and checkout lists them at $39.99. On `/ap-physics-1`, "**Join the waitlist**" links to the paying checkout. |
| 8. Biology date | **Present** | `/ap-biology` still gives "2026 Exam Date: Monday, May 4, 2026" and 2026 titles. |
| 8. Statistics navigation | **Unverified** | The five unit links on `/ap-statistics` resolve; the original complaint is not specific enough to retest. |
| 9. Privacy page | **Present** | "Status: Draft for product and counsel review", last updated 2026-08-22. Student-content use is described only in the long text. |
| 10. Refund visibility | **Partly fixed** | Checkout and the home FAQ link to Terms 12.1 (7 days from purchase, email support@cramapple.com, refund to the paying card). The rule itself is not stated beside the price. |
| 10. Support expectation | **Present** | `/contact-us` says "we'll get back to you quickly", no reply window. |
| 6. Offer and access term | **Present** | Home: "$39.99 one-time, to keep going after your trial". Checkout summary: "**Full year**". Server: the paid entitlement is written with **no end date** (`ends_at: null`). A keyword search of Terms found no paid access duration. Guide CTA says "One-time purchase. No subscription." |
| 5. Parent pay discoverability | **Present** | Home FAQ answer and the checkout link only. `/ap-stem-prep` footer "For Parents" goes to `/ask-parent`, which redirects to the student's "Ask a parent to pay" drawer: "Pick your subjects and enter your email first", "Student email", "Create your account" (`02`). |

Observations 1 to 4 (voice, FRQ demo, About evidence) are message work, not retested.

**New phone defects**

- **Header overflow:** 8 of the 15 pages scroll sideways at 320 and 375 (layout 410px): `/ap-statistics`, `/ap-biology`, `/ap-physics`, `/ap-physics-1`, `/study-guides`, `/terms`, `/privacy`, `/contact-us`. The shared header pushes "Start free trial" off screen (`05`). Fine at 768. The 11-23 audit did not open these pages.
- **Checkout header overlap** of the wordmark and "Secure payment powered by Stripe" at 320 and 375 (`04`); fine at 768. `/ap-stem-prep` header also collides at 320.

## 3. Phone journey map

Built = in source and used by a live page. Partly = exists with gaps or only through the student-initiated route. Source: marketing Lovable `61dd6602` at `7d008a5`; app `a4403bb`; this repo's functions. Nothing past the empty checkout was exercised live.

| Step | State | What exists | Recovery states and gaps |
| --- | --- | --- | --- |
| 1. Parent landing | **Not built** | Student-voiced pages; `/ask-parent` redirect. | No parent message or route. |
| 2. Subjects | Partly | Checkout picker, 1 to 3 subjects, server-owned price. | Student voice; guide CTAs mis-route (section 2). |
| 3. Student and parent emails | Partly | Student enters their own email, creates the link in a drawer, then types the parent email (`send-parent-payment-email`, 5 per session per hour) or copies the link. | A parent cannot start here without posing as the student. `parent_gift` takes no parent email. |
| 4. Review price and refund | Partly | Price, promo, "Full year", refund link. | Access term unclear; parent pay-now records **no Terms acknowledgment** (server pay-now branch asks for none). |
| 5. Pay | Built (via link) | Stripe-hosted page; parent's card not saved; `cramapple.com/p/<code>` resolves the session. Wallets: unverified. | Link states: open, paid, trial started, expired ("Ask your student to send a new one"), not found. Cancel returns to `/checkout?ask=parent`. The email currently carries the long Stripe URL (`PARENT_EMAIL_USE_SHORT_LINKS=false`). |
| 6. Confirmation | Partly | `/checkout/success?role=parent`: processing, then "Payment complete!", failed, refunded; bounded polling; first name only. | The page says "A copy of your receipt has been sent to your email". Cramapple's payer and payment emails are **off** (read from Production flag digests today); whether Stripe sends its own receipt is unverified. `/p/<code>` says "access is unlocked" on Stripe completion alone, before the grant. |
| 7. Student invite | Partly | Webhook invites a **new** email through Supabase Auth, redirect `/welcome`. | **Existing account: no notice at all.** No parent resend control. Invite delivery unverified; `send-auth-email` is not among the deployed Production functions. Reminder and expiry emails off. |
| 8. Student activation | Built | `cramapple.com/welcome`: invite link or 6-digit code, "Change email", resend with cooldown, then app `/home?welcome=1`. | No Terms step seen on `/welcome`. Not tested with a real inbox on a phone. |
| 9. First question and feedback | Built, unaudited | App hub to `/question`. | Signed-in phone walk not done. Question page checked only in the local harness (11-23). |
| Alternative: parent sends a trial invitation | **Not built** | The no-card trial is student-started at app `/start`. The older parent card-trial link exists in source but card-trial admission is off. | Draft plan option; undecided. |

Operational evidence: the 2026-10-06 checkout QA recorded one paid `parent_share` session with entitlement granted. That predates later changes and did not check inboxes or phone screens.

**Deployment:** the parent functions, `create-checkout-session`, `stripe-webhook` and `get-checkout-status` are active in Production with deploy times matching their last source changes (2026-10-21 and 10-26). Deployed content was not diffed.

## 4. Server gaps that matter before any parent-initiated route

From source; none reproduced with a transaction.

1. **`parent_gift` treats the student as the payer in Stripe.** It sets `customer_email` to the **student's** email, so the hosted checkout is prefilled with it and the billing email used for receipts would be the student's.
2. `parent_gift` success URL has no `role=parent`, so a parent would get the **student** result screen. Its cancel page says "Your account is still here".
3. `parent_gift` has no rate limit (the public limit covers only trial actions in that function), no parent email, no Terms acknowledgment, no resumable link. It is **public and callable today** although no page uses it.
4. **No duplicate-purchase guard:** pay-now creates a session without checking existing access; a second purchase of a subject overwrites the entitlement's order reference, which affects later status and refunds (also finding F4 of the 10-06 QA).
5. Entitlements have no end date (section 2, access term).

The `parent_share` function is closer to the draft plan's needs (payer separate, card not saved, rate limited, short link) but is shaped around a student creating it.

## 5. Carried over from the student-first work

- **Phone keyboard and buttons (app PR 65, merged, unpublished 11-29).** It changes app `/start`, the **trial** door. A **paid** student activates on marketing `/welcome`, so PR 65 does not reach that step. `/welcome` already has email keyboard, `one-time-code`, change-email, 16px inputs and a 48px-high button; it lacks `autocapitalize="none"`, `enterKeyHint` and code autofocus.
- **Unknown subject.** Checkout falls back to the picker (good). App `/start` still echoes arbitrary values once PR 65 publishes, and `ap-biology` still does not match `biology` there (11-23 doc, F1 and F2). Both matter if a parent can invite a trial. `/start` was also given back a line removed on 11-10 (that doc, Q1).

## 6. Device acceptance checklist (test environment; not run)

Needs a test-mode payment path and approval. Parent and student on **separate physical phones** (one iOS Safari, one Android Chrome, then swapped), separate real inboxes.

1. Parent: ad or subject page to the correct subject; no sideways scroll at 320, 375, 768; 200% text; VoiceOver and TalkBack.
2. Emails: correct keyboards; mistyped student email recoverable before paying.
3. Review: subjects, total, promo, access term, refund, who gets access, all visible before the pay button.
4. Pay by Apple Pay, Google Pay and card; decline; cancel; leave for a banking app and return.
5. Delayed webhook: honest pending state, no second payment prompted.
6. Parent can tell the student has access; receipt arrives at the **parent** address only.
7. Student: invite arrives; link and code both work; expired link; wrong device.
8. New student, existing student, trial in progress, trial ended, already-paid subject, duplicate order.
9. 1, 2 and 3 subjects.
10. Student reaches a first question, answers, reads feedback, returns the next day.
11. Full refund: access and emails behave as stated.

## 7. Measurement: spec only

States are the draft plan's section 7. Add nothing without approval. No names, emails, answers or grades.

| State | Today | Gap |
| --- | --- | --- |
| Parent landing | Marketing page events (verify in PostHog) | No parent page; needs a path label. |
| Subject chosen | None seen | New event. |
| Parent checkout viewed | `checkout_viewed` | Needs entry label: parent-initiated, student-direct, ask-parent. |
| Checkout started | `checkout_started` (server), `parent_link_created` | Entry label. |
| Verified purchase | `purchase_completed` (server, keyed to the student); `payment_confirmed{payer}` | Server is the authority. |
| Invitation delivered | **Nothing** | Needs a server record from the email provider. |
| Student activated | **No event** (auth sign-in is a proxy) | New event or server query. |
| First graded response | `first_question_answered` (once per user per browser) | A former trial student will not fire again; use server attempts. |
| Later return | **Nothing** | Server query on a later-day attempt. |

Report counts first. Research: the draft's five comprehension questions with 5 to 8 parents on phones.

## 8. Work order

| Rank | Work | Items | Gate |
| --- | --- | --- | --- |
| **1. Trust fixes** | a. Guide CTAs follow the page's subject. b. Physics pages: remove "Spring 207", reconcile "coming soon" and the waitlist with what is sold. c. One access-term statement everywhere. d. Make confirmation truthful: receipt claim, "unlocked" claim, notice to existing students. e. Privacy page out of draft (counsel). f. Biology dates and a subject-page review. g. Refund and reply window beside price and contact. h. Phone header overflow and overlap. i. Decide what to do with the unused `parent_gift` door. | a, b, f, h: marketing publish. c, e, g: David and counsel. d, i: Hard-Gate. |
| **2. Parent landing and subject pages on phones** | Parent module and route, product proof block, subject kept into the next screen, parent FAQ, "For Parents" to a parent page. | CTA decision; claim check. |
| **3. Parent pay-now design** | Technical design on `parent_share` or a repaired `parent_gift`: recipient validation, parent as Stripe customer, Terms acknowledgment, duplicate guard, receipts, invite and resend, pending and failure states; then the section 6 tests. | Hard-Gate; design before code. |
| **4. Measurement and parent interviews** | Section 7; interviews can start on a prototype alongside rank 2. | Approval for events; consent for research. |

## 9. Open for David (not decided here)

1. Is "Choose subjects for my student" the primary homepage CTA?
2. Parent trial invitation, or pay-now only first? (The coordinating session recommended pay-now first; **undecided**.)
3. What access term and bundle price are sold? Today the copy says "Full year" and the system grants no expiry.
4. Parent status page, or receipt and status emails only? (Those emails are currently off.)
5. Who approves privacy, age and consent wording?
6. Are Physics 1, 2 and C available now? The marketing pages and the product disagree.
7. Should the unused `parent_gift` endpoint be disabled until designed?
8. May a test-mode parent and student walk be run (section 6), and who runs it?

## 10. Limits and evidence

- Not tested: anything with an email, payment link or payment; Stripe's hosted page and receipt settings; the parent drawer past its empty state; signed-in pages; physical phones; PostHog or Clarity.
- Marketing source was read at the project's latest commit; live pages may lag it. Terms and subject findings from text search of served HTML.
- One read-only Production read of subject availability (11-29, earlier pass), the function list, and flag states by digest.
- Evidence: `docs/qa/evidence/parent_first_2026_11_29/` (`01` to `05`).
