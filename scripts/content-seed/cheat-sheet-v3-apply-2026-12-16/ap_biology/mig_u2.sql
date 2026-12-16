do $mig$
declare n int; total int := 0;
begin
update app.topic_explainers set core_idea = $v3$- Explain a role through the structural feature behind it, not the organelle's name alone: folded inner membrane → more efficient ATP synthesis; enzyme-filled sac → digestion and apoptosis.
- Not tested: specific smooth-ER functions in specialized cells; specific Golgi roles in lysosome, peroxisome or secretory-vesicle enzyme synthesis.$v3$, what_students_need_to_understand = $v3$A secreted protein's route through the endomembrane system:

| Step | Structure | Feature that does the job |
| Made | Ribosomes on rough ER | membrane-bound ribosomes |
| Modified, packaged | Golgi | stacked flattened sacs |
| Carried, released | Vesicle, plasma membrane | vesicle fuses with the membrane (exocytosis) |$v3$, how_this_becomes_points = $v3$1. Name each specific organelle involved.
2. Give the structural feature that lets each one do its part.
3. Connect that feature to the process or outcome asked about.$v3$, answer_move = $v3$Full credit: (1) Ribosomes on the rough ER, transport vesicles, the Golgi, a secretory vesicle, the plasma membrane. (2) Membrane-bound ribosomes make the enzyme, which enters the ER lumen; the Golgi's stacked flattened sacs modify and package it. (3) The vesicle fuses with the plasma membrane, releasing the enzyme by exocytosis.$v3$, common_point_loss = $v3$Weak: “The enzyme is made in the cell and then sent outside through the membrane.” It skips step 1: no organelle is named, so no feature or function can be linked.$v3$, practice_bridge = $v3$2.9 asks the next question: why running these processes in separate membrane compartments benefits the cell.$v3$, quick_take = null where subject_key='ap_biology' and status='published' and topic_code='2.1' and md5(concat_ws('|',core_idea,what_students_need_to_understand,how_this_becomes_points,answer_move,common_point_loss,practice_bridge,quick_take)) = '81ea3aaa57f61c024d764a09550778b0';
get diagnostics n = row_count; if n <> 1 then raise exception 'guard failed for 2.1'; end if; total := total + n;
update app.topic_explainers set core_idea = $v3$- Exchange (nutrients, waste, heat) happens across the surface; demand for it grows with volume.
- Other things equal, the better exchanger is the one with more membrane per unit of cytoplasm (higher SA:V), not the one with more total surface.
- Cells that grow past a certain size tend to divide rather than keep expanding.$v3$, what_students_need_to_understand = $v3$For a cube, SA:V = 6s²/s³ = 6/s, so the ratio falls as the side grows:

- Double the side: SA ×4, V ×8, SA:V ×½.
- Membrane folds add surface without adding much volume: microvilli enlarge the exchange surface; cristae enlarge the inner mitochondrial membrane.$v3$, how_this_becomes_points = $v3$1. Compute surface area and volume for each cell, then SA:V.
2. Compare the ratios, not the totals.
3. Tie the higher ratio to more exchange per unit of volume.$v3$, answer_move = $v3$Full credit: (1) Cell A (2 μm cube): SA = 6 × 2² = 24 μm², V = 2³ = 8 μm³, SA:V = 3 : 1. Cell B (4 μm cube): SA = 6 × 4² = 96 μm², V = 4³ = 64 μm³, SA:V = 1.5 : 1. (2) B has 4× the surface but half A's ratio. (3) A has more membrane per unit of cytoplasm, so A exchanges nutrients and waste more efficiently per unit of volume.$v3$, common_point_loss = $v3$Weak: “Cell B is bigger, so it has more surface area and exchanges materials better.” It skips steps 1 and 2: it compares total surface, not SA:V, and picks the wrong cell.$v3$, practice_bridge = $v3$2.9 applies the surface idea inside the cell: folded internal membranes add surface where reactions run.$v3$, quick_take = null where subject_key='ap_biology' and status='published' and topic_code='2.2' and md5(concat_ws('|',core_idea,what_students_need_to_understand,how_this_becomes_points,answer_move,common_point_loss,practice_bridge,quick_take)) = '3fda21a58567ffa239fe456de87f71d6';
get diagnostics n = row_count; if n <> 1 then raise exception 'guard failed for 2.2'; end if; total := total + n;
update app.topic_explainers set core_idea = $v3$- Lipids and proteins orient by polarity: their membrane-exposed hydrophilic regions face water, their hydrophobic regions face the fatty-acid tails.
- Phospholipids, proteins, cholesterol, glycoproteins and glycolipids move within the membrane, but their orientation is not random.
- The hydrophobic interior is what makes the membrane selectively permeable.$v3$, what_students_need_to_understand = $v3$For a protein spanning the bilayer, its exposed stretches typically sit:

| Stretch of amino acids | Position |
| Nonpolar | In the bilayer interior, among the fatty-acid tails |
| Polar or charged | At a surface, facing cytoplasm or extracellular fluid |$v3$, how_this_becomes_points = $v3$1. Classify each region of the molecule as hydrophilic or hydrophobic.
2. Place it: hydrophilic toward water, hydrophobic toward the tails.
3. Justify with the interaction that stabilizes it there.$v3$, answer_move = $v3$Full credit: (1) The middle stretch is nonpolar; both ends are polar or charged. (2) The middle spans the hydrophobic interior among the fatty-acid tails; the ends face the cytoplasm and the extracellular fluid. (3) The middle is stabilized by hydrophobic interactions with the tails, the ends by contact with water.$v3$, common_point_loss = $v3$Weak: “The protein sits in the membrane because membrane proteins are embedded in the bilayer.” It skips step 1: it never says which regions are polar or nonpolar, so it cannot predict orientation.$v3$, practice_bridge = $v3$2.4 uses the same hydrophobic interior to predict which molecules cross without a protein.$v3$, quick_take = null where subject_key='ap_biology' and status='published' and topic_code='2.3' and md5(concat_ws('|',core_idea,what_students_need_to_understand,how_this_becomes_points,answer_move,common_point_loss,practice_bridge,quick_take)) = 'a26c9d043b9563ab75a0481438ad2267';
get diagnostics n = row_count; if n <> 1 then raise exception 'guard failed for 2.3'; end if; total := total + n;
update app.topic_explainers set core_idea = $v3$- Whether a molecule crosses depends on its size, polarity and charge, not on whether the cell needs it.
- Cell wall (bacteria, archaea, fungi, plants): a boundary outside the plasma membrane that limits some substances and protects against osmotic lysis when water enters.$v3$, what_students_need_to_understand = $v3$Why the hydrophobic interior sorts molecules:

| Molecule | Meets the fatty-acid tails | Result |
| Small nonpolar (O₂, CO₂, N₂) | dissolves through them | crosses freely |
| Small polar uncharged (H₂O, NH₃) | passes poorly | small amounts |
| Ions, large polar molecules | blocked by them | needs a channel or transport protein |$v3$, how_this_becomes_points = $v3$1. Classify the molecule by size, polarity and charge.
2. Say how that property meets the hydrophobic interior.
3. Conclude: crosses the bilayer directly, or needs a channel or transport protein.$v3$, answer_move = $v3$Full credit: (1) CO₂ is small and nonpolar; glucose is large and polar. (2) CO₂ dissolves through the hydrophobic tails; glucose is repelled by the hydrophobic interior. (3) CO₂ diffuses across with no protein; glucose needs a specific transport protein.$v3$, common_point_loss = $v3$Weak: “Glucose and CO₂ both need to get into the cell, so they both use transport proteins.” It skips step 1: it reasons from the cell's need, not from size and polarity.$v3$, practice_bridge = $v3$2.6 takes the molecules that need a protein and shows they can still move without energy, down their gradient.$v3$, quick_take = null where subject_key='ap_biology' and status='published' and topic_code='2.4' and md5(concat_ws('|',core_idea,what_students_need_to_understand,how_this_becomes_points,answer_move,common_point_loss,practice_bridge,quick_take)) = '33eaa4d1729cd96857c3384a78749c18';
get diagnostics n = row_count; if n <> 1 then raise exception 'guard failed for 2.4'; end if; total := total + n;
update app.topic_explainers set core_idea = $v3$- Selective permeability lets cells build and keep solute concentration gradients.
- Gradient direction (for ions, the electrochemical gradient), not protein involvement, decides passive versus active: a protein can carry either.
- Endocytosis and exocytosis move large molecules or particles in vesicles and use energy either way.$v3$, what_students_need_to_understand = $v3$Gradient: concentration (electrochemical for ions).

| Movement | Energy needed | Type |
| Down the gradient (high → low) | none | passive (diffusion, facilitated diffusion) |
| Against the gradient (low → high) | yes (ATP directly, or coupling to another ion's gradient) | active |
| Large molecules or particles, in vesicles | yes | endocytosis, exocytosis |$v3$, how_this_becomes_points = $v3$1. Locate the gradient (concentration; electrochemical for ions) and the direction of movement.
2. Decide: with the gradient needs no direct energy; against it needs energy.
3. Name the type (passive, active or bulk) and, if active, the energy source.$v3$, answer_move = $v3$Full credit: (1) Glucose moves from low concentration outside to high concentration inside, against its gradient. (2) Moving a solute against its gradient requires energy input. (3) So this is active transport, powered by ATP or by coupling to another ion's gradient; the protein alone does not decide it.$v3$, common_point_loss = $v3$Weak: “This is passive transport because the glucose moves through a protein channel.” It skips step 1: it never compares the concentrations, and a protein alone does not decide passive or active.$v3$, practice_bridge = $v3$2.8 shows active transport at work: the Na⁺/K⁺ pump spends ATP to move both ions against their gradients.$v3$, quick_take = null where subject_key='ap_biology' and status='published' and topic_code='2.5' and md5(concat_ws('|',core_idea,what_students_need_to_understand,how_this_becomes_points,answer_move,common_point_loss,practice_bridge,quick_take)) = 'f9bdb4434f119182370da419dc3f3d97';
get diagnostics n = row_count; if n <> 1 then raise exception 'guard failed for 2.5'; end if; total := total + n;
update app.topic_explainers set core_idea = $v3$- Facilitated diffusion is passive: the protein gives a path, not a driving force, so substances still move down their gradient with no direct energy input.
- The rate still depends on the gradient; more channels (many aquaporins) let more cross per unit time.
- Ion movement through channels can polarize the membrane.$v3$, what_students_need_to_understand = $v3$Which protein, and why one is needed:

| Substance | Path | Why the bilayer alone fails |
| Ions (Na⁺, K⁺) | channel protein | charge is blocked by the tails |
| Large polar molecules | transport or channel protein | too large and polar |
| Water, in large amounts | aquaporin | the bilayer passes only small amounts |$v3$, how_this_becomes_points = $v3$1. Name the protein type: channel, carrier, or aquaporin for water.
2. State the direction: down the gradient (concentration; water potential for water; electrochemical for ions).
3. Conclude passive: no ATP, because the protein is only a path.$v3$, answer_move = $v3$Full credit: (1) Aquaporins are channel proteins that give water a specific passage through the hydrophobic bilayer. (2) Water still moves down its water potential gradient, far faster than through the lipid tails. (3) So this is facilitated diffusion and needs no ATP; the many aquaporins only add paths.$v3$, common_point_loss = $v3$Weak: “Aquaporins pump water into the cell using ATP because moving that much water needs active transport.” It breaks step 2: the water moves down its gradient, so neither the protein nor the large flow makes it active.$v3$, practice_bridge = $v3$2.7 predicts which way that water flows, by comparing water potentials.$v3$, quick_take = null where subject_key='ap_biology' and status='published' and topic_code='2.6' and md5(concat_ws('|',core_idea,what_students_need_to_understand,how_this_becomes_points,answer_move,common_point_loss,practice_bridge,quick_take)) = '6d21431b4ab2e0188eb756a9153e5a0d';
get diagnostics n = row_count; if n <> 1 then raise exception 'guard failed for 2.6'; end if; total := total + n;
update app.topic_explainers set core_idea = $v3$- Water moves, not solute: toward the more negative Ψ; with equal pressure potentials, that is toward higher solute concentration.
- Hypotonic surroundings: the cell gains water and can swell or lyse (a cell wall resists lysis). Hypertonic: it loses water and shrinks. Isotonic: no net water movement.$v3$, what_students_need_to_understand = $v3$How each term shifts Ψ = Ψp + Ψs:

| Change | Effect |
| More dissolved solute (higher i or C) | Ψs more negative, Ψ falls |
| Higher temperature T (solute present) | Ψs more negative, Ψ falls |
| Pressure on the cell (turgor), Ψp > 0 | Ψ rises |$v3$, how_this_becomes_points = $v3$1. Find each side's Ψ (Ψ = Ψp + Ψs; Ψs = −iCRT when a concentration is given).
2. Compare: which side is more negative.
3. Move water toward the more negative Ψ and state the effect on the cell.$v3$, answer_move = $v3$Full credit: (1) Cell: Ψ = Ψp + Ψs = 0 + (−0.5) = −0.5 MPa; solution: −0.2 MPa. (2) The cell's Ψ is lower (more negative). (3) Water moves from the solution into the cell, not out, so the cell gains water.$v3$, common_point_loss = $v3$Weak: “Water moves out of the cell because the cell has more solute than the surrounding solution.” It skips step 1 and reverses step 3: water moves toward the lower Ψ, which here is the cell's, so it moves in.$v3$, practice_bridge = $v3$2.8's pumps spend ATP to keep solute gradients, which through Ψs help set where water moves.$v3$, quick_take = null where subject_key='ap_biology' and status='published' and topic_code='2.7' and md5(concat_ws('|',core_idea,what_students_need_to_understand,how_this_becomes_points,answer_move,common_point_loss,practice_bridge,quick_take)) = '2534fbe6f72f3b1dc7105e7a67f4f80f';
get diagnostics n = row_count; if n <> 1 then raise exception 'guard failed for 2.7'; end if; total := total + n;
update app.topic_explainers set core_idea = $v3$- Match the mechanism to the material and gradient: channel (ions, down the gradient), carrier (large polar molecules), ATP-driven pump such as Na⁺/K⁺ (against the gradient), endocytosis or exocytosis (large molecules and particles, using energy).
- Active transport and keeping electrochemical gradients both need metabolic energy, such as ATP.$v3$, what_students_need_to_understand = $v3$Na⁺/K⁺ pump, per ATP hydrolyzed:

| Ion | Number | From → to | Relative to gradient |
| Na⁺ | 3 | inside → outside | against |
| K⁺ | 2 | outside → inside | against |

Net one positive charge leaves per cycle, so the inside becomes more negative. Without ATP the pump stops and the membrane potential cannot be maintained.$v3$, how_this_becomes_points = $v3$1. Name the mechanism and why it fits the material and gradient.
2. For an ATP-driven pump, state the direction against the gradient and the ATP it uses.
3. State the result: the gradient or membrane potential maintained.$v3$, answer_move = $v3$Full credit: (1) A pump fits: both ions must move against their gradients. (2) Na⁺ goes from low concentration inside to high outside, K⁺ from low outside to high inside, and ATP hydrolysis supplies the energy. (3) Exporting 3 positive charges for every 2 imported makes the inside more negative, maintaining the membrane potential.$v3$, common_point_loss = $v3$Weak: “The pump requires ATP because all protein transport across the membrane needs energy.” It breaks step 2: the reason is that both ions move against their gradients; facilitated diffusion through a protein needs no ATP.$v3$, practice_bridge = $v3$3.5 runs a membrane gradient the other way: an H⁺ gradient across the inner mitochondrial membrane drives ATP synthase to make ATP.$v3$, quick_take = null where subject_key='ap_biology' and status='published' and topic_code='2.8' and md5(concat_ws('|',core_idea,what_students_need_to_understand,how_this_becomes_points,answer_move,common_point_loss,practice_bridge,quick_take)) = '91f4ead3d11bca9f592914dde18ee6b5';
get diagnostics n = row_count; if n <> 1 then raise exception 'guard failed for 2.8'; end if; total := total + n;
update app.topic_explainers set core_idea = $v3$- A membrane boundary lets a compartment keep conditions (pH, enzyme concentration) that would disrupt reactions elsewhere, so incompatible processes run at the same time.
- Folded internal membranes add surface where membrane reactions run, without enlarging the cell.$v3$, what_students_need_to_understand = $v3$| Compartment | What the boundary does | Advantage |
| Lysosome | holds hydrolytic enzymes in an acidic interior | fewer competing interactions: the rest of the cell is not digested |
| Mitochondrion | folds the inner membrane where ATP synthesis runs | more reaction surface |$v3$, how_this_becomes_points = $v3$1. Name the compartment and the process inside it.
2. State what the boundary does: keeps a condition different from the cytosol, or adds membrane surface.
3. Name the advantage: fewer competing interactions or more reaction surface.$v3$, answer_move = $v3$Full credit: (1) The lysosome holds hydrolytic enzymes that digest material. (2) Its interior is kept at about pH 4.5, where those enzymes work best, while the cytosol is about pH 7.2. (3) Enclosing them minimizes competing interactions: they digest their targets without breaking down proteins and structures elsewhere in the cell.$v3$, common_point_loss = $v3$Weak: “The lysosome is a specialized organelle, so it needs its own compartment to do its job.” It skips steps 2 and 3: no condition and no advantage of the boundary are named.$v3$, practice_bridge = $v3$2.10 asks where two of these compartments, mitochondria and chloroplasts, came from.$v3$, quick_take = null where subject_key='ap_biology' and status='published' and topic_code='2.9' and md5(concat_ws('|',core_idea,what_students_need_to_understand,how_this_becomes_points,answer_move,common_point_loss,practice_bridge,quick_take)) = 'a748410c4a52c2344ba1af9034bc19eb';
get diagnostics n = row_count; if n <> 1 then raise exception 'guard failed for 2.9'; end if; total := total + n;
update app.topic_explainers set core_idea = $v3$- Evidence that mitochondria and chloroplasts were once free-living prokaryotes: a double membrane, circular DNA, their own ribosomes unlike cytoplasmic ones, and division like binary fission.
- Several independent lines of evidence make a stronger case than one.$v3$, what_students_need_to_understand = $v3$Evidence for origin versus explanation of purpose:

| Statement | Supports endosymbiosis? |
| A prokaryote-like trait (circular DNA, ribosome type) | yes: it points to ancestry |
| A function (it makes ATP for the cell) | no: it explains purpose, not origin |$v3$, how_this_becomes_points = $v3$1. Name each observed feature.
2. Match it to the prokaryotic trait it resembles.
3. Conclude: the shared traits point to descent from free-living prokaryotes.$v3$, answer_move = $v3$Full credit: (1) Double membrane, circular DNA, ribosomes unlike the cytoplasmic ones. (2) A double membrane fits a prokaryote engulfed by a host cell; circular DNA like a bacterial chromosome, unlike linear nuclear DNA; ribosomes like prokaryotic ones. (3) Three independent prokaryote-like features point to mitochondria descending from free-living prokaryotes taken into a host cell.$v3$, common_point_loss = $v3$Weak: “Mitochondria have their own DNA and membranes because they evolved to make energy for the cell.” It skips step 2: it explains a function, not a resemblance to prokaryotes, so it is not evidence of origin.$v3$, practice_bridge = $v3$7.9 uses the same move at the scale of species: shared traits as evidence of common ancestry.$v3$, quick_take = null where subject_key='ap_biology' and status='published' and topic_code='2.10' and md5(concat_ws('|',core_idea,what_students_need_to_understand,how_this_becomes_points,answer_move,common_point_loss,practice_bridge,quick_take)) = 'e5f0a50c117b1807e74bb619b20e5163';
get diagnostics n = row_count; if n <> 1 then raise exception 'guard failed for 2.10'; end if; total := total + n;
if total <> 10 then raise exception 'expected 10, got %', total; end if;
end
$mig$;
