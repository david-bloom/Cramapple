# AP Precalculus Unit 2, topics 2.1 to 2.8: checker results (2026-12-15)

Checkers: openai/gpt-6.1-sol and moonshotai/kimi-k3.1-pro, run by `check_unit.py` (clean and planted copies, then clean rechecks). Final text: `proposed.json`; readable form: `DRAFTS.md`.

## Controls (plants.json)
| Topic | Field | Planted defect | GPT | Kimi |
| 2.3 | mechanism table | a < 0, b > 1 row: "decreasing" changed to "increasing" | caught | caught |
| 2.5 | core_idea | 2⁷ = 128 changed to "a factor of 14 per 7 units" (2 × 7 slip) | caught | caught in rerun (see below) |
| 2.7 | full credit | x² − 6x + 10 changed to x² − 6x + 8 | caught | caught |
| 2.8 | mechanism table | x ≤ 0 inverse −√x changed to √x | caught | caught |

Kimi returned NO JSON for both the clean and planted 2.4 to 2.6 batch in the main run. Its clean pass for 2.4, 2.5 and 2.6 came from `recheck1` (one topic per call). The 2.5 plant was rerun in `kimi_plant_rerun/` (topics 2.3 and 2.5, plants 2.3 and 2.5; the text in that copy is the same as the final 2.3 and 2.5): Kimi caught both plants and passed the clean copy. No plant was missed by either model in the end.

## Real defects found by the checkers, and the fixes
- 2.1 steps: "at least two consecutive differences" could accept 1, 2, 3, 5. Now: compute every consecutive difference (and ratio) given.
- 2.2 core and step 3: a constant ratio of 1 (constant data) or a negative ratio is not exponential. Now "constant factor (positive, not 1)", matching the Reference note that the ratio cannot be 0 or 1.
- 2.2 Link: a ratio over an arbitrary spacing is not b. Now "the constant ratio per unit of input".
- 2.2 mechanism: f(x) = abˣ shown without restrictions next to "all real inputs". Restrictions added.
- 2.4 core: "No law splits (u + v)ⁿ" was too absolute (binomial expansion exists). Now "in general ... ≠ ...".
- 2.4 mechanism: b^(cx) = (bᶜ)ˣ as a dilation needs c ≠ 0 (Reference has it), and real-exponent laws need b > 0. Both added.
- 2.6 mechanism and steps: the quadratic row needed "nonzero"; "no exact fit" was too broad (another function type can fit). Now "none of these fits exactly"; step 1 now computes second differences, which Full credit uses.
- 2.6 Full credit: ratios now shown to three decimal places (1.750, 1.714, 1.583), per the exam-wide calculator rule.
- 2.6 Link: semi-log check needs positive data. Added.
- 2.8 Link: bˣ is one-to-one only with b > 0, b ≠ 1. Added.

## Suggestions
- All suggestion-level items were source notes (see SOURCE DEFECTS below) or verification notes ("no correction needed"). None left unapplied that would change the text.

## Checker mistakes rejected
- None. Every defect finding was accepted and fixed.

## Own strict read (final text, top to bottom)
Every number recomputed: 2.1 ratios 2; 2.2 ratios 2; 2.3 1ˣ = 1; 2.4 2³ = 8, 2⁰ + 2³ = 9; 2.5 2⁷ = 128, 1 ± 0.05; 2.6 differences 3, 5, 7, second differences 2, 2, ratios 1.750, 1.714, 1.583; 2.7 (x − 3)² + 1 = x² − 6x + 10; 2.8 f(2) = f(−2) = 4. Sign table in 2.3 checked case by case. Step labels match the steps each Full credit answer demonstrates; each Weak breaks the step it names. No further defects found.

## Final status per topic
| Topic | GPT | Kimi |
| 2.1 | clean (recheck1) | clean (recheck1) |
| 2.2 | clean (recheck2) | clean (recheck2) |
| 2.3 | pass, source suggestion only (run; unchanged after) | clean (run, and plant rerun clean copy) |
| 2.4 | pass, source suggestion only (recheck2) | clean (recheck2) |
| 2.5 | pass, source suggestion only (recheck1; unchanged after run) | clean (recheck1, and plant rerun clean copy) |
| 2.6 | pass, verification note only (recheck2) | clean (recheck2) |
| 2.7 | clean (run; unchanged after) | clean (run; unchanged after) |
| 2.8 | pass, verification note only (recheck1) | clean (recheck1) |

## SOURCE DEFECTS (published fields; not inherited)
- 2.2 core_idea: "a documented, real reasoning error" and 2.2 worked strong answer line 1: "a documented real scoring pattern": exam-outcome claims; dropped.
- 2.3 wsu: "b≤0 would make the function undefined or oscillate wildly for non-integer x": vague; correct: bˣ is undefined for some real x when b ≤ 0.
- 2.4 wsu: exponent rules apply "never to sums in the exponent": wrong, b^(m+n) = bᵐbⁿ is exactly such a rule; correct: no law distributes over a sum of terms (bᵐ + bⁿ, (u + v)ⁿ).
- 2.4 am and pb: a test value "confirm[s]" equivalence: one matching input does not prove it; it can only disprove.
- 2.5 core_idea: the bare rate as b "shrinks or grows in the wrong direction entirely": true only for rates below 100% growth; correct: it gives the wrong factor (for 5% growth, decay to 5% per unit).
- 2.6 worked strong answer: misses that 4, 7, 12, 19 has constant second differences (2, 2), a quadratic pattern; ratios shown to two places (1.71, 1.58) instead of three (1.714, 1.583); "neither should be selected without an actual constant pattern" is too strict next to the 2.6 Reference entries (residuals and context choose approximate models).
- 2.6 core_idea frames model choice as needing an exactly constant pattern; the 2.6 Reference entries (residual plots, context) are the CED's validation tools.

## What the checkers cannot show
Sources (published fields, worked examples, Reference entries, CED excerpt) are treated as truth; derived or standard facts (NEW items) are judged on precalculus alone. The CED excerpt for Unit 2 is short and has no per-topic Essential Knowledge text.

## NEW items (standard, not in the topic sources)
- 2.3 mechanism: the a < 0 rows (decreasing/increasing, concave down) and concavity in the a > 0 rows.
- 2.3 core: "b ≤ 0 leaves bˣ undefined for some real x, such as x = 1/2 when b = −4".
- 2.4 mechanism: b⁻ˣ = (1/b)ˣ as a reflection over the y-axis.
- 2.6 mechanism and Full credit: constant nonzero second differences suggest quadratic (1.3 content in the CED boundary note).
- 2.8 core: "f⁻¹(x) means the inverse function, not 1/f(x)"; mechanism row x ≤ 0 gives f⁻¹(x) = −√x.
- 2.1 mechanism: d = (aₙ − aₖ)/(n − k) and rⁿ⁻ᵏ = gₙ/gₖ (rearranged from the Reference general-term formulas).

## WARN lines left (6)
`^` notation for complicated exponents: 2.4 (five fields: 2^(x+3), b^(x+k), b^(cx), b^(x+k) in core, (2⁷)^(d/7)) and 2.5 core ((2⁷)^(d/7), 128^(d/7)). Accepted per the subject note.

## Words (validate.py)
TOTAL words 1732 -> 1758 (+2%), WARN 6, PROBLEMS 0.

## Gateway cost (from script lines)
GPT $0.2694, Kimi $1.1479 (priced calls), total about $1.42. The two Kimi NO JSON calls printed no cost.

## Parent pass (2026-12-15)
An independent gpt-6.1-sol pass (`parent1`) over every topic in this folder found no defect in the draft text. Its findings were source notes (each already reported above or in `../SUMMARY.md`), verification notes on standard-precalculus additions, and optional suggestions, which were not applied. No text changed.
