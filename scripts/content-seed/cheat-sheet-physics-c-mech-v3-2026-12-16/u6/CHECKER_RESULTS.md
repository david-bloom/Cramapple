# AP Physics C: Mechanics Unit 6 (6.1 to 6.6): checker results, Cheat Sheet v3 drafts (2026-12-16)

The checkers were openai/gpt-6.1-sol and moonshotai/kimi-k3.1-pro, run through `check_unit.py`. Raw output is in `check_out/`. Unit 6 has no Reference entries and no hooks.

## Controls (plants.json)
| Topic | Field | Plant | GPT | Kimi |
|---|---|---|---|---|
| 6.2 | answer_move | W = ½CΘ² changed to ½CΘ³ (wrong exponent from the integral) | caught | caught |
| 6.3 | answer_move | L⃗ "+z" changed to "−z" (cross-product direction) | caught | caught |
| 6.5 | mechanism | during slipping, ω "increases" changed to "decreases" (sign of the friction torque) | caught | caught |
| 6.6 | core_idea | E_total = −GMm/2r changed to −GMm/r | caught | caught |

Both models caught all four plants. No plant was placed in 6.1 or 6.4. All four plant targets are still present in the final text.

How the Kimi plant result was obtained: Kimi's first planted call for 6.4 to 6.6 failed with a connection reset (`run_plant_1_NOJSON.txt`). `rerun1` runs only the clean copies, so I renamed Kimi's first-run files (`run_clean_2`, `run_clean_3` and `run_plant_2` now hold batch 0 of the first run) and reran Kimi's clean and planted copies for 6.4 to 6.6 as `run_clean_0` and `run_plant_0`. The clean rerun1 calls for 6.4 to 6.6 (both models) were extra calls; they did not need to be made.

## Real defects found and fixed
- 6.2 mechanism and Link (GPT): "Area under τ vs t = ΔL" and "this work is the term that changes ½Iω²" did not say "net". The row now reads τ_net. The Link now reads "for a rigid body turning about a fixed axis, the work done by the net torque equals the change in ½Iω²".
- 6.3 core, mechanism and step 2 (GPT): the same net-torque issue. They now read ∫ τ⃗_net dt = ΔL⃗, "τ_net vs t graph" and "∫ τ_net dt".
- 6.3 core (GPT): "in the direction of the torque" was true only for a torque of fixed direction. It now reads "it points along the torque when the torque keeps one direction".
- 6.4 Link (GPT, in the clean and planted copies): "gravity points along r⃗ toward the central object" reversed the direction. With r⃗ drawn from the central object, gravity is antiparallel to it. The Link now reads "acts along the line to the central object (opposite to r⃗ drawn from it)".
- 6.4 step 3 (GPT, planted copy, a finding on unplanted text): "do not hold ω, or one part's L, constant" was too absolute. It now reads "do not assume ω, or one part's L, stays constant just because the total L does".
- 6.5 mechanism (GPT, twice): the slipping-sphere equations needed their assumptions. The intro now reads "Slipping on a level surface, kinetic friction the only horizontal force, v_cm > Rω; forward and forward spin positive". The last row now says the sphere "then rolls without slipping".

## Suggestions applied
- 6.4 mechanism (GPT): L = Iω now carries "with the parts sharing one ω".
- 6.5 core (GPT, twice): the exclusion now quotes the full CED sentence: "Rolling friction is beyond the scope of AP Physics C: Mechanics."

## Found in my own strict read (fixed, then rechecked)
- 6.3 Link: "ΔL = ∫ τ dt = 0" now reads "with zero net external torque on a system, ΔL = ∫ τ_net dt = 0".
- 6.4 Weak: its error (holding ω constant) breaks step 3 as well as step 2. It now names "steps 2 and 3".

## Checker mistakes rejected
None.

## Source note
- CED excerpt 6.3 (GPT suggestion in the run and in recheck1): "Angular impulse has the same direction as the exerted torque" holds only for a torque of fixed direction. The draft states that condition.

## Final status per topic (final text)
| Topic | Last check on final text | GPT | Kimi |
|---|---|---|---|
| 6.1 | run (unchanged since) | pass | pass |
| 6.2 | recheck1 | pass | pass |
| 6.3 | recheck1 | pass (source suggestion only) | pass |
| 6.4 | recheck1 | pass | pass |
| 6.5 | recheck1 | pass | pass |
| 6.6 | run (unchanged since) | pass | pass |

## What the checkers cannot show
The checkers treat the published fields, the worked examples and the CED excerpt as true. They judged the facts I derived beyond those sources (the NEW items below) as physics only. They see only the Unit 6 excerpt. The 6.6 Kepler line rests on the excerpt's own pointer to 2.10, and I checked the 2.10 wording ("does not expect students to know Kepler's first or second laws") with `subjects.py ap_physics_c_mechanics 2`.

## NEW (standard physics, not in the topic's sources)
- 6.1 mechanism: "Each point moves at v = rω about the axis, so ΣK = Σ½m(rω)² = ½(Σmr²)ω² = ½Iω²."
- 6.2 core: "(θ in radians)". 6.2 mechanism: the sign rows "τ in the same sense as the rotation | W > 0" and "τ opposite to the rotation | W < 0".
- 6.2 Link: "for a rigid body turning about a fixed axis, the work done by the net torque equals the change in ½Iω²". The 6.2 wsu supports this only loosely ("changes rotational energy").
- 6.3 core: "it points along the torque when the torque keeps one direction" (a condition the CED leaves out).
- 6.3 mechanism: "L about O is set by O's perpendicular distance from the line" and the unit-vector cross products "î × ĵ = k̂, ĵ × k̂ = î, k̂ × î = ĵ; reversing the order flips the sign".
- 6.4 mechanism: the converse row "Mass moved away from the axis | increases | decreases | constant".
- 6.4 Link: gravity is central, so r⃗ × F⃗ = 0 about the central object.
- 6.5 mechanism: the slipping-sphere table, "Ma_cm = −μₖF_N: v_cm decreases", "I_cmα = μₖF_N·R: ω increases" and "Slipping ends at v_cm = Rω; it then rolls without slipping", for its stated assumptions.
- 6.6 core: "so U_g < 0 at any finite r". 6.6 mechanism: "K is largest where r is smallest" (it follows from constant K + U_g). 6.6 Link: GMm/r² = mv²/r gives K = GMm/2r. The 6.6 excerpt says only that K = −½U is "derived".

## WARN lines left, and why
There are 21 WARN lines, all `^ or _ notation`. Each one is an accepted subscript with no reliable Unicode form: K_rot, v_cm, I_cm, a_cm, x_cm, τ_net, U_g, E_total, v_esc, F_N and K_total.

## Word totals (validate.py)
TOTAL words 999 -> 1584 (+59%), WARN: 21, PROBLEMS: 0.

## Gateway cost (from the script lines)
About $1.16 in total:
- run: GPT $0.110, Kimi $0.269
- rerun1: GPT $0.047, Kimi $0.192
- Kimi rerun of the plant batch: $0.220
- recheck1: GPT $0.054, Kimi $0.269
