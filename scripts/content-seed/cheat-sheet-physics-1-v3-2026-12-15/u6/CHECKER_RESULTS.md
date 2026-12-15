# AP Physics 1 Unit 6 (6.1 to 6.6): checker results, Cheat Sheet v3 drafts (2026-12-15)

Checkers: openai/gpt-6.1-sol and moonshotai/kimi-k3.1-pro, through `check_unit.py`. Raw output is in `check_out/`. Unit 6 has no Reference entries and no hooks.

## Controls (plants.json)
| Topic | Field | Plant | GPT | Kimi |
|---|---|---|---|---|
| 6.2 | core_idea | Δθ "in radians" changed to "in degrees" | caught | caught |
| 6.4 | mechanism | pulling mass inward gives ω "decreases" (should be increases) | caught | caught |
| 6.5 | mechanism | v_cm = rω changed to v_cm = ω/r | caught | caught |
| 6.6 | core_idea | v_esc = √(2GM/r) changed to √(GM/r) | caught | caught |

Both models caught all four plants. No plant was placed in 6.1 or 6.3. The plant in 6.6 was repointed once, after "M the central mass" was added to that line, and the script asserted the match each time.

## Real defects found and fixed
- 6.1 Weak (GPT): "any speed or height ... changes" was more absolute than the source ("usually changes"). It now says "will generally be wrong".
- 6.3 core/steps (GPT, then Kimi in step 3): "angular impulse = τΔt = ΔL" had no condition. It now reads "Constant net torque: τ_netΔt = ΔL". Step 3 now reads "τ_netΔt if τ_net is constant, else the area under τ_net vs t".
- 6.3 mechanism/Full credit (both models, three rounds): "another point gives a different L" was stated as certain, but the source says "can have different values". The table row now says "L can differ (it does if r sin θ differs)". Full credit now says "a point at another perpendicular distance from the line would give a different L".
- 6.3 mechanism (GPT): "r sin θ = perpendicular distance" needs straight-line motion. The row now reads "Object moving in a straight line past P".
- 6.4 step 2 (GPT): I₀ω₀ = Iω was presented as the general form. It now reads "total L before = total L after (sum over the parts); with one shared ω, I₀ω₀ = Iω".
- 6.4 Link (GPT): the satellite's angular momentum had no reference point. It now reads "about the central object".
- 6.5 Link (both models): a_cm = rα was used without its condition. It is now limited to "an object rolling without slipping".
- 6.5 core (GPT): the exclusion is now quoted with the CED wording, "precise mathematical relationships between linear and angular quantities".

## Found in my own strict read
- 6.3 step 1 used "about ___", which raised a WARN (underscores). It now reads "write “about P” or “about the axis”".
- 6.3 mechanism went over the cap twice while I was fixing it. I shortened it and rechecked.
- 6.4 core grammar ("share L among parts, not change the total") was rewritten.
- 6.6 escape speed mixed m₁m₂ and M. Added "M the central mass".
- 6.6 Link was reworded so it reads as a link back to 2.9.

Process incident: another agent ran my top-level scratchpad build script once. That reverted the first round of fixes before recheck1 ran, so recheck1 judged partly reverted text. I reapplied all the fixes and rechecked every changed topic again (recheck2 onward). recheck4 ran on a 6.3 text that was 7 characters over the cap. It was shortened, then rechecked again (recheck5, recheck6).

## Suggestions left
- 6.3 (GPT, repeated): quote the whole 6.3 boundary statement. Left as is: the full sentence does not fit the 360 cap. The quoted fragment gives the exclusion's exact scope, and the line says magnitudes with CW/CCW signs are expected.
- 6.3 (GPT): Full credit does not demonstrate step 3. Left as is: the worked question asks only for L, and the brief allows labelling only the steps that are demonstrated.
- 6.5 source (both models): see the source defect below. The draft already avoids the problem.

## Checker mistakes rejected
None. Every finding was either a real defect, an accepted wording issue, or a suggestion handled above.

## Final status per topic (final text)
| Topic | Last check on final text | GPT | Kimi |
|---|---|---|---|
| 6.1 | recheck2 | pass | pass |
| 6.2 | run (unchanged since) | pass | pass |
| 6.3 | recheck6 | pass | pass |
| 6.4 | recheck2 | pass | pass |
| 6.5 | recheck2 | pass (suggestions only) | pass |
| 6.6 | recheck2 | pass (suggestion only) | pass |

## What the checkers cannot show
They treat the published fields, the worked examples and the CED excerpt as true. Facts derived beyond those sources (NEW items below) were judged only as physics. The 6.6 Kepler exclusion comes from the Unit 2 excerpt (2.9), which the checkers do not see; I checked it against `subjects.py ap_physics_1 2`.

## NEW (standard physics, not in the topic's sources)
- 6.3 mechanism: "r sin θ = perpendicular distance from P to the line (d at closest approach)", for straight-line motion (geometry).
- 6.4 mechanism: the row "Mass moved farther from the axis | increases | decreases | constant" (the converse of the source case).
- 6.2 mechanism: "τ opposite to Δθ | W < 0: energy out of the system" (sign convention).
- 6.6 core: "so U_g < 0 at any finite r".
- 6.6 Link: "Gm₁m₂/r² = m₂v²/r" (gravity as the centripetal net force, Unit 2 content).
- 6.5 Link: combining τ_net = Iα and Newton's second law for the center of mass with a_cm = rα.

## Source defect
- 6.5 `answer_move` (and `qt`): "use v_cm = r omega and K = 1/2 mv_cm^2 + 1/2 I omega^2 only when that condition applies". The kinetic-energy split holds while slipping too. Only the v_cm = rω link needs rolling without slipping. Corrected: "use v_cm = rω only when rolling without slipping applies; K = ½mv_cm² + ½Iω² holds either way."

## WARN lines left (17)
All are `_` notation in v_cm, K_rot, K_total, U_g, a_cm, τ_net, v_esc, Δx_cm. Unicode has no subscript that renders reliably for these letters, so they are accepted WARNs (as for a_x in the subject note).

## Word totals (validate.py)
6.1 205 → 226; 6.2 197 → 246; 6.3 231 → 279; 6.4 211 → 233; 6.5 214 → 205; 6.6 222 → 218. TOTAL 1280 → 1407 (+10%), WARN 17, PROBLEMS 0. The old totals include the retired qt recap.

## Gateway cost
run 0.627; recheck1 0.337; recheck2 0.273; recheck3 0.155; recheck4 0.108; recheck5 0.081; recheck6 0.060. Total about $1.64.

## Parent pass (parent1, gpt-6.1-sol over all topics) and fix
- 6.5 suggestion applied: K_total now reads "½mv_cm² + ½I_cmω², with I about the center of mass", so students do not use the contact-point inertia and double-count.
- parentfix1 "6.5": clean on kimi-k3.1-pro; pass on gpt-6.1-sol (source-only suggestion).
