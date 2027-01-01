# AP Physics C: E&M Unit 13 (13.1-13.6): checker results

Checkers: openai/gpt-6.1-sol and moonshotai/kimi-k3.1-pro. Raw output is in `check_out/`. Drafts only; nothing applied.

## Controls
- Four plants (13.1 `ln(a/b)`; 13.2 wrong Lenz row; 13.4 `NA/ℓ` for `N²A/ℓ`; 13.6 zero current at T/4). Both models caught all four in the first run.
- Plants were run only in the first run. All four still match the final text.

## Real defects and fixes
| Topic | Defect | Found by | Fix |
|---|---|---|---|
| 13.1 | Rotating-loop row did not fix the rotation axis | gpt-6.1-sol, independent reviewer | "about an axis ⊥ B" |
| 13.1 | Constant-B strips given as a general method | gpt-6.1-sol | dA in general; strips for the long wire |
| 13.2 | ∮E · dℓ = −dΦ_B/dt stated without the fixed-loop condition | gpt-6.1-sol | "Through a fixed loop" |
| 13.2 | Exclusion dropped "in free space" | gpt-6.1-sol | Wording restored, then merged into the c bullet below |
| 13.2 | N multiplier without the same-flux condition | gpt-6.1-sol | Condition added to step 2 |
| 13.2 | Φ_B in N·dΦ_B/dt not identified as one turn's flux | independent reviewer | "Φ_B through one turn" |
| 13.2 | CED 13.2.A.4 relation missing | independent reviewer | c = 1/√(ε₀μ₀) added, with the exclusion |
| 13.2 | (πa²B₀/RT) ambiguous, in three fields | independent reviewer | [πa²B₀/(RT)] |
| 13.3 | Table geometry unspecified | first round | Rectangular loop, straight across, B perpendicular |
| 13.4 | q/C used for the size of ΔV with signed q | gpt-6.1-sol | q defined as the size of the charge |
| 13.4 | Full credit part (1) showed only half of step 1 | independent reviewer | dI/dt for the emf and I for the energy; worked example matched |
| 13.5 | Link left the battery in the LC circuit | gpt-6.1-sol | No battery, no resistance |
| 13.5 | CED 13.5.A.3.ii missing | independent reviewer | τ at the initial rate of change added |
| 13.5 | Decay formula did not say the battery is gone | gpt-6.1-sol | "no battery" |
| 13.5, 13.6 | Full credit skipped numerical substitutions | gpt-6.1-sol | Substitutions shown; 13.6 worked example too |
| 13.6 | q(t) never written | independent reviewer | q = Q cos(ωt), I_max = ωQ added |

## Suggestions left
- 13.2: quote the boundary statement in full. The 360-character cap does not allow it; the line keeps the scope ("free space", "deriving it from Maxwell's equations").
- 13.5: the CED's own wording in 13.5.A.4.ii calls stored energy exponential, which is loose for current growth. The draft does not repeat it.

## Checker findings rejected
- 13.3 (gpt-6.1-sol, recheck1, marked defect): state that self-inductance is neglected. The CED treats this topic with resistance only and introduces inductance in 13.4, so the resistive model is the course's standard one. The same model had passed 13.3 in the first run.
- 13.4 (gpt-6.1-sol, recheck1, marked defect): add finite-current and finite-emf conditions to "cannot jump". Impulsive currents and emfs are outside the course.
- 13.6 (kimi-k3.1-pro, first run): capacitor energy belongs to 10.4. Topic 10.4 is Dielectrics; ½QΔV is in 10.3.

## Final status
| Topic | gpt-6.1-sol | kimi-k3.1-pro | Last checked |
|---|---|---|---|
| 13.1 | pass | pass | recheck1 |
| 13.2 | pass, two suggestions | pass | parentfix1 |
| 13.3 | one finding, rejected above | pass | recheck1 |
| 13.4 | one finding, rejected above | pass | recheck1 |
| 13.5 | pass, source note only | pass | recheck2 |
| 13.6 | pass | pass | recheck2 |

No topic was edited after its last check. Kimi's first-run reply for 13.1-13.3 was cut off and did not parse; recheck1 is its first complete result for those topics.

## Validator
0 problems, 17 WARNs. All are underscore subscripts or complicated exponents with no clean Unicode form (Φ_B, U_L, ε_L, I_max, R_eq, e^(−t/τ)).

## Standard or derived physics, not written in the CED
- 13.1: BA cos(ωt) for a rotating loop; flux through the loop beside a long wire, (μ₀Iℓ/2π) ln(b/a).
- 13.2: the Lenz direction table. 13.3: the entering/inside/leaving table; v = v₀e^(−B²ℓ²t/(mR)); I²R = Fv.
- 13.4: q and I cannot jump. 13.5: the explicit growth and decay formulas.
- 13.6: q = Q cos(ωt), I_max = ωQ, T = 2π√(LC), the quarter-cycle table.

## Words and cost
- 1,747 words by the validator's count (nothing published before): 297, 278, 252, 289, 336, 295.
- Gateway: recheck1 $0.45, recheck2 $0.14, total $0.59. The first run's cost was not saved in the folder and is not included.

## Parent pass (2027-01-01)
- `parent1`: gpt-6.1-sol over the final text of all six topics. 13.1, 13.5 and 13.6 pass; 13.3 and 13.4 repeat the two findings rejected above.
- 13.2, real point, fixed: step 2 jumped from |dΦ_B/dt| to the evaluated result. The substitution |d(πa²B₀e^(−t/T))/dt| is now shown in the Full-credit card and the worked example. Rechecked as `parentfix1`: both models pass.
- The parent read every field and recomputed the numbers by script.
