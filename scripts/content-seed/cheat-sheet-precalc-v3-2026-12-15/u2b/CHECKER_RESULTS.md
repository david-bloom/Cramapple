# AP Precalculus 2.9 to 2.15: checker results (2026-12-15)

Checkers: openai/gpt-6.1-sol and moonshotai/kimi-k3.1-pro. Rounds: `run` (clean and planted copies), `recheck1` (2.9, 2.11, 2.12, 2.14, 2.15), `recheck2` (2.9, 2.15), `recheck3` (2.9, 2.15). Raw output: `check_out/`.

## Controls (plants.json)
| Topic | Field | Planted defect | gpt-6.1-sol | kimi-k3.1-pro |
|---|---|---|---|---|
| 2.10 | mechanism | The log anchor point changed from (1, 0) to (0, 1) | caught | caught |
| 2.11 | mechanism | Concavity flipped for a > 0, 0 < b < 1 | caught | caught |
| 2.13 | full credit | Roots u = 4, −3 swapped in sign to u = −4, 3 | caught | caught |
| 2.15 | full credit | Slope and intercept values swapped (0.699 and 0.301) | caught | caught |

Both models caught all four plants. The 2.15 plant was repointed after the step 3 wording change; both its old and new forms swap the two values.

## Real defects found and fixed
- 2.9 Link: "finishes every exponential equation with this rewrite" was too broad (both models). Now: "uses this rewrite to finish solving an exponential equation once the power is isolated".
- 2.9 step 2: the common-base method was stated without its condition (gpt). Now: "When base and argument are powers of one number, ...".
- 2.11 Link and 2.14 Know: "levels off" could suggest a horizontal asymptote, but an increasing log is unbounded (gpt). Now: "increases shrink over equal input steps" and "a fast rise that slows".
- 2.12 Know and mechanism: positivity conditions were missing (x, y > 0 for the quotient rewrite; k > 0 for the dilation-as-translation line) (gpt). Added.
- 2.15 Know: the line needs positive outputs (a > 0) for log y to exist (gpt). Added. The 0 < n < 1 falling-line remark moved out of Know (it stays in Weak), and "for large inputs" was kept to match the Reference entry.
- 2.15 step 3: "exactly, or to three decimal places" did not say which applies when (gpt). Now: exact without a calculator, three decimal places with one. Full credit (3) is labelled "With a calculator".

## Suggestions applied or left
- Applied: 2.9 table row renamed "No common-power rewrite: log₂ 5" (gpt); 2.15 Full credit states "base n = 10 > 1" (own read).
- Left: gpt notes, written as "review basis", that the added tables in 2.9, 2.10 and 2.11 are correct standard precalculus. No change needed.

## Checker mistakes rejected
None. Every defect finding was valid and fixed.

## Source problems the checkers raised (reported, not fixed in place)
- 2.15 published core_idea, steps, common_point_loss, practice_bridge and worked strong answer say the linearization "only holds" for n > 1 and that base 1/2 "is not a valid choice". The identity holds for any valid base. n > 1 is the CED's semi-log plot convention. Both models agree with the draft's distinction.
- The fact pack line for 2.15 writes the linear form as "y = (log_n b)x + log_n a". The left side should be log_n y (kimi). The Reference entry and the draft use the correct form.
- 2.10 Reference "inverses" formula has no domain: g(f(x)) = x needs x > 0 (gpt). The draft does not use it.
- 2.11 Reference "additive transformation" convention: as worded, the converse does not establish the form a·log_b x without a horizontal shift (gpt; counterexample f(x) = ln(x − 1)). The draft does not use it.
- 2.12 published wsu says the power property "does not work in reverse ... unless explicitly justified". It is an equality and can be used either way (gpt). The draft uses it right to left.

## Final status per topic
| Topic | Last check | gpt-6.1-sol | kimi-k3.1-pro |
|---|---|---|---|
| 2.9 | recheck3 | pass (suggestion only) | pass |
| 2.10 | run (unchanged since) | pass (suggestions only) | pass |
| 2.11 | recheck1 | pass (suggestion only) | pass |
| 2.12 | recheck1 | pass (source suggestion) | pass |
| 2.13 | run (unchanged since) | pass | pass |
| 2.14 | recheck1 | pass | pass |
| 2.15 | recheck3 | pass (source suggestion) | pass (source suggestions) |

All seven topics were rechecked clean by both models on their final text.

## What the checkers cannot show
The checkers treat the published fields, worked examples, Reference entries and CED excerpt as true. The Unit 2 CED excerpt is a thin fact pack. Derived facts (the 2.11 sign and concavity table, the 2.10 feature swap, the 2.12 look-alike table, the 2.13 root table) were judged only as standard precalculus. Rendering was not checked.

## WARN lines left (16)
Every WARN is the `_` in a general-base logarithm (`log_b`, `log_n`) in 2.9, 2.10, 2.11, 2.12 and 2.15. The brief accepts these: a general base stays `log_b x`. Numeric bases use Unicode subscripts (log₂, log₃, log₄, log₁₀).

## Word totals (validate.py)
TOTAL words 1554 -> 1652 (+6%), WARN 16, PROBLEMS 0. Per topic: 2.9 188 -> 244, 2.10 227 -> 194, 2.11 207 -> 261, 2.12 233 -> 226, 2.13 253 -> 242, 2.14 215 -> 216, 2.15 231 -> 269.

## Cost
About $1.32 at the gateway, summed from the script lines: run $0.706, recheck1 $0.289, recheck2 $0.155, recheck3 $0.173.

## Parent pass (2026-12-15)
An independent gpt-6.1-sol pass (`parent1`) over every topic in this folder found no defect in the draft text. Its findings were source notes (each already reported above or in `../SUMMARY.md`), verification notes on standard-precalculus additions, and optional suggestions, which were not applied. No text changed.
