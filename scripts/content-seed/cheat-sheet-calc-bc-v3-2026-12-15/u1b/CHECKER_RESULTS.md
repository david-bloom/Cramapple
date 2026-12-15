# Checker results: AP Calculus BC, topics 1.9 to 1.16 (u1b, reuse folder), 2026-12-15

Checkers: openai/gpt-6.1-sol and moonshotai/kimi-k3.1-pro, through `cheat-sheet-v3-tools/check_unit.py`. Raw output is in `check_out/`. Start point: the AB v3 drafts in `ab_reused_seed.json`. Learn text kept where true for BC. The two "see Reference" pointers were replaced, because BC Unit 1 has no Reference entries. Weak and Full credit rebuilt from the BC worked examples. Hook field dropped.

## Controls (plants.json)
| Topic | Field | Plant | gpt-6.1-sol | kimi-k3.1-pro |
| 1.13 | answer_move | k = 4 replaced by k = 2 | caught | caught |
| 1.14 | core_idea | "either one-sided limit" became "only if both" | caught | caught |
| 1.15 | mechanism | horizontal-asymptote limit written as x → 0 | caught | caught |
| 1.16 | steps | d strictly between a and b (inputs, not outputs) | caught | caught |

Both models caught 4 of 4. All plants still match the final text.

## Real defects found and fixed
- 1.12 mechanism (gpt): the row "Piecewise boundary" required left-hand limit = right-hand limit = f(c). At a boundary that is also a closed endpoint, only the inside one-sided limit counts. The row is now "Interior piecewise boundary". This defect was carried over from the AB draft and was not caught there.
- 1.11 Full credit (gpt suggestion, applied): "So the answer is no" could be read as "discontinuous". It now reads "these facts do not establish continuity at x = 4 (nor rule it out)".

## Found in my own strict read
- 1.10 Weak: "It skips step 1 and misses step 2" was unclear. It now reads "It skips step 1, so step 2 picks the wrong row".

## Suggestions and source notes (no draft change)
- 1.10 (both, every pass): the BC fields require checking f(c) for every classification. The BC worked answer correctly classifies the jump from the one-sided limits alone. The draft checks f(c) only when the limits agree. Source note only.
- 1.11 (gpt): the BC wsu says the three conditions "can fail independently". The equality condition presupposes the other two. The draft does not repeat the claim. Source note only.
- 1.16 / 1.15 BC fields carry scoring claims ("Real AP scoring data shows ... the single lowest-scoring point on the entire exam", "a documented, common exam error"). These were not carried into the draft, under the no-exam-statistics rule.

## Checker mistakes rejected
None.

## Final status per topic (clean text, both models)
| Topic | Last check | gpt-6.1-sol | kimi-k3.1-pro |
| 1.9 | run | clean | clean |
| 1.10 | recheck1 | pass (source note) | pass (source note) |
| 1.11 | recheck1 | pass (source note) | clean |
| 1.12 | recheck1 | clean | clean |
| 1.13 | run | clean | clean |
| 1.14 | run | clean | clean |
| 1.15 | run | clean | clean |
| 1.16 | run | clean | clean |

No topic was edited after its last check.

## What the checkers cannot show
The sources are treated as true, and derived facts are judged as standard calculus only. The checkers do not see the u1a drafts. Nothing has been rendered or read by a person.

## WARN lines
None.

## Word totals (validate.py)
TOTAL words 1731 -> 1913 (+11%). Per topic: 1.9 197→266, 1.10 189→205, 1.11 204→242, 1.12 192→222, 1.13 193→237, 1.14 223→244, 1.15 266→227, 1.16 267→270.

## Gateway cost
About $0.88 (run about $0.71, recheck1 about $0.16).

## Parent pass (parent1, gpt-6.1-sol over all topics)
- No defects in the draft text; source-only suggestions.
