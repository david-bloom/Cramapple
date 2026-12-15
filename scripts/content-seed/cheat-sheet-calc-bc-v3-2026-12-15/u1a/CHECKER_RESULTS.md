# Checker results: AP Calculus BC, topics 1.1 to 1.8 (u1a, reuse folder), 2026-12-15

Checkers: openai/gpt-6.1-sol and moonshotai/kimi-k3.1-pro, through `cheat-sheet-v3-tools/check_unit.py`. Raw output is in `check_out/`. Start point: the AB v3 drafts in `ab_reused_seed.json`. Learn text kept where true for BC. Weak and Full credit rebuilt from the BC worked examples. Hook field dropped.

## Controls (plants.json)
| Topic | Field | Plant | gpt-6.1-sol | kimi-k3.1-pro |
| 1.3 | answer_move | DNE conclusion replaced by "the circle sits at height 2, so the limit = 2" | caught | caught |
| 1.5 | core_idea | quotient property condition changed to "provided A ≠ 0" | caught | caught |
| 1.7 | answer_move | one-sided values of abs(x)/x swapped (−1 and 1) | caught | caught |
| 1.8 | core_idea | "multiplied through by a factor that is ≥ 0" became "by any factor" | caught | caught |

Both models caught 4 of 4, so neither clean pass is known to be blind in these areas. All plants still match the final text (the script asserts this).

## Real defects found and fixed
- 1.7 steps (gpt): step 1's classification (real number, 0/0, nonzero over 0) did not cover forms such as x² sin(1/x), which are undefined at c in another way but still have a limit by the squeeze theorem. Step 1 now adds "or undefined another way (as in x² sin(1/x))". Rechecked clean by both models.

## Suggestions and source notes (no draft change)
- 1.3 (both): the BC source core ("A graph's plotted point at x = c, filled or open, tells you f(c)") and the worked answer ("would only describe f(5) if the function were defined there") mishandle open circles. Both models agree the draft is right. Reported as a SOURCE DEFECT.
- 1.5 (gpt): the BC worked answer says that with g's limit 0, no conclusion can be drawn without more information. In fact f/g cannot have a finite limit when lim f = 5. The draft says this and leaves only ∞, −∞ or neither as undecided. Reported as a minor source imprecision.
- 1.6 (gpt): the BC core says substitution into the rewritten form "reveals the real limiting value". That is not always true. The draft's step 3 keeps the continuity condition. Source note only.
- 1.1, 1.2, 1.7, 1.8 (gpt): notes that some content is standard calculus beyond the topic's own fields. Listed as NEW in the report where it applies.

## Found in my own strict read
No further defects. The 1.5 steps were trimmed to fit the cap ("constant multiples" became "multiples"). This was done before the first check.

## Checker mistakes rejected
None.

## Final status per topic (clean text, both models)
| Topic | Last check | gpt-6.1-sol | kimi-k3.1-pro |
| 1.1 | run | pass (suggestion only) | clean |
| 1.2 | run | pass (suggestion only) | clean |
| 1.3 | run | pass (source note) | pass (source note) |
| 1.4 | run | clean | clean |
| 1.5 | run | pass (source note) | clean |
| 1.6 | run | pass (source note) | clean |
| 1.7 | recheck1 | clean | clean |
| 1.8 | run | pass (suggestion only) | clean |

No topic was edited after its last check.

## What the checkers cannot show
The sources (published BC fields, worked examples, CED excerpt) are treated as true. Derived facts are judged as standard calculus only. BC Unit 1 has no Reference entries in the snapshot. Nothing has been rendered or read by a person.

## WARN lines
None.

## Word totals (validate.py)
TOTAL words 1671 -> 1937 (+16%). Per topic: 1.1 238→237, 1.2 220→255, 1.3 216→244, 1.4 185→217, 1.5 223→238, 1.6 197→236, 1.7 195→265, 1.8 197→245.

## Gateway cost
About $0.80 (run about $0.70, recheck1 about $0.10).

## Parent pass (parent1, gpt-6.1-sol over all topics)
- No defects in the draft text; source-only suggestions.
