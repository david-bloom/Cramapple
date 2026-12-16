# AP Physics C: Mechanics Unit 3 (3.1 to 3.5): checker results, 2026-12-16

Checkers: openai/gpt-6.1-sol and moonshotai/kimi-k3.1-pro, run through `check_unit.py` (run, recheck1, recheck2). The raw output is in `check_out/`.

## Controls (plants.json)
| Topic | Field | Plant | gpt-6.1-sol | kimi-k3.1-pro |
|---|---|---|---|---|
| 3.2 | mechanism | A force always perpendicular to the displacement does work "Fd" instead of zero | caught | caught |
| 3.3 | mechanism | "U falling as x increases" gives F_x negative (sign flipped) | caught | caught |
| 3.4 | Full credit | Friction term on the wrong side: 15 + 2.5 = 250x², x ≈ 0.265 m | caught | caught |
| 3.5 | Full credit | Wrong derivative: dW/dt = 12t² − 2t, giving 44 W | caught | caught |

Both models caught all four plants. Neither clean pass is known to be blind in these areas. All plants still match the final text.

Run note: kimi's clean call for 3.4 and 3.5 in `run` failed (connection reset, NO JSON). Kimi checked those two topics clean in recheck1 and checked 3.4 again in recheck2.

## Real defects found and fixed
- 3.4 mechanism (gpt): the U_g row gave mgΔy, which is a change, in a table of energies for each state. It now reads "mgy, y from the chosen zero", with "near its surface" as the condition.
- 3.4 mechanism (gpt, run and recheck1): the dissipated row applied ≈ F_f·s to any friction along a path. Static friction in rolling need not dissipate energy. The row now reads "it slides with constant kinetic friction F_f along a path of length s".
- 3.4 steps (gpt): step 2 had no term for energy transferred in. It now reads "initial energy + energy transferred in = final energy + energy dissipated or transferred out".
- 3.5 mechanism (gpt and kimi): two claims were too strong. "The two agree only when power is constant" is false, because a varying power can agree with its average at an endpoint. "If power is still increasing at the end, P_inst exceeds P_avg" needs power to increase throughout. The text now reads "The two agree whenever power is constant; if power increases throughout the interval, P_inst at its end exceeds P_avg."

## Suggestions
- Applied, 3.1 mechanism (gpt): the scaling table now says each row changes one quantity with the other held fixed.
- Applied, 3.3 Full credit (gpt): the answer now opens with U = x³ − 3x, so it stands alone.
- Left, 3.3 (gpt, source): the published core and pb say "not by reading a slope", which is too categorical. The draft does not carry it, and its mechanism table reads the force from the slope. Reported below.
- Left, 3.5 (gpt, run and recheck1, source level): P = F·v holds at an instant for any force, not only for a constant one. The CED and the Reference label P_inst = F∥v = Fv cos θ as the derived equation for a constant parallel component. The draft keeps the CED's framing, which is not wrong, only narrower. This is for the owner to decide.

## Checker mistakes rejected
- 3.1 Link (gpt, recheck1): the checker said collisions are topic 4.3, not 4.4. In Production, 4.4 is "Elastic and Inelastic Collisions", and its published core makes this exact claim ("only elastic collisions also conserve total kinetic energy"). The CED excerpt's 4.3 statement is about collision dimensions. The Link stays at 4.4.

## Own strict read
I read the final text of all five topics as a strict reviewer. I found nothing more to fix. Some concepts recur, each in a different job:
- 3.3: the minimum-or-maximum stability rule is stated in Know, used with force direction in the table and demonstrated in the steps.
- 3.2: the constant-force special case is stated in Know and turned into a decision in the table.

## Final status per topic
| Topic | Final text checked clean by both models |
|---|---|
| 3.1 | yes. kimi was clean in recheck1. gpt's only defect in recheck1 was the rejected 4.3/4.4 Link finding. |
| 3.2 | yes (run; unchanged since) |
| 3.3 | yes (recheck1) |
| 3.4 | yes (recheck2) |
| 3.5 | yes. recheck1 was clean except gpt's source-level suggestion on Fv cos θ, verdict pass. |

## Source issues (published fields, not edited)
- 3.4 wsu: "the single most tested idea in this unit" is an unsupported claim about exam frequency. Not carried.
- 3.3 core and pb: "not by 'reading a slope' the way an algebra-based course would" and "not by ... reading a slope by eye" are wrong. The slope of a U-versus-x graph is −F_x, and the 3.3 am itself says "use slope or derivative relationships".
- 3.3 hp: "credit requires ... using the second derivative" is a scoring claim that the sources do not make. The CED defines stability by a local minimum or maximum of U. The draft hedges it: "the sign of d²U/dx² is one way to show which".
- 3.1 hp: "Credit requires ... explicitly stating which observer's frame" is an unsupported scoring claim. Not carried as a credit rule.
- 3.2 hp, 3.4 hp and 3.5 hp make scoring claims the sources do not support: "not full credit", and "graded as distinct calculations". Not carried.
- Unit 3 am, all five: they use the template "First name the quantity, structure, condition, or representation ... before doing arithmetic or writing the final sentence." Not carried.
- Unit 3 cpl, all five: no final period.
- 3.3 cpl ("Treating spring potential energy as negative when a spring is compressed") does not match the 3.3 worked example, which is about plugging x into U to get a force. The cpl is correct physics, but it belongs to a different error. The draft's Weak comes from the worked example, and the 3.4 table carries "Uₛ ... never negative".
- Worked examples: all five recomputed and correct. The results are 36 J and 4 J; 75 J (weak 50 J); −9 N with x = 1 m stable; x ≈ 0.224 m (weak 0.245 m); 40 W against 12 W. P(t) = 12t² − 4t increases for t > 1/6 s, so the 3.5 strong answer's "still increasing at t = 2 s" holds.

## What the checkers cannot show
The sources (published fields, worked examples, Reference and the CED excerpt) are treated as true. The checkers judged derived facts on physics alone:
- 3.1: the K scaling table.
- 3.2: perpendicular force does zero work.
- 3.3: force sign from the slope of U.
- 3.4: U_g = mgy from a chosen zero, and the constant-friction condition.
- 3.5: secant and tangent slopes, and the increasing-power comparison.

The checkers did not see Units 4, 6 and 7. I checked the Links to 4.4, 6.2, 7.1, 6.5 and 4.2 against those units' snapshots myself.

## WARN lines left (12)
All of them come from `_` subscripts that have no reliable Unicode form: K_A and K_B (3.1), F_x and F_cf (3.3), U_g and F_f (3.4), and P_avg, P_inst and F_net (3.5). These are accepted under the subject note.

## Word totals (validate.py)
| Topic | Before | After |
|---|---|---|
| 3.1 | 191 | 283 |
| 3.2 | 265 | 286 |
| 3.3 | 242 | 295 |
| 3.4 | 265 | 292 |
| 3.5 | 212 | 292 |
| Total | 1175 | 1448 (+23%) |

PROBLEMS: 0.

## Gateway cost
Total: about $0.76.
- run: gpt 0.120, kimi 0.312. The failed kimi call has no cost line.
- recheck1: gpt 0.042, kimi 0.209.
- recheck2: gpt 0.016, kimi 0.061.
