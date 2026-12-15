# Checker results: AP Calculus BC, Unit 4 (4.1 to 4.7), reuse folder

Checkers: openai/gpt-6.1-sol and moonshotai/kimi-k3.1-pro, via `check_unit.py`. Raw output is in `check_out/`. The drafts start from the AB v3 drafts (`ab_reused_seed.json`). Weak and Full credit were rebuilt from BC's own worked examples, and the AB hook field was dropped.

## Controls (plants.json)
| Topic | Field | Plant | GPT | Kimi |
|---|---|---|---|---|
| 4.2 | mechanism table | (−, −) row changed to "decreasing (slowing down)" | caught | caught |
| 4.5 | Full credit | 6xy(dy/dt) changed to 3xy(dy/dt) | caught | caught |
| 4.7 | core_idea | dropped the condition "g′(x) ≠ 0 near a" | caught | caught |

Both models caught all three plants, so both clean passes can be trusted for this unit.

## Real defects found and fixed
- 4.6 (GPT, run): "In AP scoring, the slope value and the mechanics earn two separate points" stated a single released rubric as a general rule. Fixed: "In released AP scoring (2025), ... earned two separate points". The table intro is now in the past tense ("survived"), and the point labels were removed from the steps. The same "(2025)" scoping was applied to the scoring lines in 4.4 and 4.5.
- 4.4 (GPT, recheck2): the Weak line said the failure was "never differentiated with respect to t", but the table also accepts the dy/dx-then-multiply path. Fixed: "It stops before step 1: nothing is differentiated and nothing is evaluated, so dx/dt never becomes a number."

## Suggestions applied
- 4.6 Link (GPT): the concavity link now says it holds only when concavity holds on the whole interval between a and x.

## Suggestions left
- 4.6 (GPT): the steps describe computing a linearization, while BC's example asks how a response is scored. I left this as is. The Full credit still walks through steps 1 to 3 on the response, and the Weak is the published "no credit at all" misjudgment.

## Source problems confirmed by both checkers (reported, not edited in Production)
- 4.4 worked example q: the point (2, 2) is not on x³ + 2xy = 12 (the left side is 16). The draft uses (2, 1), the curve's point with x = 2, and gets dx/dt = 6/7.
- 4.5 worked example q: (1, 2) is not on 3xy² + eʸ = 20 (the left side is 12 + e² ≈ 19.389). The draft labels the correction openly (constant 12 + e²) and gets dy/dt = −60/(12 + e²) ≈ −3.095.
- 4.2 core (GPT): "Checking only one of the two gives the wrong answer about half the time" is an unsupported frequency claim. The draft omits it.
- 4.3 core (GPT): "any other rate symbol still means change per unit time" is too narrow, since time is only one possible input. The draft says "per unit change in x".
- 4.4 hp/am (GPT): these imply that differentiating with respect to t is the only route. The CED excerpt also accepts finding dy/dx and then multiplying by the rate.

## Checker mistakes rejected
None.

## Final status per topic
| Topic | Final text checked by | Result |
|---|---|---|
| 4.1, 4.2, 4.3, 4.7 | run (unchanged since) | both pass, source suggestions only |
| 4.4 | recheck3 | both pass (source suggestions only) |
| 4.5 | recheck1 | both pass (source suggestions only) |
| 4.6 | recheck2 | both pass (GPT suggestions only, see above) |

Kimi returned NO JSON for 4.4 in recheck1. It was covered in recheck2 and recheck3.

## What the checkers cannot show
They treat the sources as true. Derived facts (the corrected points, the illustrative g(5) = 1) were judged on the mathematics only. My own final read found nothing further.

## WARN lines
None. validate.py: TOTAL words 1336 -> 1524 (+14%), WARN 0, PROBLEMS 0.

## Parent pass (parent1, gpt-6.1-sol over all topics)
- No defects in the draft text; source-only suggestions.
