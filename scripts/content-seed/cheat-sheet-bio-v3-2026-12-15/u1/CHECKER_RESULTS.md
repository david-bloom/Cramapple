# Checker results: AP Biology Unit 1 (1.1 to 1.7), Cheat Sheet v3 drafts

Checkers: openai/gpt-6.1-sol and moonshotai/kimi-k3.1-pro, run by `check_unit.py` (clean and planted copies, then clean rechecks). Claude arbitrated every finding against the sources: the published fields, the worked examples, the 22 Reference entries and the CED excerpt.

## Controls (planted defects)
| Topic | Field | Plant | GPT | Kimi |
|---|---|---|---|---|
| 1.1 | mechanism table | "breaking hydrogen bonds, so temperature changes slowly" changed to "forming hydrogen bonds, so temperature changes quickly" | caught | caught (rerun folder) |
| 1.3 | core_idea | n − 1 water molecules changed to n + 1 | caught | caught (rerun folder) |
| 1.6 | answer_move | "5′-GCAT-3′" changed to "5′-TACG-3′" | caught | caught |
| 1.7 | mechanism table | secondary and tertiary swapped (plant repointed after the row was changed to "within one chain") | caught | caught |

Kimi returned NO JSON on the planted batch for 1.1 to 1.3 (and on two clean batches). The planted check was rerun on a copy in `kimi_plant_rerun/` (1.1 and 1.3, two plants, Kimi only). In that folder's report, "GPT missed" means only that GPT was not run there. Both models caught all four plants, so neither model's clean pass is suspect in these areas.

## Real defects found and fixed
- 1.1 Know: the chain implied that every water property comes only from water-to-water hydrogen bonds. It now says "polar O–H bonds → hydrogen bonds", and says water's polarity lets it interact with polar or charged solutes. Step 2 now reads "water's polarity and hydrogen bonding".
- 1.2 Know: "Nitrogen also builds two" read as an exhaustive list. It is now restated without the count. The mechanism line "an element limits every class" was too absolute and now reads "a shortage ... can limit synthesis of". In Full credit, DNA had been called a "class"; it is now called a molecule, and the answer now gives the function of nucleic acids (step 3 asked for each class's function).
- 1.3: "each bond is made by removing one water" was stated as universal. It is now framed as the dehydration synthesis and hydrolysis pair. The Link now calls these reactions "the model for" building and breaking polymers (GPT noted that cells add activated nucleotides, which releases pyrophosphate).
- 1.4 Full credit: step 2 lacked "linear or branched". Restored from the published strong answer.
- 1.5 Know: "plant oils ... liquid, animal fats ... solid" was categorical. It now says "tend to".
- 1.6 Full credit: the answer promised to explain why the strands run in opposite directions but only restated that they do. It now says that complementary bases pair along the helix only when the backbones run in opposite directions (listed as NEW).
- 1.7 Know: a bullet implied that every protein has quaternary structure; a multi-chain condition was added. "Disrupting ... changes the higher levels" was too absolute and is now "can alter", with "primary stays intact if no peptide bonds break". The table row for R-group interactions and disulfide bridges now says "within one chain", because between chains these interactions belong to quaternary structure. Full credit now states the scenario (two-chain protein, disulfide bridges broken in one chain, chains still associated, function lost). The Link "destroys that fit" became "can alter that fit, reducing or eliminating activity".
- From my own final read: in 1.4, the table cell "Used directly" was vague and became "Already a monomer: no hydrolysis needed". In 1.7, the table row "Amino acid sequence (peptide bonds)" became "Amino acid sequence, or a broken peptide bond".

## Suggestions applied or left
- GPT asked to include the worked-example setup in 1.7. Applied.
- No other style suggestions remained open.

## Checker mistakes rejected
- 1.4 Link (Kimi, recheck4): Kimi said 2.4 is "Plasma Membranes", so the cell-wall link pointed to the wrong topic. This is wrong. In this CED, 2.4 is Membrane Permeability, and LO 2.4.B / EK 2.4.B.1 cover the role of the cell wall (2.3 is Plasma Membrane). The Link stays. Kimi passed the same Link in recheck2, and GPT passed it in recheck4.

## Source problems (reported, not inherited)
- 1.6 worked example, strong answer: it says that because nucleotides are added only at the 3′ end, the strands "must be oriented oppositely to be synthesizable and to pair correctly". The 3′-end rule sets the direction of synthesis; it does not make the strands antiparallel. The antiparallel arrangement is a structural feature of the paired double helix. The draft does not carry the causal claim.
- Reference entry "Properties from hydrogen bonds between adjacent water molecules": its adhesion item says "Result of hydrogen bonds between adjacent polar water molecules". Adhesion is attraction between water and another substance; water-to-water attraction is cohesion. The CED excerpt paraphrase (EK 1.1.A.2) groups them the same way, so this may be the fact pack's wording. The draft does not repeat it.
- 1.1 core: "form hydrogen bonds ... with polar or charged solutes". Water interacts with ions through ion–dipole attraction, not hydrogen bonds. This is a minor imprecision; the draft says "interact with".
- 1.3 core: "Macromolecules are polymers built from monomer subunits". Lipids generally are not polymers, so this overgeneralizes.
- 1.4 wsu: "branched glycogen and starch". Starch includes unbranched chains (amylose) as well as branched ones, so this oversimplifies. The draft does not assign linear or branched to any one polysaccharide.
- 1.4 wsu: "AP Biology often rewards structure-function reasoning" is an unsupported exam-frequency or scoring claim. It was not carried.
- All seven published `practice_bridge` lines are "return to practice" habit lines, not links. New Links were written.

## Final status per topic (final text)
| Topic | GPT | Kimi |
|---|---|---|
| 1.1 | clean (recheck1) | clean (recheck3) |
| 1.2 | clean (recheck1) | clean (recheck3) |
| 1.3 | clean (recheck1, source suggestion only) | clean (recheck1) |
| 1.4 | clean (recheck4) | one finding, rejected as a checker mistake (recheck4) |
| 1.5 | clean (recheck1) | clean (recheck1) |
| 1.6 | clean (recheck1, source suggestion only) | clean (recheck1) |
| 1.7 | clean (recheck6) | clean (recheck6) |
Every topic's final text was rechecked by both models after its last edit.

## What the checkers cannot show
They treat the sources as truth. Derived or standard facts (the NEW items) are judged on biology alone. They also do not check how the text renders.

## WARN lines and totals
validate.py: PROBLEMS 0, WARN 0. Words 1603 → 1669 (+4%).

## Parent pass (2026-12-15)
An independent gpt-6.1-sol pass (`parent1`) over 1.1-1.7 found no draft defects; it raised source notes only (adhesion Reference entry, macromolecules-as-polymers, the 1.6 worked-example antiparallel cause, cis double bonds). Kimi plants 1.1 and 1.3 were confirmed caught in `kimi_plant_rerun/`. The open Kimi recheck4 finding on the 1.4 Link ("2.4 is Plasma Membranes") is rejected: 2.4 is Membrane Permeability and LO 2.4.B covers the cell wall; GPT passed the final text and Kimi passed the same Link in recheck2. Final words 1603 -> 1669 (+4%).
