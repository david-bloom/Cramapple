# AP Physics 1 Unit 2 (2.1 to 2.9): checker results, Cheat Sheet v3 drafts (2026-12-15)

Checkers: openai/gpt-6.1-sol (GPT) and moonshotai/kimi-k3.1-pro (Kimi), via `check_unit.py`. Raw output: `check_out/`. Claude arbitrated every finding against the snapshot, the Reference entries and the CED excerpt.

## Controls (plants.json)
| Topic | Field | Planted defect | GPT | Kimi |
| 2.6 | mechanism | g = GM/r² changed to g = GM/r | caught | caught (on a rerun of 2.6 alone; the first planted 2.4 to 2.6 call returned NO JSON) |
| 2.7 | mechanism | below the maximum, static friction "equals μₛF_N" | caught | caught |
| 2.8 | mechanism | doubled displacement gives "quadrupled" force | caught | caught |
| 2.9 | mechanism | minimum loop-top speed √(2gr) instead of √(gr) | caught | caught |

The 2.9 plant was repointed after the loop rows were reworded (same defect, new wording); it had already been caught on the original wording.

Kimi's first clean pass gave no usable output for 2.1 to 2.3 and 2.7 to 2.9 (NO JSON, connection reset). Kimi's clean coverage therefore comes from the one-topic rechecks (recheck1 to recheck5), which cover all nine topics on their final text.

## Real defects found and fixed
- 2.1 (GPT): the heavier-side rule ("unequal masses: pulled toward the heavier side"; step 3 "toward the side with more mass") was overgeneralized: distances matter too. The table row is now "Two unequal masses: between them, closer to the larger mass". Step 3 now asks the student to say which masses pull the center of mass away from the geometric middle. The core bullet is hedged as "a mass-weighted average, it shifts toward ...".
- 2.1 (GPT): units were dropped in the middle of the arithmetic (12m ÷ 3m = 4 m). It now reads (m·0 m + m·6 m + m·6 m) ÷ 3m = 4 m.
- 2.3 (GPT): the Weak diagnosis said "both forces are on the book", which is wrong (book-on-table acts on the table). It now says that swapping the names in "book on table" gives "table on book", not "Earth on book".
- 2.3 (GPT): the Full-credit answer did not demonstrate step 3. A (3) was added. A later GPT recheck found that (3) seemed to exclude the weight from the book's equation, so it was reworded: "only the table-on-book member of this pair appears, beside the weight".
- 2.5 (GPT): "connected" blocks do not always share an acceleration. The intro now says "connected and accelerating together", as the worked question says.
- 2.5 (GPT): the steps (draw the FBD, choose axes) were not shown by the conceptual answer. The steps were rewritten so that step 1 is choosing the object or system and listing its forces. The answer now labels only (1) and (3).
- 2.5 (GPT, recheck): the Link "acceleration pointing toward the center" ignored tangential acceleration. It now reads "reuses this equation along the radius".
- 2.6 (GPT): "apparent weight differs from mg when the system accelerates" fails for horizontal acceleration. It now reads "can differ ... as in an elevator speeding up or slowing down".
- 2.6 and 2.9 Links (GPT): "an orbiting object" was narrowed to "an object in a circular orbit".
- 2.7 (GPT and Kimi): the Link implied a quantitative needed-friction analysis on a banked curve, which the CED limits to qualitative description. It now points to a level curve and states the banked-curve limit.
- 2.8 (GPT): "equilibrium" was used as if it were always the relaxed length, which is false for a hanging mass. The draft now measures Δx from the relaxed length (ideal spring) and states the condition: equilibrium is the relaxed length when no other force acts along the spring's line. A later recheck found "magnitude kΔx" ambiguous for a signed Δx; it is now "k × distance".
- 2.9 (GPT): the loop rows lacked the condition that the object rides inside the track, and that √(gr) is the minimum speed to keep contact. Both are added.

## Own strict read (after the checker rounds)
Five edits, all rechecked by both models. 2.1 core bullet hedged. 2.3 Link: the momentum clause was circular, so it was rewritten. 2.5 Weak: the quote was reworded so the mismatch is explicit (equals m(A)·a). 2.8 table cells clarified. 2.9 Link: a duplicated "circular orbits" removed.

## Suggestions left, with reasons
- 2.1, 2.2 and 2.9 (GPT): quote the CED boundary statements verbatim. The drafts keep the exact scope in fewer words (five or fewer particles in two dimensions or highly symmetrical; forces, not components; friction-requiring banked curves qualitative only; Kepler's first and second laws not expected). The character caps rule out full quotes.

## Checker mistakes rejected
None of the remaining findings was rejected as a mistake. The final open items were all suggestions about the sources (below).

## Source problems the checkers raised (not draft defects)
- CED fact-pack excerpt, 2.9 misconception note: it says loop height is "3R instead of 4R (loop diameter ...)". A loop's diameter is 2R, so the note is garbled (it probably means a release height). It is not used in the drafts.
- CED fact-pack excerpt: it lists "friction" among non-force quantities wrongly drawn on an FBD. Friction is a force. It is not used in the drafts.
- CED fact-pack excerpt, 2.6: "weightless = zero net force or gravity-only net force". The Reference entry ("no forces, or gravity the only force") is the correct one. It is not used.
- Reference "Apparent weight" (2.6): "differs from the gravitational force when the system is accelerating" is overgeneralized (horizontal acceleration is a counterexample). The draft hedges it.
- 2.8 published core and wsu, and Reference "Direction of spring force": they measure the spring force from "equilibrium" of the object-spring system. That is true only when no other force acts along the spring (a hanging mass is the counterexample). Reference "Ideal spring" (relaxed length) is the correct form, and the draft follows it.

## Final status per topic (last check of the final text)
| Topic | Last check | GPT | Kimi |
| 2.1 | recheck3 | pass (verbatim-quote suggestion) | pass |
| 2.2 | recheck1 | pass (suggestions) | pass (source suggestion) |
| 2.3 | recheck3 | pass | pass |
| 2.4 | recheck1 | pass | pass |
| 2.5 | recheck4 | pass | pass |
| 2.6 | recheck1 | pass (source suggestions) | pass |
| 2.7 | recheck2 | pass | pass |
| 2.8 | recheck5 | pass (source suggestion) | pass |
| 2.9 | recheck3 | pass (source suggestions) | pass |
Every topic's final text was rechecked clean by both models. No text was edited after its last check.

## What the checkers cannot show
The sources (published fields, worked examples, Reference entries, the CED excerpt) are treated as true. Derived facts were judged on physics only. Nothing has been rendered or read by a human.

## WARN lines left (11), all accepted
These are underscore labels in F_g and F_N (2.2, 2.6, 2.7, 2.9). The brief requires these force labels, and they have no reliable Unicode subscript. 2.3 step 1 also uses "___" blanks ("force by ___ on ___").

## Word totals (validate.py)
TOTAL words 1580 -> 2060 (+30%). The old total includes the retired quick_take. The tables carry the mechanism content. PROBLEMS: 0.

## Cost
About $1.87 of reported gateway cost, plus the failed Kimi calls (their cost was not reported). The first-round Kimi 3-topic batches failed, so all nine topics were rechecked one per call.
