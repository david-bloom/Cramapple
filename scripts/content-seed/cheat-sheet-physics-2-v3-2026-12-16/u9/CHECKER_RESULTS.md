# AP Physics 2 Unit 9 (9.1 to 9.6): checker results, 2026-12-16

Checkers: openai/gpt-6.1-sol and moonshotai/kimi-k3.1-pro, run through `check_unit.py`. Raw output is in `check_out/`.
Rounds: `run` (both models, 3 topics per call), `rerun1` (one topic per call, because kimi returned NO JSON for both clean batches and the second plant batch), then a kimi-only `run "9.1,9.2;9.3;9.4;9.5;9.6"` (one topic per call; this re-ran the kimi plants and the kimi clean pass on the final text) and a gpt-only `recheck1` (one topic per call, final text).

## Controls (plants.json)
| Topic | Field | Plant | gpt-6.1-sol | kimi-k3.1-pro |
|---|---|---|---|---|
| 9.1 | mechanism | T × 2 row gives v_rms × 2 instead of × √2 | caught | caught |
| 9.2 | Full credit | 450 − 273 = 187 °C (arithmetic slip) | caught | caught |
| 9.4 | mechanism | Adiabatic row ΔU = −W (sign flipped) | caught | caught (second kimi run; the first kimi plant call for 9.4 to 9.6 returned NO JSON) |
| 9.5 | mechanism | Doubling thickness L doubles the conduction rate | caught | caught (second kimi run) |

Both models caught all four plants. All plants still match the final text (the script asserts it).

## Real defects found and fixed
- 9.3 Link (both models): "energy lost by the hotter object equals energy gained by the cooler one" lacked its isolation condition. Now "for two objects exchanging energy only with each other".
- 9.4 Know and steps (both): W = −PΔV was given without "constant (or average) external pressure" (the CED condition), and the P-V area was not separated as |W| with a sign. Both fixed.
- 9.4 mechanism (gpt): intro "Each special process fixes one term" was false for the isobaric row. Now "Each special process simplifies ΔU = Q + W".
- 9.4 overlap (kimi): the Q sign convention appeared in both Know and step 2. Removed from Know; Know now carries the P-V area rule instead.
- 9.4 Full credit (kimi, raised as a source issue): the published example is physically inconsistent if read as an isobaric ideal-gas process (see SOURCE DEFECTS). The draft now says "constant external pressure" (the CED's wording for W = −PΔV), and no longer claims the temperature rises; step 3 asks only whether U rises or falls.
- 9.5 mechanism and steps (gpt): the mixing rule and weighted-average formula lacked their conditions. Now "two objects in an insulated container (no phase change)" and step 1 "Insulated system: ...".
- 9.5 Link (gpt): P = AσT⁴ was given for "an object". Now "an ideal blackbody".
- 9.2 step 2 (gpt): implied V, P or T must be constant. Now "plus V, P or T if one is fixed".
- 9.6 step 3 and Full credit (gpt): followed the published answer in attributing the room's larger entropy gain to its size. Now the energy spreads from the hotter coffee into the cooler room, and the same energy raises the cooler room's entropy more than it lowers the coffee's (NEW, standard).

## Own strict read (before the final checks)
- 9.1 Know: "Kelvin temperature measures" changed to the CED's "is characterized by".
- 9.1 step 3: "write no formula" overstated the boundary (the CED says students are not expected to know the form). Now "no formula for the distribution is needed".
- 9.2 Know: the line "hold one variable constant to get a two-variable ratio" repeated step 2 and the table; replaced with "P₁V₁/T₁ = P₂V₂/T₂, valid even when P, V and T all change".
A last read of the final text found nothing further.

## Suggestions
- Verbatim-boundary suggestions for 9.5 and 9.6 Know (gpt, on the planted copy): the lines paraphrase the CED statements without changing their scope ("modeled as independent of temperature"; "Only qualitative treatment of the second law is in scope"). Left.
- Source suggestions (9.1 core, 9.5 strong, 9.6 strong): reported below as source defects; the drafts already avoid them.

## Checker mistakes rejected
- 9.5 Link (kimi, rerun1): "15.4 is Wave-Particle Duality; blackbody radiation is 15.1." Production's 15.4 is "Blackbody Radiation" (15.1 is "Quantum Theory and Wave-Particle Duality"), so the Link is correct.
- 9.6 step 1 (gpt, planted copy only): "energy exchange alone is not the criterion for a closed system". The CED itself frames the closed/isolated contrast by whether energy can be transferred in or out; gpt passed 9.6 on the final clean text. Left.

## Final status per topic
| Topic | Final text checked clean by both models |
|---|---|
| 9.1 | yes (gpt recheck1; kimi second run; only a source suggestion) |
| 9.2 | yes (gpt recheck1; kimi second run) |
| 9.3 | yes (gpt recheck1; kimi second run) |
| 9.4 | yes (gpt recheck1; kimi second run) |
| 9.5 | yes (gpt recheck1; kimi second run; only a source suggestion) |
| 9.6 | yes (gpt recheck1; kimi second run; only a source suggestion) |

No text changed after those checks.

## Source issues (published fields, not edited)
- 9.1 core: reads the "only expects ... collisions in one and two dimensions" limit as an inclusion (already known); also says "average (root-mean-square) kinetic energy" (rms describes the speed, not the energy).
- 9.1 wsu, 9.4 wsu, 9.5 wsu: exam-frequency claims ("questions are built to catch students ...", "Nearly every quantitative Unit 9 free-response question ...", "tested constantly"). Not carried.
- 9.4 worked example: "compressed at a constant pressure of 1.5 × 10⁵ Pa ... releasing 900 J". For an ideal gas held at constant pressure, nRΔT = PΔV = −2250 J, so T falls and (monatomic) ΔU = −3375 J and Q = −5625 J; ΔU = +1350 J is impossible. The first-law arithmetic (W = +2250 J, ΔU = +1350 J) is right only if the 1.5 × 10⁵ Pa is a constant external pressure not equal to the gas pressure. Fix the wording ("constant external pressure") or the data (Q = −5625 J, ΔU = −3375 J).
- 9.5 strong: "the water's much larger mass and specific heat" (already known; the water's mass is smaller, its heat capacity is larger). T = 30.6 °C is right.
- 9.6 strong: "its energy becomes concentrated within a smaller temperature range", and the room's larger entropy gain attributed to its size. The standard reason is that the room is cooler.
- 9.1 title: Production "Kinetic Theory: Temperature and Pressure" differs from the fact pack's "Kinetic Theory of Temperature and Pressure"; the Production title is kept.

## What the checkers cannot show
Sources (published fields, worked examples, Reference, CED excerpt) are treated as true. Derived facts (the v_rms scaling table, the graph shapes for fixed V, P or T, the process table, the weighted-average mixing formula, the conduction scaling table, the entropy table, and the Links) were judged on physics only. The checkers did not see Unit 15; the 9.5 Link to 15.4 was checked against the Unit 15 snapshot title by the author.

## WARN lines left (8)
All are `_` subscripts with no reliable Unicode form, accepted under the subject note: K_avg, v_rms, k_B (9.1 core, mechanism, steps, Weak, Full credit, Link; 9.2 core) and V_f, V_i (9.4 steps).

## Word totals (validate.py)
9.1 285 -> 253; 9.2 248 -> 255; 9.3 273 -> 282; 9.4 286 -> 298; 9.5 248 -> 262; 9.6 271 -> 253; TOTAL 1611 -> 1603 (+0%). PROBLEMS: 0.

## Gateway cost
run 0.211 (three kimi calls returned NO JSON with no cost line), rerun1 0.616, kimi second run 0.611, gpt recheck1 0.085: about $1.52 in total.
