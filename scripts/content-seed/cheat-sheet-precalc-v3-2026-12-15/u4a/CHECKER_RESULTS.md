# AP Precalculus 4.1 to 4.7 (u4a): checker results

Checkers: openai/gpt-6.1-sol and moonshotai/kimi-k3.1-pro, run by `check_unit.py` (clean and planted copies, 3 topics per call). Raw output in `check_out/`. Unit 4 has no CED excerpt (course content, not assessed on the AP Exam), so the checkers judged every fact as standard precalculus.

## Controls (plants.json)
| Topic | Field | Plant | gpt-6.1-sol | kimi-k3.1-pro |
| 4.1 | mechanism table | point at t = 2 changed from (3, 4) to (3, 6) | caught | caught |
| 4.4 | Full credit | starting point at t = 0 changed from (5, −1) to (2, 2) | caught | caught |
| 4.6 | mechanism table | subtracted squared terms labelled Ellipse instead of Hyperbola | caught | caught |
| 4.7 | mechanism table | 0 ≤ t ≤ π labelled right half (x ≥ 0) instead of upper half (y ≥ 0) | caught | caught |

Both models caught all four plants, so neither clean pass is discounted for these areas. Every plant still matches the final text.

## Real defects found and fixed
- 4.1 Know (kimi): "t is the input, not a coordinate" over-stated the source ("not automatically the x-coordinate"; x(t) = t is a valid parametrization). Now "t is the shared input, not automatically x or y".
- 4.2 mechanism (both): the row "How fast, on average?" paired average speed with change in position, which gives average velocity. Row now reads "Average velocity? | Each coordinate's change over a time interval (4.3), not one point".
- 4.4 Weak (both): "x and y change with t on every parametric curve" is false (x = 2, y = t). Now "both coordinates changing with t does not make a line".
- 4.6 mechanism (gpt): "Only one variable squared" does not by itself give a parabola (x² = 1 is two lines). Row now gives the form y − k = a(x − h)², a ≠ 0.
- 4.6 steps (both): step 3 listed center and radius or half-axes as features of every conic; a parabola has neither. Step 3 now says features suited to the type, with vertex for a parabola.
- 4.3 mechanism (gpt, raised in the planted pass only): "average horizontal/vertical velocity" needs t to be time, and the b − a quotients need a ≠ b. Header now reads "Rate asked (velocities when t is time) | Over t = a to t = b, a ≠ b".

## Own strict read (before recheck)
- 4.3 Know: the second bullet ("the rate asked for sets what goes on top ...") repeated step 2. Cut it, and the first bullet now says the rate is built from x(t) and y(t) at both ends.
- All arithmetic rechecked: 4.1 table (0, 1), (1, 0), (2, 1), (3, 4) and point (4, 9); 4.3 Link Δy/Δx = b/a; 4.4 point at t = 0 is (5, −1); 4.5 3² + 4² = 25; 4.6 intercepts ±3, ±2 and (3cos t)²/9 + (2sin t)²/4 = 1; 4.7 (3cos t)² + (3sin t)² = 9 and the interval table.

## Suggestions left
- 4.4 and 4.6, recheck1 (gpt): "suggestion" items that only confirm the facts; nothing to apply.

## Checker mistakes rejected
- None.

## Final status per topic
| Topic | Status |
| 4.1 | changed; recheck1 clean on both models |
| 4.2 | changed; recheck1 clean on both models |
| 4.3 | changed twice; recheck2 clean on both models |
| 4.4 | changed; recheck1 clean on both models |
| 4.5 | unchanged; run clean on both models |
| 4.6 | changed; recheck1 clean on both models (gpt: confirmation suggestion only) |
| 4.7 | unchanged; run clean on both models |

## What the checkers cannot show
- The published fields and worked examples are treated as true. Unit 4 has no CED excerpt, so every fact beyond them was judged as standard precalculus only, not against the CED.
- Rendering (tables, Unicode ⟨ ⟩, ², √) is not checked.

## Validator
WARN lines: none. Final totals: `TOTAL words 995 -> 1529 (+54%) WARN: 0 PROBLEMS: 0`. The increase is because the Unit 4 published fields are very short and carried no tables or worked numbers.

## Gateway cost
run: gpt 0.081, kimi 0.550; recheck1: 0.120; recheck2: 0.024. Total about $0.78.

## Parent pass (2026-12-15)
An independent gpt-6.1-sol pass (`parent1`) over every topic in this folder found no defect in the draft text. Its findings were source notes (each already reported above or in `../SUMMARY.md`), verification notes on standard-precalculus additions, and optional suggestions, which were not applied. No text changed.
