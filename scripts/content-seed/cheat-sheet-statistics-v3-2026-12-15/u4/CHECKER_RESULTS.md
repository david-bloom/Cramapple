# AP Statistics Unit 4 (4.1 to 4.10): checker results, 2026-12-15

Checkers: openai/gpt-6.1-sol (GPT) and moonshotai/kimi-k3.1-pro (Kimi), via `check_unit.py`. Raw output: `check_out/`.

## Controls (plants.json)
| Topic, field | Planted defect | GPT | Kimi |
| 4.1 what_students_need_to_understand | normal population: "normal, for any n" → "normal, once n ≥ 30" | caught | caught |
| 4.6 core_idea | √(σ₁²/n₁ + σ₂²/n₂) → √(σ₁²/n₁ − σ₂²/n₂) | caught | caught |
| 4.5 answer_move | 0.49 > α = 0.05, "fail to reject" → "reject" | caught | caught |
| 4.8 what_students_need_to_understand | interval entirely below 0 → "μ₁ > μ₂" | caught | not resolved: Kimi returned NO JSON on that planted batch (run_plant_2, 4.7 to 4.9), so the report lists it as missed |

Kimi's 4.8 control is unresolved because the call failed, not because Kimi passed over the plant. Kimi's clean pass on 4.8 has no plant behind it, so it carries less weight than GPT's, which caught the plant. I did not rerun the planted batch: the script only re-plants in a full `run`.

Kimi also returned NO JSON on run_clean_2 (4.7 to 4.9) and run_clean_3 (4.10). I covered those topics in recheck1 using smaller batches.

## Real defects found and fixed
- 4.2 Full credit (2) checked only the shape condition. Added randomness and 10% (GPT).
- 4.2, 4.4, 4.7: "random, 10%" was written as unconditional. It is now "random sample or (random) assignment" and "10% when sampling without replacement", because the 10% condition is waived for randomized experiments (GPT, run and recheck1 and recheck2).
- 4.3 Link: 0 is only the right value to check for a claim of no difference. Now says so (GPT).
- 4.4 and 4.9 Full credit never showed step 3 (conditions). Added a (3) to each. 4.9's (3) was then rewritten to follow the CED's joint two-sample shape rule (Kimi, recheck2) and to say the question gives no data to check these yet (GPT, recheck1).
- 4.6 table said "n ≥ 30" with no caveat. Now "n ≥ 30 (more if extreme skew)", as in the CED 4.1 wording (GPT).
- 4.7 Full credit: the 95% level for t* and the 10% condition were missing. Both added (GPT).
- 4.7 core conditions: changed from a per-sample checklist to the CED's joint rule ("both n ≥ 30, or both populations normal, or (if either n < 30) neither sample shows strong skewness or outliers") (Kimi, recheck1).
- 4.7 Link overgeneralised the 0 check in the same way as 4.3. Fixed (GPT).
- 4.10 Link called this "the course's last test procedure" and its checklist left out chi-square. Rewritten as a check across proportions, two-way-table counts (3.14) and means, with "paired" applied to means only (GPT and my own read).
- 4.10 mechanism defined the p-value through the raw difference in sample means. It now uses the t statistic, in the direction of Hₐ, assuming the conditions hold (GPT).

## Suggestions
- 4.1 (GPT): σ/√n assumes independence. Applied as a parenthesis about the 10% condition, and the shape bullet reworded so it no longer says "only the shape needs a condition".
- 4.5 source p-value (both models): applied. See the source defect below.
- 4.9 source hp item 4 and 4.10 source wsu bullet 1 (GPT): these are source-wording notes. Neither line was carried into the draft. Listed under source problems below.

## Checker mistakes rejected
None. Every finding was either applied or is a note about the source.

## Found in my own strict read (then rechecked)
- 4.1: the core bullet "only the shape needs a condition" conflicted with the new independence note. Reworded.
- 4.2 step 3: "Compute it" was ambiguous after a cap trim. Changed to "Compute the interval".
- 4.10 Full credit: "suggesting it is the longer" had an ambiguous "it". Rewritten.
- 4.10 Link: "paired" applied to proportions. Scoped to means.

## Source problems (reported, not inherited)
- 4.5 worked example: the question gives x̄ = 502, s = 18, n = 40, μ₀ = 500 and "p-value is 0.31". From those data, t = 2/(18/√40) ≈ 0.70 with df = 39, so the two-sided p-value ≈ 0.49 (one-sided ≈ 0.24). Neither is 0.31. The draft uses the recomputed 0.49. The decision (fail to reject) is unchanged.
- Scoring claims in the source `hp` fields (4.3 item 3, 4.4 item 4, 4.7 item 4, 4.9 item 4, 4.10 item 4, such as "costs a distinct point") do not match E/P/I component scoring. They were not carried.
- 4.10 `wsu` says "A significant result compares two samples, not two populations directly". This is misleading, because the inference is about the population means. Not carried.

## Final status per topic
| Topic | Last checked text | GPT | Kimi |
| 4.1 | recheck2 | clean | clean |
| 4.2 | recheck2 | clean | clean |
| 4.3 | recheck1 | clean | clean |
| 4.4 | recheck2 | clean | clean |
| 4.5 | run (unchanged since) | clean (source suggestion only) | clean (source suggestion only) |
| 4.6 | recheck1 | clean | clean |
| 4.7 | recheck3 | clean | clean |
| 4.8 | recheck1 | clean | clean (no resolved plant control for Kimi) |
| 4.9 | recheck3 | clean (source suggestion only) | clean |
| 4.10 | recheck2 | clean (source suggestion only) | clean |

Every topic's final text was checked by both models.

## What the checkers cannot show
The checkers treat the sources as true. Facts derived beyond the sources (the joint two-sample shape rule, the conditional p-value wording, recomputed numbers) were judged only as standard statistics. The checkers did not render anything and did not read the text as a student would.

## WARN lines and word totals
validate.py shows WARN: 0 and PROBLEMS: 0. I avoided μ_d and x̄_d by writing "true mean difference" and "mean of the differences" in words.
TOTAL words 2266 → 2361 (+4%).

## Gateway cost (from the script lines)
- run: GPT $0.174, Kimi $0.560 (the 3 NO JSON calls print no cost)
- recheck1: GPT $0.082, Kimi $0.564
- recheck2: GPT $0.056, Kimi $0.382
- recheck3: GPT $0.026, Kimi $0.119
- Total about $1.96, plus the unprinted cost of the NO JSON calls.

## Parent checks
- Kimi plant control for 4.8 (its planted call had returned NO JSON): rerun on a copy in `kimi_plant_rerun/` with 4.1 and 4.8 and their plants. Kimi caught both plants. Its clean call on that copy flagged 4.8 Full credit (2) "so μ₁ > μ₂" as a certainty claim: fixed to "the interval points to μ₁ > μ₂".
- parent1 (gpt-6.1-sol over all topics): applied two suggestions. 4.3 "no evidence against the claim" became "no convincing evidence against the claim" (the source wording is too absolute). 4.5 "these batteries" became "all batteries of this type" (population, not sample). Overlap note on 4.10 (decision rule in Know and steps) left: the steps apply it.
- parentfix1 "4.3,4.5,4.8": clean on gpt-6.1-sol and kimi-k3.1-pro (source-only suggestions).
