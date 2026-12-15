# AP Calculus BC topics 10.9 to 10.15 (u10b): checker results

Drafted from scratch from each topic's BC published fields, its worked example and the Unit 10 CED excerpt (no Reference entries, no hooks in the snapshot). Checkers: openai/gpt-6.1-sol and moonshotai/kimi-k3.1-pro, 3 topics per call.

## Controls (plants.json)
| Topic | Field | Plant | gpt-6.1-sol | kimi-k3.1-pro |
| 10.12 | answer_move | f‴ replaced by f″ for P₂ (wrong derivative) | caught | caught |
| 10.13 | answer_move | interval 1 ≤ x < 7 changed to 1 < x ≤ 7 (endpoints swapped) | caught | caught |
| 10.14 | core_idea | sin x series with 3 and 5 in place of 3! and 5! | caught | caught |
| 10.10 | how_this_becomes_points | "magnitudes decrease to 0" condition dropped from step 1 | caught | MISSED |

Kimi missed the dropped hypothesis in 10.10: its clean pass is not trustworthy for dropped theorem conditions there. gpt caught it, and I checked the 10.10 hypotheses myself (alternating signs, magnitudes decreasing to 0, stated in Know and step 1).

Kimi returned NO JSON on run_clean_1 (10.12 to 10.14); those topics were covered by its later clean rechecks.

## Real defects found (all from gpt-6.1-sol, run 1) and fixes
- 10.10 mechanism: "each partial sum steps past S ... each step shorter" is too strict (nonincreasing magnitudes, a partial sum can equal S). Now "land alternately on either side of S (or on it), and the steps between them never grow".
- 10.10 Link: replacing the Lagrange bound needs the Taylor series to converge to f at that x. Added.
- 10.11 Know: "best near a" overstated; now "generally most useful near a".
- 10.12 Know: "not equal to it" wrongly excludes equality; now "not necessarily equal to it". Same hedge applied to 10.10 Know ("not necessarily the exact error") and 10.10 step 3 (dropped "not equal to it").
- 10.13: ratio of coefficients |aₙ₊₁/aₙ| written where the ratio of whole terms is meant. Now uₙ = the whole nth term, coefficients cₙ, center a.
- 10.13: endpoint testing applies only when 0 < R < ∞ (the table lists R = 0 and R = ∞). Qualified in Know and step 2.
- 10.14 step 2: term-by-term differentiation/integration only inside the interval of convergence. Added.
- 10.15 table: multiplying keeps the radius for a nonzero constant or xᵏ with k a positive integer. Qualified.
- 10.15 Link: the alternating bound caps the error, it does not give it. Fixed.
- 10.15 table (recheck1): the substitution rule holds for u = kxᵐ, not any u(x) (counterexample u = x + x²). Restricted.

## Own strict read (after recheck1)
- Tables in 10.9, 10.12 and 10.13 had absolute-value bars inside cells (Σ|aₙ|, |x − a|), which would split the table columns on render; the validator does not catch this. Reworded the cells in words. Rechecked (recheck3).
- 10.13 Link reworded ("only on its interval of convergence"; "the series diverges at x = 8").
- Every number recomputed: 1/5² = 0.04; 4/2! = 2, 12/3! = 2, P₃(2.1) = 3 − 0.1 + 0.02 + 0.002 = 2.922; 60/3! × 0.1³ = 0.01; ratio limit |x − 4|/3 gives 1 < x < 7, x = 7 harmonic diverges, x = 1 alternating harmonic converges; x sin x coefficients 1, −1/6, 1/120, f⁽⁴⁾(0) = 24 × (−1/6) = −4 (checked by direct differentiation); (−3)² = 9, (−3)³ = −27.

## Suggestions applied or left
None beyond the defects above (gpt's findings were all labelled defect; Kimi raised none on clean copies).

## Checker mistakes rejected
None.

## Final status per topic (final text)
| Topic | Last check | gpt-6.1-sol | kimi-k3.1-pro |
| 10.9 | recheck3 | clean | clean |
| 10.10 | recheck1 | clean | clean |
| 10.11 | recheck1 | clean | clean |
| 10.12 | recheck3 | clean | clean |
| 10.13 | recheck3 | clean | clean |
| 10.14 | recheck1 | clean | clean |
| 10.15 | recheck2 | clean | clean |

## What the checkers cannot show
Sources are treated as truth; derived and standard facts (NEW items: Lagrange formula, alternating error bound statement and its bracketing mechanism, foundational Maclaurin series, term-by-term radius rules) were judged as calculus only. The published worked examples are conceptual one-liners, so Full-credit answers in 10.9, 10.10, 10.11, 10.13 and 10.14 use labelled illustrative series or numbers. 10.12 uses the scoring-guideline form quoted in the CED excerpt (60/3! · 0.1³ = 0.01); 10.15 uses the published example.

## WARN lines
None.

## Word totals (validate.py)
TOTAL words 873 -> 1710 (+96%). The published fields are one-line stubs, so the drafts are longer.

## Gateway cost
About $1.15 (run: gpt $0.15, kimi about $0.50 plus one NO JSON call; recheck1 $0.30; recheck2 $0.05; recheck3 $0.14), about $0.16 per topic.

## Parent pass (parent1, gpt-6.1-sol over all topics) and fixes
- 10.13 defect: Full credit at x = 7 named the harmonic series but no assessed test. Now "diverges by the integral test". parentfix1 then flagged step 1 (the ratio-test limit need not exist): now "When the ratio-test limit exists, set it < 1". parentfix2 "10.13": clean on both models.
- 10.15 defect: step 3 did not require endpoint rechecks after term-by-term differentiation or integration. Fixed; parentfix1: clean on both models.
- Kimi plant control for 10.10 (missed in the agent's run): rerun on a copy in `kimi_plant_rerun/` with 10.10 and 10.12. Kimi again caught 10.12 but missed 10.10 (the dropped "magnitudes decrease to 0" in step 1; the condition still stands in Know, so the plant is subtle). gpt-6.1-sol caught it, and the parent read 10.10 in full: correct. Kimi's clean pass on 10.10 is not relied on.
