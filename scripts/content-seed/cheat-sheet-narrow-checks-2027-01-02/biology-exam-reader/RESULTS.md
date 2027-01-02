# AP Biology cheat sheets: graded as an exam reader

Date 2027-01-02. Report only; nothing was edited. Input: `live.json` (60 topics, read-only Production copy).

**Result: 5 A, 10 B, 7 C.** One of the B findings is a format pattern across 12 topics.

## Method

1. Read the exam-wide rules and topic content in the CED fact pack, then the CED's task-verb page, sample free-response directions and sample scoring guidelines.
2. Wrote a rubric for each topic from the question alone, before opening the answers (`rubrics.json`). **These rubrics are my own judgment, not official AP rubrics.**
3. Graded the Full-credit card, the worked answer, the weak answer with its stated reason, and the steps.
4. Had openai/gpt-6.1-sol grade all 60 independently, without my rubrics or verdicts (`gpt_grade.py`, raw output in `gpt_out/`). It returned all 60 topics and 39 flags for $0.40. I checked each flag against the CED.

Two rubric lines proved stricter than the CED and were not enforced: RNA catalysis in 7.12 (not stated in CED 7.12.A.2) and an explicit "does not prove" in 6.8 ("support" is enough). Both are listed as C.

Severity: A = the "Full credit" answer would lose a point, a fact is wrong, or the weak answer would earn credit. B = the stated reason is off, or steps and answer do not match. C = wording preference. I also used B for answers at risk where I think a reader would probably still give the point.

Every quote below was matched by script to `live.json`.

## A findings

| Topic | Field | Exact quote | Point lost or mislabelled | Evidence | Severity | Suggested replacement |
|---|---|---|---|---|---|---|
| 1.4 | answer_move, point_attaining_answer | “Starch's organization lets it be readily broken down for energy storage and release; cellulose's resists breakdown and gives the plant cell wall structural rigidity.”<br>“resistant to breakdown; gives the plant cell wall structural rigidity” | Loses the "how" point(s). The question already says starch is digested for energy and cellulose is rigid. The answer says the organization differs, then repeats those two facts; it never says what about the organization makes one digestible and the other strong. | CED verb Explain = how or why. The 1.4.A exclusion covers specific polymer structure, and the question bans only bond geometry, so enzyme fit and strong fibers can be stated. GPT flagged the same (1 of 3). Confidence high. | A | (3) Starch's chains are joined in a way digestive enzymes fit, so they can break the bonds and release glucose for energy. Cellulose's chains are joined in a way those enzymes do not fit, and they line up side by side into strong fibers that stiffen the cell wall. |
| 1.7 | point_attaining_answer | “likely disrupted if the distortion pulls apart hydrogen-bonded regions” | Loses the "which remain intact" point. It calls secondary structure "likely" disrupted, and its quaternary row never says the association is intact; it says the complex is "compromised". | CED 1.7.A.4: secondary structure is held by hydrogen bonds between backbone atoms. 1.7.A.5: disulfide bridges hold tertiary. 1.7.A.6: quaternary = interactions between polypeptides, and the question says the chains stay associated. GPT passed the answer, although its own rubric required separating possible from demonstrated secondary disruption. Confidence moderate to high. | A | Secondary: not directly disrupted; it is held by backbone hydrogen bonds, not disulfide bridges. Quaternary: intact as an association (the two chains stay together), but the complex does not work because one chain has the wrong tertiary shape. |
| 7.1 | answer_move, point_attaining_answer | “Alleles for deep beaks become more common in later generations” | Loses the prediction point. The question asks how beak depth changes; the answer predicts an allele frequency and leaves the reader to infer that beaks get deeper on average. | CED verb Predict; the CED sample guideline credits a prediction that states the quantity asked about. GPT flagged the same (2 of 3). Confidence moderate: a lenient reader could accept it. | A | Alleles for deep beaks become more common, so average beak depth in the population increases over generations; ... |
| 7.2 | answer_move, point_attaining_answer | “on light sand the same allele lowers fitness and tends to stay rare” | Loses the light-sand prediction and its reason. "Stay rare" predicts no change and assumes the allele starts rare, which the question does not say. "Lowers fitness" is asserted with no cause. | The question asks for the change and the reason in both habitats. CED 7.2.A.3: variation can raise or lower fitness by environment. GPT flagged the same (2 of 4). Confidence high. | A | on light sand dark mice stand out, are caught more often and leave fewer offspring, so the dark-coat allele becomes less common. |
| 8.5 | answer_move, point_attaining_answer | “Predation was + for birds and − for caterpillars; without it, more caterpillars survive and their population grows, so the shrubs lose more leaves.” | Loses part of "the effect of each on its participants and their populations". Only the caterpillar population is covered; nothing is said about the bird or shrub population. Step 2 also asks for each participant's population. | The question and step 2 both ask for it in words. Raised by GPT (3 of 4); I missed it on my own pass and agree. Confidence moderate. | A | (2) Predation feeds the birds, which supports their population, and holds the caterpillar population down. Herbivory feeds the caterpillars and can reduce shrub growth and reproduction. Without the birds, more caterpillars survive and their population grows, so the shrubs lose more leaves. |

## B findings

| Topic | Field | Exact quote | Point lost or mislabelled | Evidence | Severity | Suggested replacement |
|---|---|---|---|---|---|---|
| 1.7 | answer_move | “primary is unaffected (no peptide bonds broke); secondary may be disrupted if hydrogen-bonded regions are pulled apart” | The list of levels names only primary as intact. Quaternary association is left to (3), which says the "quaternary complex no longer functions", so the intact level is not labelled. | Same CED lines as the 1.7 A finding. "May be" is an acceptable hedge here. | B | (1) Tertiary structure of one chain is disrupted; primary (no peptide bonds broke) and the quaternary association of the two chains remain; secondary is not directly disrupted. |
| 2.1 | point_attaining_answer | “the ER folds the growing polypeptide into the ER lumen” | Says folding is what moves the polypeptide into the lumen. The pathway point survives because the route is right, and the Full-credit card says it correctly ("enters the ER lumen"). | Flagged by GPT as a lost point; I rate it B because the question asks for the pathway and organelles. | B | the growing polypeptide enters the ER lumen, where it folds |
| 2.3 | common_point_loss | “It skips step 1: it never says which regions are polar or nonpolar, so it cannot predict orientation.” | Wrong reason. The question supplies the polar and nonpolar regions, so not repeating them costs nothing. The points are lost for not placing each region and not explaining why. | The question asks to predict the orientation and explain it. Raised by GPT; agreed. | B | It skips steps 2 and 3: it never says the nonpolar middle sits among the tails and the polar ends face water, or why. |
| 3.1 | point_attaining_answer | “binds; enzyme-substrate complex forms” | The worked answer stops at binding. It never says the bound sucrose has its activation energy lowered or is broken down, which is step 3 and is on the Full-credit card. The link from fit to catalysis is left to the reader. | CED 3.1.A.1 and 3.1.A.2. GPT passed it (2 of 2). | B | binds; enzyme-substrate complex forms, lowering the activation energy, so sucrose is broken down |
| 3.5 | answer_move, point_attaining_answer | “so glycolysis keeps producing its smaller amount of ATP” | The question asks what happens to ATP production. The answer never says it falls, or that the large share made with the proton gradient and ATP synthase is lost; "smaller" has no comparison. | CED 3.5.A.3 and 3.5.B.5. GPT gave full credit although its rubric line reads "ATP production decreases", so this is a judgment call. | B | Total ATP output falls sharply, because without electron flow there is no proton gradient to drive ATP synthase; fermentation ... regenerating NAD⁺, so glycolysis keeps making a small amount of ATP. |
| 6.1 | common_point_loss, weak_answer | “It skips step 3: it never says how base order stores the information or how pairing lets it be copied.”<br>“DNA is the hereditary material because it stores genetic information.” | The weak answer does not attempt the question, and the reason misses its first loss: no percentages are calculated. The question also never asks how base order stores information. | The question is Calculate T, G and C, then explain copying. Raised by GPT; agreed. | B | Weak: “T is 30%, so G and C are 30% each too. DNA is copied accurately because it stores genetic information.” It breaks step 2 (G + C must be 40%, so 20% each) and skips step 3: it never says each strand is a template. |
| 6.2 | common_point_loss, weak_answer | “It skips step 1: it never says each old strand is a template for a complementary new strand.”<br>“DNA unzips and copies itself.” | The weak answer does not attempt the question. The points are lost for writing no strand and making no ligase prediction, not for leaving out a template statement. | The question is write the strand with ends, then predict the ligase effect. Raised by GPT; agreed. | B | Weak: “The new strand is ATGCCT, and without ligase replication stops.” It breaks step 2 (no 5′ and 3′ ends) and step 3: fragments are still made, but they stay unjoined. |
| 8.3 | common_point_loss, weak_answer | “one increase cannot show whether growth per interval rises with N, and nothing checks for limiting factors”<br>“The population went from 500 to 550, so it is growing exponentially.” | Wrong reason. The question already states that daily increases rise and resources are unlimited, so "exponential" is correct here. The points are lost because neither rate is stated and there is no prediction for N = 1,000. | The question is calculate dN/dt and the per capita rate, then predict. Raised by GPT; agreed. | B | Weak: “dN/dt is 50 per day at N = 500, so it is still 50 per day at N = 1,000.” It breaks step 3: the per capita rate (0.1 per day) stays constant, so dN/dt doubles to 100 per day. |
| 8.6 | how_this_becomes_points | “Explain the mechanism: how more or less diversity changes the response to the change.” | Step 2 does not match card (2). The step asks how diversity changes the response to a change; the card explains why diversity fell. The card is what the question asks for. | Found in both gradings. No point lost. | B | 2. Explain the mechanism: why the change raised or lowered diversity. |
| 4.2 | point_attaining_answer | “\| Receptor \| inside the cytoplasm or nucleus \| G-protein-coupled receptor on the cell surface \|” | Format, across topics. The worked answers for 1.7, 2.3, 2.4 and 4.2 are a table and nothing else. In 1.5, 2.10, 3.1, 3.2, 4.1, 4.4, 4.5 and 4.6 key reasoning sits only in table cells. A student copying that form risks credit. | CED free-response directions (Section II sample questions, after p. 209): answers must be in paragraph form, and outlines, bulleted lists or diagrams alone are not scored. Tables are not named, so this is a risk, not a proven loss. Not raised by GPT. Your decision. | B | Keep the tables and add one line, such as “On the exam, write this in sentences.”, or put the reasoning in one sentence below each table. |

## C findings

| Topic | Field | Exact quote | Point lost or mislabelled | Evidence | Severity | Suggested replacement |
|---|---|---|---|---|---|---|
| 1.2 | common_point_loss | “it names one class and misses phospholipids” | DNA is a molecule, not a class. | GPT flag, downgraded. | C | it names only DNA and misses phospholipids |
| 2.4 | point_attaining_answer | “(carrier or channel)” | Glucose is moved by carriers; the point is earned either way. | GPT flag, kept as C. | C | (a carrier) |
| 6.8 | answer_move, point_attaining_answer | “so the data support that the sample came from suspect 1” | Step 3 says "support rather than proof"; the answer implies the limit but does not say it. | Mine. | C | ... support, but do not prove, that the sample came from suspect 1 |
| 7.10 | answer_move, point_attaining_answer | “the sides face different selection and drift”<br>“the two sides face different selection and drift” | Step 2 also lists mutation. | GPT flag, kept as C. | C | different selection, drift and mutations |
| 7.12 | answer_move, point_attaining_answer | “before genetically encoded proteins were catalysts” | Leaves open what did the catalysis. The CED does not require it. | Mine. CED 7.12.A.2. | C | Optional: add "some RNAs can also catalyze reactions" |
| 8.2 | weak_answer | “When the foxes die, decomposers return their energy to the soil, so the grass can use that energy again.” | The error named is real, but the weak answer makes no prediction about the drought, and the card does not say so. | Mine. | C | Add: "It also makes no prediction for rabbits or foxes." |
| 8.4 | common_point_loss, weak_answer | “A hard frost killed many mice” | The question is about deer. | Mine. | C | A hard frost killed many deer |

## GPT flags rejected

| Topic | Flag | Why rejected |
|---|---|---|
| 5.5 | Card and worked answer lose a point for no pigment mechanism | The question gives no mechanism. CED 5.5.A.1 asks for environment influencing gene expression, which the answer states with the constant genotype. |
| 4.5 | Centrosomes replicate in S, not G2; envelope breaks down in prometaphase (4 flags) | The CED places centrosome replication in G2 (4.5.A.1) and does not use prometaphase. |
| 5.1 | "every ploidy count lands at the wrong division" is inaccurate | The weak answer puts the halving in meiosis II, so the statement holds. |
| 5.3 | Weak reason is wrong because the genotypes are given | The weak answer uses the wrong second parent, which is what step 1 guards against. |
| 7.12 | "citing no property of RNA" is wrong | Being a nucleic acid is a category, not a property that supports the hypothesis. |
| 1.4 | "broken down for energy storage" wording (2 flags) | Covered by the A replacement. |
| 1.4, 2.1, 2.3, 2.4, 3.2, 3.4, 5.2, 5.3, 5.5, 8.3 | Steps do not match the card number by number | The steps are general for the topic; the card covers what its question needs. No student would be misled. (The 8.5 step flag is part of the A finding.) |

## Verdict for every topic

"Clean" means no finding. GPT columns are its points for the Full-credit card and the worked answer.

| Topic | Title | Verdict | GPT card | GPT worked |
|---|---|---|---|---|
| 1.1 | Structure of Water and Hydrogen Bonding | Clean | 3/3 | 3/3 |
| 1.2 | Elements of Life | C (common_point_loss) | 3/3 | 3/3 |
| 1.3 | Introduction to Macromolecules | Clean | 2/2 | 2/2 |
| 1.4 | Carbohydrates | A (answer_move, point_attaining_answer) | 1/3 | 1/3 |
| 1.5 | Lipids | B (table format only) | 3/3 | 3/3 |
| 1.6 | Nucleic Acids | Clean | 3/3 | 3/3 |
| 1.7 | Proteins | A (point_attaining_answer); B (answer_move); B (table format only) | 4/4 | 4/4 |
| 2.1 | Cell Structure and Function | B (point_attaining_answer) | 4/4 | 3/4 |
| 2.2 | Cell Size | Clean | 3/3 | 3/3 |
| 2.3 | Plasma Membrane | B (common_point_loss); B (table format only) | 3/3 | 3/3 |
| 2.4 | Membrane Permeability | C (point_attaining_answer); B (table format only) | 3/3 | 3/3 |
| 2.5 | Membrane Transport | Clean | 2/2 | 2/2 |
| 2.6 | Facilitated Diffusion | Clean | 2/2 | 2/2 |
| 2.7 | Tonicity and Osmoregulation | Clean | 2/2 | 2/2 |
| 2.8 | Mechanisms of Transport | Clean | 2/2 | 2/2 |
| 2.9 | Cell Compartmentalization | Clean | 2/2 | 2/2 |
| 2.10 | Origins of Cell Compartmentalization | B (table format only) | 3/3 | 3/3 |
| 3.1 | Enzymes | B (point_attaining_answer); B (table format only) | 2/2 | 2/2 |
| 3.2 | Environmental Impacts on Enzyme Function | B (table format only) | 3/3 | 3/3 |
| 3.3 | Cellular Energy | Clean | 3/3 | 3/3 |
| 3.4 | Photosynthesis | Clean | 3/3 | 3/3 |
| 3.5 | Cellular Respiration | B (answer_move, point_attaining_answer) | 3/3 | 3/3 |
| 4.1 | Cell Communication | B (table format only) | 2/2 | 2/2 |
| 4.2 | Introduction to Signal Transduction | B (table format only) | 2/2 | 2/2 |
| 4.3 | Signal Transduction Pathways | Clean | 2/2 | 2/2 |
| 4.4 | Feedback | B (table format only) | 4/4 | 4/4 |
| 4.5 | Cell Cycle | B (table format only) | 3/3 | 3/3 |
| 4.6 | Regulation of Cell Cycle | B (table format only) | 2/2 | 2/2 |
| 5.1 | Meiosis | Clean | 5/5 | 5/5 |
| 5.2 | Meiosis and Genetic Diversity | Clean | 3/3 | 3/3 |
| 5.3 | Mendelian Genetics | Clean | 4/4 | 4/4 |
| 5.4 | Non-Mendelian Genetics | Clean | 5/5 | 5/5 |
| 5.5 | Environmental Effects on Phenotype | Clean | 2/3 | 2/3 |
| 6.1 | DNA and RNA Structure | B (common_point_loss, weak_answer) | 3/3 | 3/3 |
| 6.2 | DNA Replication | B (common_point_loss, weak_answer) | 2/2 | 2/2 |
| 6.3 | Transcription and RNA Processing | Clean | 3/3 | 3/3 |
| 6.4 | Translation | Clean | 1/1 | 1/1 |
| 6.5 | Regulation of Gene Expression | Clean | 3/3 | 3/3 |
| 6.6 | Gene Expression and Cell Specialization | Clean | 3/3 | 3/3 |
| 6.7 | Mutations | Clean | 4/4 | 4/4 |
| 6.8 | Biotechnology | C (answer_move, point_attaining_answer) | 2/2 | 2/2 |
| 7.1 | Introduction to Natural Selection | A (answer_move, point_attaining_answer) | 2/3 | 2/3 |
| 7.2 | Natural Selection | A (answer_move, point_attaining_answer) | 2/4 | 2/4 |
| 7.3 | Artificial Selection | Clean | 3/3 | 3/3 |
| 7.4 | Population Genetics | Clean | 3/3 | 3/3 |
| 7.5 | Hardy-Weinberg Equilibrium | Clean | 4/4 | 4/4 |
| 7.6 | Evidence of Evolution | Clean | 3/3 | 3/3 |
| 7.7 | Common Ancestry | Clean | 3/3 | 3/3 |
| 7.8 | Continuing Evolution | Clean | 3/3 | 3/3 |
| 7.9 | Phylogeny | Clean | 2/2 | 2/2 |
| 7.10 | Speciation | C (answer_move, point_attaining_answer) | 3/3 | 3/3 |
| 7.11 | Variations in Populations | Clean | 2/2 | 2/2 |
| 7.12 | Origins of Life on Earth | C (answer_move, point_attaining_answer) | 3/3 | 3/3 |
| 8.1 | Responses to the Environment | Clean | 4/4 | 4/4 |
| 8.2 | Energy Flow Through Ecosystems | C (weak_answer) | 3/3 | 3/3 |
| 8.3 | Population Ecology | B (common_point_loss, weak_answer) | 3/3 | 3/3 |
| 8.4 | Effect of Density of Populations | C (common_point_loss, weak_answer) | 5/5 | 5/5 |
| 8.5 | Community Ecology | A (answer_move, point_attaining_answer) | 3/4 | 3/4 |
| 8.6 | Biodiversity | B (how_this_becomes_points) | 3/3 | 3/3 |
| 8.7 | Disruptions in Ecosystems | Clean | 4/4 | 4/4 |

## Not checked

- Know cards, links, hooks and reference entries (`core_idea`, `what_students_need_to_understand`, `practice_bridge`, `reference_and_hooks.json`).
- How the cards render on screen.
- Official AP scoring for these questions: none exists, because the questions are ours.
- The suggested replacements have not been graded by a second model. The three rewritten weak answers (6.1, 6.2, 8.3) are new text and need a check, and the matching `weak_answer` field would change with each.
