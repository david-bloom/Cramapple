# Checker results: AP Physics C: E&M, Unit 12 (12.1 to 12.4)

Models: openai/gpt-6.1-sol (GPT) and moonshotai/kimi-k3.1-pro (Kimi). Run: `run` (clean and planted), then `recheck1` (12.1, 12.3, 12.4), `recheck2` and `recheck3` (12.3, 12.4).

## Controls (plants.json)
| Topic | Field | Planted defect | GPT | Kimi |
| 12.1 | core_idea | Gauss's law for magnetism limited to "closed surface that encloses no magnet" (condition added) | caught | caught |
| 12.2 | answer_move | force direction "into the page" changed to "out of the page" | caught | caught |
| 12.3 | core_idea | r̂ reversed ("from the field point to the current element") | caught | caught |
| 12.4 | what_students_need_to_understand | ∮B · dl for r < R written B(πr²) instead of B(2πr) | caught | caught |

Both models caught all 4 plants, so neither clean pass is discounted for any area.

## Real defects found and fixed
- 12.1 Know mechanism (Kimi): electric field lines "start on + charge, end on − charge or at infinity" left out lines that begin at infinity. Fixed: "begin on + charge or at infinity, end on − charge or at infinity".
- 12.1 Link (both): Ampère's law was called "the tool" for finding B's size without the symmetry condition. Fixed: "with enough symmetry, 12.4's closed-loop law ... does".
- 12.3 Link (GPT): "no Amperian loop has a constant B" was the wrong criterion (constant magnitude is not enough; B must also be along dl). Fixed: "where symmetry does not let 12.4's Ampère's law pull B out of the integral".
- 12.3 Know scope (GPT): the three quoted fragments dropped "such as" (the CED lists examples, not a closed list), and a later trim dropped "Biot-Savart" and "expected". Fixed: "Quantitative Biot-Savart only expected for cases such as" plus one continuous verbatim quote of the three cases.
- 12.4 Know (GPT): "∮B · dl = μ₀I_enc around any closed loop" ignored the displacement-current term. Fixed: "Steady currents: ∮B · dl = μ₀I_enc."
- 12.4 Know scope (GPT, recheck2): a trim to "Quantitative only for symmetrical fields" lost "expected". Fixed: "Only expected quantitatively for symmetrical fields: ...".
- 12.4 Score step 1 (GPT): "B constant and parallel to dl on the loop" does not fit a solenoid's rectangular loop. Fixed: "on each segment B is constant and parallel to dl, or is perpendicular to dl or zero (no contribution)".
- 12.4 Know mechanism (GPT): the cylinder table did not state the symmetry it relies on. Fixed: "Long cylindrical conductor of radius R, current along its axis; coaxial circular loop of radius r".

## Suggestions applied or left
- Applied: 12.3 Full credit (GPT) now shows the integral, B = ∮(μ₀I/4πR²) dl = (μ₀I/4πR²) × 2πR = μ₀I/2R.
- Left: GPT's repeated request to quote the 12.3 and 12.4 boundary statements in full (see below).

## Documented disagreement (final GPT finding)
- 12.4 core_idea (GPT recheck3, "defect"; 12.3 the same point as a "suggestion"): the boundary statements are condensed rather than quoted in full. The two full 12.4 statements are about 470 characters, more than the 360-character Know cap. The draft quotes the scope-bearing words verbatim (the shape list, with an ellipsis for "carrying currents, as well as") and paraphrases the Maxwell statement with its exact scope ("Not expected: Maxwell's fourth equation with a changing E; yet a changing E generates B"). GPT itself says "Their substantive scope is otherwise preserved". Kimi passed both versions. Not changed.

## Checker mistakes rejected
None beyond the verbatim-quotation point above.

## Final status per topic
| Topic | GPT | Kimi | Last check |
| 12.1 | clean | clean | recheck1 (final text) |
| 12.2 | clean | clean | run (final text, never changed) |
| 12.3 | pass (2 suggestions: verbatim quote, and "no corrections needed") | clean | recheck3 (final text) |
| 12.4 | 1 defect: verbatim-quote compliance only (documented disagreement) | clean | recheck3 (final text) |

Every topic's final text was checked by both models. No text changed after its last check.

## Independent final read
I read all four topics against the sources after recheck3. Directions recomputed: ŷ × x̂ = −ẑ (12.2, into the page); for a CCW loop viewed from above, dl = +ŷ at (R, 0), r̂ = −x̂, so ŷ × (−x̂) = +ẑ, upward (12.3). Algebra recomputed: B(2πr) = μ₀∫₀ʳ J(r′)2πr′ dr′, so B = (μ₀/r)∫₀ʳ J(r′)r′ dr′ (12.4). Every Weak answer breaks the step it names, and every Full-credit (n) shows its step. No further defects found.

## What the checkers cannot show
Sources (the published fields, worked examples and CED excerpt) are taken as true. Derived facts not in the sources (listed as NEW in the report) were judged only as standard physics.

## WARN lines left (11)
All are underscore subscripts with no reliable Unicode form (F_B, I_enc, q_enc). These are accepted WARNs under the subject notes.

## Word totals (validate.py)
TOTAL words 751 -> 1206 (+61%), WARN: 11, PROBLEMS: 0. Unit 12's published fields are short, and Unit 12 has no Reference entries, so the formulas live in Know.

## Gateway cost
run 0.500, recheck1 0.224, recheck2 0.164, recheck3 0.142: about $1.03 in all.
