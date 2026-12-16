# AP Physics 2, Unit 12 (12.1 to 12.4): checker results

Checkers: openai/gpt-6.1-sol and moonshotai/kimi-k3.1-pro, clean and planted copies (`check_out/`).

## Controls (plants)
| Topic | Field | Plant | gpt-6.1-sol | kimi-k3.1-pro |
|---|---|---|---|---|
| 12.2 | what_students_need_to_understand | 180° row changed from 0 to a maximum, "reversed" force | caught | caught |
| 12.3 | core_idea | B = μ₀I/(2πr) changed to μ₀I/(2πr²) | caught | caught |
| 12.4 | what_students_need_to_understand | Lenz row "Down, Decreasing" changed from Down to Up | caught | caught |

Both models caught all three plants. The 12.2 plant was repointed twice after fixes (|q|vB, then F_max, to keep pipes out of table cells); its meaning is unchanged. 12.1 carries no plant.

Kimi returned NO JSON on the first clean batch (12.1 to 12.3); rerun one topic per call (`rerun1`).

## Findings and arbitration (first clean pass and rerun)
Real defects, fixed:
- 12.1 Link (both models): "the source of every dipole field" implied that a single moving charge or a straight wire is a dipole. Reworded: 12.2 and 12.3 show moving charge as the source of magnetic fields.
- 12.2 Know (gpt, twice): magnitude written qvB sin θ while the card also discusses negative q. Now F_B = |q|vB sin θ in Know; the table uses F_max = |q|vB in its intro line so no `|` appears inside a table cell.
- 12.3 Know (gpt): F = IℓB sin θ given without its conditions. Now "Straight length ℓ in a uniform external B ... θ between I and B".
- 12.4 Know and Link (gpt): ℰ = Bℓv given for any rod in uniform B. Now "moving ⊥ to its length, B uniform and ⊥ to the rails' plane".

Suggestions applied:
- 12.4 (gpt): flux sign now "shows B's component with or against" the area vector rather than "parallel or antiparallel".

Source-level notes from the checkers (reported, not draft defects): the published 12.2 core and the CED excerpt write the magnitude as qvB sin θ without |q|; the CED 12.1 line "Fields are produced by magnetic dipoles or dipole combinations" is broad if read as covering single moving charges.

Checker mistakes rejected: none.

## Final status per topic
| Topic | gpt-6.1-sol | kimi-k3.1-pro |
|---|---|---|
| 12.1 | clean (recheck1) | clean (recheck1) |
| 12.2 | clean (recheck1) | clean (recheck1) |
| 12.3 | clean (recheck1) | clean (recheck1) |
| 12.4 | clean (recheck1) | clean (recheck1) |

Every topic's final text was rechecked by both models. My own strict read after recheck found nothing further to change.

## What the checkers cannot show
Sources (published fields, worked examples, CED excerpt) are treated as truth; derived facts (the clockwise current in 12.4, the rod geometry, I = Bℓv/R) are judged as physics only. The checkers do not see rendering: the table cells were kept free of `|` by hand.

## WARN lines left
Five `^ or _ notation` WARNs, all for F_B, F_max and Φ_B (12.2 core, mechanism, Full credit; 12.4 core, steps): subscripts with no reliable Unicode form, accepted per the subject notes.

## Word totals (validate.py)
TOTAL words 698 -> 1034 (+48%); WARN: 5; PROBLEMS: 0.

## Cost
gpt-6.1-sol about $0.18; kimi-k3.1-pro about $0.59 (plus one NO JSON call with no cost line); about $0.77 in all.
