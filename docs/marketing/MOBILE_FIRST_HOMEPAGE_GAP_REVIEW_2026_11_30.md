# Homepage against the mobile-first, parent-first plan (2026-11-30)

**Status:** Release 1 published 2026-11-30 (`APPROVAL-0290`, section 5b). Sections 1 to 4 describe the site before that publish. Releases 2 and 3 are not approved.
**Verdict:** The live homepage does **not** reflect the plan. An unpublished Lovable draft gets much closer but is not ready to publish.

## 1. What "the plan" is

There is no single approved plan document. This review measures against:

- `DECISION-0138` (decided): "Choose subjects for my student" is the primary homepage action and the student trial is secondary; the first release is parent purchase (card now, charge day 7) plus a free-trial invitation.
- [Parent-first brand plan](PARENT_FIRST_BRAND_AND_PURCHASE_PLAN_2026_11_11.md) (draft, not approved).
- [Parent-first phone audit and work order](../qa/PARENT_FIRST_PHONE_AUDIT_2026_11_29.md) (11-29).

## 2. How it was checked

Claude in Chrome, 2026-11-30. Chrome would not go narrower than 606px, so pages were loaded in 375px and 320px frames. Not a physical phone. Nothing was submitted, paid or published.

- **Live:** `cramapple.com` and linked marketing pages.
- **Draft:** Lovable project `61dd6602`, draft "Homepage copy refresh (Nov 29)", commit `ac519eb`, status ready, not merged. Its prompt asks for a parent homepage and a new How it works page.

## 3. Live homepage

**Passes:** no sideways scroll at 320 or 375 on the home page and the other pages checked; the main button is full width and on the first screen.

**Published since 11-29:** Statistics and Biology 2027 dates, the corrected guide button (two study-plan pages checked), phone headers, refund and support links.

| # | Gap | Evidence |
| --- | --- | --- |
| L1 | Speaks only to the student. No parent message. | "You practice straight from the rubric"; only parent text is one FAQ question. |
| L2 | No parent action, and no link to checkout or the parent-pay screen. | Every action is "Start free trial", a subject or guide link, or a footer or legal link. |
| L3 | The parent FAQ is a dead end. | "Hit 'Ask a parent to pay' at checkout", with no way to checkout from this page. |
| L4 | **Advertises a feature students do not have.** | "Snap a photo of your hand-drawn work and it gets graded." `FRQ_PHOTO_SUBJECTS` is not set in Production (checked 11-30), which by the code and the 10-10 release record means admins only. Homework-question photo upload is a different feature. |
| L5 | Long on a phone. | About 10,900px at 375; the sample free response alone runs about 4,000px before pricing. |
| L6 | Small tap targets and text. | "Log in" and logo about 24px high; guide links 40px; sample arrows and some buttons 42px; sample labels 15px. |
| L7 | Access term not stated. | "one-time" only. |

**Elsewhere on the live site:** `/ap-physics-1` still says "Coming Spring 207" and "Join the waitlist" (the Physics fix was held for David's confirmation, since given in the coordinating session). Privacy still says "Draft for product and counsel review".

## 4. The unpublished draft

**Closes:** L1 (parent voice, founder story, parent FAQ), most of L2, and shortens the page (about 8,200px at 375). No sideways scroll at 320 or 375; no text under 16px.

| # | Remaining gap | Detail |
| --- | --- | --- |
| D1 | **Five grey placeholder boxes.** | The whole "See what your kid sees" carousel has no screenshots. |
| D2 | **Parent buy link opens the student's screen.** | `/ask-parent` opens "Ask a parent to pay": "Pick your subjects and enter your email first". |
| D3 | Promises a parent-initiated purchase that is not built. | "Pick their subjects and pay for them"; FAQ "Yes, two ways". |
| D4 | CTA order is the reverse of `DECISION-0138`. | "Start free trial" is primary; the parent option is a text link, below the first screen height at 320 (about 697px down). The wording differs from "Choose subjects for my student". |
| D5 | Repeats L4. | Slide "Work on paper? Snap a photo." and How it works "can be graded from a photo". |
| D6 | Claims to verify. | "Cheat sheets for every topic" (logs show partial coverage only); question counts; "either of you can ask" for refunds (not seen in the Terms excerpt read); anonymous-use data statement against a Privacy page still in draft. |
| D7 | Two FAQs. | The old student-voiced pricing FAQ plus the new parent one. |
| D8 | Phone details. | No trial button in the phone header; Log in 24px; header and hero trial button measured 42px where shown; footer links 24px; photo 422px tall before the product appears. |
| D9 | Offer differs from the decided parent offer. | Parent card trial (charge day 7) is not mentioned; it is not on in Production. Correct to leave out until built. |
| D10 | Scope. | Subject prep pages keep the old student design. The new How it works page replaces the existing one. |

## 5. Proposal

### Release 1: publish an honest parent homepage (marketing only)

Start from the draft; do not rebuild it.

1. Add real screenshots, or remove the carousel until they exist (D1).
2. Remove the hand-drawn photo claims from home and How it works (L4, D5). Alternative: widen the feature first, which is a Production change with its own approval and the owed live test.
3. Remove the parent buy link and "Pick their subjects and pay for them" until the parent route exists; keep "Your kid can ask you to pay at checkout" with a working path. Change the FAQ to one way (D2, D3).
4. Keep "Start free trial" primary for this release only, and record that as a temporary exception to `DECISION-0138` item 1 (D4).
5. Verify or soften the D6 claims.
6. One FAQ, in parent voice (D7).
7. All header, footer and button targets at least 44px; trial button in the phone header; shorter photo on phones (L6, D8).
8. Send the held Physics prompt.
9. David checks 320, 375 and one real phone, then accepts the draft and publishes. A publish ships everything in the project.

### Release 2: the parent route, then switch the primary action

1. Finish the parent purchase build on Development (slice 1 is merged to `main`; acceptance records, review page, success page, orders, invitations and emails are not built).
2. David approves the consent wording.
3. Build `/parents`; make "Choose subjects for my student" primary, student trial secondary; repoint "For Parents".
4. Test on separate parent and student phones (audit section 6), then approve Production steps separately.

### Release 3: spread and measure

Parent blocks on subject pages; measurement events (need approval); comprehension tests with 5 to 8 parents.

## 5a. Release 1 progress (2026-11-30)

David answered "Yes, now" to publishing an honest homepage ahead of the parent route. Corrections were then sent to the Lovable draft: commits `b3da6b6` (7.5 credits) and `5a64326` (1.2 credits). **Not accepted or published.**

- Done in the draft: carousel removed; photo-grading claims removed from the home, prep, How it works and Physics 1 and 2 pages; cheat sheet claim softened; parent purchase wording corrected; one FAQ; trial button in the phone header; 44px header, footer and FAQ targets (two inline FAQ text links are 23px); 300px phone photo; four Physics pages shown as available.
- Checked in the draft preview at 320 and 375: no sideways scroll on `/` and `/how-it-works`; header on one row; Physics trial and checkout links carry their subject. Lovable reports 404 tests passing (not re-run here).
- Refund and anonymous-use wording (part of D6) matches the live Terms and Privacy text.
- Still claiming drawn-work grading (not changed): site search description, Biology subject description, `seo-schemas.ts`, `/about`, `/rubric`, `/pedagogy`, comparison table, prep-page sample, `ScoreMaxCallout`, `HandDrawnExplainer`, and study-page links to `/how-it-works`.
- `/ap-physics` search description still says "coming to all four AP Physics exams".
- To do at publish: record the temporary exception to `DECISION-0138` item 1.
- Same day: the homepage was edited and published on `main` (`7b20194` 15:10, `f3a10d0` 15:54 UTC) after the review above. David chose to carry the new headline and subhead into the draft. Draft commit `7b3c1e0`, based on `f3a10d0`; hero checked in preview at 320 and 375. The newer founder note and closing line stay off the draft homepage (they remain on prep pages).

## 5b. Published (2026-11-30)

- Draft accepted at `7b3c1e0` and published; live homepage served the new version at about 16:15 UTC.
- Live check in Chrome frames: `/` at 320 and 375 shows the new headline and subhead, no sideways scroll, header links 44px, photo loads, no photo-grading or "hekp" text. At 320, `/how-it-works`, the five Physics pages and `/ap-biology-prep` had no sideways scroll and none of "Spring", "waitlist", "Coming soon" or "snap a photo".
- Temporary button-order exception recorded as `DECISION-0139`.
- Lovable credits for this release's corrections: 10.8.
- Not checked: physical phone, any email or payment.

## 5c. Claims cleanup published (2026-11-30)

- Published under `APPROVAL-0291` (`fe1b270`, 5.1 Lovable credits). The "Still claiming drawn-work grading" and `/ap-physics` items in 5a are closed.
- Live check of 14 pages in 320px frames: no drawn-work grading or "less effort" wording found; "Diagram-first thinking" stays as exam study advice. Unused components that still carry old claims were left in the source.
- Found, not fixed: sideways scroll at 320 on `/rubric` (2px) and `/compare/albert` (50px), both present before this change; `/compare/albert` shows no main heading; `/rubric` still says question photo upload is "coming soon" and "One payment. The whole year", with no access term confirmed.

## 6. Decisions for David

1. Release 1 now with the temporary student-first button order, or wait for the parent route? **Recommended: Release 1 now.**
2. Hand-drawn claim: remove, or widen the feature? **Recommended: remove now.**
3. Screenshots: will you supply them, or should the carousel be cut for Release 1? **Recommended: supply them; cut if not ready.**
4. "Your kid" (draft) or "your student" (plan)? **Recommended: keep your draft's voice.**
5. Access term shown at price (open since the audit).

## 7. Not checked

Physical phones; app `/start` signed out (this Chrome is signed in, so app PRs 65 and 66, both merged, were not confirmed as published); draft links by clicking; How it works visually (measured only); question counts; anything involving email or payment.
