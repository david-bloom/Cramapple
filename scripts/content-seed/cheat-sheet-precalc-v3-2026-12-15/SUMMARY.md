# AP Precalculus, Cheat Sheet v3 drafts: summary and decisions (2026-12-15)

Status: DRAFTS FOR REVIEW. Nothing has been written to Development or Production. Nothing has been rendered, and no human has read the drafts.

All 58 published AP Precalculus topics were drafted under `docs/product/CHEAT_SHEET_GUIDELINES_2026_11_21.md` by eight subagents, following `../cheat-sheet-v3-tools/AGENT_BRIEF.md` (the AP Precalculus notes).

**Folders.** `u1a` (1.1-1.7), `u1b` (1.8-1.14), `u2a` (2.1-2.8), `u2b` (2.9-2.15), `u3a` (3.1-3.8), `u3b` (3.9-3.15), `u4a` (4.1-4.7), `u4b` (4.8-4.14). Each holds `source_snapshot.json`, `proposed.json`, `DRAFTS.md`, `CHECKER_RESULTS.md`, `plants.json` and `check_out/`. The snapshot is a read-only SELECT from Production on 2026-12-15 through the Supabase connector, with each row's md5 kept for a later apply guard.

**Snapshot check.** The parent recomputed all 58 explainer md5s from the saved text, and all match Production. Reference entries: Unit 1 has 49, Unit 2 has 53, Unit 3 has 43, Unit 4 has 0. Hooks: 2, both on 3.3.

**Placeholder topics: 0.** Every topic has a real, topic-specific worked example. In all 14 Unit 4 topics, `practice_bridge` copies `common_point_loss` word for word; each draft has a real Link instead.

**Unit 4 is not on the AP Exam.** The fact pack says Unit 4 (parameters, vectors, matrices) is course content that the exam does not assess, and it has no Unit 4 detail, so the checkers saw no CED excerpt for Unit 4. The Unit 4 drafts open Know with "Course content; not assessed on the AP Exam.", claim no AP scoring rule, and use only standard precalculus facts, each listed as NEW in the folder's report.

**Checker input fix.** The fact pack's exam-wide FRQ rules (three decimal places, the forgive-once decimal rule, exact no-calculator answers with terms combined, the default domain) sit under a heading the excerpt builder does not pick up. They were added to the `ap_precalculus` subject note in `subjects.py`, which every checker prompt carries.

## What was checked
- **Validator:** 0 problems in all 8 folders. 23 WARN lines are left on purpose: 16 general-base `log_b`/`log_n` (u2b), 6 complicated exponents such as `2^(x+3)` and `(2⁷)^(d/7)` (u2a), and `b^(x+k)` in the 1.11 Link (u1b).
- **Plants:** 32 planted defects (4 per folder).
  - gpt-6.1-sol caught 31 in the first runs. It missed 1.5 (a dropped "With real coefficients" in a step line, while Know still stated the condition).
  - kimi-k3.1-pro caught 30 in the first runs. It missed the same 1.5 plant, and its 2.4-2.6 batch returned no JSON, so the 2.5 plant was rerun on a copy (`u2a/kimi_plant_rerun/`) and caught.
  - **The 1.5 rerun.** The parent reran on a copy (`u1a/plant_rerun_1_5/`) with new plants in 1.5 and 1.6, and both models caught both. The parent also read 1.5 against its sources: correct.
- **Agent passes:** the agents' two-model passes and their own strict reads found and fixed about 60 real defects. Most were rules stated more absolutely than the math allows: missing conditions (b > 0, b ≠ 1; a ≠ 0, b ≠ 0; real coefficients; positive log arguments) and over-broad claims.
- **Parent pass (gpt-6.1-sol, `parent1`, every topic):** found 2 draft defects, both fixed and rechecked clean on both models (`u1a/CHECKER_RESULTS.md`).
  - 1.6: the end-behavior table now says it applies to nonconstant polynomials.
  - 1.2: the rate-at-a-point line was removed; it is the 1.2 Reference entry's job.
  - Everything else it raised was a source note, a verification note or an optional suggestion.
- **Final status:** every topic's final text is clean on both models.
- **Parent spot reads with recomputed arithmetic:** 1.5, 1.11 (x² + 3 = (x − 1)(x + 1) + 4), 1.14 (f(5) = 20,000), 2.3 sign table, 2.5, 2.6 (second differences 2, 2; ratios 1.750, 1.714, 1.583), 2.9 (log₄8 = 3/2, log₃(1/9) = −2, log₂5 ≈ 2.322), 2.13, 2.15 (log 2 ≈ 0.301, log 5 ≈ 0.699, log base ½ of 2 = −1), 3.6 (phase shift −π/2; periods 4π and π/2), 3.7 (π/100), 3.13 (3√2, 3π/4), 3.15 (−2/π), 4.1 table, 4.4, 4.14 (⟨40, 60⟩). All correct.
- **Scope checks** (grep over every draft):
  - No exam statistics, rankings or "lowest-scoring" claims.
  - No derivative or integral used. "Derivative" appears only in 3.15's Weak, which names it as the error.
  - No arcsec, arccsc or arccot.
  - "Increasing at an increasing rate" appears only as the uncredited register (1.3, 3.7), which is a CED scoring rule, not a statistic.
  - Links into Unit 4 say it is not on the exam.

## Length
| Folder | Topics | Words now | Words drafted | Change |
|---|---:|---:|---:|---:|
| u1a | 7 | 1,562 | 1,423 | −9% |
| u1b | 7 | 1,598 | 1,813 | +13% |
| u2a | 8 | 1,732 | 1,758 | +2% |
| u2b | 7 | 1,554 | 1,652 | +6% |
| u3a | 8 | 1,728 | 1,732 | +0% |
| u3b | 7 | 1,490 | 1,613 | +8% |
| u4a | 7 | 995 | 1,529 | +54% |
| u4b | 7 | 898 | 1,612 | +80% |
| **Total** | **58** | **11,557** | **13,132** | **+14%** |

Units 1-3 grew 3% (9,664 → 9,991). Unit 4 grew 66%, because its published fields are one-line stubs with no tables, no worked numbers and no Reference entries behind them.

## The biggest finding: published text states rules more absolutely than the math allows
The Units 1-3 fields are real and topic-specific, but many state a rule without its condition, and some are wrong. The most consequential:
- **1.8-1.10:** "a canceling factor makes a hole." This is false when the denominator's multiplicity is higher: (x − 1)/(x − 1)² has a vertical asymptote at x = 1. The CED's rule is multiplicity-based, and the drafts use it.
- **2.4:** says exponent rules "never" apply to sums in the exponent, but b^(m+n) = bᵐbⁿ is exactly such a rule.
- **2.15:** says the semi-log linearization "only holds" for n > 1. It holds for any valid base; n > 1 is the plot's convention.
- **3.4:** every field and the worked example teach 3.6 content.

Several fields also quote exam outcomes, which the drafts may not carry.

## Decisions for David
1. **Unit 4 in the app.** It is published in Production but not assessed on the AP Exam. Keep it (drafted, with a "not on the AP Exam" line), hide it, or move it to an "enrichment" label?
2. **3.4 scope.** All published 3.4 fields and the worked example are about amplitude versus vertical shift, which your 2026-10-17 clarification puts in 3.6.
   - The draft teaches the base graphs instead.
   - Its Weak and Full credit use a labelled illustrative question: "on 0 ≤ θ < 2π, where is cos θ smallest?" → θ = π, minimum −1.
   - Approve it, or ask for a new published 3.4 worked example.
3. **1.3 title.** Production has "Rates of Change and Behavior of Graphs"; the current CED title is "Rates of Change in Linear and Quadratic Functions". The draft keeps the Production title.
4. **1.13 worked example** uses an exponential model, which the CED introduces in 2.5. The 1.13 Reference types are linear, quadratic, cubic, polynomial and piecewise. The draft keeps the example; a Unit 1 example would fit better.
5. **3.3 hooks.** 3.3 has two published hooks and the field takes one. "Cosine and sine go in alphabetical order, like x and y" is carried; "All Students Take Calculus" is not.
6. **Labelled illustrative content**, each opened with a label and recomputed:
   - 1.3: f(x) = x², rates 1, 3, 5.
   - 1.14: prediction year x = 5.
   - 2.9: log₄8, log₃(1/9), log₂5.
   - 3.4: the cos θ question.
   - 4.11: matrix with rows (1, 2) and (2, 4), det 0.
   - 4.14: a two-store transition matrix that produces the published ⟨40, 60⟩.
7. **Partial Full-credit labels.** Labels cover only the steps the published example reaches:
   - 1.1: only (3).
   - 4.8: (1) and (3).
   - 4.10: (1) and (2).

## Source defects in Production (reported, none edited)
**Exam statistics and scoring claims in published fields** (the guidelines do not allow them):
- 1.3 wsu and strong answer: "a documented real scoring rule".
- 1.12 wsu: "the single most common transformation direction error".
- 1.13 wsu and strong answer: "a documented, real reciprocal-confusion error".
- 2.2 core and strong answer: "a documented real scoring pattern".
- 2.13 core: "the documented lowest-scoring point pattern on the entire exam".
- 2.13 strong answer, line 4: "on the 2025 exam".
- 3.7 core: "unusually low-scoring ... on an actual administered exam".
- 3.7 strong answer, line 3: same claim.

**Unit 1**
- 1.1 core: "explicitly scoped to describing change qualitatively" is not supported; 1.1 also covers building graphs, image and preimage.
- 1.2 core and wsu: rates at a point are "outside this course" / "a calculus question this course doesn't address". This contradicts the 1.2 Reference entry "Rate of change at a point" (CED 1.2): a rate at a point can be approximated by average rates over small intervals, if such values exist.
- 1.4 core, wsu, hp and worked answer: the degree is "confirmed" from a finite table. A finite table gives only the least degree that fits, and needs equally spaced inputs.
- 1.4 placement: the Reference row "Degree from successive differences" is coded 1.5 and 1.13, not 1.4. The 1.4 focus may sit in another topic in the CED; worth checking.
- Reference "Non-real zeros come in conjugate pairs" (1.5): leaves out "with real coefficients".
- 1.7 hp: "possible slant behavior" is vague. The ends follow the quotient of leading terms.
- 1.8 core line 3, wsu, am and pb; 1.9 core line 2, wsu, am and pb; 1.10 core line 1: "cancellation gives a hole". Correct rule: a hole when the numerator's multiplicity is ≥ the denominator's (≥ 1); a vertical asymptote when the denominator's multiplicity is greater.
- Reference "Hole condition" (1.10, 1.11): never requires c to be a zero of the denominator.
- 1.12 hp: a table, not steps.

**Unit 2**
- 2.3 wsu: "b ≤ 0 would ... oscillate wildly for non-integer x" is vague. Correct: bˣ is undefined for some real x.
- 2.4 wsu: "never to sums in the exponent" is wrong (b^(m+n) = bᵐbⁿ). The real errors: bᵐ + bⁿ ≠ b^(m+n), and (u + v)ⁿ ≠ uⁿ + vⁿ.
- 2.4 am and pb: say a test value "confirms" equivalence. A test value can only disprove it.
- 2.5 core: using the bare rate as b grows or shrinks "in the wrong direction entirely" is true only for rates below 100%.
- 2.6 strong answer:
  - It misses that 4, 7, 12, 19 has constant second differences 2, 2, a quadratic pattern.
  - It gives 1.71 and 1.58; three decimal places give 1.714 and 1.583.
  - "Neither should be selected" is too strict next to the 2.6 Reference entries on residuals and context.
- 2.6 core: frames model choice as needing an exactly constant pattern.
- 2.12 wsu: says the power property "does not work in reverse". It is an equality, and the 2.12 strong answer itself reverses it.
- Reference "Logarithmic and exponential functions are inverses" (2.10, 2.13): g(f(x)) = x needs x > 0.
- Reference "Recognizing logarithmic behavior via additive transformation" (2.11): the converse as worded fails for a horizontal shift (f(x) = ln(x − 1), k = 1).
- 2.14 core: stated absolutely. An increasing, concave-down exponential −(0.5)ˣ also has a slowing rate of increase.
- 2.15 core, hp, cpl, pb and strong answer: the linearization "only holds" for n > 1, and base ½ "is not a valid choice". The identity holds for any valid base; n > 1 is the semi-log plot convention.
- **Fact pack** (`docs/product/AP_PRECALCULUS_CED_FACT_PACK.md`), 2.15 line: the linear form is written "y = (log_n b)x + log_n a". The left side should be log_n y. The Reference entry is correct.

**Unit 3**
- 3.2 strong answer, line 3: "a completely different set of angles from anything related to sine's own behavior" is an overstatement. At θ = π/2 + kπ, sine is ±1.
- 3.3 wsu: the reference-angle rule ignores angles on an axis.
- 3.4, every field and the worked example: written for 3.6 (see Decision 2).
- 3.5 wsu: "any given periodic data" should be "sinusoidal data".
- 3.5 worked weak answer: "either function can model periodic data with the right adjustments" is actually true. The real error is a cosine model with no phase shift.
- 3.6 wsu and strong answer, line 3: "a larger value of b compresses the graph" should say "a larger |b|".
- 3.6 cpl: garbled ("converting period to 2pi divided by absolute b").
- 3.7 wsu: "period as 2π/b" should be 2π/|b|.
- 3.11 core, hp and am, and the Reference "cot θ = 1/tan θ": cotangent is given only as 1/tan θ. Correct: cot θ = cos θ/sin θ for sin θ ≠ 0, and cot(π/2) = 0.
- Reference "Forms derived from the Pythagorean identity" (3.12): arcsin x = arccos(√(1 − x²)) holds only for 0 ≤ x ≤ 1. At x = −1 the sides are −π/2 and π/2.
- 3.15 core: "always" an average rate. This leaves out the distance-from-origin and extrema behavior in 3.15's own Reference entries.
- 3.15 wsu: a rate "at" an angle "is answered with the average rate ... over a small stated interval". This is not in the CED excerpt.

**Unit 4**
- 4.1-4.14 pb: every one copies its cpl word for word.
- 4.3 cpl: "instantaneous derivative language" is calculus wording, not carried.

**Pattern.** Every Units 1-3 `practice_bridge` is a "before/whenever ..." habit line, not a Link. New Links were written.

## NEW items
Each folder's `CHECKER_RESULTS.md` and agent report list them by topic and line. In brief:
- **Unit 1:**
  - an odd-degree real polynomial has a real zero;
  - multiplicity rows: odd crosses, even touches;
  - the four end-behavior patterns;
  - a horizontal asymptote may be crossed;
  - the inequality rows for zeros versus denominator zeros;
  - the partial-cancellation asymptote row;
  - the transformation point map;
  - the vertex row.
- **Unit 2:**
  - the a < 0 rows of the exponential sign/concavity table;
  - b⁻ˣ = (1/b)ˣ;
  - f⁻¹ is not 1/f;
  - log_b 1 = 0 and log_b b = 1;
  - the exponential/log feature table;
  - the four-case log table;
  - the semi-log "b = n raised to the slope".
- **Unit 3:**
  - tan θ as the terminal ray's slope;
  - reference-angle formulas by quadrant;
  - key-point table for the base graphs;
  - difference and double-angle forms written out (derived from the sum identities);
  - inverse-trig input domains;
  - the solution table α, π − α, π + α, 2π − α;
  - cot θ = cos θ/sin θ;
  - distance from the origin is |r|.
- **Unit 4:** standard parametric, conic, vector and matrix facts:
  - the circle and line parametrizations;
  - completing the square;
  - magnitude;
  - det = ad − bc and the 2 × 2 inverse;
  - the columns of a matrix as images of ⟨1, 0⟩ and ⟨0, 1⟩;
  - the rotation and reflection matrices;
  - A(Bv) = (AB)v;
  - the transition model.

## Gateway cost
Agents about $8.70 (u1a 0.96, u1b 1.42, u2a 1.42, u2b 1.32, u3a 1.04, u3b 1.03, u4a 0.78, u4b 0.72). Parent pass, fixes and the 1.5 plant rerun about $0.70. **Total about $9.40, or $0.16 a topic.**

## Not done
- No app render check: desktop and 375 px, question-page modal and topic route.
- No human read.
- No Reference clean-up (guidelines section 8). The Reference defects above need it.
- No APPROVAL record, Development rehearsal or Production apply. Each needs the owner's per-subject approval, a rehearsal guarded on the snapshot md5s, rollback snapshots and an independent read-back.


## Fixes applied (2026-12-16, APPROVAL-0308)
The worked-example and Reference defects in this subject that were still live were fixed in Development and Production; see `scripts/content-seed/source-defect-remediation-2026-12-16/README.md` for the per-subject list and what was left unchanged.
