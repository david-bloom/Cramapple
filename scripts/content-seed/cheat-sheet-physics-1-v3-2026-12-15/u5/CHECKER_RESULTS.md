# AP Physics 1 Unit 5 (5.1 to 5.6): checker results, 2026-12-15

Checkers: openai/gpt-6.1-sol and moonshotai/kimi-k3.1-pro, via `check_unit.py` (run, then recheck1 to recheck4). Raw output is in `check_out/`.

## Controls (planted defects)
| Topic | Field | Plant | GPT | Kimi |
|---|---|---|---|---|
| 5.1 | core_idea | ω² = ω₀² + 2α(θ − θ₀) changed to ω² = ω₀² + α(θ − θ₀) | caught | caught |
| 5.3 | core_idea | τ = rF sin θ changed to rF cos θ | caught | caught |
| 5.4 | mechanism | point mass moved r to 2r: contribution ×4 changed to ×2 | caught | caught |
| 5.5 | mechanism | ΣF ≠ 0, Στ = 0 row: "ω constant" changed to "ω changes" | caught | caught |

Both models caught all four plants. The 5.4 plant was repointed after the "quadruples" wording change (now "Its mr² quadruples" to "Its mr² doubles").

## Real defects found and fixed
- 5.3 Full credit: used F sin 0° for a force pointing along the rod toward the hinge. With θ defined as the angle between r (axis to point) and F, θ = 180°. Fixed to "θ = 180°, so F⊥ = F sin 180° = 0" (both models).
- 5.5 Know: "(an object at rest stays at rest)" broadened rotational rest to overall rest; Στ = 0 with ΣF ≠ 0 still lets the center of mass accelerate. Fixed to "an object that is not rotating stays not rotating", as the source says (Kimi).
- 5.5 Full credit: torques Fd₁ and Fd₂ need perpendicular lever arms. Fixed to "perpendicular lever arms d₁ ≠ d₂" (both models).
- 5.6 Link: "multiplies the same net torque by Δt" holds only for a constant or average net torque. Fixed to "a constant (or average) net torque" (both models).
- 5.2 Know and Full credit: v = rω used as a speed while 5.1 allows a signed ω. Added "as magnitudes" in Know and "the angular speed ω" in Full credit (GPT).
- Own read: 5.4 parallel-axis bullet left d undefined: added "d = distance between the axes". 5.1 Link said "this shared ω and α" before sharing was introduced: reworded.
- A cap overrun (5.4 core_idea, 361 of 360) was introduced by a fix and checked once in that state (recheck2); it was trimmed and the final text rechecked (recheck3, recheck4).

## Suggestions
- Applied: 5.1 Full credit names the axis ("About the wheel's axis, CCW is positive"); 5.4 parallel-axis d is the distance between the parallel axes; hoop vs disk now says "central axis"; "4 times larger" changed to "quadruples" (ambiguity).
- Applied as an overlap fix: 5.4 mechanism row "axis through vs away from the center of mass" repeated the Know bullet for the same job (Kimi); row removed.

## Checker remarks on the sources (not draft defects)
- GPT, repeatedly: the CED fact pack's misconception note says a horizontal hinge force "cannot balance torque about the hinge"; any force at the hinge has zero torque about the hinge, so the explanation is misleading. This is in the fact pack, not in a published field; the drafts do not use it. Reported to the parent.

## Checker mistakes rejected
None needed rejecting; every finding was either fixed or applied.

## Final status per topic
| Topic | GPT | Kimi | Last check |
|---|---|---|---|
| 5.1 | clean (one source remark only) | clean | recheck3 |
| 5.2 | clean | clean | recheck1 |
| 5.3 | clean (one source remark only) | clean | recheck1 |
| 5.4 | clean | clean | recheck4 |
| 5.5 | clean (one source remark only) | clean | recheck1 |
| 5.6 | clean (one source remark only) | clean | recheck1 |

Every topic's final text was rechecked by both models.

## What the checkers cannot show
Sources (published fields, worked examples, CED excerpt) are treated as truth; derived facts (the linear/rotational graph analogies in 5.1, the decision table in 5.5, the a_T = rα link row in 5.6) are judged on physics only. Nothing here has been rendered or human-read.

## WARN lines left (7)
All are `_` notation: a_T (5.2 core, mechanism, steps, link; 5.6 mechanism, steps) and I_cm (5.4 core). These are the CED's own symbols; subscript T and cm have no reliable Unicode form (accepted WARN, as for a_x in the Physics 1 notes).

## Word totals (validate.py)
TOTAL words 1209 -> 1422 (+18%), WARN 7, PROBLEMS 0. Per topic: 5.1 212 -> 268; 5.2 212 -> 228; 5.3 205 -> 263; 5.4 189 -> 218; 5.5 193 -> 225; 5.6 198 -> 220 (old totals include the retired `qt`).

## Gateway cost
About $1.12 across run and recheck1 to recheck4.

## Parent pass (parent1, gpt-6.1-sol over all topics) and fix
- 5.4 defect: "d = distance between the axes" did not say the reference axis passes through the center of mass. Now: "Among parallel axes, I is smallest through the center of mass; parallel axis: I′ = I_cm + Md², d = distance from the center-of-mass axis." (348 characters.)
- parentfix1 "5.4": clean on gpt-6.1-sol and kimi-k3.1-pro.
