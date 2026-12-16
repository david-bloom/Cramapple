# AP Statistics, Cheat Sheet v3 drafts: summary and decisions (2026-12-15)

Status: DRAFTS FOR REVIEW. Nothing has been written to Development or Production. Nothing has been rendered, and no human has read the drafts.

All 55 published AP Statistics topics were drafted under `docs/product/CHEAT_SHEET_GUIDELINES_2026_11_21.md` by seven subagents working from `../cheat-sheet-v3-tools/AGENT_BRIEF.md` (AP Statistics notes). The folders are:

| Folder | Topics |
|---|---|
| `u1a` | 1.1-1.7 |
| `u1b` | 1.8-1.13 |
| `u2` | 2.1-2.12 |
| `u3a` | 3.1-3.8 |
| `u3b` | 3.9-3.15 |
| `u4` | 4.1-4.10 |
| `u5` | 5.1-5.5 |

Each folder holds:
- `source_snapshot.json`: a read-only SELECT of Production taken 2026-12-15 through the Supabase connector, with each row's md5 for a later apply guard;
- `proposed.json`, `DRAFTS.md`, `CHECKER_RESULTS.md`, `plants.json` and `check_out/`.

Snapshot check: the parent recomputed all 55 explainer md5s, 10 worked-example md5s (spot-checked) and the Reference aggregates for Units 1-3 (80/42/60 entries). All match Production. Units 4 and 5 have no Reference entries.

The topic set matches the 2026-27 CED (13, 12, 15, 10 and 5 topics in Units 1-5). The CED excerpts were not cut at the 16,000-character cap.

**Placeholder topics: 0.** Every worked example is real, and every `practice_bridge` is a distinct line.

## What was checked
- **Validator:** 0 problems and 0 WARN in all seven folders.
- **Controls:** 28 planted defects, 4 per folder.
  - gpt-6.1-sol caught all 28.
  - kimi-k3.1-pro caught all 28, but two of its planted calls returned NO JSON and had to be rerun on copies:
    - `u2/kimi_plant_rerun/` (2.10 and 2.11);
    - `u4/kimi_plant_rerun/` (4.1 and 4.8).
  - The 4.8 rerun's clean call also found a real defect: 4.8 Full credit stated "μ₁ > μ₂" as a certainty. It was fixed.
- **Agents' own runs:** both models ran on clean and planted copies, then arbitration, rechecks, and each agent's own strict read. Every agent ended with every topic clean on both models.
  - Exception: on 3.6, Kimi keeps flagging "p-value ≤ α → reject H₀" because the published `wsu` says "less than α". The CED and the Reference entry say ≤, so ≤ was kept.
- **Parent's independent pass:** gpt-6.1-sol checked the final text of all 55 topics. It found 2 defects the agents had passed:
  - 2.12: Full credit called a finite simulated dotplot "the sampling distribution". It now says the dotplot "approximates" it.
  - 5.2: the Link said a residual plot "settles" linearity. It now says "helps assess".
  - Two suggestions were applied:
    - 4.3 "no evidence against the claim" became "no convincing evidence".
    - 4.5 now names the population, not "these batteries".
  - All four topics, plus 4.8, were rechecked clean by both models (`parentfix1`).
- **Parent spot checks:**
  - Recomputed:
    - 4.5: t = 0.703, df 39, two-sided p ≈ 0.49.
    - 3.13: pooled SE = 0.09415.
    - 3.7: two-sided p = 0.1096.
    - 3.2: SD = 0.0178.
  - Scanned every draft for exam statistics, reader-report claims, and the topics the 2026-27 CED removes (chi-square goodness-of-fit, combining random variables, geometric distributions, slope inference). None are present, except 3.14, which tells students goodness-of-fit is not in the course.
- **Hooks:** "SOCS" on 1.6 and 1.7, and "z = (value − mean) ÷ standard deviation" on 1.9, copied verbatim. No `quick_take`.
- **Cost:** about $11.9 for the agents (as reported; a few Kimi calls returned NO JSON and printed no cost), plus about $0.9 for the parent pass, reruns and fixes. About $12.8 in all, or $0.23 a topic: above the $0.10-0.15 guide. Kimi made up about 80% of the agents' spend.

## Length
| Folder | Topics | Now | Drafted | Change |
|---|---|---|---|---|
| 1.1-1.7 | 7 | 1,676 | 1,474 | -12% |
| 1.8-1.13 | 6 | 1,441 | 1,419 | -2% |
| 2 | 12 | 3,182 | 2,566 | -19% |
| 3.1-3.8 | 8 | 2,012 | 1,961 | -3% |
| 3.9-3.15 | 7 | 1,642 | 1,845 | +12% |
| 4 | 10 | 2,266 | 2,369 | +5% |
| 5 | 5 | 1,115 | 1,064 | -5% |
| All | 55 | 13,334 | 12,698 | -5% |

The live Statistics text was already moderate in length, so the change is small. Most of the added words in Unit 3.9-3.15 and Unit 4 are conditions (random, 10%, large counts or shape) that the published Score answers skipped and that readers score.

## The biggest finding: published answers skip the conditions step
Many published worked answers in Units 3 and 4 go straight to the computation. Examples are 3.9, 3.10, 3.13, 3.15, 4.2, 4.4 and 4.9. In those answers the conditions (random sampling or assignment, 10% when sampling without replacement, large counts or the shape rule) are missing.

The drafts put the conditions back as a numbered step. Several worked questions give no study design, so their Full-credit answers state the conditions as assumptions, with a labelled illustrative α or context where needed (3.6, 3.13, 3.15). This is the main place the drafts go beyond shortening the source, and it needs your review.

## Decisions for David
1. **1.11 and 1.12 look swapped.**
   - 1.11 "Random Sampling" has `wsu`, `hp`, `am` and `cpl` about naming bias types, which the Reference entries assign to 1.12.
   - 1.12 "Potential Problems with Sampling" has a worked example about writing a random-selection procedure.
   - The drafts follow each topic's own worked example, and put the bias types in 1.12's Know.
   - Decide whether 1.12 should get a bias-naming worked example.
2. **Labelled illustrative additions.** Accept or remove:
   - 3.6 context ("later start time", Hₐ: p ≠ 0.5);
   - α = 0.05 in 3.13 and 3.15, and 3.15 treated as one random sample;
   - the 1.7 combined-median numbers;
   - stated random/10% assumptions in 3.2, 3.3, 3.7, 3.9, 3.10 and 3.13.
3. **Contextless worked questions.** In 3.6, 3.7, 3.10, 3.13 and 3.15 the published questions name no population, so a fully contextual conclusion cannot come from the source. Decide whether to add context to those worked examples at the source.
4. **Conflict with the published text:**
   - 3.6: the draft's decision rule "≤ α" disagrees with the published `wsu` ("less than α").
   - 4.5: the draft's p-value of 0.49 disagrees with the published 0.31.
   - If the drafts are applied but those source fields are not corrected, a student sees both versions.

## Source defects in Production (reported, none edited)
Wrong:
- **4.5 worked question:** "p-value is 0.31". With x̄ = 502, s = 18, n = 40 and μ₀ = 500, t ≈ 0.70 with df = 39, so the two-sided p-value is ≈ 0.49 (one-sided ≈ 0.24). The decision does not change.
- **1.6 worked question:** "a right-shifted median line within the box" contradicts the strong answer and the right skew. It should read "a median line closer to Q₁ than to Q₃".
- **1.8 `core`, bullet 2:** the mean-vs-median rule "follows from whichever 1.7 outlier rule built the five-number summary". That is wrong: it follows from skew.
- **3.6 `wsu`:** "reject H0 if the p-value is less than alpha". The CED and the Reference entry say ≤ α.
- **3.13 worked answer:** pooled SE "≈ 0.0942" should be 0.0941; z ≈ 2.12 is unchanged.
- **3.15 `core` and worked answer:** the large-counts threshold of 10 is stated "for proportion and mean procedures". It applies to proportions only. The CED fact pack excerpt for 3.14-3.15 has the same slip.
- **2.11 `core` and worked strong answer:** the unit-conversion error is described with the wrong factor. An unlabelled 2.5 given for a proportion of 0.025 is 100 times too large; the "0.025 reported as 0.25" case is a factor of 10.
- **5.5 worked question:** "predicts adult height from age in months for ages 24 to 60 months". "Adult" is wrong.

Imprecise or overstated (the drafts hedge them):
- 1.1 `core`/`hp`: "earns no points itself".
- 1.4 `core`: "categories have no inherent order" is false for ordinal variables.
- 1.6 `hp`/`cpl`/`am`: "Never call a boxplot symmetric".
- 1.7 worked strong answer: the combined-median claim is too absolute.
- 2.1 `wsu`: "side-by-side bar chart preserves raw counts".
- 2.4 `core`: "exactly 0 ... never happens".
- 2.6 `core`/`am`: "almost never equal".
- 2.7 `wsu`/`am`: independence.
- 2.9 `am`: "never the plain average".
- 3.2 `core`: says p₀ is used "only because the real p is unknown". For a test, p₀ is used because H₀ is assumed true.
- 3.8 `core` and the Reference "Factors that ... increase power": "bigger gap" needs "in the direction of Hₐ".
- 3.10 `wsu`: "as in 3.9".
- 3.12 worked answer: p₂ omits "at this school".
- 4.3 worked strong answer: "no evidence against the claim".
- 4.8 worked strong answer: the difference is stated without its confidence level.
- 4.10 `wsu`: "compares two samples, not two populations".
- 5.3: the reliability claim needs "if the linear model is appropriate".
- Reference "Boxplot" diagram, Whiskers item: "each whisker holds 25%" is true only without outliers.

Exam or scoring claims in student-facing fields. None were carried into the drafts:
- 1.2 `core`: "scored as a category error, not partial credit".
- 1.5 `core`: "2026 released FRQ".
- 1.6 `core`: "the most repeated scoring error".
- 1.7 `hp`: "earns only partial credit".
- 2.7 `core`: cites the 2025 Chief Reader Report.
- 2.9 `core`: "exam-common wrong answer".
- 3.10 `wsu`: "single most common error".
- 3.15 `pb`: "one of the most common".
- 4.3, 4.4, 4.7, 4.9 and 4.10 `hp`: "costs a distinct point", which does not match E/P/I scoring.

## NEW items (standard statistics, not in the topic's published fields)
Listed per folder in each agent's report and `CHECKER_RESULTS.md`. The main ones:
- the p-value definition and the "p-value ≤ α" decision rule, repeated in 3.6, 4.5 and 4.10;
- the p-value table by Hₐ direction (3.13);
- the two-sample joint shape rule (4.7, 4.9);
- σ/√n needs independence, so the 10% condition applies (4.1);
- the empirical-rule tail-split table (2.11, derived from the Reference entry);
- P(X ≥ 1) = 1 − P(X = 0) (2.4);
- E(X) need not be a possible value (2.9);
- z is unitless (1.9);
- the weighted combined mean (1.7);
- the 5.1 Direction row;
- "the check is on expected counts" (3.15).

Every derived number was recomputed by the agent and checked by both models.

## Not done
No human read and no render check (desktop and 375px, question-page modal and topic route). No Development or Production write.

Before any apply:
- the same app changes as Chemistry and Calculus AB (one merged Score card; no recap when `quick_take` is null);
- an approval record;
- a Development rehearsal guarded on the snapshot md5s;
- rollback snapshots;
- an independent read-back.


## Fixes applied (2026-12-16, APPROVAL-0308)
The worked-example and Reference defects in this subject that were still live were fixed in Development and Production; see `scripts/content-seed/source-defect-remediation-2026-12-16/README.md` for the per-subject list and what was left unchanged.
