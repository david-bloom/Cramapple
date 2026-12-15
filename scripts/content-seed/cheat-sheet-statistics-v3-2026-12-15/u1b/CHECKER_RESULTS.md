# Checker results: AP Statistics Unit 1, topics 1.8 to 1.13 (u1b), 2026-12-15

Models: openai/gpt-6.1-sol (GPT) and moonshotai/kimi-k3.1-pro (Kimi). Raw output: `check_out/`.

## Controls (plants.json)
| Topic | Field | Plant | GPT | Kimi |
|---|---|---|---|---|
| 1.8 | mechanism table | skew to the right: "Mean usually larger" changed to "smaller" (repointed to the final row text after the table's wording changed) | caught | caught |
| 1.9 | Full credit | Josh's z (580 − 500) ÷ 100 = 0.8 changed to 0.08 | caught | caught |
| 1.12 | mechanism table | random selection fixes nonresponse: "No" changed to "Yes" | caught | caught |
| 1.13 | mechanism table | volunteers + random assignment: "only for units like these" changed to "for the population" | caught | caught |

Both models caught all four plants, so neither model's clean pass is discounted for these areas. Kimi's first clean call for 1.10 to 1.13 returned NO JSON. Its 1.10 verdict therefore comes from the run_clean_0 batch only (1.8, 1.9, 1.10 were batched there; 1.10 passed). 1.11 to 1.13 were covered by Kimi in recheck1.

## Real defects found by the checkers, and the fixes
- 1.8 Know (GPT): "a boxplot draws only the five-number summary" was wrong once outliers exist, because the whisker ends are then not in the five-number summary. Fixed: it now lists the quartiles, the median, whisker ends at the most extreme non-outliers, and the outlier points.
- 1.8 Know (GPT): "each quarter holds about 25%" needed qualifying. Fixed: "an outer quarter counts its outliers".
- 1.8 step 2 (GPT): checking only the min, the max and values "near them" could miss outliers. Fixed: "Flag every value beyond a cutoff as an outlier."
- 1.8 Weak (Kimi): the question already flags 52 as an outlier, so the weak answer breaks step 3 (whisker construction), not step 2. Fixed.
- 1.8 mechanism (GPT, two rounds): reading the shape from the box and whiskers alone ignored the outliers, and the table was too definitive. Fixed: the shape is read from the box, the whiskers and the outlier points together, and the column is now "Suggests" (rough symmetry, skew to the right or left). The mean-vs-median cells were already hedged with "usually".
- 1.9 mechanism (GPT): "a larger |z| means a more unusual value" overstated the point. Fixed: "farther from its own group's mean, in SDs".
- 1.12 step 1 (GPT): equal-length labels are needed only when reading random digits. Fixed.
- 1.12 mechanism (GPT): the table presented potential bias as certain bias. Fixed: the column is now "Potential bias", following the source's "may occur" wording.
- 1.12 Know and mechanism (GPT): "name the one bias type" implied there is exactly one; random selection fixes voluntary response only when it replaces volunteering (random picks from among volunteers do not). Both fixed.
- 1.13 Know (GPT): "Random assignment balances" was stated without the hedge. Fixed: "tends to balance", as the Reference entry hedges it.
- 1.13 Link (GPT): two-sample procedures fit a completely randomized design only when it has two treatments. Fixed.

## Own strict read (before recheck1), changes made
- 1.9 Know: the first bullet repeated the hook's formula. It now carries only the job the hook does not: x̄ and s go into the same formula, and the CED gives no separate sample notation.
- 1.9 mechanism: the 10-point/SD 100 contrast is now explicitly built from the example's own SDs, so no value is unlabelled or added.
- 1.11 table: "A few whole clusters" changed to "An SRS of whole clusters", as the Reference entry words it.
- 1.13 Know: "A placebo is a treatment" was misleading. It now reads "The placebo effect is not the placebo or a belief: it is a measured difference ...".
- The final text of every topic was read again after the last fixes, and no further defects were found.

## Suggestions
- Every round, both models flagged the published 1.8 core_idea (source defect, see below). The draft does not carry that claim.
- GPT flagged the Reference "Boxplot" diagram's Whiskers item (source defect, see below). The draft does not repeat it.

## Checker mistakes rejected
- None outright. Every defect flag was a fair point and was fixed.

## Final status per topic (final text)
| Topic | GPT | Kimi |
|---|---|---|
| 1.8 | clean (recheck5) | clean (recheck5; source suggestion only) |
| 1.9 | clean (recheck1; source suggestion only) | clean (recheck1) |
| 1.10 | clean (run) | clean (run) |
| 1.11 | clean (run, recheck1) | clean (recheck1) |
| 1.12 | clean (recheck4) | clean (recheck4) |
| 1.13 | clean (recheck1) | clean (recheck1) |

## Source defects reported
- 1.8 `core` (published core_idea), bullet 2: it says the mean-vs-median rule "follows from whichever 1.7 outlier rule built the five-number summary". This is wrong: no outlier rule builds the five-number summary, and the mean-vs-median tendency comes from skew. Corrected statement: symmetric means mean ≈ median; skewed right means the mean is usually larger; skewed left means the mean is usually smaller. Not carried into the draft.
- Reference "Boxplot" diagram, Whiskers item: it says each whisker represents 25% of the data and extends from Q1 to the min and from Q3 to the max. That holds only when there are no outliers; the next item in the same entry corrects it.
- 1.11 and 1.12 published fields appear swapped in focus. 1.11 "Random Sampling" `wsu`/`hp` step 2/`am`/`cpl` are about naming the bias type, which the Reference assigns to 1.12. 1.12 "Potential Problems with Sampling" `core`/`wsu`/`hp`/`am`/`cpl`/worked example are about implementing a random-number selection procedure. The draft follows each topic's worked example for Score (1.11: cluster vs stratified; 1.12: the procedure) and puts the bias types in 1.12 Know. Owner to decide whether 1.12's worked example should become a bias-naming item.

## What the checkers cannot show
Sources are treated as truth. Derived facts (fence arithmetic, the 0.1 SD contrast, which biases random selection fixes) are judged on standard statistics only. The checkers also do not judge overlap with u1a (1.1 to 1.7).

## WARN lines and word totals
validate.py: WARN 0, PROBLEMS 0. TOTAL words 1441 -> 1419 (-2%).

## Gateway cost
This is the sum of the priced lines the script printed: about $1.45 (GPT about $0.29, Kimi about $1.16). Three Kimi calls returned NO JSON or an empty reply and printed no price, so they are not counted.
