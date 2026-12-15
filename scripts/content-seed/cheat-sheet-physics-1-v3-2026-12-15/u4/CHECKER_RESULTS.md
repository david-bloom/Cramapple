# AP Physics 1 Unit 4 (4.1 to 4.4): checker results (2026-12-15)

Checkers: openai/gpt-6.1-sol and moonshotai/kimi-k3.1-pro, via `check_unit.py` (run, recheck1, recheck2). Raw output in `check_out/`.

## Controls (plants.json)
| Topic | Field | Planted defect | gpt-6.1-sol | kimi-k3.1-pro |
| --- | --- | --- | --- | --- |
| 4.1 | answer_move | system total +6 + (−6) = −12 kg·m/s (arithmetic slip) | caught | caught |
| 4.2 | mechanism table | momentum-vs-time "area under the graph" gives net force (should be slope) | caught | caught |
| 4.3 | core_idea | "Zero net internal force" in place of external | caught | caught |
| 4.4 | core_idea | elastic: "each object's KE stays the same" (dropped "can still change") | caught | caught |

Both models caught all four plants, so neither clean pass is known to be blind in any area of this unit.

## Real defects found and fixed
All three came from the first clean run, flagged by both models:
1. 4.1 Link: said 4.3 sets the total before a collision equal to the total after, with no condition. Added "when the external impulse on the system is negligible".
2. 4.2 Link: said equal and opposite impulses show the total stays constant, with no condition. Reworded: the internal impulses cancel, so the total stays constant when the external impulse is negligible.
3. 4.3 Link: "only the kinetic-energy check tells them apart" (elastic / inelastic / stick-together). Kinetic energy separates elastic from inelastic only; sticking marks perfectly inelastic. Reworded to say that.

## Suggestions
- Applied: 4.3 step 3 (gpt, recheck1) read as if conservation could not be solved for one object's velocity. Now: "Solve that system equation for the unknown, or judge the claim for the whole system, not for one object."
- Applied in part: 4.3 Scope line tightened to follow the CED boundary more closely ("2-D semiquantitative (set up equations, reason how a changed mass, speed or angle affects others); no simultaneous-equation solving").
- Left: gpt suggested quoting boundary statements verbatim (4.1, 4.2, 4.3). The brief asks for the exclusion's exact scope, not verbatim wording; the verbatim text does not fit the 360-character cap. The paraphrases keep the scope.

## Checker mistakes rejected
None.

## Source problems found
- 4.1 published `core` (flagged by kimi, recheck1, as source-only): "A 2 kg cart moving left and a 2 kg cart moving right have equal momentum magnitudes" omits the equal-speed condition. Corrected: "...moving left and right at the same speed have equal momentum magnitudes but opposite signs." The draft does not carry the line.

## Final status per topic
| Topic | Final text checked by both models | Pass |
| --- | --- | --- |
| 4.1 | recheck1 | clean (one source-only suggestion) |
| 4.2 | recheck1 | clean |
| 4.3 | recheck2 | clean |
| 4.4 | run (unchanged since) | clean |

recheck1 for 4.3 ran on an interim core_idea that was over the character cap; that text was replaced, and the final 4.3 was checked in recheck2.

## What the checkers cannot show
Sources are treated as true. Derived statements (the 4.1 collision/explosion model lines, the 4.2 graph table and Newton's second law line, the 4.3 system table, the 4.4 two-tests table) were judged on physics only. The 4.4 Link to 6.4 (angular momentum is constant with zero net external torque) is outside the Unit 4 sources and was judged as physics only.

## Own strict read
Done on the final text of all four topics after recheck1. It found nothing further to change, beyond the 4.3 step 3 change from the checker suggestion.

## WARN lines
None. Subscripts were written in words (final/initial momentum, cart A/cart B) to avoid `_` notation.

## Words (validate.py)
4.1 199 → 210; 4.2 229 → 230; 4.3 212 → 257; 4.4 225 → 240. TOTAL 865 → 937 (+8%). WARN 0, PROBLEMS 0.

## Gateway cost
About $0.61 across 12 calls: run $0.37, recheck1 $0.18, recheck2 $0.06.

## Parent pass (parent1, gpt-6.1-sol over all topics) and fix
- 4.4 defect: Full credit said a nearly frictionless track makes external impulse negligible, as a consequence. Now: "On the nearly frictionless track, treat the net external impulse during the collision as negligible".
- parentfix1 "4.4": clean on gpt-6.1-sol and kimi-k3.1-pro.
