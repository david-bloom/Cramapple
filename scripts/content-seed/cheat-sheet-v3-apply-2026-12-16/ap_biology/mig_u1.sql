do $mig$
declare n int; total int := 0;
begin
update app.topic_explainers set core_idea = $v3$- Chain for every water item: polar O–H bonds → hydrogen bonds → the property → the biological effect.
- Hydrogen bonds form between water molecules; water's polarity also lets it interact with polar or charged solutes, and the same kind of bond forms between and within biological molecules.$v3$, what_students_need_to_understand = $v3$Why the heat properties follow from hydrogen bonds:

| Property | Mechanism | Effect |
| High specific heat | Heat goes into breaking hydrogen bonds, so temperature changes slowly | Stable body temperature |
| High heat of vaporization | An escaping molecule must break its hydrogen bonds, taking that energy away | Evaporative cooling (sweat, transpiration) |$v3$, how_this_becomes_points = $v3$1. Name the water property the question is about.
2. Trace it to water's polarity and hydrogen bonding, including the energy needed to break hydrogen bonds for the heat properties.
3. State the biological effect asked about.$v3$, answer_move = $v3$Full credit: (1) Evaporating sweat; water's high heat of vaporization. (2) Polar water molecules are held together by hydrogen bonds; a molecule escaping into the gas phase must break them, absorbing a large amount of energy. (3) The evaporating molecules carry that thermal energy away, so the skin loses heat and its temperature drops: evaporative cooling.$v3$, common_point_loss = $v3$Weak: “Sweat evaporates and that cools you down.” It skips step 2: with no hydrogen bonds and no energy absorbed to break them, nothing explains why evaporation cools.$v3$, practice_bridge = $v3$The same kind of bond holds DNA base pairs together (1.6) and folds protein secondary structure (1.7).$v3$, quick_take = null where subject_key='ap_biology' and status='published' and topic_code='1.1' and md5(concat_ws('|',core_idea,what_students_need_to_understand,how_this_becomes_points,answer_move,common_point_loss,practice_bridge,quick_take)) = 'd3e20d0e00b335b3989593dc8cc62e23';
get diagnostics n = row_count; if n <> 1 then raise exception 'guard failed for 1.1'; end if; total := total + n;
update app.topic_explainers set core_idea = $v3$- C, H and O are the most prevalent elements in all four macromolecule classes, so they do not tell the classes apart; N, P and S have specific uses.
- Phosphorus builds nucleic acids and phospholipids: it is not only in DNA.
- Nitrogen builds nucleic acids and amino acids (proteins); sulfur builds proteins, via certain amino acid side chains.$v3$, what_students_need_to_understand = $v3$- A shortage of an element can limit synthesis of every class it builds: scarce phosphorus can limit both nucleic acids and membrane phospholipids; scarce nitrogen, both proteins and nucleic acids.
- Where the element sits explains the function: phosphate links the nucleotide backbone and forms the phospholipid's hydrophilic head.$v3$, how_this_becomes_points = $v3$1. Name the specific element.
2. Name every macromolecule class it builds, and where it sits in the molecule.
3. Connect each class to its function, then answer the claim the question makes.$v3$, answer_move = $v3$Full credit: (1) Phosphorus. (2) Nucleic acids: the phosphate group of each nucleotide, linking the sugar-phosphate backbone. Phospholipids: the phosphate group in the hydrophilic head. (3) Nucleic acids store genetic information, and DNA is one phosphorus-containing molecule; but phospholipids, essential to every cell membrane, also need phosphorus, so the classmate is only partly right.$v3$, common_point_loss = $v3$Weak: “Phosphorus is in DNA, so the classmate is right.” It stops partway through step 2: it names one class and misses phospholipids, so the claim is judged wrongly.$v3$, practice_bridge = $v3$The phospholipid's phosphate head and the nucleotide's phosphate reappear as the membrane bilayer (2.3) and the DNA backbone (1.6).$v3$, quick_take = null where subject_key='ap_biology' and status='published' and topic_code='1.2' and md5(concat_ws('|',core_idea,what_students_need_to_understand,how_this_becomes_points,answer_move,common_point_loss,practice_bridge,quick_take)) = 'f8ec5a5fadb18ae0517910111efd11f8';
get diagnostics n = row_count; if n <> 1 then raise exception 'guard failed for 1.2'; end if; total := total + n;
update app.topic_explainers set core_idea = $v3$- Dehydration synthesis and hydrolysis are exact reverses: each bond formed between monomers removes one water, each bond broken adds one back.
- A linear chain of n monomers has n − 1 bonds: building it releases n − 1 water molecules; fully hydrolysing it uses n − 1.$v3$, what_students_need_to_understand = $v3$Read the cue, then name the reaction and the water:

| Cue in the question | Reaction | Water |
| Monomers joined, polymer built | Dehydration synthesis | Released: H from one monomer, OH from the other |
| Polymer broken, monomers released (as in digestion) | Hydrolysis | Consumed: H goes to one monomer, OH to the other |$v3$, how_this_becomes_points = $v3$1. Decide whether the polymer is being built or broken.
2. Name the reaction: dehydration synthesis or hydrolysis.
3. Say what happens to the water: released as a bond forms, or split with H to one monomer and OH to the other as a bond breaks.$v3$, answer_move = $v3$Full credit: (1) The bond linking two glucose monomers in maltose is broken. (2) Hydrolysis. (3) A water molecule is added across the bond: one glucose receives the H, the other the OH, giving two complete glucose molecules. Dehydration synthesis is the reverse: it would rejoin them by removing that water.$v3$, common_point_loss = $v3$Weak: “Digestion uses hydrolysis to break down maltose into glucose.” It stops after step 2: the reaction is named, but the water molecule the question asks about is never mentioned.$v3$, practice_bridge = $v3$The same two reactions are the model for building and breaking polysaccharides (1.4), nucleic acids (1.6) and polypeptides (1.7).$v3$, quick_take = null where subject_key='ap_biology' and status='published' and topic_code='1.3' and md5(concat_ws('|',core_idea,what_students_need_to_understand,how_this_becomes_points,answer_move,common_point_loss,practice_bridge,quick_take)) = '76bb1fce7d15c37f35575628bc5a0e1a';
get diagnostics n = row_count; if n <> 1 then raise exception 'guard failed for 1.3'; end if; total := total + n;
update app.topic_explainers set core_idea = $v3$- Starch, glycogen and cellulose are all polymers of the same monomer, glucose.
- They differ in how the monomers are covalently joined and arranged (linear or branched), and that organization decides the function.
- Not tested: the specific molecular structure of carbohydrate polymers.$v3$, what_students_need_to_understand = $v3$Organization decides the job:

| Glucose form | Behaviour | Function |
| Glucose (monomer) | Already a monomer: no hydrolysis needed | Immediate energy |
| Starch, glycogen | Readily hydrolysed back to glucose | Energy storage |
| Cellulose | Resistant to breakdown | Rigid structural support in plant cell walls |$v3$, how_this_becomes_points = $v3$1. Name the carbohydrate and its monomer.
2. State the structural feature: how the monomers are joined and arranged (linear or branched).
3. Connect that organization to the function: energy, storage or support.$v3$, answer_move = $v3$Full credit: (1) Starch and cellulose are both polysaccharides built from glucose. (2) They differ in how the glucose monomers are covalently joined and arranged into linear or branched chains. (3) Starch's organization lets it be readily broken down for energy storage and release; cellulose's resists breakdown and gives the plant cell wall structural rigidity.$v3$, common_point_loss = $v3$Weak: “Starch and cellulose are different because starch is for energy and cellulose is for structure.” It skips step 2: it restates the two functions without the difference in organization that explains them.$v3$, practice_bridge = $v3$Cellulose returns as the plant cell wall in 2.4, and glucose released from starch or glycogen is the fuel that glycolysis starts from in 3.5.$v3$, quick_take = null where subject_key='ap_biology' and status='published' and topic_code='1.4' and md5(concat_ws('|',core_idea,what_students_need_to_understand,how_this_becomes_points,answer_move,common_point_loss,practice_bridge,quick_take)) = '10323cefed73da7833e30059b57f514d';
get diagnostics n = row_count; if n <> 1 then raise exception 'guard failed for 1.4'; end if; total := total + n;
update app.topic_explainers set core_idea = $v3$- Saturation sets physical state through a chain: double bond → kink → looser packing → more liquid at room temperature.
- So plant oils tend to be more unsaturated and liquid at room temperature; animal fats tend to be more saturated and solid.
- Not tested: specific lipid molecular structure.$v3$, what_students_need_to_understand = $v3$Polarity decides the role:

| Lipid | Polarity | Role it allows |
| Fats | Hydrophobic | Energy storage, insulation |
| Phospholipids | Amphipathic: hydrophilic phosphate head, hydrophobic tails | Group together into the membrane bilayer |
| Steroids | Hydrophobic | Hormone signals; cholesterol stabilizes animal cell membranes |$v3$, how_this_becomes_points = $v3$1. Name the lipid and its relevant feature: saturated or unsaturated, or hydrophobic or amphipathic.
2. Trace the structural consequence: straight or kinked chains and how tightly they pack, or which part faces water.
3. State the property or function asked about.$v3$, answer_move = $v3$Full credit: (1) Butter's fatty acids are mostly saturated (only single C–C bonds); olive oil's are largely unsaturated (one or more C=C double bonds). (2) The double bonds kink olive oil's chains, so they pack loosely; butter's straight chains pack tightly. (3) So olive oil stays liquid at room temperature and butter is solid.$v3$, common_point_loss = $v3$Weak: “Butter and olive oil are different because they're different kinds of fat.” It skips steps 1 and 2: no saturation, no double bonds, no packing.$v3$, practice_bridge = $v3$In 2.3 phospholipids arrange with hydrophilic heads facing out and hydrophobic tails inward, and cholesterol sits in the fluid mosaic membrane.$v3$, quick_take = null where subject_key='ap_biology' and status='published' and topic_code='1.5' and md5(concat_ws('|',core_idea,what_students_need_to_understand,how_this_becomes_points,answer_move,common_point_loss,practice_bridge,quick_take)) = '2894a0e5c88d572278dfc23bb393958c';
get diagnostics n = row_count; if n <> 1 then raise exception 'guard failed for 1.5'; end if; total := total + n;
update app.topic_explainers set core_idea = $v3$- The nucleotide sequence is the information; complementary base pairing makes it copyable.
- Each strand has a direction (5′ and 3′ ends), and the two strands of DNA run in opposite directions (antiparallel).
- Not tested: specific nucleotide molecular structure.$v3$, what_students_need_to_understand = $v3$Pick the rule from what is asked:

| Asked for | Use |
| A complementary strand | Pair A–T and C–G (A–U in RNA), then label its ends opposite to the given strand |
| DNA or RNA? | Thymine or uracil; deoxyribose or ribose; typically double or single stranded |
| Direction of synthesis | Nucleotides are added only at the 3′ end |$v3$, how_this_becomes_points = $v3$1. Name the feature asked about: sequence, pairing, strand direction, or a DNA-versus-RNA difference.
2. Apply the rule: A–T and C–G in DNA, A–U in RNA; ends labelled 5′ and 3′, strands antiparallel.
3. Connect it to function: sequence stores information, pairing lets it be copied.$v3$, answer_move = $v3$Full credit: (1) The complement of 5′-ATGC-3′, and why the strands run oppositely. (2) A pairs with T and C with G, giving TACG; the strands are antiparallel, so it is 3′-TACG-5′, which read 5′ to 3′ is 5′-GCAT-3′. (3) Each sugar-phosphate backbone has its own direction, and complementary bases pair along the helix only when the two backbones run in opposite directions; pairing lets either strand specify the other's sequence.$v3$, common_point_loss = $v3$Weak: “The complementary strand is TACG, matching each base.” It stops partway through step 2: the pairing is right, but with no 5′ and 3′ labels the antiparallel direction is missing.$v3$, practice_bridge = $v3$Base pairing and 3′-end addition are the rules that run DNA replication (6.2) and transcription (6.3).$v3$, quick_take = null where subject_key='ap_biology' and status='published' and topic_code='1.6' and md5(concat_ws('|',core_idea,what_students_need_to_understand,how_this_becomes_points,answer_move,common_point_loss,practice_bridge,quick_take)) = '1d45d68dbde370da28ae7a4e7f486866';
get diagnostics n = row_count; if n <> 1 then raise exception 'guard failed for 1.6'; end if; total := total + n;
update app.topic_explainers set core_idea = $v3$- Chain for every protein item: amino acid sequence → folding → 3D shape → function.
- Quaternary structure exists only in proteins with more than one polypeptide.
- Disrupting folding interactions can alter higher levels and function; the primary structure stays intact if no peptide bonds break.
- Not tested: specific amino acid molecular structure.$v3$, what_students_need_to_understand = $v3$Match the change to the level:

| What is changed | Level affected |
| Amino acid sequence, or a broken peptide bond | Primary, and it can alter every level above |
| Backbone hydrogen bonds | Secondary (alpha-helices, beta-sheets) |
| R-group interactions, disulfide bridges within one chain | Tertiary |
| Interactions between polypeptides | Quaternary |$v3$, how_this_becomes_points = $v3$1. Name the structural level affected.
2. Name the interaction that holds that level.
3. Trace the change in shape to the change in function.$v3$, answer_move = $v3$Full credit: (A chemical breaks the disulfide bridges in one chain of a two-chain protein; the chains stay associated, but the protein loses function.) (1) Tertiary structure of one chain is disrupted; primary is unaffected (no peptide bonds broke); secondary may be disrupted if hydrogen-bonded regions are pulled apart. (2) Disulfide bridges are R-group interactions holding that chain's 3D shape. (3) The chains are still together, but one has the wrong shape, which explains why the quaternary complex no longer functions.$v3$, common_point_loss = $v3$Weak: “The protein's structure is disrupted and it becomes denatured, so it stops working.” It skips steps 1 and 2: no level and no interaction are named, so it cannot say which levels stay intact.$v3$, practice_bridge = $v3$Shape decides function again in enzymes: a substrate must fit the active site (3.1), and denaturation by temperature or pH can alter that fit, reducing or eliminating activity (3.2).$v3$, quick_take = null where subject_key='ap_biology' and status='published' and topic_code='1.7' and md5(concat_ws('|',core_idea,what_students_need_to_understand,how_this_becomes_points,answer_move,common_point_loss,practice_bridge,quick_take)) = '74dcc421726bbfbe4225b2fee0d34f17';
get diagnostics n = row_count; if n <> 1 then raise exception 'guard failed for 1.7'; end if; total := total + n;
if total <> 7 then raise exception 'expected 7, got %', total; end if;
end
$mig$;
