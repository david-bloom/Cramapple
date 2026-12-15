# AP Precalculus Unit 3, topics 3.9 to 3.15: checker results (2026-12-15)

Checkers: openai/gpt-6.1-sol and moonshotai/kimi-k3.1-pro, via `check_unit.py` (run, recheck1, recheck2). Raw output in `check_out/`.

## Controls (plants.json)
| Topic | Field | Planted defect | gpt-6.1-sol | kimi-k3.1-pro |
| 3.9 | mechanism table | arccos with a negative input moved to [−π/2, 0) (arcsin's interval) instead of (π/2, π] | caught | caught |
| 3.10 | mechanism table | cos θ = −k solutions given as π + α and 2π − α (QIII, QIV), the sine pattern | caught | caught |
| 3.13 | Full credit | the +π condition changed from "x < 0" to "y > 0" | caught | caught |
| 3.15 | Full credit | (3 − 4)/(π/2) given as −π/2 instead of −2/π | caught | caught |

Both models caught all four plants, so neither clean pass is discounted for these areas.

## Real defects found and fixed
- 3.9 steps (gpt): step 1 called the candidate angle a "reference angle" (3π/4 is not a reference angle). Removed the parenthesis.
- 3.11 core and steps (gpt, kimi): "take the reciprocal of tan θ" fails where cot is defined but tan is not (cot(π/2) = 0). Now cot θ = cos θ/sin θ, equal to 1/tan θ only where tan θ is defined and nonzero; step 2 forms cos θ/sin θ. Also dropped the "same sign" bullet (it needed a shared-domain qualifier and was not needed).
- 3.12 Link (gpt, kimi): said every equation with sin 2θ or cos²θ is "first rewritten" into a single function. Now "can often rewrite it".
- 3.13 (gpt): the arctan rule has no x = 0 case. Know now says that the course formula gives no case for x = 0 (CED: "no case is given for x = 0").
- 3.10 core (gpt, recheck1): an inequality has to be split at undefined points too, not only at the equation's solutions (tan θ > 1). Fixed.

## Own strict read (before recheck1)
- 3.10 core: "periodicity gives others" was wrong for the second solution within one period, which comes from symmetry. Now "symmetry and periodicity".
- 3.14 core: "polar (−2, 0) is the point (2, π)" was ambiguous between polar and rectangular. Now "the same point as polar (2, π)".
- 3.14 table: "|r|" in a table cell would break the pipe table. Now "distance −r". 3.11 table: the header cell was empty. Now "Feature".

## Suggestions left, and checker notes
- Recheck suggestions were confirmations ("no correction needed") or notes on source text. Nothing more was applied.

## Final status per topic
| Topic | Final text checked | Status |
| 3.9 | recheck1 | clean on both (gpt suggestion only, a confirmation) |
| 3.10 | recheck2 | clean on both |
| 3.11 | recheck1 | clean on both (source suggestions only) |
| 3.12 | recheck1 | clean on both (source suggestions only) |
| 3.13 | recheck1 | clean on both |
| 3.14 | recheck1 | clean on both (gpt suggestion only, a confirmation) |
| 3.15 | run (unchanged since) | clean on both |

## What the checkers cannot show
Sources (published fields, worked examples, Reference, CED excerpt) are treated as true. Facts derived beyond them (listed as NEW in the report) were judged only as standard precalculus. Nothing has been rendered or read by a person.

## WARN lines
None. validate.py: TOTAL words 1490 -> 1613 (+8%), WARN: 0, PROBLEMS: 0.

## Source problems surfaced
- Reference "Forms derived from the Pythagorean identity" (3.12): arcsin x = arccos(√(1 − x²)) holds only for 0 ≤ x ≤ 1 (at x = −1: −π/2 versus π/2).
- 3.11 core, hp and am (and Reference "cot θ = 1/tan θ (tan θ ≠ 0)"): cotangent described only as 1/tangent. That misses the angles where tan is undefined and cot = 0.
- 3.15 core says the rate is "always" an average rate over a stated interval and ignores the distance-from-origin and extrema content in 3.15's Reference entries. The 3.15 wsu claim that a rate "at" an angle "is answered with the average rate of change over a small stated interval around that angle" is not in the CED excerpt. Neither line was carried.

## Cost
run 0.660, recheck1 0.311, recheck2 0.062: about $1.03 in total (kimi about 76%).

## Parent pass (2026-12-15)
An independent gpt-6.1-sol pass (`parent1`) over every topic in this folder found no defect in the draft text. Its findings were source notes (each already reported above or in `../SUMMARY.md`), verification notes on standard-precalculus additions, and optional suggestions, which were not applied. No text changed.
