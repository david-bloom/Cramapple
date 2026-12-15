# AP Physics 1 Unit 7 (7.1 to 7.4): checker results

Checkers: openai/gpt-6.1-sol and moonshotai/kimi-k3.1-pro, clean and planted copies, arbitrated by Claude.

## Controls (plants.json)
| Topic | Field | Plant | gpt-6.1-sol | kimi-k3.1-pro |
|---|---|---|---|---|
| 7.1 | mechanism table | "Pendulum, small angle" changed to "Pendulum, any angle" (dropped condition) | caught | caught |
| 7.2 | mechanism table | "√ℓ and 1/√g" changed to "√ℓ and √g" (wrong dependence on g) | caught | caught |
| 7.3 | mechanism table | equilibrium row v and a swapped (v = 0, a maximum) | caught | caught |
| 7.4 | Full credit | ½k(2A)² = 2(½kA²), "energy doubles" (arithmetic slip) | caught | caught |

Both models caught all four plants, so their clean passes are usable for every topic.

Run note: kimi's first clean call (7.1 to 7.3) failed with a connection reset (NO JSON); it was rerun per topic (rerun1) and passed 7.1 and 7.3, and flagged 7.2 (below).

## Real defects found and fixed
1. 7.2 steps, step 2 (both models): "factor change in the variable inside the root; T changes by the square root of that factor" was wrong for k and g, which sit in the denominator (quadrupling k halves T). Fixed: "Find the factor change in the whole quantity inside the root (m/k or ℓ/g); T changes by the square root of that factor." Full credit (2) now says "so m/k grows by 4" to demonstrate it.
2. 7.3 Full credit (gpt): step 2 says "give v and a there", but answer (2) gave only the speed at equilibrium. Fixed: (2) now states v = 0 and maximum-magnitude a toward equilibrium at each peak or trough, and a = 0 with maximum speed at each equilibrium crossing.
3. 7.4 Link (gpt): "U = ½k(Δx)² ... E = U + K finds the speed" is only complete for a horizontal spring (a vertical one also needs gravitational U). Fixed: "for a horizontal spring-object system".

Found in my own final read (fixed and rechecked): 7.3 Link said velocity is zero "at the peaks"; now "at each peak and trough" (troughs are turning points too). Same wording issue fixed in 7.3 Full credit before its recheck ("peak or trough").

## Suggestions
- 7.4, gpt (suggestion, about the source): the published `core` and `am` say "spring potential energy is minimum" at equilibrium, which holds for a horizontal spring but not for a vertical one (the spring is stretched at equilibrium; total U is minimum). The draft's table uses U (total) and does not say "spring PE", so nothing to change in the draft. Noted as a minor source imprecision, not a defect in the draft.
- 7.3 and 7.4 recheck, gpt: two "suggestion" notes that merely confirm the Links are correct standard physics; no change needed.

## Checker mistakes rejected
None.

## Final status per topic
| Topic | gpt-6.1-sol | kimi-k3.1-pro | Final text checked by |
|---|---|---|---|
| 7.1 | pass (run, rerun1) | pass (rerun1) | both, unchanged since |
| 7.2 | pass (recheck1) | pass (recheck1) | both |
| 7.3 | pass (recheck2) | pass (recheck2) | both |
| 7.4 | pass (recheck1, suggestion only) | pass (run, recheck1) | both |

All four topics are clean on both models on their final text.

## What the checkers cannot show
Sources (published fields, worked examples, CED excerpt) are treated as true. Derived facts (T ∝ 1/√k, pendulum period independent of mass, f halves when T doubles, velocity as the x–t slope, the horizontal-spring condition) are judged on physics only. Unit 7 has no CED boundary statements, so no "Not tested" lines were written.

## WARN lines left
- 7.1 core_idea: `ma_x = −kΔx` uses `a_x` (subscript x has no reliable Unicode form; accepted WARN per the Physics 1 subject note).

## Word totals (validate.py)
7.1 198 -> 209; 7.2 211 -> 193; 7.3 228 -> 240; 7.4 218 -> 215; TOTAL 855 -> 857 (+0%). PROBLEMS: 0.

## Gateway cost
run $0.221 + rerun1 $0.150 + recheck1 $0.214 + recheck2 $0.081 = about $0.67 (kimi's failed first clean call reported no cost).
