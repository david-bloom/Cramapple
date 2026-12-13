# Review: Coaching via the Grader Engines, v2 Plan (2026-11-14)

STATUS: CURRENT, RECONCILED (review of the pre-revision plan, reconciled with Codex's response and DECISION-0141 on 2026-12-13; read-only, no approvals requested or consumed)
DATE: 2026-12-13
REVIEWER: Claude (Opus 5.5), side session for David Bloom
PLAN UNDER REVIEW: `docs/product/COACHING_VIA_GRADER_V2_PLAN_2026_11_14.md` on `main` at `59ee5620`
GOAL USED AS THE YARDSTICK (David): a reliable way to help students maximize their AP exam score.

> **Disposition, 2026-12-13:** The plan has since been revised at the same path (PR #700) and its scope set by DECISION-0141 (PR #701). The findings in §2 describe the earlier draft and are preserved as evidence. The verdict (§1) and options P1, P2 and P7 (§3) now read as one reconciled view; the reasons for each change are in §6, "Addendum: reconciliation with Codex's response".

**Method.** I started from `AGENTS.md` and `docs/INDEX.md` (row "Coaching via the grader engines"), then read the plan, its
session close (`docs/handoffs/SESSION_CLOSE_2026_11_15_COACHING_VIA_GRADER_V2.md`), its parent plans (now in the repo), the
canonical one-pager (`docs/product/ARCHITECTURE_AND_DESIGN_DECISIONS_CURRENT.md`, DECISION-0075), and the decisions/approvals
indexes (up to `<!-- INDEX_END -->`, then by ID). I checked the claims about the code against `supabase/functions` on `main`.
I checked the live app's source through the Lovable connector (project `56cae479`, branch `main`). I ran read-only `SELECT`s on
**Production** (`pcntajvbdfqhbeewmdry`). I did not write to any database, deploy anything or edit the plan.

**Where reviews live.** `docs/INDEX.md` routes earlier plan reviews to `docs/qa/` (for example
`qa/REFACTOR_PLAN_REVIEW_2026_10_21.md`), so this review is filed there instead of in a new `docs/product/reviews/` folder.

---

## 1. Summary verdict

**The core design is sound. The revised plan fixes the draft's MCQ premise, but it still cannot show a score effect, and that should be said plainly. Ship v0 behind a flag on a safety gate only; make no score claim.**

The strong parts should be kept. Coaching renders the grader's sanitized verdict and never grades again. Every failure falls back to
today's response. Post-checks and counts are computed in code, not by the model. The reason codes would expose billing failures
that today look like grader doubt. These parts are well argued and backed by evidence.

Three problems keep the plan from reaching "maximize the student's AP score reliably":

1. **The MCQ design is built for a retry that the live app does not have.** On `/question` a submitted MCQ is final, and the review state shows every
   choice marked "Correct answer" or "Incorrect" with its rationale (F1). Three things in the plan depend on that retry: the reason for "never name the answer",
   the rule that the prompt ends "with one question the student can answer to try the problem again", and the proposed success metric
   ("retry-earns-the-missed-point"). Each one either rests on a wrong premise or cannot be measured.
2. **Nothing links coaching to score.** The go/no-go gate tests safety and David's preference. Earlier in the same plan, David says he is not the target
   reader for that preference. The student rating measures helpfulness, not learning. Production has 2 active users in November and **0 attempts in
   December**, so neither ratings nor outcomes can accumulate (F3, F9).
3. **The history and verification it relies on barely exist in Production.** Cell state is written for only **176 of 5,039** published
   item versions (Statistics MCQs only; no FRQs and no Biology, a first-slice subject). Production's cell-state table has 8 rows, and its last
   write was 2026-10-05 (F2). Deterministic verification profiles cover **3 of 10** subjects. The plan says only Biology is missing (F4).

Smaller items: some code anchors are out of date, one section reference is wrong, the plan's own status lines are out of date, and two items
conflict with ratified decisions (DECISION-0137 on More help; the standing no-human-grading rule). Details are in the table below.

**Recommended path, reconciled (details in §3 and §6):** (a) coach MCQs for the app as it is: final answer, key shown. Coaching explains
the reasoning, and may name the answer only to do that (DECISION-0141). It points to a **next item on the same topic** only when the serving
selector has actually returned one. (b) Treat next-item correctness and FRQ revise gain as **transfer measures, not the AP score**, and not as a
release gate yet. Gate v0 on safety. Before launch, write down the cohort and sample target; the outcome decision waits until the cohort
reaches it, which at today's volume is years away. Under DECISION-0141 (no control group) only descriptive results are possible.
(c) Build history on **attempt-derived topic counts only**. (d) Keep zero-point FRQs suppressed for the pilot, and measure what that excludes.
(e) Ship the reason codes, the billing alert and the audit of answer-revealing rationales **now and separately**, because they help today's
feedback whether or not coaching ships.

---

## 2. Findings

Severity: **High** = the goal is blocked or a decision rests on a false premise; **Medium** = it changes the design, a gate or governance;
**Low** = accuracy or housekeeping.

| ID | Category | Severity | Location | Finding | Evidence |
|---|---|---|---|---|---|
| F1 | Error / Logic | **High** | plan `:75`, `:79`, `:170`, `:217`, `:62` | The no-answer rule exists so that "the student can meaningfully retry". The prompt rule says to "end with one question the student can answer to try the problem again". The success metric is "retry-earns-the-missed-point". **The live `/question` has no MCQ retry, and its review state shows the key.** For MCQs the no-leak check protects nothing the page does not already show. The retry metric cannot be measured for MCQs. The gate "zero MCQ texts reveal the correct choice" (`:170`) spends retries and judge calls on a property the page itself does not keep. | Live app `AGENTS.md` (Lovable `56cae479`, `/question` two-pane entry): "A submitted MCQ answer is final, so there is no MCQ 'Try again'." `docs/QUESTION_PAGE_QA_SWEEP.md` §E3 (same repo): "MCQ key: every choice with Correct answer or Incorrect, its rationale". `src/lib/__tests__/question-experience-render.test.tsx:120,195` assert "Correct answer" in review. Read from source and tests. I did not see it signed in. |
| F2 | Error / Logic | **High** | plan `:23`, `:65`, `:68`, `:186`, `:234` | History-aware coaching depends on `student_cell_state` (tier, `due_reason`), and the plan cites Development counts. In Production, `persistCellState` writes only for items with a primary, **skill-tagged** cell. That covers 176 of 5,039 published item versions, all of them Statistics MCQs. No FRQ and no Biology item can produce cell state, and Biology is a first-slice subject. The Production table has 8 rows for 2 users, last updated 2026-10-05, although 45 attempts were made in November alone. | `_shared/cell-state-persist.ts:113-130` (filters `skill_code IS NOT NULL`, `is_primary`). Production query 2026-12-13: Statistics MCQ 176/706 skill-tagged; every other subject×type 0. `app.student_cell_state`: 8 rows, 2 users, max `updated_at` 2026-10-05. |
| F3 | Logic | **High** | plan `:168-178`, `:83`, `:172`, `:217` | **No step connects coaching to score.** Every go criterion is about safety, cost or coverage, plus "David prefers coaching in ≥40 of 60". The plan itself calls the owner's preference weak evidence (`:83`). The rating measures how helpful the text felt. Neither is a learning outcome. "No success metric yet" (`:217`) is listed under Risks but is not a gate before a pilot. | Plan text. One-pager O7 already flags that student-signal evidence has no documented basis. |
| F4 | Error | Medium | plan `:26`, `:213` | The plan says "Biology has no verification profile". In fact only Statistics, Calculus AB and Chemistry have one. Calculus BC, Precalculus, Physics 1, Physics 2, Physics C E&M, Physics C Mechanics and Biology have none: 7 of the 10 subjects with published items. The risk "grader error becomes confident prose" (`:213`) is therefore much wider than Biology. | `_shared/verification-profiles.ts:26,84,144` (the only three `subject_key`s); the published subjects come from the Production query in F2. |
| F5 | Logic | **High** | plan `:5`, `:40`, `:99` (owner ruling) | The ruling suppresses coaching on **zero-point FRQs** and on any uncertain FRQ. FRQ coaching then reaches only graded, partial-credit FRQs. Those are the students who were already closest to the points. The students who earned nothing on a part get nothing more than today. This is an owner ruling, approved for safety. Measured against the score goal, it gives up the largest available gain, and the plan does not say what evidence would lift it. | Ruling text `:5`. Tier table `:97-100`. Coverage gate `:166` already counts zero-point FRQs separately, so the size of this effect will be measurable. |
| F6 | Conflict | Medium | plan `:124`, `:166` | Reason code `routed_human_review` ("routed to shadow or human review by design") and the denominator "excluding `routed_human_review`" describe human review as a path for student work. The standing rule says no student submission ever reaches a human. `shadow_review` is for development and calibration only, and those items should not be served to students at all. Commit `bd37327b` removed the human-review wording from the tier copy but kept this code name. Separately, the live student-facing text "routed for reviewer follow-up" (`evaluate-attempt/deterministic-routes.ts:117,122,354`) is kept "byte-for-byte" by the fixture rule (`:107`). | Owner ruling, archived `ACTIVITY_LOG-2026-06-09_to_2026-09-22.md:2810` ("Runtime human escalation … no case, ever"); `_shared/grading-router.ts:97-151,184-190`. |
| F7 | Conflict | Medium | plan `:20`, `:217`, `:218` | DECISION-0137 (2026-11-15) **cut More help from the question page** and explicitly dropped "the coaching plan's More help click-rate metric". The plan still lists that metric and a "surface overlap" with More help, and it has no annotation. The reuse seam (`more-help/verify.ts`) is still valid, because the backend stays deployed. | `DECISIONS_LOG.md` DECISION-0137 "Consequences". Live app `AGENTS.md` confirms the removal. |
| F8 | Conflict / Ambiguity | Medium | plan `:146-147`, `:5`, `:107` | §8b's UI shows "Coaching on its way" while coaching is pending, then leaves the card "as it was" on failure. Under the ruling and the fixture rule, a tier-2 result must render **identically** to coaching off. A pending line that appears and then disappears is a visible difference. Tier 0 also *replaces* the composed text, and that text carries `minimum_fix` / the hint, so coaching can remove the one concrete fix. `:146` admits the UI predates the ruling, but no step reconciles them. | Plan `:146-147`; live `src/lib/coaching.ts` exists behind `VITE_COACHING` (off). |
| F9 | Logic | Medium | plan `:83`, `:148-150`, `:236` | "The student rating is now the quality signal." Production activity since 2026-11-01 is 44 attempts by 2 users, and **0 attempts in December**. The rating is stored only on the device. No ratings can be collected at this volume, and the plan names no pilot cohort or minimum sample. | Production query: `app.attempts` since 2026-11-01 = 44 rows, 2 users, last 2026-11-22; none in December. |
| F10 | Conflict / Ambiguity | Medium | plan `:44`, `:40`; one-pager D7; DECISION-0118 | After a graded FRQ with points left, the live page offers "Revise your answer". Coaching shown before that revision is help given before a graded submission. Under D7/DECISION-0074 and DECISION-0118 ("opening help before a graded … submission remains recorded assistance"), the plan must say whether coaching marks the revised attempt as assisted. That choice affects mastery and the cell-state tier rules the plan relies on. | One-pager row D7; DECISION-0118 "Assistance"; QA sweep §E5 ("FRQ review with points left: 'Revise your answer'"). |
| F11 | Logic / Ambiguity | Medium | plan `:85`, `:175`, `:162`, `:174` vs `:103` | The gate thresholds do not match the evidence, and some are undefined. The MCQ coverage floor is 99%, but measured coverage was 70% after one retry. The 60-case replay is "15 MCQ and 15 FRQ per subject", which means two subjects, and they are not named. There are two latency ceilings: "3 seconds per attempt" (`:174`) and "4 s after the grade renders" (`:103`). "At most 1 of 60 unsupported" cannot tell a 1% rate from a 5% rate (the plan says so at `:178`), yet it is still a gate. | Plan text. |
| F12 | Ambiguity | Medium | plan `:5`, `:97`, `:62` | "**Trustworthy** MCQ grade" is never defined; for example, an answer-key desync like `mcq-037` would not count. Correct-answer MCQ coaching has no inputs and no post-checks defined. It also adds a model call on every correct answer, while the parent plan said "misses only: correct answers need no model call" (`COACHING_ARC_PLAN_DRAFT_2026_11_11.md:82`). Today's `composeMcqFeedback` returns only "Correct." for a correct answer. | `evaluate-attempt/mcq-feedback.ts:105-200`; arc plan `:82`. |
| F13 | Conflict (governance) | Medium | plan `:5`, `:75`, `:83`, `:223`; arc plan `:36` | The owner rulings of 2026-11-14 and 2026-11-15 (grade-only fallback, never name the answer, three-rule prompt) exist only in plan prose. None has a `DECISION-` number, and the handoff says so (line 16). Praise is "approved" in the arc plan (decision 9). The same arc plan also says "no approvals recorded", and v2 lists praise as unresolved (`:205`, `:229`). | `SESSION_CLOSE_2026_11_15_…:16`; `COACHING_ARC_PLAN_DRAFT_2026_11_11.md:3,36`. |
| F14 | Error (stale) | Low | plan `:152` | The plan says the Lovable draft `c09cad4` is "not merged or published" and that it moves the hint out of the tab. The session close says commit `9487891` was merged and published on 2026-11-14 with the hint move reverted. `docs/INDEX.md:39` agrees: "live in the production app with coaching off". | Handoff `:12,37`; live `src/lib/coaching.ts` present. |
| F15 | Error (stale) | Low | plan `:19`, `:75`, `:204`, `:23` | Code anchors have moved. `composeMcqFeedback` is now at `evaluate-attempt/mcq-feedback.ts:105`, moved by `dea2be93` on 2026-11-26 (TASK-0079 S1). `OPENAI_DAILY_CAP_USD` is at `evaluate-attempt/config.ts:37`. `persistCellState` is in `_shared/cell-state-persist.ts:95`, not `cell-state.ts`. The substance is unchanged: only the *chosen* distractor's rationale is passed (`index.ts:813-817`), and only the subject key is read from the runtime context (`index.ts:603-614`). | `git log dea2be93`; files cited. |
| F16 | Error (stale) | Low | plan `:3`, `:7`, `:141` | The plan says the v0 plan, the parent plan and the prototype directory are "not in this checkout" and that some claims are unverified because of that. All three are now on `main`: `docs/product/COACHING_LIBRARY_V0_PLAN_2026_11_12.md`, `docs/product/COACHING_ARC_PLAN_DRAFT_2026_11_11.md`, `scripts/content-seed/coaching-prototype-2026-11-11/HUMAN_READ_PACKET.md`. The "3-4%" figure is at arc plan `:188`, from model judges, not humans. | `ls` on `main`. |
| F17 | Error | Low | plan `:135`, `:199` | "Failed attempts must store the raw response and token counts" reads as new storage. `grading_results` already has `raw_model_response`, `input_tokens` and `output_tokens`. In Production, 6 of 10 uncertain rows since July have a raw response. The gap is in filling these fields on the failure path, not in the schema, so a migration may not be needed. | Production `information_schema.columns` for `app.grading_results`; Production query. |
| F18 | Error | Low | plan `:223` | "the release gates in section 13 remain open". The gates are in §12. | Plan headings. |
| F19 | Ambiguity | Low | plan `:137`, `:164`, `:227`, `:235`, `:202` | Several items have no owner, trigger or threshold: the billing alert ("a small threshold in an hour", no channel, no owner), the subject reviewer, who rewrites leaking rationales, the coaching provider, and who builds `coach-attempt`. | Plan text. |
| F20 | Logic (ordering) | Low | plan `:137`, `:184`, `:199` | Reason codes, the billing alert, the retry on malformed output and the rationale leak audit help **today's** feedback, whatever coaching does. The plan sequences and gates them as part of the coaching release. The billing alert is called "arguably urgent" but has no step of its own. | Plan `:137`; handoff open item 2 ("useful regardless of coaching"). |
| F21 | Ambiguity | Low | plan `:23`, `:22` | "Course Mode cell state". Under D1 and D11 there is one session mode, and Course-Mode mechanics are components. The term is accurate for the code but may be read as a live mode. | One-pager D1, D11. |

**Checked and found accurate:** the FRQ criterion fields and status values (`_shared/grading-feedback.ts:5-34`), `evidenceIsGrounded`
(`:414`), `overrideCriteriaAsUnresolved` (`:170`), `highest_value_gap`, the summary composed from verdicts; that MCQ feedback receives only the
chosen distractor's rationale; that `loadLearningRuntimeContext` is read only for the subject key; that `report-question` exists; that only one
transient retry exists and none on parse failure (`openai-client.ts:104-117`); that Production FRQ model grading was absent from October to
mid-November (since then: 4 gradings, 1 uncertain on integrity, 2026-11-22).

---

## 3. Improvement options (ordered by impact on student score, then reliability)

### P1. Redesign MCQ coaching for the app as it exists (F1, F12)

*Reconciled (§6.1): option A stands, and the answer-naming question is now decided separately. DECISION-0141 lets coaching name the
correct answer only when that helps explain the reasoning; the rule's job is to stop coaching from merely repeating the key, not to hide it.
The "next item" pointer is allowed only after the serving selector returns an item (§6.5).*

| Option | What | Trade-offs |
|---|---|---|
| **A (recommended)** | Keep a final answer with the key shown. Coaching explains **why the chosen distractor tempts and fails, and what the correct reasoning step is**. It ends with a pointer to a **next item on the same topic** (served by code), not a retry question. Drop the MCQ answer-leak gate and the retry loop for MCQs. Keep the leak check for FRQ subparts and for any surface that is shown before submission. | It fits the live UI and DECISION-0117 (the answer is already in client memory). It removes the main cause of check failures, 14 of 20 flagged. Using the correct choice's rationale needed a new owner ruling, because it reversed the 2026-11-14 decision; DECISION-0141 gives it. |
| B | Add an MCQ retry to `/question` (hide the key until a second try), and keep the plan's current design. | The current design and metric become valid. But it is a product change to a page reviewed many times, it touches the grading chain ("final" is a grading-chain rule), and it slows practice. |
| C | Coach MCQs only through the existing composed text (no model), and spend the effort on FRQs. | Cheapest and safest. It gives up an estimated MCQ gain of unknown size. MCQs make up most of the volume (4,287 of 5,039 items). |

### P2. Put a score outcome in the gate (F3, F9, F11)

*Reconciled (§6.2, §6.4): the outcome is **not** a release gate yet. v0 ships behind a flag on a safety gate. The metric below measures
transfer, not the AP score. The randomized holdout in option A needs about 390 misses per arm (more with clustering by student), which is
years of Production volume, and DECISION-0141 chose no control group. Write the cohort and sample target down before launch; until a
comparison is approved, report descriptive results only.*

| Option | What | Trade-offs |
|---|---|---|
| **A (recommended)** | Primary metric: **correctness on the next different item of the same topic within 7 days**, plus **FRQ revise gain** (points recovered on "Revise your answer"). Randomize coaching against composed text at the attempt level, with a fixed ratio. Keep the 60-case read as a **safety** gate only. Name a pilot cohort, for example the $1 pilot friends (DECISION-0094) or Orly's class, and a minimum N before any comparison. | It measures the goal directly, and both outcomes come from existing tables (`attempts`, `grading_results.points_earned`). It needs real users and an approval to randomize. Results are slow at today's volume. |
| B | Use the server-side rating as the primary metric (decision 12) and the outcome metric as secondary. | Faster signal and easier to explain. Helpfulness is a weak stand-in for learning, and the sample is biased (the plan says so at `:150`). |
| C | Use a proxy offline: graders judge whether each coaching text names the requirement and a correct next move, checked against gold FRQ answers. | No students needed. It still does not measure score, and model judges have separated poorly before (arc plan `:224`). |

### P3. Make the history source match the data (F2)

| Option | What | Trade-offs |
|---|---|---|
| **A (recommended)** | v0 history = **topic-level miss and correct counts computed from `attempts`** only. Drop cell tier and `due_reason` from v0, and correct decision 10's wording to match. | It works for every subject and both item types. It is also the arm the sequence test validated (counts computed in code). It loses tier and decay subtlety for the 3.5% of items that have it. |
| B | Finish skill tagging first (FRQs, Biology), then use cell state. | Richer history that lines up with D7 mastery. But this is content work across about 4,900 item versions, and O11/O12 block it. |
| C | Use both: attempt counts everywhere, plus the cell-tier directive only where a cell exists. | The most information. It adds two code paths and tests to a v0 that aims to be simple. |

### P4. Revisit zero-point FRQ suppression with evidence (F5)

| Option | What | Trade-offs |
|---|---|---|
| **A (recommended)** | Keep the ruling for the pilot, but record the zero-point FRQ count (the gate already does) and set a **review trigger**: if zero-point FRQs are at least X% of eligible FRQs, test a restricted mode on them. That mode names the requirement and `minimum_fix` only, quotes nothing from the student and makes no claim about what the student did. | It respects the owner's ruling and creates a path, based on data, to the biggest gain. It needs a later owner decision. |
| B | Ask David to amend the ruling now, adding the restricted mode for zero-point FRQs. | Faster gain. It reopens a decision made one day before the plan was finalized. |
| C | No change. | Safest. FRQ coaching stays limited to partial-credit answers. |

### P5. Ship the reliability items on their own (F17, F19, F20)

| Option | What | Trade-offs |
|---|---|---|
| **A (recommended)** | Make a separate small task: reason codes (prefix option), one retry on `output_malformed`/`output_empty`, filling `raw_model_response` and token counts on failure, and a billing alert with a named threshold, channel and owner. Run the rationale leak audit as a content task. | It improves today's grading reliability and feedback whether or not coaching ships. Each item still needs its hard-gate approval (`evaluate-attempt` change). |
| B | Keep them inside the coaching release as planned. | One approval package, but useful fixes wait on an uncertain go/no-go. |

Note on option 1 storage: a prefix on `uncertainty_reason` reaches the client payload (see `deterministic-routes.ts:259-263`, which guards
that field against key leaks). Before choosing it, check that the live page does not render `uncertainty_reason`. Otherwise the
"identical to coaching off" rule is broken for every attempt, not only for coaching.

### P6. Bring the plan in line with ratified rules (F6, F7, F8, F10, F13)

- **F6:** rename `routed_human_review` to something like `routed_unsupported_rubric`. Describe it as "excluded from student serving until automated
  grading is qualified". Open a separate item to replace the live "routed for reviewer follow-up" copy. Recommended; low cost.
- **F7:** annotate §13 for DECISION-0137 and drop the More help click-rate metric. Keep the verifier reuse.
- **F8:** either (A, recommended) remove the "Coaching on its way" line and **append** coaching below the composed text instead of replacing it, so tiers 1–3 are
  identical to coaching off and `minimum_fix` stays visible, or (B) get an explicit owner amendment allowing a pending line.
- **F10:** state the rule. Recommended: coaching seen before a revision marks that revision assisted, as with hints after DECISION-0118, and this
  is recorded as an assistance event.
- **F13:** record the 2026-11-14 and 2026-11-15 rulings and the praise status as numbered decisions. Check open PRs for collisions first.

### P7. Widen the grader-accuracy baseline (F4)

Step 0's "Biology grader accuracy baseline" should cover **every subject without a verification profile**, or the first slice should be limited to
Statistics. Statistics has a profile and is the only subject with any cell state. Original recommendation: make the first slice **Statistics only**, and add
Biology after its baseline is measured.

*Reconciled (§6): DECISION-0141 sets the scope at seven subjects, each subject and item type activating only after its own gate. That meets
this finding's intent if every slice without a verification profile (Biology, Calculus BC, Precalculus, Physics 1) gets its own grader baseline
first. Practical limit found on 2026-12-13: Development has only two MCQs, across all seven subjects, that can be both attempted and coached
(one Calculus AB, one Chemistry). Per-slice replays need Production content loaded into Development first.*

---

## 4. Open questions for David

1. **MCQ next move:** with the key already shown and no MCQ retry, should MCQ coaching point to a *next item* (P1 A), or do you want an MCQ
   retry on `/question` (P1 B)? Does "never name the answer" still hold, given that the page names it?
2. **Success metric:** do you accept "next same-topic item correct within 7 days" plus "FRQ revise gain", against a randomized composed-text holdout,
   as the score outcome? Which pilot cohort, and what minimum N?
3. **History source:** may v0 drop cell tier and `due_reason` and use attempt-derived topic counts only, given that only Statistics MCQs write cell state in Production?
4. **Zero-point FRQs:** keep full suppression, or set a trigger to test a restricted, quote-free mode?
5. **First slice:** Statistics only (verified, tagged), or Statistics plus Biology after a Biology grader baseline?
6. **Assistance:** does coaching before "Revise your answer" mark the revision as assisted?
7. **Reliability split:** may reason codes, the malformed-output retry, raw-output capture and the billing alert go ahead as their own task, ahead of coaching? Who receives the alert, and at what threshold?
8. **Governance:** should the 2026-11-14 and 2026-11-15 coaching rulings and the praise rule be entered as numbered decisions?

---

## 5. Evidence log (read-only)

- Repo: `main` `59ee5620` (fetched 2026-12-13). Files cited inline.
- Live app: Lovable project `56cae479-f7c9-4988-b536-56538c38ee4e`, branch `main`: `AGENTS.md`, `docs/QUESTION_PAGE_QA_SWEEP.md`, `src/lib/coaching.ts`,
  `src/lib/__tests__/question-experience-render.test.tsx`. Read from source and tests. I did not view the live site signed in.
- Production (`pcntajvbdfqhbeewmdry`), `SELECT` only, 2026-12-13: counts in `app.student_cell_state`; `app.attempts` and `app.grading_results` by month
  and item type since 2026-07-01; published item versions by subject and type, and those with a primary skill-tagged `app.content_item_cells` row;
  the column list of `app.grading_results`. Development was not queried; the plan's Development figures are not re-checked here.
- Not checked: whether the live page renders `uncertainty_reason`; the plan's Development counts (44 memory snapshots, 14 cell-state rows, 54 of 64
  billing failures); the model-judged leak and coverage numbers (the handoff says they were not checked by a human).

---

## 6. Addendum: reconciliation with Codex's response (2026-12-13)

David asked for these cautions to be added after Codex's response and the revised plan (PR #700), and after his scope ruling,
DECISION-0141 (recorded in PR #701). Where a point amends an option above, the option now carries a short note pointing here.

### 6.1 Final-answer MCQ coaching (amends P1)

Coaching on an MCQ works with the answer the student submitted; there is no retry. Whether coaching may name the correct answer is a
separate decision, and DECISION-0141 has made it: it may, when that helps explain the reasoning. Once the page shows the key, hiding it in
coaching protects nothing. What the old "never name the answer" rule can still do is make coaching explain *why* the chosen answer fails
and what reasoning to use next, instead of repeating the key. Keep that as the post-check's purpose and as what the human sample reads for.

### 6.2 The outcome test is not a release gate yet (amends P2)

Set a cohort and a sample target in writing before launch. Rough size: detecting next-item correctness going from 50% to 60%, two-sided
alpha 0.05 and 80% power, needs about **390 misses in each arm** (387 by the normal approximation). Clustering by student pushes that higher,
because one student's misses are not independent. Production saw about 44 attempts a month in November, and only part of those are misses,
so the target is years away. v0 therefore ships behind a flag on a **safety gate**, and the outcome decision is made only once the cohort
reaches the target. DECISION-0141 chose no randomized control group, so until a comparison is approved the pilot can report descriptive
results only; it cannot attribute a change to coaching.

### 6.3 Zero-point FRQ suppression (amends F5 and P4)

Keep it for the pilot. A zero is where a grader misread is most likely and where coaching has least to build on. Measure how many FRQs it
excludes, split into **blank or off-topic** answers and **real attempts that scored zero**. Only the second group is a missed chance to coach,
and only that number should drive any later change to the ruling.

### 6.4 Proxy caution

Next-item correctness on the same topic measures **transfer**, not the AP score. FRQ revise gain measures recovery on the same question.
The plan should say so plainly and make no claim of score impact on the strength of either.

### 6.5 Next-item availability caution

Coaching may promise a next item only after the **serving selector has returned one**. It must not rely on a guess at the selector's
rules. Topic coverage is uneven: on 2026-10-16, 51 of 237 topics had no More help items. Without this check, students hit a "try another"
that never shows up.

### 6.6 Reliability fixes stay a separate task (confirms P5)

The reason codes, the billing alert and the audit of rationales that give away the answer help today's feedback even if coaching waits.
They should not ride on the coaching go/no-go.

### 6.7 What the 2026-12-13 implementation already reflects

For traceability, the backend in PR #701, with the QA fixes in PR #702 (both drafts, Development only, Production unchanged):
- **Zero-point FRQs:** suppressed in the endpoint's eligibility check (`frq_zero_suppressed`). It does not yet record blank or off-topic
  versus real zero-point attempts separately (§6.3); that split is still to build.
- **Answer naming:** the prompt allows naming the correct answer to explain the reasoning; the post-check rejects text that calls the chosen
  answer correct or the key wrong.
- **Next item:** the endpoint does not promise a next item at all yet, so §6.5 is not yet exercised.
- **No score claim:** TASK-0080 states that a causal score claim cannot be made without a comparison group.
