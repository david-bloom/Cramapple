# AP Physics 1 Unit 1 (topics 1.1 to 1.5): checker results, 2026-12-15

Checkers: openai/gpt-6.1-sol and moonshotai/kimi-k3.1-pro, via `check_unit.py` (run, then recheck1 to recheck4). Raw output: `check_out/`.

## Controls (plants)
| Topic | Field | Planted defect | gpt-6.1-sol | kimi-k3.1-pro |
| 1.2 | mechanism table | "Equals the average only if the velocity is constant" replaced by "Equals the average when the instant is the interval's midpoint" (run copy; plant later repointed to the revised row, see below) | caught | caught |
| 1.3 | mechanism table | v² = v₀² + 2a(x − x₀) with the factor 2 dropped | caught | caught |
| 1.4 | core_idea | acceleration said to depend on the observer's frame | caught | caught |
| 1.5 | answer_move | range 34.6 m changed to 37.6 m | caught | caught |

Both models caught all four plants, so neither clean pass is untrustworthy for these areas. The 1.2 plant was repointed after the 1.2 table row was rewritten (new target: "Not fixed by the data; constant velocity would make it equal the average"; wrong text: "Equals the average, because the instant is the interval's midpoint"). The repointed plant was not re-run (no full run after fixes); every plant target still exists in the final text.

## Real defects found and fixed
- 1.1 steps, step 3 (gpt): "add leg lengths for a scalar; a vector is final minus initial" overgeneralised to speed, velocity and acceleration. Now restricted to distance and displacement.
- 1.1 overlap (gpt, recheck1): Know bullet "choose the positive direction first" repeated step 1. Bullet cut.
- 1.2 (both models): "an instantaneous value is the average over a very small interval" stated equality where the Reference says "very close to". Now "very close to" in Know, "approximately" in the table, and the Full credit says the instantaneous value is what the average approaches as the interval shrinks.
- 1.2 (both models): "equals the average only if the velocity is constant" is false (constant acceleration gives equality at the time midpoint). Table row now "Not fixed by the data; constant velocity would make it equal the average"; step 3 now "Do not equate the average with an instantaneous value unless the given information establishes it; a very small interval gives a close approximation" (rechecked clean after a second rewording, which both models had flagged as still too exclusive).
- 1.2 Know bullet 1 (gpt): "An average" was too broad (average speed depends on path). Now "Average velocity and average acceleration".
- 1.2 Link (gpt): said averages are read as graph areas. Replaced with a source-based link (1.3 equations and graph slopes reduce to these ratios).
- 1.3 Full credit (gpt): (1)(2)(3) did not match the steps (substitution sat under (2)). Rebuilt: (1) constant-acceleration check, (2) knowns, unknowns and equation choice, (3) substitution and check.
- 1.5 step 3 (gpt): "this reasoning is scored separately" generalised one item's rubric to every projectile question. Now "When asked, explain in words ...; this reasoning can be scored separately from the math."
- 1.4 table (gpt, recheck3): the opposite-direction row had no equal-speed case. Added "zero if equal".

## Suggestions applied or left
- 1.3 step 1 (gpt suggestion): "use graph slopes and areas" could be read as quantitative analysis of nonuniform acceleration. Applied: "do not use the equations: reason qualitatively, with graphs".
- 1.5 source practice_bridge (gpt suggestion): the published line says "always add a sentence ... since it is graded separately". Not carried over (the Link was rewritten); reported as a source note.

## Own strict read (after checker passes)
- 1.3 Link said "acceleration g vertically" without direction; now "g downward".
- 1.4 table same-direction row gave a speed with no direction; now "in that shared direction".
Both rechecked clean.

## Checker mistakes rejected
None. Every finding was arbitrated as real or as a cheap faithful suggestion.

## Final status per topic
| Topic | Final text rechecked clean by both models |
| 1.1 | Yes (recheck2) |
| 1.2 | Yes (recheck2) |
| 1.3 | Yes (recheck3) |
| 1.4 | Yes (recheck4) |
| 1.5 | Yes (recheck1, gpt one source-level suggestion only, no defect) |

## What the checkers cannot show
Sources (published fields, worked examples, Reference entries, CED excerpt) are treated as truth; derived facts (the 1.3 "which quantity each equation leaves out" table, the 1.4 sign table, the 1.4 Link) are judged on physics only.

## WARN lines left (5)
`_` notation: 1.1 core_idea (v_x) and 1.5 core_idea, mechanism, steps, Full credit (v_x0, v_y0). Accepted per the Physics subject note (subscript x has no reliably rendering Unicode form).

## Words (validate.py)
1.1 263 -> 211; 1.2 273 -> 287; 1.3 283 -> 300; 1.4 276 -> 236; 1.5 265 -> 253. TOTAL 1360 -> 1287 (-5%). PROBLEMS: 0.

## Gateway cost
run 0.605; recheck1 0.307; recheck2 0.086; recheck3 0.105; recheck4 0.038. Total about $1.14.
