# Checker results: AP Physics C: E&M Unit 9 (9.1 to 9.3), Cheat Sheet v3 drafts

Models: openai/gpt-6.1-sol and moonshotai/kimi-k3.1-pro. Rounds: run (clean + planted), rerun1 (Kimi's batched clean call returned NO JSON, so every topic was rerun alone), recheck1 (all three topics), recheck2 (9.2 and 9.3).

## Controls (plants.json)
| Topic | Field | Planted defect | GPT | Kimi |
|---|---|---|---|---|
| 9.1 | wsu | U_E distance dependence 1/r changed to 1/r² | caught | caught |
| 9.2 | wsu | "E points toward lower V" changed to "higher V" | caught | caught |
| 9.2 | core | arc scope broadened to "any arc at any point on its axis" | caught | caught |
| 9.3 | answer_move | ΔV = 20 V − 80 V = −40 V (arithmetic slip) | caught | caught |

Both models caught all four plants, so both clean passes are usable for all three topics. The 9.2 core plant was repointed after the core was rewritten (now targets "a semicircular arc or part of a semicircular arc at its center").

## Real defects found and fixed
- 9.2 wsu and steps (GPT): the table sent every listed distribution to V = ∫k dq/r, and step 3 said "state V relative to infinity". For an infinitely long wire or cylinder V with its zero at infinity diverges. Fixed: the row is now "Finite listed distribution", infinite wire or cylinder goes to ΔV = −∫E · dr between two points, and step 3 says "state V with its zero reference".
- 9.2 core (GPT): the CED scope line was abbreviated ("thin ring on its axis", "part of one", "finite line charge"), and the intro "Calculus for V is only expected for" read as a limit on all calculus about V. Fixed: every geometry's qualifiers restored ("part of a semicircular arc", "finite wire or line charge", "thin ring of charge"), and the intro now says "Calculus to find V from a distribution, only expected for:".
- 9.3 core (both models, two rounds): "From rest, a charge gains K only on a move with ΔU_E < 0; a move with ΔU_E > 0 needs external work" lacked the energy condition, and the second clause was wrong for a charge already moving (it can climb by losing K). The condition "ΔK = −ΔU_E only when no external or nonconservative work acts" was also imprecise. Fixed: "ΔK = −ΔU_E when no other force does net work on the charge", then "So K rises only on a move with ΔU_E < 0; on a move with ΔU_E > 0, a charge gains K only if external work supplies the energy." Step 3 now carries the condition ("With no other work, apply ΔK = −ΔU_E"). The wsu table's intro uses the same wording.

## Suggestions and disagreements
- 9.2 core, GPT (defect in rerun1 and recheck1, suggestion in recheck2): asks for the CED boundary statement verbatim. The verbatim sentence (about 380 characters with its list) does not fit the 360-character Know cap. The draft keeps every geometry and every location qualifier and condenses only phrasing ("at a point on its axis" for "at a location along the axis of the ring"; "collinear with it or on its perpendicular bisector"). The scope is unchanged, and GPT's last round says "The scope is correct". Left as a documented disagreement.

## Checker mistakes rejected
None beyond the verbatim-quotation point above.

## Final status per topic
| Topic | GPT | Kimi | Last checked text = final text |
|---|---|---|---|
| 9.1 | clean (recheck1) | clean (recheck1) | yes |
| 9.2 | pass, one suggestion (verbatim quote, documented above) (recheck2) | clean (recheck2) | yes |
| 9.3 | clean (recheck2) | clean (recheck2) | yes |

My own final strict read found two small items, fixed before recheck1 and covered by it: the 9.1 table's empty header cell (now "Feature") and the 9.3 table intro wording (aligned with the core's condition).

## What the checkers cannot show
Sources (published fields, worked examples, Reference entries, CED excerpt) are treated as truth; derived facts are judged on physics only. Nothing has been rendered or human-read.

## WARN lines left (10)
All are underscore subscripts the brief accepts for this subject: U_E (9.1 core, answer_move, practice_bridge; 9.3 several fields), V_b and E_x (9.2 wsu), V_f and V_i (9.3 steps). They have no reliable Unicode form.

## Word totals (validate.py)
9.1 200 → 238; 9.2 193 → 278; 9.3 195 → 273. TOTAL 588 → 789 (+34%). PROBLEMS: 0. (The published totals include the retired `qt`, which is null here; the increase comes from the tables and the scope list.)

## Cost
About $0.82 across all calls (the cost of Kimi's NO JSON call in the first run was not printed).
