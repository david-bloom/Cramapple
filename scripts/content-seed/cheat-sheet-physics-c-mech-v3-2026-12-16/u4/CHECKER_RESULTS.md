# Checker results: AP Physics C: Mechanics, Unit 4 (4.1 to 4.4), 2026-12-16

Models: openai/gpt-6.1-sol and moonshotai/kimi-k3.1-pro. Rounds: `run` (clean and planted, batches 4.1-4.3 and 4.4), `recheck1` (4.1,4.2 and 4.3,4.4), `recheck2` (4.2,4.4). Gateway cost about $0.91 in total (run $0.49, recheck1 $0.28, recheck2 $0.14).

## Controls (plants.json)
| Topic | Field | Planted defect | gpt-6.1-sol | kimi-k3.1-pro |
| --- | --- | --- | --- | --- |
| 4.1 | answer_move | √((mv)² + (mv)²) = 2mv instead of √2·mv | caught | caught |
| 4.2 | answer_move | J = [Ct²] = CT² (dropped the ½ from integration) | caught | caught |
| 4.3 | core_idea | "net external work" instead of "net external force" as the momentum condition | caught | caught |
| 4.4 | what_students_need_to_understand | inelastic K "stays constant" instead of "decreases" | caught | caught |

Both models caught all four plants, so both clean passes are usable for every topic.

## Real defects found and fixed
- 4.1 Link: stated component totals before = after without the condition. Added "when the external impulse on the system is zero or negligible" (both models).
- 4.2 Know: "J ... a vector in the direction of the net force" is only true when the force's direction is fixed. Now "a vector along Δp (the net force's direction, if that direction is fixed)" (gpt).
- 4.2 Know: the variable-mass bullet presented F_net = dp/dt (and (dm/dt)v) as a general law for an open system. First fix ("start from dp/dt, not ma", with a conveyor example) was still flagged by gpt in recheck1; final text keeps only the valid special case: "a conveyor at constant v gaining mass that lands at rest needs F_net = (dm/dt)v", plus "ma alone misses it".
- 4.3 Weak and Full credit: the worked example's premises (identical pucks, one moving east at v₀, the other at rest) were missing, so the equations were unjustified. Added them (gpt).
- 4.4 Weak: "no friction makes the external impulse negligible" overstated the condition. Now "the net external impulse along the track is negligible" (gpt, recheck1).

## Suggestions
- Applied: 4.3, the Full credit shows steps 1 and 2 only (the published question asks for the setup). It now ends "Step 3 solves these together once enough of v₁, v₂, θ₁, θ₂ is given." (no (3) label, since nothing is solved).
- Applied: 4.4 step 2 now includes testing a collision by comparing K_before and K_after (kimi; from the published `am` "or asks you to test for one").
- Source-level notes (not draft defects), recorded: the CED excerpt states impulse has "the same direction as net force" without a fixed-direction condition, and gives F_net = dp/dt = (dm/dt)v without stating constant velocity or momentum carried across the boundary. The drafts carry the qualified forms.

## Checker mistakes rejected
None. Every finding was either a real defect or a reasonable suggestion.

## Final status per topic
| Topic | gpt-6.1-sol | kimi-k3.1-pro | Last check |
| --- | --- | --- | --- |
| 4.1 | pass | pass | recheck1 (final text) |
| 4.2 | pass (one source-level suggestion) | pass | recheck2 (final text) |
| 4.3 | pass | pass | recheck1 (final text) |
| 4.4 | pass | pass | recheck2 (final text) |

All four topics' final texts were rechecked clean by both models. Nothing was edited after its last check.

## What the checkers cannot show
Sources (published fields, worked examples, CED excerpt) are treated as true; derived facts (the 2-D component equations in 4.3, v_f = (m₁v₁ + m₂v₂)/(m₁ + m₂) in 4.4, the conveyor case in 4.2, the rotational K statement in the 4.4 Link) are judged as physics only. Render, length on a phone and human readability are not checked.

## WARN lines left (11) and why
All are the `^ or _` WARN for the subscripts the brief lists as accepted: F_net, p_x, p_y, v_x, v_y, v_cm, v_f, K_before, K_after (4.1 mechanism, steps and Full credit; 4.2 Know, mechanism and steps; 4.3 Know and steps; 4.4 mechanism, steps and Full credit). There is no reliable Unicode form for these subscripts.

## Word totals (validate.py)
TOTAL words 714 -> 992 (+39%), WARN: 11, PROBLEMS: 0. Per topic: 4.1 164 -> 240, 4.2 203 -> 252, 4.3 168 -> 259, 4.4 179 -> 241. The rise comes from the Score cards, which now carry concrete model answers in place of the published one-line habit fields.
