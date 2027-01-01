# Checker results: AP Physics C: E&M Unit 11 (11.1 to 11.8)

Models: openai/gpt-6.1-sol (GPT) and moonshotai/kimi-k3.1-pro (Kimi). Drafts only. These are new topics with nothing published, so the source is the CED (PDF pages 72 to 86) and the fact pack's Unit 11 section.

## Controls
Four plants, all caught by both models in `run`; all four target texts are still present in the final text.

| Topic | Plant |
|---|---|
| 11.3 | slope 1.4 changed to 1.2 Ω/m |
| 11.4 | series: brighter bulb changed to the smaller R |
| 11.5 | ΔV_terminal = ε + Ir |
| 11.8 | 37% changed to 63% when discharging |

The plants were not rerun in the recheck rounds (rechecks are clean-copy only).

## Real defects and fixes

| Found in | Topic, field | Defect | Fix |
|---|---|---|---|
| run (both) | 11.1 Link | Stopping the I_enc integral at r is wrong for a loop outside the wire | Outside the wire, stop at R |
| run (GPT) | 11.3 core | R = ∫ρ(x) dx/A had no uniform-area condition | "uniform A" added |
| run (GPT) | 11.4 Link | P = ε²/R had no stated conditions | Fixed R, self-inductance neglected |
| run (GPT) | 11.5 core | "Unequal batteries" broadened the exclusion | CED words quoted |
| run (GPT) | 11.5 worked example | "1/6.0 Ω" was ambiguous in units | 1/(6.0 Ω) |
| run (GPT) | 11.8 core | τ = R_eqC_eq had no condition; "less than the smallest" had no clear subject | Condition added; "C_eq is less than the smallest C" |
| run (GPT) | 11.8 table | Equals signs used for t ≫ τ | ≈ |
| Independent reviewer | 11.8 step 1 | I = dq/dt holds only when charging | I = −dq/dt when discharging added |
| Independent reviewer | 11.4 core | "Only expected: analyzing ..." was hard to parse | Scope line reworded |
| Independent reviewer | 11.3 core | Temperature dependence of ρ sat unreconciled with CED 11.3.B.1.ii | "an ohmic material is modeled with constant ρ"; "same R for all currents" shortened to fit the cap |
| Independent reviewer | 11.8 Full credit, worked example | e^(−t/RC) did not match −t/(RC) elsewhere | e^(−t/(RC)) |
| recheck1 (GPT) | 11.2 step 1 | A terminal-to-terminal path was called a closed loop | "every closed loop that includes the battery" |
| recheck1 (GPT) | 11.4 core | The reworded scope line had lost the CED's "only expects" | "you are only expected to analyze" |
| recheck1 (GPT) | 11.5 core | "Ideal parts" was wider than the CED's list | "Batteries, wires, meters" |
| recheck1 (GPT) | 11.5 step 1 | Not every network reduces by series and parallel | "If the resistors form series and parallel groups" |
| recheck1 (GPT) | 11.5 Link | Invited reuse of the battery's R_eq for τ | "the R_eq seen by the capacitor" |
| recheck1 (GPT) | 11.6 table | q meant both the moving charge and the plate charge | +Q/C (Q: charge on + plate) |
| recheck1 (GPT) | 11.7 step 2 | One junction equation is too few with more than two junctions | "every junction except one" |
| recheck2 (GPT) | 11.7 Link | A charged capacitor can carry current just after a switch changes | "once the circuit reaches steady state" |
| recheck2 (GPT) | 11.4 Full credit | The power substitutions were not shown | (1.0 A)²(4.0 Ω) and (1.0 A)²(8.0 Ω) written out |

The author's strict read recomputed every number and sign and found no further errors. No change touched a worked example's numbers. The 11.4 and 11.8 Score cards agree with their worked examples.

## Suggestions left and findings rejected
- **Quote the whole boundary statement (11.2, 11.4, 11.5).** Left. The 360-character cap does not allow it in 11.4 and 11.5; the scope-bearing words are quoted or kept. GPT marked this "defect" in recheck1 for 11.4 and 11.5, and "suggestion" in later rounds, where it also said the meaning is preserved.
- **11.7 Link, "DC steady state" (recheck3, GPT defect).** Rejected. The objection is that a capacitor carries current in sinusoidal steady state. The course has only direct-current circuits here, and CED 11.8.B.3 uses "steady state" in the same sense.
- **CED 11.3.B.1.ii (GPT).** GPT says ohmic behaviour does not imply temperature-independent resistivity. That is fair physics, but it is the CED's statement. The draft words it as a model, which GPT accepted.
- **CED 11.1.A.2 (GPT).** The CED's verbal definition of current density omits "per unit time". Source note only; the draft does not use that wording.

## Final status

| Topic | Last check of final text | GPT | Kimi |
|---|---|---|---|
| 11.1 | recheck1 | pass | pass |
| 11.2 | parentfix1 | pass | pass |
| 11.3 | recheck1 | pass | pass |
| 11.4 | recheck3 | pass (suggestions) | pass |
| 11.5 | recheck2 | pass (suggestion) | pass |
| 11.6 | recheck2 | pass | pass |
| 11.7 | recheck3 | fail: documented disagreement above | pass |
| 11.8 | recheck1 | pass | pass |

No text was edited after its last check.

## Standard physics not stated in the CED topic pages
- 11.1: the narrowing-wire table (2J, 2v_d, 2E), derived from the CED equations.
- 11.2: the bulb table and the shorted-bulb case.
- 11.3: R vs ℓ and R vs 1/A slopes (the fact pack has slope = ρ/A).
- 11.4: which bulb is brighter in series and in parallel; P = ε²/R in the Link.
- 11.5: the effect of adding a parallel branch, with and without internal resistance; R_eq "seen by the capacitor".
- 11.6: the sign table, including +Q/C; the potential graph ending where it began.
- 11.7: one junction equation is redundant; a negative current means the reverse direction.
- 11.8: q = Q₀e^(−t/τ), Cε(1 − e^(−t/(RC))), (ε/R)e^(−t/(RC)), Q₀/(RC), and I = −dq/dt when discharging.

## Limits
The checkers treat the CED as truth and judge derived facts as physics only. Illustrative numbers in 11.3 to 11.7 are labelled.

## Validator
0 problems, 14 WARN. All are underscore subscripts with no clean Unicode form (v_d, I_enc, R_eq, C_eq, ΔV_terminal, ΔU_E, I_in, I_out, ΔV_C, R_total) or exponents such as e^(−t/τ). Accepted.

Words: 0 published, 2,246 drafted (six card fields; worked examples not counted).

## Cost
Rechecks: recheck1 $0.618, recheck2 $0.384, recheck3 $0.169; total $1.17. The first `run` was made before this pass and its cost is not recorded in the folder.

## Parent pass (2027-01-01)
- `parent1`: gpt-6.1-sol over the final text of all eight topics. Seven pass, including 11.7.
- 11.2, real defect, fixed: the Link said tracing loops tells series from parallel. Elements can share a loop without being in series. The Link now gives the actual tests (one unbranched path; joined at both ends). Rechecked as `parentfix1`: both models pass.
- The parent read every field and recomputed the numbers by script.
