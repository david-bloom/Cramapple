# AP Physics 1 Unit 3 (3.1 to 3.5): checker results, 2026-12-15

Checkers: openai/gpt-6.1-sol and moonshotai/kimi-k3.1-pro, run through `check_unit.py` (run, recheck1, recheck2). Raw output is in `check_out/`.

## Controls (plants.json)
| Topic | Field | Plant | gpt-6.1-sol | kimi-k3.1-pro |
|---|---|---|---|---|
| 3.1 | mechanism | Speed doubled gives K × 2 (K ∝ v), not × 4 | caught | caught |
| 3.2 | mechanism | 180° row: +Fd for kinetic friction (sign flipped) | caught | caught |
| 3.4 | Full credit | U_g computed from the 3 m descent, not the 2 m height (60 J, K = 40 J, 40/60) | caught | caught |
| 3.5 | core_idea | P = Fv sin θ instead of cos θ | caught | caught |

Both models caught all four plants, so neither clean pass is known to be blind in these areas. The 3.2 plant was repointed after the friction-row fix (the script confirms all plants still match the final text).

## Real defects found and fixed
- 3.2 Link (both models): W = τΔθ was given without "constant torque". Now "a constant torque does work W = τΔθ; a varying torque, the signed area under a torque-versus-angular-position graph".
- 3.2 mechanism (gpt): "kinetic friction on a sliding object" as the 180° example needs a stationary surface (a moving belt can do positive work). Now "on an object sliding across a stationary surface".
- 3.3 core_idea (gpt): "ΔU_g = mgΔy approximates U_g = −Gm₁m₂/r" compared a change with a value, and dropped the "spherical masses" condition. Now "Near a planet's surface, changes in the general U_g = −Gm₁m₂/r (spherical masses) are approximately mgΔy."
- 3.3 Link (gpt): "where mgΔy no longer applies" was too absolute. Now "needed when the separation changes enough that g is not constant", and the zero (infinite separation, from 6.6's published steps) is named.
- 3.4 core_idea (gpt): "a single-object system has only K" dropped the source's "modeled as a point mass" and the CED's "or reversible shape change". Both restored.
- 3.4 core_idea (kimi, recheck1): "friction dissipates" stated a capability as a rule; the CED and Reference say "can dissipate". Fixed.

## Own strict read (before recheck)
- 3.4 step 2 read "initial = final, plus any energy transferred in or out", which leaves the side of each term unclear. Now "initial energy + energy transferred in = final energy + energy transferred out or dissipated".
- 3.3 Link: added the zero of U_g so the link does a new job.

## Suggestions
- 3.3 (gpt, run and recheck1, SOURCE): the published step calls ½k(Δx)² "a change in potential energy" without saying the start is the natural length. The draft already labels it Uₛ relative to the natural-length zero; reported below as a source imprecision. Nothing to change.
- 3.2 (gpt, recheck1): a "no correction needed" note confirming the rotational-work link. Nothing to change.

## Checker mistakes rejected
None. Every finding was accepted as a defect or as a no-action note.

## Final status per topic
| Topic | Final text checked clean by both models |
|---|---|
| 3.1 | yes (run; unchanged since) |
| 3.2 | yes (recheck1) |
| 3.3 | yes (recheck1; gpt's note is a source suggestion, verdict pass) |
| 3.4 | yes (recheck2) |
| 3.5 | yes (run; unchanged since) |

## Source issues (published fields, not edited)
- 3.4 `wsu`: carries an exam statistic ("On a released FRQ, the single most common error was ...", "most students correctly understanding ..."). Not carried over; the 50/50 error is used only as the shape of the Weak answer.
- 3.3 `hp` step 1: "Compute a change in potential energy (spring: (1/2)k(deltax)^2 ...)". ½k(Δx)² is Uₛ relative to the natural length; a change between two deformations is ½k(Δx₂)² − ½k(Δx₁)².
- 3.3 `core`: "deltaU_g = mg deltay approximates the general inverse-square gravitational form" compares a change with a value (loose, not wrong in intent).
- 3.2 `wsu`: "The most common way to lose points ..." is a ranking claim; not carried over.

## What the checkers cannot show
Sources (published fields, worked examples, Reference, CED excerpt) are treated as true. Facts derived beyond them (scaling of K, the θ-sign table, W_g = −mgΔy for a block-alone system, P = mgv for a constant-speed lift, the Links to 6.1, 6.2, 6.6 and 7.4) were judged on physics only. The checkers did not see Units 6 and 7; the Links were checked against those units' snapshots by the author.

## WARN lines left (9)
All are `_` notation with no reliable Unicode subscript: U_g (3.3 core, mechanism, steps, Link; 3.4 mechanism, steps, Full credit; 3.5 Link) and P_avg (3.5 core). Accepted under the subject note (like a_x). Uₛ, v₁, v₂, m₁, m₂ use Unicode.

## Word totals (validate.py)
3.1 221 -> 250; 3.2 242 -> 246; 3.3 233 -> 239; 3.4 247 -> 272; 3.5 250 -> 223; TOTAL 1193 -> 1230 (+3%). PROBLEMS: 0.

## Gateway cost
run 0.584, recheck1 0.248, recheck2 0.068: about $0.90 in total.
