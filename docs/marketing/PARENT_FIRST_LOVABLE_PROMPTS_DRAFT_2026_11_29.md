# Marketing prompts for Lovable: A1, A3, A4, A5 sent (unpublished); the rest held

- **Project:** New Cramapple Marketing, `61dd6602-6991-4561-b418-e988bb7c8a0b` (source read at commit `7d008a5`).
- **Status:** prepared 2026-11-29. A1, A3, A4 and A5 were sent the same day under `APPROVAL-0288` and are **in the project, not published**. A2 and B1 to B3 are held. Any publish of the project carries all four changes live.

| Prompt | Lovable commit | Credits | Lovable's own report |
| --- | --- | --- | --- |
| A1 guide links | `e661cb3` | 2.2 | 391 tests pass; also raised `@lovable.dev/vite-tanstack-config` 2.26.5 to 2.28.0, **not requested** |
| A3 exam dates | `9ec36b1` | 1.9 | 391 tests pass; not opened in a browser; lists other 2026 sentences for review |
| A4 refund and support links | `423e880` | 3.5 | 398 tests pass; measured in preview; the pricing FAQ now has a second route to the refund terms |
| A5 phone headers | `bf9170d` | 2.2 | measured at 320, 375, 768; `/privacy` by eye; the add-on checkout header changed too |

Review by this session: A1, A3 and parts of A4 read as diffs; **not** viewed in a browser (the preview needs a Lovable sign-in). Open items from the replies: contact page still promises a quick reply; Biology practice-question and scoring titles still say 2026.
- **How to use:** send one at a time. Re-read the live source first. Review by commit SHA, check 320, 375 and 768, then David publishes. A publish ships everything in the project.
- **Rules for every prompt:** do not change legal text, Privacy, Terms, prices, access term, refund wording, request bodies, Edge Function calls or analytics. Do not publish.

## A. Trust fixes (ready for review)

### A1. Guide pages link to their own subject (25 pages)

```
In src/components/marketing/SeoArticle.tsx, CtaBlock always says "Start AP Biology prep" and links to
/checkout?subject=biology, including on Statistics, Chemistry, Physics and Calculus pages.
Derive the subject from the current pathname and use it for the button label, link and default body text:
 /ap-biology* -> "AP Biology", /checkout?subject=biology
 /ap-statistics* -> "AP Statistics", /checkout?subject=ap-statistics
 /ap-chemistry* -> "AP Chemistry", /checkout?subject=ap-chemistry
 /ap-calculus-ab* -> "AP Calculus AB", /checkout?subject=ap-calculus-ab
 /ap-calculus-bc* -> "AP Calculus BC", /checkout?subject=ap-calculus-bc
 /ap-precalculus* -> "AP Precalculus", /checkout?subject=ap-precalculus
 /ap-physics (generic, four courses) and anything else -> label "Choose your subject", link /checkout
Keep explicit title/body props where pages pass them, but remove any "AP Biology" wording on non-Biology pages.
Add a test that every path above renders the matching subject. Change nothing else. Do not publish.
```

### A2. Physics pages say what is sold

Verified 2026-11-29: all four Physics subjects are active and trial-selectable in Production, with published practice (multiple-choice / free-response): Physics 1 266/62, Physics 2 93/42, C Mechanics 216/47, C E&M 109/53. **David confirms these should be presented as available before sending.**

```
All four AP Physics courses are available now. In src/lib/subjects.ts set their status to "live" and remove
SUBJECTS_ETA ("Spring 207"). On /ap-physics, /ap-physics-1, /ap-physics-2, /ap-physics-c-mechanics and
/ap-physics-c-em remove every "Coming ..." eyebrow, "Join the waitlist", "Be first when ... launches",
"AP Biology is available now" and "Unit names are working titles" line. Make the two actions match the other
subject pages: "Start free trial" to app.cramapple.com/start?subject=<that key> and a purchase link to
/checkout?subject=<that key>. List the unit names shown on each page in your reply so they can be checked; do not
rewrite them. Check what else depends on status "coming-soon" (sitemap tests) and report it. Do not publish.
```

### A3. Exam dates (College Board, read 2026-11-29)

Source: `apcentral.collegeboard.org/exam-administration-ordering-scores/exam-dates` and its start-times page. Session 2 is 12 p.m. local at most schools; the session assignment was read from the page's block order, so spot-check before sending.

| Page | Says now | 2027 official |
| --- | --- | --- |
| `/ap-biology` and its study plan | Monday, May 4, 2026, 8:00 AM | Monday, May 3, 2027, afternoon (12 p.m.) |
| `/ap-chemistry/study-plan` | Monday, May 4, 2026, 8:00 AM | Thursday, May 6, 2027, afternoon (12 p.m.) |
| `/ap-statistics` (two places) | Friday, May **14**, 2027 | Tuesday, May **11**, 2027, afternoon (12 p.m.) |

```
Update exam dates only:
- src/routes/ap-biology/index.tsx and study-plan.tsx: "Monday, May 3, 2027, 12:00 PM local time at most schools".
- src/routes/ap-chemistry.study-plan.tsx: "Thursday, May 6, 2027, 12:00 PM local time at most schools".
- src/routes/ap-statistics.index.tsx (both places): "Tuesday, May 11, 2027, 12:00 PM local time at most schools".
Change "2026 exam" labels and page titles that mean the upcoming exam to 2027. Do not change historical score
data, "last updated" claims, or statements about exam format; instead list every other sentence that mentions
2026 or a study timeline counted back from an exam date, for review. Do not publish.
```

### A4. Refunds and help beside the offer

Links only; the rule and any reply time are David's to word.

```
Beside the price cards on / and the prep pages, and in the checkout order summary, show two links:
"Refund policy" (/terms#12-1-refunds) and "Questions? support@cramapple.com" (mailto). Add the same email link on
/contact-us above the form. Do not summarise or restate the refund rule and do not promise a reply time.
16px text, 44px tap height. Do not publish.
```

### A5. Phone headers

```
At 320px and 375px: (1) the shared marketing header (guide pages, /study-guides, /terms, /privacy, /contact-us)
is 410px wide and pushes "Start free trial" off screen. Make it fit with no horizontal scroll (wrap or shorten,
keeping all three destinations and 44px targets). (2) On /checkout the "Secure payment powered by Stripe" text
overlaps the wordmark; put it on its own line under 480px. (3) /ap-stem-prep: "Cramapple" and "Log in" collide at
320px. Nothing changes at 768px and up. Do not publish.
```

## B. Parent-facing drafts (do **not** send yet)

Blocked: the parent flow these buttons open does not exist (design `../product/PARENT_PURCHASE_AND_TRIAL_INVITATION_DESIGN_2026_11_29.md`). Publishing the button first would send parents to the student's screen again.

**Decided** (`DECISION-0138`): primary action "Choose subjects for my student"; student trial visible, secondary.
**Proposed copy**, from the 11-11 draft plan, not approved: every line marked ⚠.

### B1. Homepage

```
DRAFT FOR REVIEW. Build on a preview only; do not publish. Hero, phone first:
 headline ⚠ "Help your AP student turn study time into points."
 subhead ⚠ "Cramapple gives them focused practice, clear feedback on every missed point, and a next step they can use
 on the next test and the AP exam."
 primary button "Choose subjects for my student" -> /parents (placeholder route marked "Not available yet")
 secondary link "Student? Start your free trial" -> the existing trial link, unchanged
 offer line ⚠ [CHOICE NEEDED, see below]
 then the existing question demo, a three-step explanation (pick a subject; practice with rubric feedback; use the
 next step) and the existing prices, unchanged.
Parent text addresses "you" and "your student". No score promise, no parent dashboard, no new claim.
```

Offer line choices (the draft plan's line, "Start with one subject free for seven days. No card, no automatic charge", is **wrong for a parent purchase** under `DECISION-0138` 5):

- ⚠ A: "Buy for your student: 7 days free, then one charge unless you cancel. Or send them a free trial, no card."
- ⚠ B: "Send your student a free 7-day trial (no card), or buy now with the first 7 days free."
- Both need the used-trial sentence at review: charged today.
- The student's "Ask a parent to pay" drawer, `/p/<code>`, the success page and the "No credit card needed" lines also change (design 5.1b). No prompt is written for them: they wait for design review and David's wording approval.

"Every missed point" needs a support check before use.

### B2. Subject and guide pages

```
DRAFT FOR REVIEW; do not publish. Add a clearly marked "For parents" block below the student content: this
subject's name, one real example (existing demo component), ⚠ "See what your student practises and how points are
scored", primary "Choose <Subject> for my student" -> /parents?subject=<key>, secondary the existing student trial
link for that subject. Never show it on a subject marked unavailable. Student content unchanged.
```

### B3. Footer "For Parents"

Today it opens the student's drawer. Until the parent route exists, the least-wrong change is David's choice: leave it, or point it at a short page saying how a student sends the payment link. No copy drafted.

## For David, not in any prompt

Access term ("Full year" versus no end date); bundle wording ("Pick your second subject whenever"); "$39.99 per subject" on `/ap-stem-prep`; Privacy draft status; support reply time; refund wording beside the price.
