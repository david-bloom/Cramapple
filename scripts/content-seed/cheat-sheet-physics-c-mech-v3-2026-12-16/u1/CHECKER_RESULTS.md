# AP Physics C: Mechanics Unit 1 (topics 1.1 to 1.5): checker results, 2026-12-16

Checkers: openai/gpt-6.1-sol and moonshotai/kimi-k3.1-pro, via `check_unit.py` (run, rerun1, recheck1, recheck2). Raw output: `check_out/`. kimi returned NO JSON for `run_clean_0` (1.1 to 1.3); `rerun1` re-ran 1.1, 1.2 and 1.3 one per call on both models.

## Controls (plants)
| Topic | Field | Planted defect | gpt-6.1-sol | kimi-k3.1-pro |
| 1.2 | Full credit | a(t) = dv/dt = 12t − 12 changed to 12t² − 12 (wrong derivative) | caught | caught |
| 1.3 | mechanism table | "Linear in t" row (midpoint value × Δt is exact) relabelled "Quadratic in t" | caught | caught |
| 1.4 | Full credit | arctan(4/3) ≈ 53.1° changed to 36.9° north of east | caught | caught |
| 1.5 | mechanism table | maximum height v_y0²/(2g) changed to v_y0²/g | caught | caught |

Both models caught all four plants, so neither clean pass is untrustworthy in these areas. Every plant target still exists in the final text (no repointing needed).

## Real defects found and fixed
- 1.1 Know (gpt): "never the magnitudes" was too absolute; adding magnitudes gives the right size for same-direction vectors. Now "adding magnitudes gives the right size only when the vectors point the same way".
- 1.1 table (gpt): "Difference of the magnitudes" could be negative. Now "Larger magnitude minus the smaller".
- 1.2 Know (both): "An average over an interval uses only the values at its two ends" overgeneralised (average speed depends on path). Now restricted to average velocity and average acceleration.
- 1.2 Full credit (gpt): the position function being differentiated was never stated. Added "From x(t) = 2t³ − 6t² + 4t (x in m, t in s)".
- 1.3 table (both): "∫ a dt only; the midpoint value × Δt is wrong" was too absolute (a nonlinear a(t) symmetric about the midpoint can make it exact). Now "∫ a dt; the midpoint value × Δt is not generally exact".
- 1.3 Weak (gpt): the explanation treated nonlinearity alone as proof. Now "for this nonlinear a(t) the midpoint value is not the average acceleration".
- 1.3 steps (kimi): step 2 gave ∫ a_x dt and ∫ v_x dt as unlabeled alternatives. Now "Δv_x = ∫ a_x dt or Δx = ∫ v_x dt"; step 3 now also covers the constant-acceleration branch ("Do the algebra, or evaluate the antiderivative ...").
- 1.5 table and step 3 (both): the range row said it uses only the horizontal axis, and step 3 said "solve that axis alone". Range row now "Vertical gives time 2v_y0/g; then v_x0 × that time"; step 3 now "Solve each axis on its own, passing only the shared time between them".
- 1.4 table (kimi defect, gpt suggestion, recheck1): the opposite-direction row had no equal-speed case. Added "zero if equal".

## Suggestions applied or left
- Source-level suggestions (both models), all reported below as source defects and not carried: the 1.2 wsu "not as limits of an average" wording, the 1.2 am/pb restriction of average-rate formulas to two data points, the 1.5 core/pb 3-D qualitative line, and the 1.3 published strong answer's "wrong because ... not linear" reasoning (true for 4t², but nonlinearity alone does not prove it).

## Own strict read
Before recheck1 I read every topic top to bottom and changed:
- 1.2 Know: two bullets restated the Reference entries (instantaneous v and a, moving between x, v, a) for the same job. Merged into one decision bullet (differentiate for a value at one instant, integrate over an interval for a change).
- 1.4 table: header "Resultant speed" did not fit rows that give a direction. Now "Resultant velocity", and the same-direction row says "in that direction".
After recheck2 I read the final text again and found nothing further.

## Checker mistakes rejected
None. Every finding was either real or a source-level note.

## Final status per topic
| Topic | Final text rechecked clean by both models |
| 1.1 | Yes (recheck1) |
| 1.2 | Yes (recheck1; source-level suggestions only) |
| 1.3 | Yes (recheck1) |
| 1.4 | Yes (recheck2) |
| 1.5 | Yes (recheck1; gpt source-level suggestion only) |

## What the checkers cannot show
Sources (published fields, worked examples, Reference entries, CED excerpt) are treated as truth. Derived facts are judged on physics only: the 1.1 angle table (same way, perpendicular, opposite, between), the 1.3 "shape of a(t)" table, the 1.4 combination table, and the 1.5 axis table (time to peak, maximum height, equal-height range 2v_y0/g, speed).

## WARN lines left (7)
All `_` notation: 1.1 core (C_x, C_y, C_z), 1.3 steps and Full credit (a_x, v_x, Δv_x), 1.5 core, table, steps and Full credit (v_x0, v_y0, v_x, v_y, a_y). Accepted per the Physics C: Mechanics subject note (letter subscripts have no reliably rendering Unicode form).

## Words (validate.py)
1.1 185 -> 257; 1.2 218 -> 294; 1.3 224 -> 262; 1.4 218 -> 249; 1.5 215 -> 278. TOTAL 1060 -> 1340 (+26%). PROBLEMS: 0.

## Gateway cost
run about 0.457 (kimi run_clean_0 returned NO JSON, cost not printed); rerun1 0.263; recheck1 0.370; recheck2 0.044. Total about $1.13.
