# AP Precalculus Unit 3 (3.1 to 3.8): checker results, Cheat Sheet v3 drafts (2026-12-15)

Status: draft only. Checkers: openai/gpt-6.1-sol and moonshotai/kimi-k3.1-pro via `check_unit.py`. Raw output: `check_out/`. Sources are treated as truth; facts not in the sources were judged by the checkers as standard precalculus only.

## Controls (plants.json)
| Topic | Field | Planted defect | GPT | Kimi |
|---|---|---|---|---|
| 3.3 | mechanism | Quadrant III reference angle `θ − π` changed to `π − θ` | caught | caught |
| 3.5 | mechanism | Minimum-start model `−a cos(bt) + d` changed to `−a sin(bt) + d` | caught | caught |
| 3.6 | core_idea | Phase shift reversed: "−π, not −π/2" | caught | caught |
| 3.8 | mechanism | tan θ range changed to (−π/2, π/2) | caught | caught |

Both models caught all four plants. Kimi returned NO JSON on the first-run clean calls for batches 0 (3.1 to 3.3) and 1 (3.4 to 3.6); its planted calls on those batches did return. Its clean pass on those topics was supplied by `recheck1` (batches of two), which returned on every call. Plants still match the final text (asserted).

## Real defects found and fixed
- 3.1 Link: "3.7 starts every data model here" overstated the procedure, and Kimi noted that "a period ... gives b" skipped the 2π conversion. Now: "a period P gives |b| = 2π/P, while a frequency f gives |b| = 2πf."
- 3.3 Know: "At any angle" applied the reference-angle procedure to axis angles too (a terminal ray on an axis forms no acute reference angle). Now limited to angles whose terminal ray is not on an axis; axis angles are read off the unit-circle point.
- 3.5 Know: "the same periodic data" changed to "sinusoidal data". Not every periodic pattern is a sinusoid.
- 3.6 Know and Weak: b was called "the horizontal dilation factor". The factor is 1/|b| (Reference entry). Fixed in both places, and the a ≠ 0, b ≠ 0 conditions were added to the general form.
- 3.7 mechanism: "three different numbers" changed to "three different quantities", because with f = 1 the period and frequency are numerically equal. Added "(input in seconds)" to match the table's units.
- 3.7 Full credit: y = a sin(400πt) + d silently assumed no phase shift. Now y = a sin(400π(t + c)) + d, with a, c and d from the context.
- 3.8 Know: added a ≠ 0, b ≠ 0 to the transformed tangent form.

## Own strict read (after the checks)
- 3.2 Know: "the point on the terminal ray" changed to "the point where the terminal ray meets the circle". Rechecked in recheck1.
- 3.3 core_idea was trimmed to fit the 360-character cap. Rechecked in recheck1.
- The final read found nothing more. Every number was recomputed: 1/5 = 0.2; π − 2π/3 = π/3; 3[−1, 1] + 5 = [2, 8]; 2π/4 = π/2; 2π/(1/2) = 4π; 2π × 200 = 400π; 2π/200 = π/100; 2π/(400π) = 1/200; π/2 for tan(2θ); cos θ = −1/2 on [0, 2π) gives 2π/3 and 4π/3; sin(2θ + π) = sin(2(θ + π/2)).

## Suggestions left, and checker remarks that are not draft defects
- Several source-field suggestions agree with the SOURCE DEFECT list below (3.2 worked answer, 3.3 wsu, 3.4 fields, 3.5 wsu, 3.6 wsu, 3.7 wsu "2π/b" without the absolute value). The draft already avoids each of them.
- 3.2 and 3.3 "no correction needed" notes confirm the added derived facts: tan θ = y/x is the slope of the terminal ray, the reference-angle table is correct, and the 3.10 Link solutions are correct.

## Final status per topic
| Topic | Final text rechecked by | Result |
|---|---|---|
| 3.1 | GPT and Kimi (recheck2) | clean |
| 3.2 | GPT and Kimi (recheck1) | clean (GPT: one source suggestion) |
| 3.3 | GPT and Kimi (recheck1) | clean |
| 3.4 | GPT and Kimi (recheck1) | clean (GPT: a source suggestion that agrees with the 3.4 defect) |
| 3.5 | GPT and Kimi (recheck1) | clean |
| 3.6 | GPT and Kimi (recheck1) | clean (both: a source suggestion about "larger b") |
| 3.7 | GPT and Kimi (recheck2) | clean (both: a source suggestion about 2π/b) |
| 3.8 | GPT and Kimi (recheck1) | clean |

## Decisions the owner should see
- **3.4 uses an illustrative example.** Every published 3.4 field and its worked example (amplitude versus vertical shift for y = 3 sin θ + 5) is transformation content. The owner-approved CED clarification assigns that content to 3.6. The draft follows the clarification: Know covers the base graphs (coordinate tracking, range [−1, 1], one revolution of key points), and Weak and Full credit use a labelled illustrative question ("on 0 ≤ θ < 2π, where is cos θ smallest?") instead of the published example. The published example's numbers survive only in the Link to 3.6. Needs the owner's decision.
- 3.3 has two published hooks. The first is carried verbatim. "All Students Take Calculus" is not carried, because the field takes one hook.

## What the checkers cannot show
Sources are taken as true. The derived or standard facts (listed as NEW in the report) were judged as precalculus by the models, not against a source. Nothing here has been rendered, tested at phone width or read by a person.

## Validator
`PROBLEMS: 0`, `WARN: 0`. Word totals: 1728 published words became 1732 (+0%). Character counts for core, mechanism and steps: 3.1 [211, 268, 197], 3.2 [250, 276, 175], 3.3 [354, 162, 173], 3.4 [228, 173, 213], 3.5 [222, 220, 214], 3.6 [239, 304, 171], 3.7 [262, 255, 191], 3.8 [238, 201, 111].

## Gateway cost
About $1.04 in total across run, recheck1 and recheck2. That is the sum of the script's cost lines. The two NO JSON calls reported no cost, so their cost is not included.

## Parent pass (2026-12-15)
An independent gpt-6.1-sol pass (`parent1`) over every topic in this folder found no defect in the draft text. Its findings were source notes (each already reported above or in `../SUMMARY.md`), verification notes on standard-precalculus additions, and optional suggestions, which were not applied. No text changed.
