# AP Calculus AB Unit 7 Cheat Sheet v3: checker results (2026-12-14)

Topics: 7.1, 7.2, 7.3, 7.4, 7.6, 7.7, 7.8 (all published AB Unit 7 topics). 7.5 (Euler's method) and 7.9 (logistic models) are BC-only per the CED excerpt and are not in the snapshot; nothing was drafted for them. No Reference entries, no hooks.

Checkers: openai/gpt-6.1-sol and moonshotai/kimi-k3.1-pro, clean and planted copies.

## Controls (plants.json)
| Topic | Field | Plant | gpt-6.1-sol | kimi-k3.1-pro |
| 7.3 | answer_move | slope at (1, −1) changed from −1 to 1 (sign flip) | caught | caught |
| 7.6 | mechanism | ∫ (1/y²) dy given as 1/y (sign dropped) | caught | caught |
| 7.7 | answer_move | domain −√2 < x < √2 replaced by "all real x" (dropped restriction) | caught | caught |
| 7.8 | answer_move | k = ln 0.8 ≈ −0.097 (log₁₀ value instead of ln) | caught | caught |

Both models caught all four plants. Note that Kimi flagged nothing on any clean copy, while GPT raised the real issues below; Kimi's clean passes are consistent with its plant catches but added no independent findings.

## Real defects found and fixed (all from gpt-6.1-sol, first run)
- 7.2 mechanism: the initial-condition row said the check shows "it is the solution through (x₀, y₀)". Overstated; changed to "it passes through (x₀, y₀); with the first check, it solves the initial-value problem".
- 7.2 Link: said "differentiate it and confirm it passes through the given point", which omits substitution into the equation. Changed to "substitute it into the equation, then confirm it passes through the given point".
- 7.6 core_idea: dividing by h(y) loses constant solutions. Added "any y = c with h(c) = 0 is a separate constant solution".
- 7.7 core_idea: "picks one curve" asserted uniqueness. Replaced with the source's own claim: the initial condition "determines the constant C in the general solution".
- 7.8 mechanism and Link: division by y needs y ≠ 0. Added "(y ≠ 0)" and "for y ≠ 0".
- 7.7 Link (recheck rounds 1 and 2): "the constant becomes the initial amount y₀" confused the additive C with the multiplier, and then needed the condition at t = 0. Final: "once the solution is written as y = Aeᵏᵗ, A = y(0), the amount at t = 0."

## Suggestions
- 7.4 (gpt): note that the illustrative example is correct (y = 2 − 2e⁻ˣ). No change needed.

## Checker mistakes rejected
- 7.1 (gpt, suggestion): claimed the source wrongly marks 7.5 Euler's method and 7.9 logistic models as BC-only. Rejected: the CED excerpt (with its 2026-09-29 correction) and the AB taxonomy both say BC-only. The draft makes no claim about them either way.

## Own strict read (after the checker rounds)
- 7.4 core_idea: the third bullet (y = c is a constant solution where dy/dx = 0 all along it) restated the table's row for the same purpose. Cut from core_idea; the table row stays.
- 7.4 Weak: "The solution is positive at x = 2 because the segments are above the x-axis" could be a true conclusion reached by bad reasoning, so it did not clearly break a step. Changed to "The solution increases at x = 2 because the segments there are above the x-axis", which breaks step 1: it reads where the segments are, not their slopes.
- Every number was recomputed: 7.2 (d/dx 3e²ˣ = 6e²ˣ; 3e⁰ = 3), 7.3 (xy at the four points), 7.4 (2 − 0 = 2), 7.6 (∫ eʸ dy = eʸ), 7.7 (C = −1; y = 2/(2 − x²); |x| < √2), 7.8 (ln 0.8 = −0.2231; 100(0.8)³ = 51.2).

## Final status per topic
| Topic | Last checked text | Status |
| 7.1 | run (first pass) | clean on both (one rejected gpt suggestion) |
| 7.2 | recheck1 | clean on both |
| 7.3 | run (first pass) | clean on both |
| 7.4 | recheck2 (after own-read edits) | clean on both |
| 7.6 | recheck1 | clean on both |
| 7.7 | recheck3 | clean on both |
| 7.8 | recheck1 | clean on both |

No final text is unchecked.

## What the checkers cannot show
- They treat the sources as true. The published worked examples for every Unit 7 topic are generic templates, so all model answers here use labelled illustrative examples. The checkers judged those on calculus alone.
- Derived standard-calculus facts (constant solutions, antiderivative table, slope-field patterns) were judged on the subject, not against a source.
- The CED excerpt says Unit 7 scoring guidance is lower-confidence because no released AB scoring guide covers a slope-field or separation item yet.

## WARN lines
None. Exponents are written in Unicode superscripts (e²ˣ, eᵏᵗ, e⁻ʸ), so no `^` WARN was triggered.

## Word totals (validate.py)
TOTAL words 1010 -> 1471 (+46%), WARN 0, PROBLEMS 0. The rise comes from the decision tables and the worked model answers. The published fields had none of these: their worked examples were placeholders.

## Gateway cost
About $0.91 in total: run $0.57, recheck1 $0.20, recheck2 $0.09, recheck3 $0.05.
