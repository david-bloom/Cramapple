# AP Statistics Unit 2 (2.1 to 2.12): checker results, 2026-12-15

Checkers: openai/gpt-6.1-sol and moonshotai/kimi-k3.1-pro, via `check_unit.py`. Raw output: `check_out/` (main run and rechecks) and `kimi_plant_rerun/check_out/` (a copy of the folder used only to rerun Kimi's planted batch for 2.10 and 2.11, which had returned NO JSON).

## Controls (plants.json)
| Topic | Field | Planted | GPT | Kimi |
| 2.4 | core_idea | complement rule "holds only when the outcomes are equally likely" (condition reversed) | caught | caught |
| 2.8 | mechanism table | "at least k" boundary "excluded" | caught | caught |
| 2.10 | answer_move | 15 × 0.04 × 0.4096 ≈ 0.0246 (arithmetic slip) | caught | caught (rerun in `kimi_plant_rerun`) |
| 2.11 | mechanism table | 2 SD one tail = 5% (tail not split) | caught | caught (rerun in `kimi_plant_rerun`) |

Kimi's first planted batches for 2.1 to 2.3 and 2.10 to 2.12 returned NO JSON; the rerun copy (proposed text identical to the main folder at that time for 2.10 and 2.11) caught both plants. No plant sat in 2.1 to 2.3, 2.5 to 2.7, 2.9 or 2.12, so for those topics the evidence of checker attention is indirect (both models raised real findings there). All plants still match the final text.

## Real defects found by the checkers, and fixes
- 2.3 (both): the law of large numbers was stated without "for independent trials", "never the exact value" was too absolute, and "more trials would improve/bring it closer" sounded guaranteed. Fixed: "for independent trials ... tends to get closer"; "a finite run gives an estimate, not the exact probability"; "generally make it more reliable"; "would tend to bring it closer".
- 2.3 (both, recheck1): the Full-credit answer did not name the random device. Fixed: "(1) Use random digits: ...". Kimi (recheck2): the checklist needed "what one trial is" as well as when it ends. Fixed in the table and step 1.
- 2.5 (GPT): the model answer dropped "fair six-sided die", which the sets and 1/6 depend on. Added.
- 2.6 (GPT): denominators were stated as counts only; P(B) > 0 (and P(A) > 0 for the two-way product identity) were missing. Fixed: "Denominator (count or probability)", step 2 "count (or probability)", "for P(A) > 0 and P(B) > 0".
- 2.7 (GPT, rounds 1 to 2): "separate processes" was treated as sufficient for independence (dropped); without replacement made "generally" dependent; "constant probabilities" conflated independence with constant p (now "multiply the probabilities"); restocking or replacement qualified as random selection; P(B) > 0 added to the conditional criterion. Both models (recheck1): the union rule had been dropped from the topic that owns it. Added a core bullet: P(A ∪ B) = P(A) + P(B) − P(A ∩ B), with P(A ∩ B) = P(A) · P(B) under independence. Kimi: the Link implied independence plus constant p is sufficient for binomial; rewritten to list all four conditions.
- 2.9 (GPT): "the plain average equals E(X) only when equally likely" is false as an equality (equal likelihood is sufficient, not necessary). Rewritten as "a valid method only when the values are equally likely".
- 2.11 (Kimi): the Link to the CLT lacked "approximate" and "large random samples". Added.
- 2.1 (GPT, recheck2): steps 1 and 2 were table-only while the worked question is a bar chart. Steps made representation-neutral (rows/columns or bars/segments; a segment as a locatable value); Full credit now labels (1), (2), (3).

## Suggestions applied
- 2.12 (GPT): n = 40 with a strongly skewed population; added "(more so as n grows)" while keeping the source's "should be approximately normal".
- 2.11 (Kimi): core_idea and step 3 both said "label as percent or proportion": removed from core_idea.
- 2.9 (Kimi): core_idea's "long-run average" repeated the mechanism table's E(X) row: removed from core_idea.
- 2.1 (GPT): "In a table of counts" added, since a two-way table can hold relative frequencies.
- 2.12: "Larger samples tend to give less variability" (own hedge).

## Suggestions left / checker points not taken
- 2.5 (GPT, source): a nonempty intersection can have probability 0 in a continuous space. The draft's die example and general subtraction rule are correct; no change.
- 2.12: the 40-observation question is the published example's own setting; the draft hedges it rather than changing the example.

## Source problems (reported, not edited)
- 2.11 `core`: "0.025 reported as 0.25" is a factor of 10, not 100, and "2.5 reported as 0.025" describes a correct conversion of 2.5%. The draft uses: an unlabelled 2.5 for a requested proportion of 0.025 is 100 times too large. The worked strong answer's "drops a factor of 100" is also backwards (the unconverted 2.5 is 100 times too large).
- 2.4 `core`: "exactly 0 is possible in principle but never happens" is muddled (the safe statement is 0 ≤ P(E) ≤ 1; impossible events have probability 0). Not carried.
- 2.6 `core` "P(A|B) and P(B|A) are almost never equal", and `am` "reversing them changes the answer": overstated (they are equal when P(A) = P(B) > 0). Draft says "generally differ".
- 2.9 `am`: "never the plain average ... unless those values happen to be equally likely" (same overstatement as above). `core`: "documented, exam-common wrong answer" is an exam claim; not carried.
- 2.7 `core`: cites the 2025 Chief Reader Report in a student-facing field (exam statistics / report citations are not allowed); `wsu`/`am`: "only sampling without replacement ... changes the fraction" and "separate processes" as sufficient for independence are overstated. Not carried.
- 2.1 `wsu`: "a side-by-side bar chart preserves raw counts" is too absolute (Reference: either chart can show frequency or relative frequency). Draft speaks of "a segmented bar chart of percentages".

## Final status per topic (clean = no defect from either model on the final text)
| Topic | Last check of final text | GPT | Kimi |
| 2.1 | recheck3 | clean | clean |
| 2.2 | run | clean | clean |
| 2.3 | recheck3 | clean | clean |
| 2.4 | run | pass (source suggestion only) | pass (source suggestion only) |
| 2.5 | recheck1 | pass (source suggestion only) | clean |
| 2.6 | recheck2 | pass (source suggestion only) | clean |
| 2.7 | recheck3 | pass (source suggestion only) | clean |
| 2.8 | run (GPT), recheck1 (Kimi; its run batch was NO JSON) | clean | clean |
| 2.9 | recheck3 | clean | clean |
| 2.10 | run (+ Kimi rerun copy) | clean | clean |
| 2.11 | recheck2 | pass (source suggestion only) | pass (source suggestion only) |
| 2.12 | recheck1 | clean | clean |

My own independent read of the final text (after recheck1) led to the 2.1 step 2 label, the 2.1 segmented-bar hedge and the 2.9 "about 0.75" wording; all were rechecked (recheck2/3).

## What the checkers cannot show
Sources are treated as truth; derived facts (the tail-split table in 2.11, the binomial factor table in 2.10, the shape column in 2.12) are judged on statistics only. The checkers did not see a rendered page.

## Validator
`PROBLEMS: 0`, `WARN: 0`. Words 3182 -> 2565 (-19%).

## Parent pass (parent1, gpt-6.1-sol over all topics) and fix
- 2.12 defect: Full credit called the finite dotplot "the sampling distribution of x̄". Fixed to "the dotplot approximates the sampling distribution of x̄". Other findings were source-only or coverage suggestions (2.1: side-by-side bars and mosaic plots not named; kept for length).
- parentfix1 "2.12": clean on gpt-6.1-sol and kimi-k3.1-pro.
