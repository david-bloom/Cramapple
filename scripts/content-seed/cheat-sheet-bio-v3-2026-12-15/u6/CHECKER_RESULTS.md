# Checker results: AP Biology Unit 6 (6.1 to 6.8), Cheat Sheet v3 drafts

Date: 2026-12-15. Models: openai/gpt-6.1-sol and moonshotai/kimi-k3.1-pro, through `check_unit.py`. Sources: `source_snapshot.json` plus the Unit 6 CED excerpt (`subjects.py ap_biology 6`).

## Source state
All eight Unit 6 topics carry placeholder sources: the worked example is the template "A free-response prompt asks you to explain an observed biological pattern using <title>..." with the weak answer "I would name the biology term and give a general statement.", and every `practice_bridge` is the boilerplate "Practice this topic by doing one focused item...". Unit 6 has no Reference entries and no hooks. The Score cards were therefore built from the CED excerpt (EK 6.1 to 6.8) and the published core, steps (hp), answer move (am) and point-loss (cpl) lines. Each Full-credit answer uses a labelled illustrative sequence, percentage set, operon, cell pair or gel. Every sequence was recomputed with a script: complements, transcripts, reading frames, and the effects of the deletion and the substitution.

## Controls (plants)
| Topic | Field | Plant | gpt-6.1-sol | kimi-k3.1-pro |
|---|---|---|---|---|
| 6.3 | answer_move | mRNA 5′-AUGCGUAAA-3′ → 5′-AUGCGTAAA-3′ (T in RNA) | caught | caught |
| 6.5 | mechanism table | "inducer inactivates the repressor" → "activates" | caught | NO JSON in main run; caught in the `kimi_plant_rerun/` copy |
| 6.7 | mechanism table | frameshift "1 or 2 bases" → "3 bases" | caught | caught |
| 6.8 | mechanism table | "shorter fragments travel farther" → "longer" | caught | caught |
| 6.4 (rerun copy only) | answer_move | template 3′-TACAAGCCGATT-5′ → 3′-TACAAGCCCATT-5′ (no longer matches the mRNA) | not run | caught |

Kimi returned NO JSON on both calls for batch 6.4 to 6.6 in the main run. As instructed, the batch was rerun on a copy in `kimi_plant_rerun/` (6.4, 6.5 and 6.6, with two plants) using kimi only. Kimi caught both plants and flagged the same clean issues as GPT. Both models caught every plant they were shown, so each model's clean pass counts as informative for all eight topics.

## Real defects found and fixed
- 6.3: the mechanism table said the coding strand is "the same as the mRNA". It matches the primary transcript, not the mature mRNA (gpt), so it now reads "same as the RNA transcript". "Mature mRNA: exons only" now reads "exons joined, plus cap and tail" (gpt). Splicing was written as if every transcript has introns; step 3 and Full credit now say "where introns are present" and "any introns" (gpt recheck1).
- 6.3 Link: "a trait all eukaryotes share" was too absolute. It now says 7.7 "lists intron-containing genes ... among the shared features that support eukaryotic common ancestry" (gpt).
- 6.4: "Not tested: codons beyond the start codon" broadened the exclusion. It now reads "memorizing codons other than AUG", which is the CED scope (gpt and kimi).
- 6.5: "Prokaryotes: genes grouped in operons" became "some genes grouped in". The operon table now opens with "Operons controlled by a repressor:" (gpt). Steps 2 and 3 now cover processing, translation and protein activity as well as binding, in line with the published am (gpt, twice).
- 6.6: "Cells of one organism share a genome" became "generally share" (gpt and kimi). Row 1 of the table was unconditional; it now reads "present and active, gene not repressed" (gpt and kimi). In Full credit, "only the muscle cell makes contractile proteins" was wrong because neurons have actin and myosin; it now reads "these muscle-specific proteins" (gpt). The promoter/enhancer bullet now says RNA polymerase starts at the promoter (gpt suggestion, applied).
- 6.7: "every codon after it changes" became "reading frame shifts: later codons generally change", and the table header is now limited to coding sequence (gpt and kimi). The codon table was too short to support the mutant-B claim, so Full credit now gives the whole table it uses and shows Met–Ser–Ser–Ala… against Met–Lys–Phe–Gly. "Likely nonfunctional" became "can disrupt protein structure and function". Step 3 now covers regulatory changes, and step 1 accepts DNA or mRNA (gpt).

## Suggestions left
- 6.3: the "GTP cap" wording is kept because it is the CED's term (EK 6.3.A.4). Gpt suggested "modified guanine nucleotide cap". This is noted as a CED wording issue, not a draft defect.
- 6.7: transposition is grouped with horizontal gene transfer, following CED EK 6.7.C.1 exactly. Gpt's clarification that transposition moves DNA within a genome was left out (cap, and fidelity to the CED).
- Both models noted that CED EK 6.3.A.1, "tRNA binds amino acids via anticodon-codon pairing", is misleading if read literally. The draft keeps the two roles separate.

## Checker mistakes rejected
None needed rejecting. Every defect finding was either fixed or was a source-wording note.

## Final status per topic
| Topic | Final text checked by | Status |
|---|---|---|
| 6.1 | run (both) | clean on both |
| 6.2 | run (both) | clean on both |
| 6.3 | recheck2 (both) | clean on both |
| 6.4 | recheck1 (both) | clean on both |
| 6.5 | recheck2 (both) | clean on both |
| 6.6 | recheck4 (both) | clean on both |
| 6.7 | recheck2 (both) | clean on both (one suggestion left, above) |
| 6.8 | run (both) | clean on both |

After the last recheck no topic was edited, and an independent final read found nothing new. All plant targets still match the final text.

## What the checkers cannot show
The checkers treat the sources and the CED excerpt as truth. They judge derived and standard biology as biology only. They cannot confirm that the illustrative contexts (the inducible operon, the muscle and nerve cells, the gel sizes) match how a real exam frames them. Codon assignments other than AUG are given in each answer as a supplied codon table. They are standard but not in the sources.

## Validator
`validate.py`: PROBLEMS 0, WARN 0. Word totals 1044 → 1904 (+82%). The increase comes from replacing placeholder worked examples with concrete sequences.

## Cost
Gateway market cost from the script lines: about $1.67 in total (run $0.63, kimi rerun $0.29, rechecks $0.74). The two kimi NO JSON calls reported no cost.

## Parent pass (2026-12-15)
An independent gpt-6.1-sol pass (`parent1`) over 6.1-6.8 found one draft defect:
- **6.6 step 1:** "State that the cells have the same genome" was unconditional. Now "For cells that share a genome, state that their DNA is the same."
- Recheck: clean on both models (`parentfix1`). Kimi plants 6.4 and 6.5 were confirmed caught in `kimi_plant_rerun/`. Parent recomputed every sequence in 6.2, 6.3, 6.4 and 6.7 and the 6.1 base percentages. Final words 1044 -> 1909 (+83%).
