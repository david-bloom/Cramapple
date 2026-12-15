# AP Physics 1 Unit 8 (8.1 to 8.4): checker results (2026-12-15)

Checkers: openai/gpt-6.1-sol and moonshotai/kimi-k3.1-pro, clean and planted copies, then clean rechecks of every changed topic. Raw output: `check_out/`.

## Controls (plants.json)
| Topic | Field | Plant | gpt-6.1-sol | kimi-k3.1-pro |
| --- | --- | --- | --- | --- |
| 8.1 | core_idea | ideal fluid "incompressible; viscosity may be present" (dropped condition) | caught | caught |
| 8.2 | mechanism table | absolute force (P₀ + ρgh)/A instead of ×A | caught | caught |
| 8.3 | core_idea | ρ "of the object" in F_b instead of the fluid | caught | caught |
| 8.4 | answer_move | "pressure is higher in the narrow section" | caught | caught |

Both models caught all four plants, so both clean passes are informative for every topic.

## Real defects found and fixed
1. 8.3 Link (gpt): "8.4 moves from fluids at rest ... not a force balance" implied Newton's laws stop applying to flowing fluid. Rewritten: "8.4 uses conservation of mass flow and of energy to relate fluid speed, pressure and height in ideal-fluid flow."
2. 8.4 Know and mechanism (gpt): Torricelli v = √(2gΔy) stated without its conditions. Added "surface and opening at the same pressure, surface speed negligible" (NEW, standard physics); the table row now reads "Exit speed from an opening below the surface ... (Bernoulli special case)".
3. 8.4 Link (kimi and gpt): free-fall comparison lacked "from rest". Fixed.
4. 8.2 (gpt, recheck1): my own-read edit to the Full-credit answer had dropped "horizontal", and F⊥ = PA was given without the uniform-pressure condition. Restored "the plate is horizontal, so its whole face, area A, sits at depth h"; step 3 now says P must be uniform over the surface; table header "Force on area A at one depth".

## Own strict read (before and after the checkers)
- 8.2 Know: the bullet "incompressible fluid keeps its volume and density" repeated 8.1's mechanism row for the same job; replaced with its use here ("ρ is the same at every depth, so P rises linearly with h").
- 8.3 mechanism: the third table row ("ΣF = 0 at rest, ΣF = ma") restated step 3; replaced with the source's float/sink/accelerate comparison.
- 8.4 Torricelli wording clarified ("surface and opening at the same pressure").
- Published 8.1 and 8.4 steps include assumption-listing steps the worked examples do not demonstrate; 8.1 steps cut to the two the answer shows (the ideal-fluid assumptions stay in Know); 8.4 Full credit adds a symbolic Bernoulli step (3) on the published horizontal pipe, so all three steps are demonstrated.

## Suggestions
- Left: 8.4 (gpt, twice) quote the CED boundary statement verbatim. The paraphrase keeps the exact scope ("ideal, pipes completely filled, unless otherwise stated"); the verbatim sentence would push core_idea (354/360) over its cap.
- Left: 8.4 (gpt) the source/CED Torricelli summary omits its conditions: a source-completeness note, not a draft change (the draft now states them).

## Checker mistakes rejected
None.

## Final status per topic
| Topic | Final text rechecked clean by both models |
| --- | --- |
| 8.1 | yes (run: both pass; unchanged since) |
| 8.2 | yes (recheck2: both pass) |
| 8.3 | yes (recheck3: both pass) |
| 8.4 | yes (recheck3: kimi pass; gpt pass with the verbatim-quote suggestion only) |

## What the checkers cannot show
Sources (published fields, worked examples, CED excerpt) are treated as truth; derived or standard facts (Pa = N/m², kg/m³, Torricelli's conditions, the Bernoulli pressure difference, linear rise of P with h) are judged on physics only. Unit 8 has no released FRQ, so Weak answers rest on the published weak answers, not on reader data.

## WARN lines left
Five "^ or _ notation" WARNs, all in 8.3, for F_b (and F_T): Unicode has no reliable subscript b or T; the subject notes use F_T as a label. Accepted.

## Word totals (validate.py)
8.1 195 → 190; 8.2 217 → 276; 8.3 221 → 249; 8.4 226 → 266; TOTAL 859 → 981 (+14%). WARN: 5, PROBLEMS: 0.

## Gateway cost
run 0.393 + recheck1 0.191 + recheck2 0.073 + recheck3 0.117 ≈ $0.77.
