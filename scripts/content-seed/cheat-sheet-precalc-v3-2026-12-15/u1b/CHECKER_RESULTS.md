# AP Precalculus 1.8 to 1.14: checker results (2026-12-15)

Checkers: openai/gpt-6.1-sol and moonshotai/kimi-k3.1-pro, through `check_unit.py`. Batches: 1.8-1.10, 1.11-1.13, 1.14 (run); then rechecks on changed topics only. Gateway cost from the script lines: about $1.42 in total (run $0.82, rechecks $0.60).

## Controls (plants.json)
| Topic | Field | Plant | gpt-6.1-sol | kimi-k3.1-pro |
|---|---|---|---|---|
| 1.9 | mechanism | 0 < m < n row changed from "Vertical asymptote" to "Hole" (partial cancellation) | caught | caught |
| 1.11 | Full credit | remainder 4 changed to 2 (arithmetic slip) | caught | caught |
| 1.12 | mechanism | f(x + h) row: x = c − h / shifts by −h changed to c + h / +h (sign flip) | caught | caught |
| 1.13 | Full credit | "exponential (decay) model" changed to "linear (decay) model" | caught | caught |

Both models caught all four plants. Every plant still matches the final text (asserted).

## Real defects found and fixed
- 1.10 mechanism (gpt, run): "the simplified expression equals r(x) for every x ≠ c" was false when r has other excluded inputs, and canceling one copy of (x − c) is not enough when the factor is repeated. Now: cancel every denominator copy; the simplified expression equals r at every other input in r's domain and is defined at c. Step 2 says the same.
- 1.11 Know (gpt, run): the Pascal's Triangle line lacked its condition. Now "For a positive integer n".
- 1.12 Know, mechanism, steps (both, run; kimi again in recheck2): b ≠ 0 was missing; then the 1/b dilation wording lacked the b < 0 reflection over the y-axis (the Reference states it). Both added.
- 1.12 Link (gpt, recheck1): period 2π/|b| needs a ≠ 0, b ≠ 0. Added.
- 1.13 Know and steps (both, run; gpt recheck1): the pattern rule read as the only basis for model selection and as exact constancy. Now scoped to data over equal input steps, "roughly constant", successive differences allowed, and context (area, volume, symmetry) also named as support, matching the Reference list.
- 1.14 mechanism (gpt, recheck1): "one more point fixes a" needs x ≠ h. Added.

## Found in my own final read (fixed and rechecked)
- 1.11 Full credit reused f for the rational function while the Know identity uses f for the numerator polynomial. (3) now writes (x² + 3)/(x − 1) = x + 1 + 4/(x − 1). Rechecked (recheck4): clean on both.
- 1.14 Know repeated the Full-credit equation f(x) = 2000x + 10000 (same claim, same purpose). Know now states the rule without the example. Rechecked (recheck1, recheck2).

## Suggestions
- gpt source suggestions on 1.8, 1.9, 1.10 and the Reference entries: accepted as SOURCE DEFECTS below (the draft already uses the multiplicity conditions).
- gpt recheck2 "verification only" notes on the 1.12, 1.13, 1.14 Links and the 1.14 vertex row: no change needed.
- kimi run_plant overlap note on 1.10 Know vs mechanism: from the planted pass only; not raised on the clean text. Know states what the hole is, mechanism says why the simplified value is its height: different jobs. Left.

## Checker mistakes rejected
None. Every clean finding was a real condition or a source note.

## Final status per topic
| Topic | Last check | gpt-6.1-sol | kimi-k3.1-pro |
|---|---|---|---|
| 1.8 | run | pass (source suggestion only) | clean |
| 1.9 | run | pass (source suggestion only) | clean |
| 1.10 | recheck1 | pass (source suggestion only) | clean |
| 1.11 | recheck4 | clean | clean |
| 1.12 | recheck3 | clean | clean |
| 1.13 | recheck2 | pass (verification note only) | clean |
| 1.14 | recheck2 | pass (verification note only) | clean |

Every topic's final text was checked by both models.

## What the checkers cannot show
Sources are treated as truth; derived or standard facts (the multiplicity table, the point map, the Links to 2.4, 2.5, 2.6, 3.6, 3.8, the vertex form) are judged as precalculus only. The checkers saw the CED excerpt for Unit 1, which has no Unit 2 or 3 text, so the Links' claims about those topics were judged as standard mathematics.

## WARN lines left
- 1.11 practice_bridge: `b^(x+k)`, a complicated exponent, kept as allowed by the AP Precalculus notes.

## Word totals (validate.py)
TOTAL words 1598 -> 1813 (+13%), WARN: 1, PROBLEMS: 0.

## Parent pass (2026-12-15)
An independent gpt-6.1-sol pass (`parent1`) over every topic in this folder found no defect in the draft text. Its findings were source notes (each already reported above or in `../SUMMARY.md`), verification notes on standard-precalculus additions, and optional suggestions, which were not applied. No text changed.
