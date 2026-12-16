do $mig$
declare n int; total int := 0;
begin
update app.topic_explainers set core_idea = $v3$- Bonding is one continuum: unequal sharing generally grows with the electronegativity difference, from nonpolar to ionic.
- No cutoff separates the types; every polar bond has some ionic character.
- C–H is treated as effectively nonpolar.$v3$, what_students_need_to_understand = $v3$What to lean on when classifying:

| Evidence | Points toward |
| Metal–nonmetal pair | Generally ionic (a shortcut only) |
| Nonmetal–nonmetal pair | Generally covalent |
| Given properties, e.g. molten conductivity | Decide the call over the shortcut |$v3$, how_this_becomes_points = $v3$1. Subtract the electronegativities; the more electronegative atom takes δ⁻.
2. Place the bond on the continuum (a larger difference is more polar, more ionic), letting any given properties outrank the metal/nonmetal shortcut.$v3$, answer_move = $v3$Full credit: (1) C–H: 2.55 − 2.20 ≈ 0.35; O–H: 3.44 − 2.20 ≈ 1.24, δ⁻ on O; Na–Cl: 3.16 − 0.93 ≈ 2.23. (2) Ionic character rises C–H < O–H < Na–Cl; Na–Cl is classified ionic but still retains some covalent character.$v3$, common_point_loss = $v3$Weak: “C–H and O–H are both covalent and NaCl is ionic, so C–H and O–H behave the same and NaCl is a different kind of bond.” It skips step 1 and breaks step 2: it treats bonding as separate boxes, not a continuum.$v3$, practice_bridge = $v3$Bond polarity from here combines with molecular shape in 2.7 to decide whether a whole molecule is polar.$v3$, quick_take = null where subject_key='ap_chemistry' and status='published' and topic_code='2.1' and md5(concat_ws('|',core_idea,what_students_need_to_understand,how_this_becomes_points,answer_move,common_point_loss,practice_bridge,quick_take)) = 'c606a9634135342d486e1490dd66d114';
get diagnostics n = row_count; if n <> 1 then raise exception 'guard failed for 2.1'; end if; total := total + n;
update app.topic_explainers set core_idea = $v3$- On a potential energy vs internuclear distance graph, the minimum's x-value is the bond length; the well depth below the separated-atom baseline (zero) is the bond energy.
- For the same pair of elements, higher bond order generally gives a shorter bond and a larger bond energy together.$v3$, what_students_need_to_understand = $v3$- Each added bond puts more shared electron density between the nuclei: they sit closer and the well is deeper.
- For ion pairs, strength rises with larger charges and with smaller ions (shorter distance); cite both, never one alone.$v3$, how_this_becomes_points = $v3$1. Get each bond's length and energy, from given data or from a curve (minimum's x-value, well depth).
2. Rank length and energy together by bond order: shorter goes with larger energy.$v3$, answer_move = $v3$Full credit: (1) Given data: C–C 154 pm, 347 kJ/mol; C=C 134 pm, 614 kJ/mol; C≡C 120 pm, 839 kJ/mol. (2) Higher bond order moves the minimum to a shorter distance and makes the well deeper, so shorter length and larger energy rise together as one consequence of bond order.$v3$, common_point_loss = $v3$Weak: “The triple bond is strongest because it has three bonds instead of one, so there's more holding the atoms together.” It skips steps 1 and 2: no length or energy is used, and length is never tied to energy.$v3$, practice_bridge = $v3$2.3 reuses the charge-and-distance reasoning for ionic solids, and 2.7 ranks bond lengths and energies by bond order again.$v3$, quick_take = null where subject_key='ap_chemistry' and status='published' and topic_code='2.2' and md5(concat_ws('|',core_idea,what_students_need_to_understand,how_this_becomes_points,answer_move,common_point_loss,practice_bridge,quick_take)) = '239565536f8bca015ca8029f96013a33';
get diagnostics n = row_count; if n <> 1 then raise exception 'guard failed for 2.2'; end if; total := total + n;
update app.topic_explainers set core_idea = $v3$- An ionic solid is one extended, repeating 3-D array of alternating cations and anions that maximizes attraction and minimizes repulsion, not discrete molecules or ion pairs.
- Not tested: knowledge of specific crystal structures.$v3$, what_students_need_to_understand = $v3$Each property traces to the alternating array:

| Property | Cause |
| High melting point | Many strong attractions throughout take much energy to overcome |
| Brittle | A shifted layer lines up like charges; repulsion cracks the crystal |
| Conducts only when molten or dissolved | Ions are locked in place in the solid |$v3$, how_this_becomes_points = $v3$1. Say the solid is one extended array of alternating charges.
2. Pick the property asked and give its cause from the array.
3. Name the Coulombic force at work (attractions overcome, or like-charge repulsion); skip crystal-type names.$v3$, answer_move = $v3$Full credit: (1) The solid is one extended lattice of alternating ions. (2) Shifting one layer lines like-charged ions up. (3) The Coulombic repulsion overcomes the attractions along that plane, so the crystal fractures; naming rock-salt or face-centered cubic is not required.$v3$, common_point_loss = $v3$Weak: “Student A names the actual crystal structure, so it earns more credit than Student B's layer-shifting answer.” It breaks steps 2 and 3: a crystal name is not assessed and gives no cause of brittleness.$v3$, practice_bridge = $v3$Metals in 2.4 deform rather than fracture because delocalized electrons hold shifted layers together; Unit 3 keeps building properties from structure.$v3$, quick_take = null where subject_key='ap_chemistry' and status='published' and topic_code='2.3' and md5(concat_ws('|',core_idea,what_students_need_to_understand,how_this_becomes_points,answer_move,common_point_loss,practice_bridge,quick_take)) = '2a9b76019105d013b522f6cf5da2efc5';
get diagnostics n = row_count; if n <> 1 then raise exception 'guard failed for 2.3'; end if; total := total + n;
update app.topic_explainers set core_idea = $v3$- A metal is an array of positive ions in a sea of delocalized valence electrons, mobile throughout the solid: that is why it conducts.
- Layers slide while the sea holds them together: malleable.
- Interstitial atoms block sliding (harder, less malleable), yet the alloy still conducts.$v3$, what_students_need_to_understand = $v3$Radius comparison, not the metals' identity, classifies an alloy:

| | Interstitial | Substitutional |
| Radii | Significantly different | Comparable |
| Second atom | Fills gaps | Replaces at lattice sites |
| Example | Steel (C in Fe) | Brass (Zn for Cu) |$v3$, how_this_becomes_points = $v3$1. Compare the two atomic radii.
2. Very different: interstitial (the small atom fills gaps); comparable: substitutional (one atom replaces the other).
3. Cite the radius comparison as the reason.$v3$, answer_move = $v3$Full credit: (1) Carbon is much smaller than iron; zinc's radius is comparable to copper's. (2) Steel is interstitial (C in gaps between Fe atoms); brass is substitutional (Zn replaces Cu at lattice positions). (3) The radius comparison decides, not both being alloys; steel still conducts because mobile delocalized electrons remain.$v3$, common_point_loss = $v3$Weak: “Steel and brass are both alloys, so they're the same type.” It skips steps 1 and 3: with no radius comparison it cannot tell the types apart.$v3$, practice_bridge = $v3$Unit 1's atomic radius trends help you judge whether two radii are comparable or very different.$v3$, quick_take = null where subject_key='ap_chemistry' and status='published' and topic_code='2.4' and md5(concat_ws('|',core_idea,what_students_need_to_understand,how_this_becomes_points,answer_move,common_point_loss,practice_bridge,quick_take)) = '4ee3d2350ae9bb4aed340caea456c6a2';
get diagnostics n = row_count; if n <> 1 then raise exception 'guard failed for 2.4'; end if; total := total + n;
update app.topic_explainers set core_idea = $v3$- A Lewis diagram is valence-electron bookkeeping by a fixed procedure: the electrons you draw must equal the total.
- Meet octets where the count allows (H has two); a central atom still short of an octet may take a lone pair as an extra bond.$v3$, what_students_need_to_understand = $v3$The charge sets the total and the brackets:

| Species | Valence-electron total | Diagram |
| Neutral | Sum over the atoms | No brackets |
| Anion | Sum + 1 per unit of negative charge | Brackets, charge outside |
| Cation | Sum − 1 per unit of positive charge | Brackets, charge outside |$v3$, how_this_becomes_points = $v3$1. Write the charge-adjusted valence-electron total as a number.
2. Draw bonds, then lone pairs, to meet octets.
3. Count the electrons drawn and confirm they equal the total; bracket an ion with its charge outside.$v3$, answer_move = $v3$Full credit: (1) CO₃²⁻: C 4 + 3 × O 6 + 2 for the 2− = 24. (2) With C central, one C=O and two C–O bonds use 8 electrons; the other 16 are lone pairs (2 on the double-bonded O, 3 on each single-bonded O). (3) 8 + 16 = 24, every atom has an octet; bracket the diagram with 2− outside.$v3$, common_point_loss = $v3$Weak: “Carbon has 4 and each oxygen has 6, so 4 + 6 + 6 + 6 = 22 electrons total.” It breaks step 1: the 2− charge is ignored, so the total is 2 short and every later count inherits the error.$v3$, practice_bridge = $v3$Resonance, formal charge and VSEPR shape (2.6, 2.7) all start from this diagram, so a wrong count carries into every one.$v3$, quick_take = null where subject_key='ap_chemistry' and status='published' and topic_code='2.5' and md5(concat_ws('|',core_idea,what_students_need_to_understand,how_this_becomes_points,answer_move,common_point_loss,practice_bridge,quick_take)) = '520487691f050321b867899415f1042c';
get diagnostics n = row_count; if n <> 1 then raise exception 'guard failed for 2.5'; end if; total := total + n;
update app.topic_explainers set core_idea = $v3$- Formal charge = valence electrons − lone-pair electrons − half the bonding electrons.
- Equivalent structures: resonance, one averaged structure. Nonequivalent: the octet rule and formal charge choose.
- The Lewis model has limits, especially for odd-electron species.$v3$, what_students_need_to_understand = $v3$Averaging is measurable. Nitrite, NO₂⁻, has N–O bond order (1 + 2)/2 = 1.5:

| N–O bond | Bond order | Length |
| Single | 1 | Longest |
| Nitrite, both bonds | 1.5 | In between |
| Double | 2 | Shortest |$v3$, how_this_becomes_points = $v3$1. Decide whether the candidate structures are equivalent.
2. Equivalent: draw every form and state one averaged structure, never switching. Nonequivalent: check octets, compute formal charge, and prefer formal charges nearest zero, with negative on the more electronegative atom.$v3$, answer_move = $v3$Full credit: (1) The two nitrite forms (N=O on the left or the right oxygen) are equivalent. (2) The real ion is one averaged structure, not a switching one: each N–O bond has order 1.5, so the two bonds are identical and equal in length.$v3$, common_point_loss = $v3$Weak: “The ion rapidly flips between the two structures, so at any instant one N–O bond is double and the other single.” It breaks step 2: resonance forms are one averaged structure, not successive states.$v3$, practice_bridge = $v3$2.7's shape and polarity reasoning starts from the diagram you settle on here.$v3$, quick_take = null where subject_key='ap_chemistry' and status='published' and topic_code='2.6' and md5(concat_ws('|',core_idea,what_students_need_to_understand,how_this_becomes_points,answer_move,common_point_loss,practice_bridge,quick_take)) = 'd920454fb2af7b9f63561d1d2ec75a1d';
get diagnostics n = row_count; if n <> 1 then raise exception 'guard failed for 2.6'; end if; total := total + n;
update app.topic_explainers set core_idea = $v3$- Count regions of electron density: each lone pair, or bond of any order, is one.
- Name geometry from atom positions only; actual angles can differ from ideal.
- Not assessed: deriving or depicting hybrid orbitals; d-orbital hybridization (over four pairs, give the shape only); molecular orbital diagrams.$v3$, what_students_need_to_understand = $v3$Regions set the ideal angle and the label (labels stop at sp³):

| Regions | Ideal angle | Hybridization |
| 2 | 180° | sp |
| 3 | 120° | sp² |
| 4 | 109.5° | sp³ |$v3$, how_this_becomes_points = $v3$1. Count regions around the central atom; a double or triple bond is one.
2. Name the geometry from atom positions only, with its angle.
3. Give sp, sp² or sp³ from the same count only if asked.$v3$, answer_move = $v3$Full credit: (1) Formaldehyde's carbon has two C–H bonds and one C=O, which counts once: three regions. (2) With no lone pair, the geometry is trigonal planar, about 120°. (3) Three regions means sp², not sp³.$v3$, common_point_loss = $v3$Weak: “Carbon is attached to two hydrogens plus two separate bonds to oxygen, so it has four domains and is sp³.” It breaks step 1: the C=O double bond is one region, so carbon has three.$v3$, practice_bridge = $v3$Shape plus bond dipoles decide molecular polarity, which drives the solubility and boiling-point reasoning of Unit 3.$v3$, quick_take = null where subject_key='ap_chemistry' and status='published' and topic_code='2.7' and md5(concat_ws('|',core_idea,what_students_need_to_understand,how_this_becomes_points,answer_move,common_point_loss,practice_bridge,quick_take)) = '6cbd3210f7297f93f62f86d1a348c5d1';
get diagnostics n = row_count; if n <> 1 then raise exception 'guard failed for 2.7'; end if; total := total + n;
if total <> 7 then raise exception 'expected 7, got %', total; end if;
end
$mig$;
