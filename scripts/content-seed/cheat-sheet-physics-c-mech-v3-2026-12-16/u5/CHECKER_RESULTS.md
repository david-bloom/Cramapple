# Checker results: AP Physics C: Mechanics, Unit 5 (5.1 to 5.6), 2026-12-16

Checkers: openai/gpt-6.1-sol and moonshotai/kimi-k3.1-pro, each given the clean and the planted copies (3 topics per call in the first run). Kimi returned NO JSON on the first clean batch for 5.4 to 5.6, so that batch was rerun one topic per call (`rerun1`). The rerun also called GPT again.

## Controls (plants)
| Topic | Field | Plant | GPT | Kimi |
| 5.1 | answer_move | α(t) = dω/dt = 6Bt changed to 6Bt² (wrong derivative) | caught | caught |
| 5.3 | what_students_need_to_understand | ĵ × î row changed from −z to +z (sign flip) | caught | caught |
| 5.4 | answer_move | ML²/3 changed to ML²/2, "half of" (wrong integral) | caught | caught |
| 5.6 | core_idea | dropped the no-slip condition on a = rα | caught | caught |

Both models caught all four plants, so neither model's clean pass is known to be blind in any area. The 5.6 plant was repointed three times as the bullet it targets was reworded. The catch was recorded on the first version ("They always connect through a = rα, for any rotating object."). The current plant, which says rolling holds "with or without slipping", plants the same defect.

## Real defects found by the checkers, and the fixes
- **5.2 mechanism table (GPT):** "Size rα" is a magnitude only when α is unsigned, and "α = 0 (steady spin)" over-reads a single instant. Fix: the intro now says ω and α are magnitudes, and the last column reads "Zero at an instant when".
- **5.4 core (GPT, both rounds; Kimi in round 2):** the parallel-axis theorem needs parallel axes, and the "least I through the cm" claim holds among parallel axes ("in a given plane"). Fix: "I′ = I_cm + Md², d between parallel axes; of those, the cm axis has least I."
- **5.4 Link (GPT):** it implied that I can be shifted to any axis. Fix: "from I_cm about a parallel axis, I′ = I_cm + Md² shifts it there." An earlier rewording ("when that axis is parallel to one through the cm") was vacuous, which I found in my own read and replaced.
- **5.4 Full credit (Kimi, recheck2):** r = x needs the axis perpendicular to the rod, as the question states. Fix: "Axis through one end, perpendicular to the rod".
- **5.5 steps and mechanism (both models):** step 2 required both ΣF = 0 and Στ = 0 even though step 1 allows only one to apply. Step 3 (put the axis through an unknown) was not demonstrated by the conceptual Full-credit answer. The mechanism bullet used ΣF = 0 without saying translational equilibrium holds. Fixes: step 2 now says "Write each needed condition as its own equation". Step 3 is now "Give each torque its own lever arm and sign, then sum", which the answer demonstrates. The bullet now opens with "If translational equilibrium also holds". The Full-credit answer was relabelled (1) to (3), with the illustrative-numbers label at its start.
- **5.6 core (GPT, four rounds):** the a = rα bullet went from too absolute to too broad, then made "a point always has a_T = rα" ignore translation of the axis. Final wording, clean on both: "No-slip constraints link the two: a_cm = rα for a body rolling without slipping; a string's a = rα where it leaves a fixed-axis pulley without slipping." This states sufficient conditions only.
- **5.6 Link (GPT, two rounds):** "static friction supplies the torque" and "static friction points up the slope" were stated for any rolling. Fix: "for an object rolling freely up an incline: static friction points up the slope and need not equal μₛF_N". The CED excerpt's 2.30/8 item, a disk and a ring rolling up ramps, is the source context. It is not quoted.

## Suggestions applied or left
- 5.5 core "Not expected" line (GPT suggestion: use the exact wording). The text "analyzing rotation in multiple planes at the same time" keeps the CED's scope ("does not expect students to simultaneously analyze rotation in multiple planes"). It was left as is.
- 5.4 calculus-scope bullet (GPT suggestion in recheck3; it had been a defect in the earlier rounds): the verbatim CED sentence is about 400 characters, more than the whole 360-character Know cap. The bullet now keeps every element of the scope: derivations of I; thin rods of any density with the axis ⊥ the rod; thin cylindrical shells, disks and bodies made of coaxial rings or shells, about the central axis. It is a paraphrase. This is a documented disagreement, not a defect.

## Checker mistakes rejected
- None outright. GPT's successive 5.6 objections were each partly right, and each was answered by narrowing the claim, not by rejecting it.

## Source problem reported by a checker
- **CED excerpt (fact pack), Unit 5 "Documented misconceptions":** the first bullet says the correct answer was "f_D < f_R (kinetic friction on the disk less than on the ring)". A later bullet says the kinetic friction forces are equal (f = μₖF_N, with the same mass, ramp and μₖ). These contradict each other. The first bullet probably means static friction. The drafts do not use either.

## Final status per topic
| Topic | Last check | GPT | Kimi |
| 5.1 | run (unchanged since) | clean | clean |
| 5.2 | recheck1 | clean | clean |
| 5.3 | recheck1 (one-word change in core: "F·(lever arm)") | clean | clean |
| 5.4 | recheck3 | pass (one suggestion, documented above) | clean |
| 5.5 | recheck1 | clean | clean |
| 5.6 | recheck6 | clean | clean |
Every final text was rechecked by both models. No topic was edited after its last check.

## My own final read (strict)
It found and fixed three things before recheck1: the 5.3 "|τ| = F × lever arm" (× clashes with the cross product; now "F·(lever arm)"), the vacuous 5.4 Link, and the 5.6 Full credit's silence on gravity's torque (now "the axle's force (and gravity, for a disk centered on the axle) acts through it"). After recheck5 it found that the 5.6 Link wording "under gravity alone" was misleading (normal force and friction also act) and changed it to "rolling freely", which recheck6 then passed.

## What the checkers cannot show
Sources (published fields, worked examples, CED excerpt) are treated as true. Derived and standard facts (unit-vector cross products, σ·2πr dr, the center-axis rod limits, a < g for the pulley, the evaluated ML²/3) were judged on the physics only. There is no render check.

## WARN lines left (10), all accepted
Every WARN is the "^ or _ notation" check, from subscripts that have no reliable Unicode form: a_T (5.1 Link; 5.2 core, steps and Full credit), I_cm (5.4 core and Link), α_sys, τ_net, I_sys and a_cm (5.6 core, steps and Full credit), and F_N in μₛF_N (5.6 Link). The subject note accepts I_cm, a_cm and F_N; a_T, τ_net, α_sys and I_sys follow the same rule.

## Word totals (validate.py)
5.1 171 → 241; 5.2 183 → 242; 5.3 183 → 245; 5.4 187 → 284; 5.5 177 → 262; 5.6 176 → 273. TOTAL 1077 → 1547 (+44%). WARN 10, PROBLEMS 0.

## Gateway cost
About $1.87 across run, rerun1 and recheck1 to recheck6, summed from the script's per-call lines. The cost of the one NO JSON call is not printed.
