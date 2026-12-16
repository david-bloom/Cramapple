do $mig$
declare n int; total int := 0;
begin
update app.topic_explainers set core_idea = $v3$- One DNA replication, then two divisions: a diploid (2n) cell → four haploid (n) cells.
- Meiosis I: synapsis and chiasmata (prophase I), homolog pairs align (metaphase I), homologs separate (anaphase I).
- Meiosis II: sister chromatids separate (anaphase II).$v3$, what_students_need_to_understand = $v3$Both use a spindle apparatus; they differ in:

| Feature | Mitosis | Meiosis |
| Divisions | one | two |
| Products | two cells, same chromosome number as the parent, genetically identical | four haploid cells, generally genetically different |
| Homologs | do not pair | pair, then separate in anaphase I |$v3$, how_this_becomes_points = $v3$1. Identify what separates in each division: homologs or sister chromatids.
2. Track chromosome number (ploidy) and chromatids per chromosome after each division.
3. State the outcome: number of cells and chromosomes in each.$v3$, answer_move = $v3$Full credit: (Illustrative numbers, chosen for this model answer.) A cell with 2n = 8. (1) After replication it has 8 chromosomes (16 chromatids); anaphase I separates the 4 homolog pairs, anaphase II the sister chromatids. (2) End of meiosis I: two n = 4 cells, each chromosome still two chromatids; end of meiosis II: n = 4, one chromatid per chromosome. (3) Four haploid cells, each with 4 chromosomes, one from each homolog pair.$v3$, common_point_loss = $v3$Weak: “Meiosis I separates sister chromatids, like mitosis, and meiosis II halves the chromosome number.” It skips step 1: it swaps what separates in each division, so every ploidy count lands at the wrong division.$v3$, practice_bridge = $v3$5.2 shows how crossing over and random assortment can make the four cells genetically different, and how nondisjunction in either division gives a wrong chromosome number.$v3$, quick_take = null where subject_key='ap_biology' and status='published' and topic_code='5.1' and md5(concat_ws('|',core_idea,what_students_need_to_understand,how_this_becomes_points,answer_move,common_point_loss,practice_bridge,quick_take)) = 'df8ac78dae84bafb040fac4ad838e678';
get diagnostics n = row_count; if n <> 1 then raise exception 'guard failed for 5.1'; end if; total := total + n;
update app.topic_explainers set core_idea = $v3$- Crossing over: in prophase I, nonsister chromatids of paired homologs exchange segments at chiasmata.
- Random assortment: each homolog pair orients independently at metaphase I.
- Fertilization: random union of two gametes.
- Nondisjunction (homologs or sister chromatids fail to separate) gives gametes an extra or missing chromosome.$v3$, what_students_need_to_understand = $v3$| Source | What it makes new |
| Crossing over | allele combinations within one chromosome (recombinant chromatids) |
| Random assortment | mixes of maternal and paternal chromosomes: 2ⁿ possible sets per parent's gametes, n = haploid number |
| Fertilization | a new pairing of two parents' gametes |$v3$, how_this_becomes_points = $v3$1. Name the source of variation (crossing over, random assortment or fertilization) and when it acts.
2. Say what it does to chromosomes or alleles.
3. Connect it to a specific new allele combination in a gamete or offspring.$v3$, answer_move = $v3$Full credit: (Illustrative genotype, chosen for this model answer.) A parent has A and B on one homolog, a and b on the other. (1) Crossing over in prophase I. (2) At a chiasma between the two genes, nonsister chromatids exchange segments. (3) That makes recombinant chromatids carrying A with b and a with B, so some gametes carry combinations that neither parental chromosome had.$v3$, common_point_loss = $v3$Weak: “Meiosis creates diversity because offspring get a mix of their parents' genes.” It skips step 1: no source of variation is named, so there is no mechanism to connect to a new allele combination.$v3$, practice_bridge = $v3$5.4 uses how often crossing over separates two linked genes (recombination frequency) to map them, and 7.2 shows selection acting on the variation produced here.$v3$, quick_take = null where subject_key='ap_biology' and status='published' and topic_code='5.2' and md5(concat_ws('|',core_idea,what_students_need_to_understand,how_this_becomes_points,answer_move,common_point_loss,practice_bridge,quick_take)) = 'c9dcd7becdd1781e6fc4a24a9b3d6b87';
get diagnostics n = row_count; if n <> 1 then raise exception 'guard failed for 5.2'; end if; total := total + n;
update app.topic_explainers set core_idea = $v3$- Segregation: the two alleles of a gene separate, so each gamete gets one.
- Independent assortment: genes on different chromosomes sort into gametes independently.
- With complete dominance: Aa × Aa → 1 AA : 2 Aa : 1 aa (3 : 1 phenotypes); AaBb × AaBb, genes unlinked → 9 : 3 : 3 : 1.
- Test cross (unknown × aa): all dominant supports AA; 1 : 1 supports Aa.$v3$, what_students_need_to_understand = $v3$Pick the rule from the wording:

| Asked | Rule | Example |
| A and B (independent events, unlinked genes) | P(A) × P(B) | P(aa and bb) = 1/4 × 1/4 = 1/16 |
| A or B (mutually exclusive outcomes) | P(A) + P(B) | P(AA or Aa) = 1/4 + 1/2 = 3/4 |$v3$, how_this_becomes_points = $v3$1. Write the parental genotypes and the alleles each can pass on.
2. Set up the cross one gene at a time (Punnett square or probabilities), then combine independent genes with the product rule.
3. Report the probability or ratio and tie it to allele segregation.$v3$, answer_move = $v3$Full credit: (Illustrative cross, chosen for this model answer.) Find P(A_ bb), where A_ means AA or Aa, from AaBb × Aabb, genes on different chromosomes. (1) Parent 1 passes A or a and B or b; parent 2 passes A or a, but only b. (2) Aa × Aa: P(AA or Aa) = 1/4 + 1/2 = 3/4; Bb × bb: P(bb) = 1/2. (3) The genes assort independently, so P(A_ and bb) = 3/4 × 1/2 = 3/8; each gene's alleles segregate separately into gametes.$v3$, common_point_loss = $v3$Weak: “3/16, the dominant-recessive class of a 9 : 3 : 3 : 1 dihybrid ratio,” for AaBb × Aabb. It skips step 1: without both parents' genotypes it applies the AaBb × AaBb ratio to a different cross.$v3$, practice_bridge = $v3$5.4 begins where these ratios fail: linked genes, sex linkage and incomplete dominance can give offspring data that depart from 3 : 1 and 9 : 3 : 3 : 1.$v3$, quick_take = null where subject_key='ap_biology' and status='published' and topic_code='5.3' and md5(concat_ws('|',core_idea,what_students_need_to_understand,how_this_becomes_points,answer_move,common_point_loss,practice_bridge,quick_take)) = 'b9a34c4b0a24fcf49e16207bdbc6a811';
get diagnostics n = row_count; if n <> 1 then raise exception 'guard failed for 5.3'; end if; total := total + n;
update app.topic_explainers set core_idea = $v3$- Linked genes (same chromosome) tend to be inherited together; map distance is estimated from recombination frequency (1% ≈ 1 map unit).
- Incomplete dominance: blended heterozygote. Codominance: both alleles expressed.
- Sex-linked: gene on a sex chromosome.
- Pleiotropy: one gene, several traits.
- Organelle DNA: typically inherited from the mother.$v3$, what_students_need_to_understand = $v3$| Evidence in offspring data | Suggests |
| Heterozygote intermediate | incomplete dominance |
| Heterozygote shows both phenotypes | codominance |
| Ratio differs between males and females | sex linkage |
| Parental classes in excess, recombinants scarce | linkage |
| Offspring match the mother, not the father | organelle DNA |$v3$, how_this_becomes_points = $v3$1. State the Mendelian expectation and test the data against it (χ² when counts are given and the task asks).
2. Identify the inheritance model the deviation points to.
3. Recalculate with that model (map distance, sex-specific ratios, 1 : 2 : 1 phenotypes for Aa × Aa with incomplete dominance or codominance).$v3$, answer_move = $v3$Full credit: (Illustrative counts, chosen for this model answer.) Test cross AaBb × aabb, where the AaBb parent received AB from one parent and ab from the other; 1,000 offspring: 420 AaBb, 410 aabb, 90 Aabb, 80 aaBb. (1) Independent assortment predicts 250 of each: χ² = (170² + 160² + 160² + 170²)/250 = 436; df = 3, critical value 7.81 at p = 0.05, so reject the null hypothesis. (2) The parental classes dominate: A and B are linked. (3) Recombinants = (90 + 80)/1,000 = 17%, so the genes are about 17 map units apart.$v3$, common_point_loss = $v3$Weak: “The expected ratio is 1 : 1 : 1 : 1, so the genes assort independently; the small classes are chance.” It skips step 1: it never tests the fit with χ², so it misses that the data reject independent assortment.$v3$, practice_bridge = $v3$7.5 tests population data against a null model the same way: expected counts from p², 2pq and q², then χ².$v3$, quick_take = null where subject_key='ap_biology' and status='published' and topic_code='5.4' and md5(concat_ws('|',core_idea,what_students_need_to_understand,how_this_becomes_points,answer_move,common_point_loss,practice_bridge,quick_take)) = 'c1931bbec139f8c2af0a247bafb55383';
get diagnostics n = row_count; if n <> 1 then raise exception 'guard failed for 5.4'; end if; total := total + n;
update app.topic_explainers set core_idea = $v3$- Phenotypic plasticity: one genotype gives different phenotypes in different environments.
- The environment can act through gene expression and development; in plasticity the DNA sequence does not change.
- CED examples: soil pH and flower color, seasonal fur color, temperature-dependent sex determination, UV-induced melanin, human height and weight.$v3$, what_students_need_to_understand = $v3$Separate genes from environment by what the comparison holds constant:

| Held constant | Varied | A phenotype difference supports |
| Genotype (clones, cuttings) | Environment | an environmental effect (plasticity) |
| Environment | Genotype | a genetic contribution |$v3$, how_this_becomes_points = $v3$1. Identify the environmental factor and confirm the genotype is held constant.
2. Explain how the factor changes gene expression or development.
3. Connect that change to the observed trait value.$v3$, answer_move = $v3$Full credit: (Illustrative experiment, chosen for this model answer.) Cuttings of one plant grown in acidic and in basic soil flower in different colors. (1) Soil pH is the factor varied; the cuttings share one genotype. (2) Soil pH changes how the flower-color genotype is expressed during development; the DNA sequence is the same in both groups. (3) So one genotype yields two flower colors: phenotypic plasticity.$v3$, common_point_loss = $v3$Weak: “The acidic soil mutated the flower-color gene, so the flowers changed color.” It breaks step 2: it puts the change in the DNA sequence, not in gene expression, although the plants share one genotype.$v3$, practice_bridge = $v3$6.5 shows the machinery an environmental signal works through: regulatory sequences and proteins, and reversible epigenetic changes, set how much a gene is expressed.$v3$, quick_take = null where subject_key='ap_biology' and status='published' and topic_code='5.5' and md5(concat_ws('|',core_idea,what_students_need_to_understand,how_this_becomes_points,answer_move,common_point_loss,practice_bridge,quick_take)) = 'c281d9a0fa0f4fe8e1b7793373e0d436';
get diagnostics n = row_count; if n <> 1 then raise exception 'guard failed for 5.5'; end if; total := total + n;
if total <> 5 then raise exception 'expected 5, got %', total; end if;
end
$mig$;
