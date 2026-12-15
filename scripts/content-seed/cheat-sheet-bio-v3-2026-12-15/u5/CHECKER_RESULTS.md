# AP Biology Unit 5 (5.1 to 5.5): checker results, 2026-12-15

Checkers: openai/gpt-6.1-sol and moonshotai/kimi-k3.1-pro, via `check_unit.py`. Sources treated as truth: `source_snapshot.json` (published fields and worked examples) and the Unit 5 CED excerpt (fact pack section 10) plus the AP Biology subject note.

## Controls (planted defects)
| Topic | Field | Plant | GPT | Kimi |
| 5.1 | what_students_need_to_understand | homologs "separate in anaphase I" → "anaphase II" | caught | caught (rerun copy) |
| 5.3 | answer_move | 3/4 × 1/2 = 3/8 → 3/16 | caught | caught (rerun copy) |
| 5.4 | answer_move | recombinants (90 + 80)/1,000 = 17% → (420 + 410)/1,000 = 83%, 83 map units | caught | caught |
| 5.5 | core_idea | "the DNA sequence does not change" → "the environment rewrites the DNA sequence" | caught | caught |

Kimi returned NO JSON on the planted batch 5.1 to 5.3 in the main run, and again on a 3-topic copy. Following the instruction, the batch was rerun on a 2-topic copy (`kimi_plant_rerun/`: 5.1 and 5.3, plants for both); Kimi then caught both plants and passed the clean copies. `check_unit.py report` in the main folder still prints "MISSED 5.1, 5.3" for Kimi because it only reads the main `check_out/`; the catches are in `kimi_plant_rerun/check_out/`. Both models caught every plant, so neither clean pass is known to be blind in any area.

## Real defects found by the checkers, and fixes
- 5.1 wsu and Link: "four haploid cells, genetically different" stated as guaranteed (GPT). Fixed: "generally genetically different"; Link "can make the four cells genetically different".
- 5.2 steps: fertilization called a "meiotic event" with a meiotic stage (both). Fixed: "Name the source of variation (crossing over, random assortment or fertilization) and when it acts"; Weak line follows.
- 5.3 Know: 9 : 3 : 3 : 1 stated without the independence condition (both). Fixed: "AaBb × AaBb, genes unlinked". Steps: product rule now "combine independent genes" (GPT).
- 5.3 Link: "give offspring data that depart from 3 : 1 and 9 : 3 : 3 : 1" too absolute (both). Fixed: "can give".
- 5.4 wsu: evidence rows presented as diagnostic (sex-specific ratios can also come from sex-influenced autosomal traits; maternal patterns can come from maternal-effect genes) and "only through the mother" removed the CED's "typically" (GPT). Fixed: header "Suggests"; row reworded "Offspring match the mother, not the father".
- 5.4 steps: χ² required whenever counts are given (GPT). Fixed: "a χ² test when counts are given and the task calls for it"; Weak reworded "never tests the fit with χ²".
- 5.4 Know: map distance from recombination frequency needed a limit (GPT, planted pass). Fixed: "is estimated from ... (1% ≈ 1 map unit)".
- 5.5 Know: "The environment acts through gene expression" as the only route (GPT, recheck1). Fixed: "can act through gene expression and development".
- 5.5 wsu: "a phenotype difference shows ... a genetic difference" too categorical (GPT, planted pass and recheck2). Fixed: "supports", "a genetic contribution", row 1 "an environmental effect (plasticity)".

## Suggestions
- 5.3 (GPT): keep segregation separate from the different-chromosome condition, which applies to independent assortment. The draft already does this; the CED excerpt's own wording ("Segregation and independent assortment apply to genes on different chromosomes") blurs it. No change.

## Checker mistakes rejected
None. Every finding was a fair hedge or condition and was applied.

## Own independent read (final text)
One change: the 5.1 Link read "make these four cells generally genetically different" (awkward after the hedge); rewritten "can make the four cells genetically different" and rechecked (recheck4, both clean). Every number was recomputed: 2n = 8 → n = 4 with 16 → 8 → 4 chromatid counts (5.1); 1/4 × 1/4 = 1/16, 1/4 + 1/2 = 3/4, 3/4 × 1/2 = 3/8, 9 : 3 : 3 : 1 class A_bb = 3/16 (5.3); 420 + 410 + 90 + 80 = 1,000, expected 250, deviations 170, 160, 160, 170, χ² = 109,000/250 = 436, recombinants 170/1,000 = 17% (5.4).

## Final status per topic (final text)
| Topic | GPT | Kimi | Last check |
| 5.1 | clean | clean | recheck4 |
| 5.2 | clean | clean | recheck1 |
| 5.3 | clean | clean | recheck1 |
| 5.4 | clean | clean | recheck1 |
| 5.5 | clean | clean | recheck3 |

## What the checkers cannot show
Sources are treated as truth. The published Unit 5 worked examples and Links are placeholders, so every Score card and Link here is built from the CED excerpt and the published core, steps and point-loss lines, with labelled illustrative numbers; the checkers judged those additions on biology only. Standard facts beyond the sources (NEW list in the final report) were judged on biology, not against a source.

## WARN lines and word totals
No WARN lines. validate.py: 5.1 128 → 246, 5.2 124 → 246, 5.3 121 → 315, 5.4 124 → 290, 5.5 131 → 230; TOTAL 628 → 1327 (+111%), PROBLEMS: 0. The rise is expected: the published Unit 5 fields are one-clause placeholders, and Know now carries the CED's Essential Knowledge (Units 4 to 8 have no Reference entries).

## Parent pass (2026-12-15)
An independent gpt-6.1-sol pass (`parent1`) over 5.1-5.5 found one draft defect:
- **5.4 steps:** "1 : 2 : 1 phenotypes" lacked its cross condition. Now "1 : 2 : 1 phenotypes for Aa × Aa with incomplete dominance or codominance"; step 1 was shortened to stay under the 320-character cap.
- Recheck: clean on both models (`parentfix1`). Kimi plants 5.1 and 5.3 were confirmed caught in `kimi_plant_rerun/`. Parent recomputed 5.3 (3/4 × 1/2 = 3/8) and 5.4 (χ² = 109,000/250 = 436; 170/1,000 = 17% recombinants). Final words 628 -> 1332 (+112%).
