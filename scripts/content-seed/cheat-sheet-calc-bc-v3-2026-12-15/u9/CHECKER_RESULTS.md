# AP Calculus BC Unit 9 (9.1 to 9.9): checker results (2026-12-15)

Drafted from scratch from each topic's BC published fields, its BC worked example and the Unit 9 CED excerpt. Unit 9 has no Reference entries and no hooks, so the formulas the topics need sit in Know. Checkers: openai/gpt-6.1-sol and moonshotai/kimi-k3.1-pro, clean and planted copies, 3 topics per call.

## Controls (plants.json)
| Topic | Field | Plant | gpt-6.1-sol | kimi-k3.1-pro |
| 9.2 | mechanism | sign-flip bullet changed to "same sign as d/dt (dy/dx)" | caught | caught |
| 9.3 | Full credit | (13√13 − 8)/27 ≈ 1.440 changed to ≈ 1.540 | caught | caught |
| 9.7 | Full credit | dx/dθ = 2cos²θ − 2sin²θ = 2cos(2θ) changed to 2cos²θ + 2sin²θ = 2 | caught | caught |
| 9.8 | Know | the ½ dropped from the polar area formula | caught | caught |

Both models caught all four plants. The plants cover topics 9.2, 9.3, 9.7 and 9.8, so the clean passes on those topics can be trusted. Topics 9.1, 9.4, 9.5, 9.6 and 9.9 had no plant.

## Real defects found and fixed
- 9.2 Know and steps: the d²y/dx² formula had no condition (gpt). Added "provided dx/dt ≠ 0".
- 9.6 Know: "a path that ends where it started has ... positive distance traveled" left out the case where the particle does not move (both models). Changed to "A particle that moves and returns to its start ...".
- 9.7 mechanism: the rows for distance from the y-axis and from the x-axis treated x and y as distances (gpt). The rows now say x-coordinate and y-coordinate, and that the distance is the absolute value of each.
- 9.8 Link and 9.9 Know and step 1: the bounds were stated as always being where the curves meet (both models). Now they "often" come from where the curves meet; the card says R(θ) = r(θ) only finds meetings at the same θ, and that the origin must be checked separately.
- 9.7 Weak (found in recheck2, gpt): "r is distance from the origin" ignores negative r. Now reads "r is the signed radial coordinate, not the horizontal one".
- Found in my own read: table cells in 9.5, 9.6 and 9.7 held |v(t)| and |x(θ)|, and their pipe characters would split the table cells. They were replaced with "speed" and "its absolute value". The 9.9 table row "R² − c" left out the ½ and now reads "½(R² − c) for an inner circle r = c". The 9.7 mechanism row now says "away as θ increases". The 9.3 Weak quote was brought closer to the published weak answer.

## Suggestions
- gpt's notes on 9.4, 9.5 and 9.6 only confirm that the added standard formulas are correct. No change was needed.
- gpt suggestion on the 9.9 source: the published hp and am fields say "find the intersection bounds" without a condition. This is too broad but is not a wrong fact. It is noted here and not listed as a source defect.

## Checker mistakes rejected
- None.

## Note on the CED excerpt (fact pack, not a published field)
gpt pointed out that the 9.1-9.2 fact-pack line "d²y/dx² ≠ d/dx(dy/dx) applied naively" is wrong as written. By definition d²y/dx² = d/dx(dy/dx). The intended warning is that d²y/dx² ≠ d/dt(dy/dx). The draft does not repeat the error.

## Final status per topic (both models)
| Topic | Last check | Status |
| 9.1 | run | clean on both |
| 9.4 | run | clean on both (gpt: verification-only suggestion) |
| 9.2, 9.5, 9.6, 9.8 | recheck1 | clean on both (gpt: verification-only suggestions) |
| 9.3, 9.9 | recheck2 | clean on both |
| 9.7 | recheck3 | clean on both |
No topic was edited after its last check.

## What the checkers cannot show
They treat the sources as true. They judge derived facts as standard calculus only. The NEW formulas (the arc-length integrand, componentwise vector calculus, polar conversion, polar area, the sign-flip of d²y/dx², and the polar tangent and motion tables) were judged correct as calculus, not against a published field. 9.1 to 9.6 have no released-FRQ scoring confirmation (the fact pack notes this coverage gap).

## WARN lines and totals
- WARN lines: 0. PROBLEMS: 0.
- Words: 1260 → 1801 (+43%). The illustrative Full-credit answers add length, because the published worked examples are conceptual.

## Cost
About $1.08 for the gateway in total: run $0.64, recheck1 $0.21, recheck2 $0.13, recheck3 $0.09. That is about $0.12 per topic.

## Parent pass (parent1, gpt-6.1-sol over all topics)
- No defects in the draft text; source-only suggestions.
