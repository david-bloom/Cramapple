# AP Calculus AB Unit 1 (1.9 to 1.16) Cheat Sheet v3: checker results (2026-12-14)

Checkers: openai/gpt-6.1-sol and moonshotai/kimi-k3.1-pro, via `check_unit.py` (run, recheck1, recheck2). Draft text authored in session; checkers only checked.

## Controls (plants.json)
| Topic | Field | Planted defect | gpt-6.1-sol | kimi-k3.1-pro |
|---|---|---|---|---|
| 1.16 | steps | continuity on (a, b) instead of the closed interval [a, b] | caught | caught |
| 1.10 | mechanism table | "Finite but not equal" classified Removable instead of Jump | caught | caught |
| 1.15 | full credit | "x = 3 is a horizontal asymptote" instead of y = 3 | caught | caught |
| 1.13 | core_idea | "any discontinuity with finite one-sided limits is removable" (drops the equal-limits condition) | caught | caught |

Both models caught all 4 plants, so neither clean pass is discounted for these areas. Note kimi's clean passes flagged nothing in the first run, while gpt-6.1-sol raised the substantive findings below; kimi is the more permissive checker here.

## Real defects found and fixed (all from gpt-6.1-sol)
- 1.9: table and Full credit said a table "shows" / "says" the limit; a table only suggests it (source question and Reference both say suggest / estimate). Fixed: column "Evidence for the limit", row "Table (suggests it)", Full credit "(1) The table suggests: ...".
- 1.11 Link: "1.12 runs this check at every special point" implied special points alone settle an interval. Fixed: known continuity rules cover ordinary points, the check covers special ones.
- 1.12 and 1.13: the piecewise boundary rule "both pieces and f(c) agree" / "left piece at c = right piece at c" overgeneralizes direct substitution (fails if a piece expression is undefined at c but has a limit there). Fixed to "left-hand limit = right-hand limit = f(c)" in both tables and in 1.13 step 1.
- 1.14: step 1 said "check each side and write each one-sided limit", but the Full credit (from the published example) gives only the right-hand side. Fixed: "the side or sides of c that are given or asked about".
- 1.15: the vertical-asymptote cell "x → c, f(x) → ±∞" read as two-sided. Fixed to "x → c⁻ or x → c⁺".
- 1.10 (recheck1): step 2 "match them to a row" implied the three types are exhaustive (oscillation, which the CED excerpt illustrates with sin(1/x), fits none); step 1 required f(c), which the Full credit neither has nor needs. Fixed: intro line names the three types and says an oscillation fits no row; step 1 asks for f(c) only when the two limits agree.

## Suggestions
- Applied: 1.10 vertical-asymptote row reworded to "At least one one-sided limit is ∞ or −∞" (gpt-6.1-sol).
- Source notes (not draft defects, both models): the Reference convention "Continuity of a piecewise function at a boundary" equates the piece expressions rather than the one-sided limits; the 1.10 Reference "Jump" and "vertical asymptote" meanings omit "finite" and "±∞". The draft states the precise condition. Reported to the parent as imprecise source wording, not a hard error.

## My own strict read (before recheck1)
Fixed: 1.9 "f(2) = 4" cell made "f(2) = 4 alone"; 1.12 table intro said "inside the interval" while listing closed endpoints, now "in the interval"; 1.13 Link "opens" softened to "often starts"; 1.14 third table row had notation in the graph column, now a graph description. Final read after recheck2 found nothing further.

## Checker mistakes rejected
None. Every finding was either fixed, applied, or a source note.

## Final status per topic
| Topic | Last check | Status |
|---|---|---|
| 1.9, 1.11, 1.12, 1.13, 1.14, 1.15 | recheck1 | clean on both models (kimi only a source suggestion on 1.13) |
| 1.10 | recheck2 | clean on both models |
| 1.16 | run (clean pass, unchanged since) | clean on both models |

## What the checkers cannot show
Sources (published fields, worked examples, Reference entries, CED excerpt) are treated as truth; standard-calculus facts not in the sources were judged on the mathematics only. No render check, no human read.

## NEW (standard calculus, not in the sources)
- 1.9 core_idea: "f(c) may differ from L or be undefined" (source says only "may be different").
- 1.12 mechanism: "Closed endpoint | the one-sided limit from inside equals f(endpoint)".
- 1.15 core_idea: "Each end is checked on its own; the two limits need not match."
- 1.16 core_idea: "Typical target: d = 0, when f(a) and f(b) have opposite signs, so f has a zero in (a, b)."
- 1.16 mechanism: "f is differentiable for all x | differentiable, therefore continuous" (the Reference gives this reason as an example; the table makes it a row).

## WARN lines
None (validate.py: WARN 0, PROBLEMS 0).

## Word totals (validate.py)
TOTAL words 729 -> 1704 (+134%). Per topic: 1.9 86->231, 1.10 80->191, 1.11 91->211, 1.12 92->202, 1.13 100->206, 1.14 98->202, 1.15 91->199, 1.16 91->262.

## Cost
Gateway cost summed from the script lines: about $1.04 (run $0.62, recheck1 $0.34, recheck2 $0.07).
