# Mobile-first: from a phone, reach and finish a useful first question

**Status:** Findings and plan. First written 2026-11-23, restructured 2026-11-29 after an outside review (Codex, relayed by the coordinating session). **Owner:** David Bloom.
**Outcome this effort is judged on:** a new student on a phone gets from a marketing link to a first question, answers it, understands the feedback, and can come back.
**App PR 65** (`david-bloom/ap-prep-blueprint`) is **slice 1** of that effort, not the plan. It merged 2026-11-23 (`a4403bb`) and was **not published** when checked on 2026-11-29: the live `/start?subject=…` still shows the old generic heading and a half-width button (`06_live_start_2026_11_29_375.jpg`).
**Parked 2026-11-29:** the effort's target is now parents buying for their students; see [`PARENT_FIRST_PHONE_AUDIT_2026_11_29.md`](PARENT_FIRST_PHONE_AUDIT_2026_11_29.md). Findings here still stand.
**No decision or approval is recorded by this document.** No app code was changed in the 2026-11-29 revision.

## 1. Corrections to the 2026-11-23 version

1. "PR 65 is not merged" is out of date: merged, unpublished (above).
2. "Copy matches DECISION-0135 and the marketing page" **missed an owner instruction.** App PR 54 (2026-11-10, from David's Production walk) removed the "7 days of full access…" paragraph from `/start`. PR 65 added a shorter one back ("7 days of full access. No card needed."). The 2026-11-10 handoff (§6 item 5) lists restoring only "No card needed" as optional. See question Q1; it needs an answer **before the next publish**.
3. "No app PostHog events" (older notes and the 2026-11-10 handoff) is only partly true now: the app source has `app_first_session` and `first_question_answered`. Section 7.

## 2. Journey map

"Audited" says how: **Live** = signed-out production page at 375px; **Harness** = local dev fixtures; **Source** = code read only (app `a4403bb`); **Walk** = David's real-inbox walk of 2026-11-10 (reported, before PR 65, device not recorded); **No** = not audited. DECIDED/OPEN refers to what the step should do.

| Step | What happens | Recovery states | Audited on a phone? | Decided? |
| --- | --- | --- | --- | --- |
| 1. Marketing link | "Start free trial" goes to `app.cramapple.com/start[?subject=]` with `utm_*`, `promo`. | Legacy `/checkout` still reachable from old links (F5). | Live (2026-11-23; subject links re-read 2026-11-29). Ad click-through: No. | DECIDED destination (`DECISION-0135` item 2). OPEN: `/checkout`. |
| 2. `/start`, email | Email box, "Email me a code". Signed-in visitors go to `/home` with the query kept. | Flag off: 404. Send errors: rate limit (moves to code step), invalid email, sign-ups closed, generic. Auth email is 30 per hour project-wide (handoff §6). | Live (layout only; nothing submitted). | DECIDED flow. OPEN: wording (Q1, Q2). |
| 3. Email code | 6-digit code, "Start my free trial", "Send a new code". | Wrong code: message, retry. **No way to change a mistyped email** (F4). Reload or evicted tab returns to the email step (F4). | Walk; Source. Phone: No. | DECIDED method. OPEN: recovery. |
| 4a. Subject, from a subject link | `/home` **starts the trial automatically** for the linked subject; no confirm step. The subject cannot be changed (D9). | No match: falls back to the picker (F2). Errors: already used, disabled, unavailable, forbidden, generic. | Source only. | DECIDED (`DECISION-0135` item 2, D1, D9). |
| 4b. Subject, generic link | Picker, then "Start your 7-day free trial of X?" confirm. | Same errors; "Pick a different subject". Signed out on `/home` goes to login keeping only `subject` (attribution unverified). | Walk; Source. Phone: No. | DECIDED. |
| 5. First practice question | From the hub to a topic to a question. | Exhausted or empty topic notice; 40 graded per 24 h cap; thin topics (handoff §6 item 6). | No (hub path). Question page: Harness only. | Hub redesign OPEN (owner direction only, 2026-11-08 close). |
| 6. Feedback | Score, rubric, rationales on `/question`. | Grading failure, pending review. | Harness only (375px: no target under 44px, no text under 16px). Live: No. | Page design DECIDED; the Lovable reorganisation prompt is **separate** and waits on David. |
| 7. Leave and return | Session persists to `/home`; saved work after day 7. | Sign in again on a phone; new code; answered items do not return. | No. | DECIDED day-7 behaviour (D2). Return experience on a phone: OPEN. |

## 3. Findings, ranked

| # | Finding | Evidence | Status |
| --- | --- | --- | --- |
| **F1** | **`/start?subject=` can advertise an arbitrary subject (confirmed).** The code comment says an unknown key "simply shows the generic heading". It does not: `subjectLabel` title-cases anything unknown. | Ran the source logic: `ap-underwater-basket-weaving` gives "Start your free AP Underwater Basket Weaving trial"; `free-iphone-for-every-student` gives "Start your free Free Iphone For Every Student trial"; `constructor` gives "Start your free  trial"; `toString` gives "…[object Undefined] trial"; `__proto__` gives "…[object Object] trial". Markup is shown as text (React escapes), so this is content spoofing and garble, not script injection. **Not live yet** (PR 65 unpublished). | **Fix before publish** (not done). |
| **F2** | **AP Biology's subject link does not carry through.** The marketing chooser links `?subject=ap-biology`; the Production subject key is `biology`. The app's `matchSubjectSlug` only swaps `_` and `-`, so there is no match: no automatic start, the student gets the picker and must choose again. The server would accept `ap-biology` (it normalises), but the app never calls it. `/start` itself would show "AP Biology", so the heading promises something the next screen drops. The only one of the 10 chooser links that does not match. | Live links on `/ap-biology-prep`; read-only Production query of `app.subjects` (10 active, selectable); `src/lib/home-subject-param.ts`; server `normalize_student_subject_key`. **Not observed in a signed-in walk.** | OPEN: confirm on a device, then fix (one alias in the app, or change the marketing link). |
| **F3** | **A subject link locks the trial with no confirmation.** Behaviour is decided; the consequence is that the `/start` heading is the only chance to notice the subject, and the live page does not show it. A forwarded or wrong link locks the wrong subject. | `CardlessTrialSubjectPicker.tsx` auto-start; D9. | Raise as Q3; no change proposed without David. |
| **F4** | **Code-step recovery is thin on a phone.** No "change email" control; step and email live only in component state, so a reload (or a tab dropped while in the mail app) restarts and needs a new code under the rate limit; after a wrong code the "Check <email>" line disappears, so the address is no longer shown. The sign-ups-closed message talks about "your answer", which is sample wording on `/start`. | `SampleJourney.jsx` `RegisterForm`; `registration.ts`. Source only. | OPEN: confirm on devices, then a small app change. |
| **F5** | Legacy `/checkout` still tells the pay-now story ("Total due today $39.99", ten tiles) and its Stripe line collides with the wordmark at 375px. | `01_live_checkout_375.jpg` (2026-11-23). | OPEN (Q5, prompt in section 10). |
| F6 | Small tap targets on marketing pages: "study guides →" and header links 40px, login "Create an account" 22px, "Student login" 26px, submit 42px, legal links 36px, checkout "Change" and promo toggle 24px. | Measured 2026-11-23. | OPEN (section 10). |
| F7 | Marketing login email input lacks `inputMode` and `autocapitalize` hints. | DOM, 2026-11-23. | OPEN (section 10). |
| F8 | `/hub-mock` and the signed-in hub cannot be evaluated signed out. | Redirects to login. | OPEN, needs screenshots or a test account. |
| F9 | `/ap-stem-prep` eyebrow 13px and one chrome line 15px. | DOM. | Informational (chrome exception). |

Baseline from 2026-11-23: no sideways scroll on the pages opened, inputs 16 to 17px.

**Suspected, not verified:** `/home` strips `?subject=` by navigating before the automatic start reads `utm_*` from the URL; check that first-touch values reach the trial record (device checklist item 11).

## 4. Plan

| Slice | Content | State / gate |
| --- | --- | --- |
| 1 | App PR 65: subject-aware heading, full-width phone actions, email and code keyboard hints, code autofocus. | Merged, unpublished. |
| 2 | **Before publishing slice 1:** F1 allow-list; F2 biology alias; apply Q1's answer. Fix for F1: resolve `?subject=` against the selectable trial subjects (normalised, including `ap-biology`), take the label from that entry, show the generic heading otherwise. A static list can drift from the server's selectable set (the table is not readable signed out), so test it against all 10 marketing links. | Proposed app PR; needs David's go. |
| 3 | Device acceptance run (section 6) on the published build, or on a preview if one can reach the trial backend. | Needs David or a tester with real inboxes. |
| 4 | Code-step recovery (F4) and anything slice 3 finds. | After 3. |
| 5 | Measurement (section 7). | Needs David's approval (code change). |
| 6 | Audit and improve steps 5 to 7 signed in on a phone; hub redesign stays separate until decided. | Needs access (Q6). |
| Side | Marketing tap targets, login hints, checkout header (section 10). | Lovable, David's go. |

A Lovable publish ships everything on app `main`; check for unreleased PRs whose backend half is missing (2026-11-04 spinner incident).

## 5. Shared `RegisterForm`: who else slice 1 touches

`RegisterForm` and its `Actions` wrapper live in `src/screens/sample/SampleJourney.jsx`.

| Consumer | Gets | Verify |
| --- | --- | --- |
| `/start` | Stacking buttons, input hints, code autofocus. | Section 6. |
| `/sample`, register card under the anonymous question (`register_prompt`) | Same, plus the default label and message wording. | Dormant in Production by inference (sample switch off, `DECISION-0136`); the route is flag-gated and the repo `.env` sets the flag on. When the code step appears the autofocus must not scroll the question and feedback out of view or fight the "Register to save" `scrollIntoView`. |
| Other `/sample` cards using `Actions` (unit pick, answer, upgrade sheet, saved work, next question; `/sample?state=` mocks) | Full-width stacked buttons at 640px and below. | Order and spacing of two-button rows. |

Focus and scroll checks when the code step appears: the focused input and the "Check <email>" line are both visible above the keyboard; the page does not jump; the primary button is reachable without closing the keyboard; after a wrong code the error is visible (it renders below the buttons while focus is on the button); after the rate-limit path (which also opens the code step) the message is visible; "Send a new code" does not lose the typed state unexpectedly.

PR 65's added test checks rendered attributes and the `cm-actions-stack` class. It does not show focus, scroll, keyboard behaviour or button size. Live button height on the old build was 49px; the new build is unmeasured on a device.

## 6. Device acceptance checklist

Run each on **iOS Safari** and **Android Chrome**, physical phones, a never-used email with a real inbox, private tab. Record device, OS, browser, build commit, screenshot per failure. Delete test accounts afterwards using the 2026-11-10 §7 procedure (needs approval).

1. Tap the real marketing link (one subject page including **AP Biology**, and one generic). Correct URL and parameters.
2. `/start` shows the expected heading; no sideways scroll.
3. Email: email keyboard, no autocapitalise, Go key sends.
4. Code step: note whether the keyboard opens without a tap (iOS may refuse); section 5 visibility checks.
5. Leave for the mail app and return: step and email preserved? Code autofill offered?
6. Wrong code; delayed code; "Send a new code" immediately (rate limit); old code after a new one; mistyped email.
7. Subject: from a subject link, the trial starts for **the same subject named on `/start`**; from the generic link, picker and confirm work.
8. Reach a first question from `/home`; count taps; no dead ends.
9. Answer it, read feedback with and without the keyboard, move to the next.
10. Close the browser, return later the same day: where do you land, is the work there? Sign in again after signing out.
11. Check the trial record carries the link's `utm_*` values.
12. Repeat steps 2 to 9 at **320px**, at **200% zoom / large text**, and with **VoiceOver / TalkBack** (labels, code-step announcement, error announcements, focus order).
13. Measure primary buttons, links and answer choices at **44px or more**.

Pass: a first-time user finishes step 9 unaided on both phones.

## 7. Measurement spec (proposal only; no analytics added)

| Funnel step | Event | Exists today? | Where it would fire |
| --- | --- | --- | --- |
| Landing | `landing_view` | App code defines it; marketing events per earlier reviews. **Verify in PostHog** (not opened). | Marketing pages. |
| Code requested | `trial_code_requested` | No. | `/start`, after a successful send. Property: `subject_key` (validated), `utm_*`. |
| Code verified | `trial_code_verified` | No (auth user creation is a server proxy). | `/start`, after verify succeeds, before redirect (make sure it flushes). |
| Subject confirmed | `trial_subject_confirmed` | No app event; server writes `trial_started` to `growth_event_outbox`. | Picker, on success. Property: `subject_key`, `route` (auto or picker). |
| First question answered | `first_question_answered` | **Yes** (production host, once per user per browser). | Existing. Check delivery: it is dropped if PostHog has not loaded, and the once-flag is set anyway. |
| Optional | `trial_code_error` (`status` coarse), `app_first_session` (exists) | Partly. | |

- **Phone vs laptop:** use PostHog's default device-type property; confirm it is populated with autocapture off.
- **Identity:** check that the marketing visit joins the app user across the two subdomains.
- **Rules:** existing allow-list; no email, answers or scores. Property names containing "email", "answer", "score" and similar are rejected by the wrapper.
- **People:** with traffic this small, 4 to 5 unprompted first-time student sessions on their own phones (screen shared or observed; under-18 consent per the 2026-11-08 close) will say more than rates.
- Adding any event is a code change that needs David's approval.

## 8. Wording to test (no change made)

"7 days of full access" can read as every subject. The trial is **one chosen subject**, with **40 graded submissions per 24 hours**.

| Variant | Text on `/start` |
| --- | --- |
| A (in `main`, unpublished) | 7 days of full access. No card needed. |
| B | 7 days free for one AP subject. No card needed. |
| C | Full access to {Subject} for 7 days. No card needed. (needs the F1 allow-list; generic form when no subject) |
| D | No card needed. |
| E (live today) | No paragraph. |

Test: show each to first-time users and ask "what do you get, for how long, for which subjects, what does it cost?" Also check, for all 10 marketing links, that the subject named on `/start` equals the subject on the confirmed trial (`get_trial_state` subject name). The `/home` picker already says "one subject".

## 9. Decided versus open

**Decided:** one responsive frame, orange, light, square, zero motion, body floor 16px (`DECISION-0075`); no-card one-subject 7-day trial via `/start`, subject links confirm the subject, clock starts at confirmation, no subject change (`DECISION-0135`, D1, D9); sample on hold (`DECISION-0136`). Phone-first hub with two big choices is owner direction only.

**Open, for David:**

- **Q1.** The `/start` line that PR 65 added back after PR 54 removed it: keep, change to one of section 8's variants, or remove? Needed before publishing.
- **Q2.** If a line stays, may we test wording first, and with whom?
- **Q3.** Subject links start an irreversible trial without a confirm step. Keep as decided, or revisit (a confirm step, or a clearer heading)?
- **Q4.** Approve slice 2 (F1, F2) as an app PR, and hold the publish until it merges?
- **Q5.** Redirect or retire `/checkout`? It carries pay-now for the paywall and parent paths.
- **Q6.** Who runs section 6, and can we have a test account or your screenshots for hub, live `/question` and `/hub-mock`?
- **Q7.** Approve the section 7 events?
- **Q8.** Ratify the phone-first hub choices, and a 44px marketing tap-target rule?

The review of the design author's MCQ/FRQ question-page prompt (post-grade Reference and the assisted flag, multi-part totals and so on) is tracked separately and is not part of this plan.

## 10. Lovable prompt (marketing project 61dd6602; not sent)

```
Mobile tap targets and checkout header. (1) Every link or button on /, /ap-*-prep, /ap-stem-prep, /login and /checkout
gets min-height 44px (pad the hit area; keep the visual size). This includes "study guides →", header "Log in",
"Student login", "Create an account", Terms/Privacy footer links, and the checkout "Change" and promo-code toggle.
(2) /login email input: add inputMode="email", autoCapitalize="none", spellCheck={false}, enterKeyHint="go".
(3) /checkout at widths under 480px: put "Secure payment powered by Stripe" on its own line under the wordmark
instead of beside it (it currently overlaps). Do not change any request body, Terms text, promo logic or fonts.
```

## Appendix: method and limits

- **2026-11-23:** built-in browser at 375x812 (768x1024 for `/start`) on live `cramapple.com` and `app.cramapple.com`, signed out; app source at `e88d633`; question page through `/dev-qx-harness`. Slice 1 verified then: `tsc` clean, 1397/1397 tests, local dev server at 375 and 768 (`03`, `04`).
- **2026-11-29:** app source at `a4403bb`; subject-heading logic executed in Node from the source file; live `/start` and `/ap-biology-prep` loaded signed out; one read-only Production query of subject keys. Tests were not re-run.
- **Not checked:** anything signed in; any form submission or email; physical phones; Clarity or PostHog dashboards.
- Handoffs used: `docs/handoffs/SESSION_CLOSE_2026_11_10_NO_CARD_TRIAL_LIVE_IN_PRODUCTION.md`, `docs/handoffs/SESSION_CLOSE_2026_11_08_STUDENT_HUB_REDESIGN_AND_SIGNIN_SPINNER.md`.
- Evidence: `docs/qa/evidence/mobile_first_2026_11_23/`.
