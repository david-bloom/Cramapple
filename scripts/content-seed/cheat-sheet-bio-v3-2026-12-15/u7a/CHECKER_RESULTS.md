# Checker results: AP Biology 7.1 to 7.6 (u7a), 2026-12-15

Models: openai/gpt-6.1-sol and moonshotai/kimi-k3.1-pro, through `check_unit.py`. One `run` (clean and planted copies, 3 topics per call), then clean-only rechecks `recheck1` to `recheck4` on the topics changed. Gateway cost of all calls: about $1.14.

## Controls (plants)
| Topic | Field | Planted defect | gpt-6.1-sol | kimi-k3.1-pro |
|---|---|---|---|---|
| 7.1 | core_idea | "Fitness is measured by reproductive success" became "survival to adulthood" | caught | caught |
| 7.4 | what_students_need_to_understand | Gene flow row reversed to "pushes populations apart, driving divergence" | caught | caught |
| 7.5 | answer_move | "8.69 > 5.99 ..., so reject" became "so fail to reject" | caught | caught |
| 7.6 | core_idea | "Homologous structures, including vestigial ones" became "Analogous" | caught | caught |

Both models caught all four plants, so neither clean pass is known to be blind in these areas. Plants 7.4 and 7.5 were repointed after fixes changed their target text (the script asserts the match).

## Real defects found and fixed
- 7.1 Know mechanism: the intro "remove one and it stops / none is passed on" overstated; inheritance continues without differential reproduction. Now "Adaptive change by selection needs heritable variation tied to differences in reproductive success", and the last row reads "No variant is favored: no selection" (not "every variant leaves equal offspring").
- 7.1 Score step 1 made competition for a limited resource mandatory; it is one selective pressure. Now "the selective pressure (often competition for a limited resource)".
- 7.3 Score step 2 required that only chosen individuals breed; now "humans let individuals with the chosen heritable trait breed more". The Full-credit example (only the heaviest-seeded plants bred) remains a valid special case.
- 7.4 Know mechanism: gene flow row hedged to "Tends to keep populations alike, which can prevent divergence into species" (the CED EK 7.4.B.1 wording "prevents divergence" is absolute; see source note below).
- 7.4 Know (own read): drift "in small populations" became "most marked in small populations".
- 7.5 Know: "frequencies stay constant only with ..." made the five conditions necessary for any constancy; reworded to "with [the five conditions], allele and genotype frequencies stay constant". q² = recessive phenotype frequency now carries its conditions (at equilibrium, two alleles, complete dominance); step 1 says "Assuming equilibrium".
- 7.5 Know mechanism: "A departure points to the condition that failed" overstated diagnosis; now "A significant departure is evidence that at least one condition is not met; each suggests a possible mechanism".
- 7.5 Full credit: certainty language removed ("the data support a departure", "the sample's p(B)", "evidence that at least one condition ... is not met"); "(p = 0.05)" replaced by "(critical value at the 0.05 significance level)" so it is not read as the p-value.
- 7.5 Score step 3: the null is now "the sample fits the expected frequencies" (the worked test uses fixed baseline frequencies, not the sample's own).

## Suggestions left
- 7.5 df (gpt, recheck1): when p is estimated from the same sample, a Hardy-Weinberg χ² test strictly has df = 1. Left as is: the worked example uses a fixed historical baseline, so df = 3 − 1 = 2 is correct there, and the course rule is df = categories − 1. Step 3's null wording now makes the fixed-baseline setup clear.
- 7.4 source suggestion (gpt): the CED wording "gene flow prevents divergence" is absolute. Recorded here, not a Production field.
- 7.5 source suggestion (kimi): the published wsu calls the topic "high-yield"; not carried (reported as a source defect).

## Checker mistakes rejected
None. Every finding was either applied or is a documented suggestion above.

## Final status per topic
| Topic | Last check | gpt-6.1-sol | kimi-k3.1-pro |
|---|---|---|---|
| 7.1 | recheck2 | clean | clean |
| 7.2 | run | clean | clean |
| 7.3 | recheck1 | clean | clean |
| 7.4 | recheck1 | clean | clean |
| 7.5 | recheck4 | clean | clean |
| 7.6 | run | clean | clean |

No topic was edited after its last check.

## What the checkers cannot show
Sources are treated as truth: the CED excerpt is a paraphrase from the fact pack, and published fields were judged on the subject only. Facts derived beyond the sources (listed as NEW in the report) were judged on standard biology. The illustrative scenarios (finch-like beak depth, dark and light mice, crop seed mass, beetle genotype counts, a 100-amino-acid protein) are hypothetical and labelled where they carry numbers.

## Source defects (all six topics)
- Every worked example is the placeholder template ("A free-response prompt asks you to explain an observed biological pattern using <title> ...", weak answer "I would name the biology term and give a general statement."). Score cards were built from the CED excerpt instead.
- Every `practice_bridge` is the boilerplate "Practice this topic by doing one focused item ...". New Links written.
- 7.2 wsu: "It is one of the most important AP Biology reasoning patterns" (unsupported exam-frequency claim). Not carried.
- 7.5 wsu: "It is a high-yield quantitative topic ..." (unsupported exam-frequency claim). Not carried.

## WARN lines
None (validate.py: WARN 0, PROBLEMS 0).

## Word totals (validate.py)
7.1 121 → 236; 7.2 128 → 243; 7.3 126 → 240; 7.4 114 → 260; 7.5 152 → 364; 7.6 126 → 223. TOTAL 767 → 1566 (+104%). The rise is expected: the published fields were one-clause placeholders, and the Score cards now hold concrete worked answers.

## Parent pass (2026-12-15)
An independent gpt-6.1-sol pass (`parent1`) over 7.1-7.6 found nothing. Parent recomputed 7.3 (2.0 -> 2.6 g = +30%), 7.4 (p 0.60 -> 0.30) and 7.5 (q = 0.40; expected 36/48/16; χ² = 5.44 + 3.00 + 0.25 = 8.69; df = 2 is right because the expected values come from a fixed past survey, not from the sample; sample p = 0.68). Final words 767 -> 1566 (+104%).
