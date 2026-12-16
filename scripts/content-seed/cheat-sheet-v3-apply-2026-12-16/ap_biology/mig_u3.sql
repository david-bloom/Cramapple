do $mig$
declare n int; total int := 0;
begin
update app.topic_explainers set core_idea = $v3$- Enzymes are protein catalysts: they speed a reaction by lowering its activation energy; they do not add energy to it.
- Catalysis needs the substrate's shape and charge to be compatible with the active site (enzyme-substrate complex model).
- Induced fit: the active site often changes shape slightly as the substrate binds.$v3$, what_students_need_to_understand = $v3$Why an enzyme acts on one substrate and not another:

| Substrate's shape and charge vs the active site | Outcome |
| Complementary | binds; enzyme-substrate complex forms; activation energy is lowered and the reaction speeds up |
| Mismatched | cannot bind; no complex, so this enzyme does not catalyze its reaction |$v3$, how_this_becomes_points = $v3$1. Compare the active site's shape and charge with each substrate's.
2. State whether an enzyme-substrate complex can form.
3. Connect the complex to lowered activation energy and a faster reaction.$v3$, answer_move = $v3$Full credit: (1) Sucrase's active site is complementary in shape and charge distribution to sucrose; lactose has a different shape and charge arrangement. (2) Sucrose binds and forms an enzyme-substrate complex; lactose cannot bind, so no complex forms. (3) Only bound sucrose has its activation energy lowered, so only its breakdown is catalyzed.$v3$, common_point_loss = $v3$Weak: "Sucrase works on sucrose because that's the sugar it's designed for." It skips steps 1 and 2: it never compares the active site's shape and charge with each sugar, so it cannot say why lactose fails to bind.$v3$, practice_bridge = $v3$3.2 explains how temperature and pH change activity (collision rate, or shape outside the optimum) and how inhibitors bind the active or an allosteric site.$v3$, quick_take = null where subject_key='ap_biology' and status='published' and topic_code='3.1' and md5(concat_ws('|',core_idea,what_students_need_to_understand,how_this_becomes_points,answer_move,common_point_loss,practice_bridge,quick_take)) = '5e51a5ec7fa60bbf704dc653a489247a';
get diagnostics n = row_count; if n <> 1 then raise exception 'guard failed for 3.1'; end if; total := total + n;
update app.topic_explainers set core_idea = $v3$- Temperature, pH or salinity outside the optimum can disrupt the hydrogen bonds that hold an enzyme's 3-D shape, altering its efficiency.
- Denaturation eliminates catalytic ability; it is sometimes reversible.
- Up to the optimum, higher temperature raises collision frequency and rate.
- Relative substrate and product concentrations affect efficiency.$v3$, what_students_need_to_understand = $v3$Name where the change acts on the enzyme:

| Change | Acts at | Result |
| Competitive inhibitor | active site, reversibly | substrate cannot bind there |
| Noncompetitive inhibitor | allosteric site | enzyme activity reduced |
| Temperature or pH past optimum | hydrogen bonds across the protein | active-site shape changes; activity falls |$v3$, how_this_becomes_points = $v3$1. Describe the activity change in the data relative to the optimum.
2. Explain it through structure: hydrogen bonds, active-site shape, substrate fit.
3. Use any recovery data to call the change reversible or permanent.$v3$, answer_move = $v3$Full credit: (1) Activity peaks at pH 7 and is nearly lost at pH 4 and pH 10. (2) Away from the optimum, hydrogen bonds holding the 3-D shape are disrupted, altering the active site so it catalyzes poorly (denaturation). (3) Partial recovery at pH 4: hydrogen bonds reformed, so reversible; no recovery at pH 10: a more permanent disruption of structure.$v3$, common_point_loss = $v3$Weak: "The enzyme got denatured at the wrong pH so it stopped working." It skips steps 2 and 3: no hydrogen bonds or active-site shape, and no reason why pH 4 recovered but pH 10 did not.$v3$, practice_bridge = $v3$Enzyme-rate data are graphed for Science Practice 4.A: rate against temperature or pH, labelled axes (units where they apply), plotted points, and error bars when appropriate.$v3$, quick_take = null where subject_key='ap_biology' and status='published' and topic_code='3.2' and md5(concat_ws('|',core_idea,what_students_need_to_understand,how_this_becomes_points,answer_move,common_point_loss,practice_bridge,quick_take)) = '8200c3047926446bb6898b0e6b523b99';
get diagnostics n = row_count; if n <> 1 then raise exception 'guard failed for 3.2'; end if; total := total + n;
update app.topic_explainers set core_idea = $v3$- Energy input must exceed loss to keep a living system ordered, consistent with the first and second laws of thermodynamics.
- Energy-releasing processes can be coupled to energy-requiring ones.
- Pathways are sequential: a step's product is typically the next step's reactant.
- Not tested: the Gibbs free energy equation (the concept of energy is required).$v3$, what_students_need_to_understand = $v3$One common coupling route, as in active transport:

| Event | What it does |
| ATP hydrolysis | removes the terminal phosphate; the reaction releases energy |
| Phosphate transfer | phosphorylates the protein doing the work |
| Shape change | the protein carries out the energy-requiring step, e.g. moving a solute against its gradient |$v3$, how_this_becomes_points = $v3$1. Identify the energy-requiring process and why it needs energy input.
2. Name the energy-releasing reaction (ATP hydrolysis) and how it is coupled (e.g., phosphate transfer).
3. Connect the coupling to the work: the shape change that drives the process.$v3$, answer_move = $v3$Full credit: (1) Moving the solute against its concentration gradient requires energy input, so it does not occur spontaneously. (2) ATP hydrolysis removes the terminal phosphate, an energy-releasing reaction, and that phosphate is transferred to the transport protein in a coupled reaction. (3) Phosphorylation changes the protein's shape, driving the solute against its gradient.$v3$, common_point_loss = $v3$Weak: "ATP has a lot of energy stored in it, so it powers the process." It skips step 2: no hydrolysis and no phosphate transfer, so nothing links ATP to the transport.$v3$, practice_bridge = $v3$7.6 uses biochemical evidence, such as glycolysis and oxidative phosphorylation conserved across Archaea, Bacteria and Eukarya, to support common ancestry.$v3$, quick_take = null where subject_key='ap_biology' and status='published' and topic_code='3.3' and md5(concat_ws('|',core_idea,what_students_need_to_understand,how_this_becomes_points,answer_move,common_point_loss,practice_bridge,quick_take)) = 'c20b68d3db005a8bd52979b4133bef3c';
get diagnostics n = row_count; if n <> 1 then raise exception 'guard failed for 3.3'; end if; total := total + n;
update app.topic_explainers set core_idea = $v3$- CO₂ + H₂O + light → carbohydrates + O₂.
- First evolved in prokaryotes; evidence supports that cyanobacteria oxygenated Earth's atmosphere.
- Light reactions (thylakoids) yield ATP and NADPH; the Calvin cycle (stroma) uses them.
- Not tested: Calvin-cycle steps, molecule structures and enzyme names beyond ATP synthase; specific electron-carrier names.$v3$, what_students_need_to_understand = $v3$Where each product comes from:

| Product | Site | Source |
| O₂ | thylakoid | water split to replace electrons lost at photosystem II |
| ATP | thylakoid membrane | protons (high inside the thylakoid) flow back through ATP synthase |
| NADPH | photosystem I | electrons reduce NADP⁺ |
| Carbohydrate | stroma | CO₂, using ATP and NADPH |$v3$, how_this_becomes_points = $v3$1. Light reactions: light energy boosts electrons, which pass from photosystem II to I through the ETC, building a proton gradient.
2. Chemiosmosis through ATP synthase makes ATP; electrons reduce NADP⁺ to NADPH.
3. Hand ATP and NADPH to the Calvin cycle in the stroma to build carbohydrates from CO₂.$v3$, answer_move = $v3$Full credit: (1) In the thylakoid membrane, chlorophyll absorbs light; the ETC moves electrons from photosystem II to I, building a proton gradient. (2) Chemiosmosis through ATP synthase makes ATP; electrons reduce NADP⁺ to NADPH at photosystem I. (3) ATP and NADPH supply the energy and reducing power the Calvin cycle in the stroma needs to build carbohydrates from CO₂.$v3$, common_point_loss = $v3$Weak: "The light reactions happen first, then the Calvin cycle uses RuBP and G3P to make glucose through carbon fixation, reduction and regeneration." It skips steps 1 to 3: no gradient and no ATP or NADPH handoff; it lists Calvin-cycle steps the question ruled out.$v3$, practice_bridge = $v3$In eukaryotic aerobic respiration, 3.5 runs the same ETC, proton gradient and ATP synthase sequence across the inner mitochondrial membrane, with O₂ as the final electron acceptor.$v3$, quick_take = null where subject_key='ap_biology' and status='published' and topic_code='3.4' and md5(concat_ws('|',core_idea,what_students_need_to_understand,how_this_becomes_points,answer_move,common_point_loss,practice_bridge,quick_take)) = 'e8265287b7ee9ddc5fa3008cf4a5540c';
get diagnostics n = row_count; if n <> 1 then raise exception 'guard failed for 3.4'; end if; total := total + n;
update app.topic_explainers set core_idea = $v3$- Respiration and fermentation make ATP from organic molecules in all life forms.
- O₂ is the terminal electron acceptor in aerobic respiration (anaerobic prokaryotes use others).
- Not tested: specific electron-carrier names, intermediates, enzyme names (ATP synthase is required), memorized glycolysis or Krebs steps.$v3$, what_students_need_to_understand = $v3$Track carbon, electrons and ATP (eukaryotic cell):

| Stage (site) | Carbon | Electrons | ATP |
| Glycolysis (cytosol) | glucose → pyruvate | NAD⁺ → NADH | small amount |
| Krebs cycle (mitochondrial matrix) | released as CO₂ | NAD⁺ → NADH, FAD → FADH₂ | some |
| ETC (inner mitochondrial membrane) | none | NADH, FADH₂ → O₂ | via ATP synthase (chemiosmosis) |$v3$, how_this_becomes_points = $v3$1. Identify which input is missing or changed (O₂, NAD⁺, the proton gradient).
2. Trace the effect through electron flow and NADH/NAD⁺ regeneration.
3. State the result for ATP output and for pyruvate, including fermentation when O₂ is absent.$v3$, answer_move = $v3$Full credit: (1) With too little O₂ as the final electron acceptor, the ETC backs up. (2) NADH cannot be reoxidized to NAD⁺ fast enough, and glycolysis (cytosol, no O₂ needed) needs NAD⁺. (3) Fermentation converts pyruvate to lactic acid or alcohol, regenerating NAD⁺, so glycolysis keeps producing its smaller amount of ATP.$v3$, common_point_loss = $v3$Weak: "The cell stops making ATP because it needs oxygen for respiration to work." It skips steps 2 and 3: glycolysis needs no O₂, and fermentation regenerates NAD⁺ so glycolysis keeps making ATP.$v3$, practice_bridge = $v3$8.2 compares how endotherms and ectotherms regulate temperature; decoupled oxidative phosphorylation is one heat source for endotherms.$v3$, quick_take = null where subject_key='ap_biology' and status='published' and topic_code='3.5' and md5(concat_ws('|',core_idea,what_students_need_to_understand,how_this_becomes_points,answer_move,common_point_loss,practice_bridge,quick_take)) = '3540ebea89a3b482cfd51215c27ef918';
get diagnostics n = row_count; if n <> 1 then raise exception 'guard failed for 3.5'; end if; total := total + n;
if total <> 5 then raise exception 'expected 5, got %', total; end if;
end
$mig$;
