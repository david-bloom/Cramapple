# AP Statistics Unit 3 (3.1 to 3.8) Cheat Sheet v3: checker results (2026-12-15)

Checkers: openai/gpt-6.1-sol (GPT) and moonshotai/kimi-k3.1-pro (Kimi). One `run` (clean and planted copies) and four clean rechecks (`recheck1` to `recheck4`). Raw output: `check_out/`.

## Controls (plants.json)
| Topic | Field | Plant | GPT | Kimi |
|---|---|---|---|---|
| 3.3 | answer_move | z* = 1.645 used for a 95% interval, giving (0.564, 0.676) | caught | caught |
| 3.2 | what_students_need_to_understand | test row's large-counts value p₀ changed to p̂ | caught | caught |
| 3.8 | core_idea | power rises with "smaller α" (was larger) | caught | caught |
| 3.6 | core_idea | "computed assuming H₀ is true" dropped from the p-value definition | caught | caught |

Both models caught all four plants, so neither clean pass is untrustworthy in the planted areas.

## Real defects found and fixed
- 3.2 Full credit skipped step 2 (randomization and 10%) (both models). Added (2) with the needed assumption stated: a random sample of 150 from more than 1,500 items.
- 3.7 Full credit omitted the 10% condition (both) and named no population in the conclusion (GPT). Added "assume the population has at least 10(100) = 1,000 members" and "the true proportion of successes in the population". The published question gives no population context, so this is as specific as the source allows.
- 3.6 Full credit had no context and no stated Hₐ (GPT). The published question has neither. Fixed with a labelled illustrative context (school students who favor a later start time, Hₐ: p ≠ 0.5) and a full contextual conclusion. Also added (1) to match step 1, and widened step 1 to "or read the one given" (GPT suggestion).
- 3.2 Link stated n ≥ 30 as if it guaranteed normality (GPT). It now reads "a normal population or a large enough sample (the course uses n ≥ 30)".
- 3.6 own final read: (2) now says "Assuming H₀ is true (p = 0.5)" and "a sample proportion at least as far from 0.5", so the two-sided interpretation fits the context.

## Suggestions applied
- 3.8 (GPT): for a one-sided test, power rises with a true value farther from p₀ **in the direction of Hₐ**. Added. This is standard statistics and narrower than the source line.
- 3.2 (GPT): the source's "only because the real p is unknown" is loose for tests. Now reads "intervals with p̂ (the estimate), tests with p₀ (because H₀ is assumed true)".

## Checker findings rejected (documented disagreement)
- 3.6 Know table "Small (≤ α) → reject H₀" (Kimi, in every pass). Kimi follows the published 3.6 `wsu` line ("reject if the p-value is less than alpha; otherwise fail to reject"). The CED rule, which the Unit 3 Reference entry "Decision rule comparing p-value to α" carries, is p-value ≤ α → reject. That entry is coded 3.7, 3.13 and 3.15, so the 3.6 checker call never saw it. GPT agreed with the draft in every pass. I kept ≤ and report the 3.6 `wsu` line as a SOURCE DEFECT.

## Final status per topic
| Topic | Final text checked by both? | Result |
|---|---|---|
| 3.1 | yes (run) | clean on both |
| 3.2 | yes (recheck3) | clean on both |
| 3.3 | yes (run) | clean on both |
| 3.4 | yes (run) | clean on both |
| 3.5 | yes (run) | clean on both |
| 3.6 | yes (recheck4) | GPT pass; Kimi: the ≤ α disagreement above only |
| 3.7 | yes (recheck1) | clean on both |
| 3.8 | yes (recheck1) | clean on both |

No topic was edited after its last check.

## What the checkers cannot show
They treat the published fields, worked examples and Reference entries as true and judge derived facts as statistics only. An error shared by the sources and the draft would pass. They do not judge rendering or how the cards read next to 3.9 to 3.15 (u3b).

## WARN lines
None. `validate.py`: `TOTAL words 2012 -> 1961 (-3%) WARN: 0 PROBLEMS: 0`.

## Cost
Run $0.912, recheck1 $0.251, recheck2 $0.133, recheck3 $0.123, recheck4 $0.054. Total about $1.47.
