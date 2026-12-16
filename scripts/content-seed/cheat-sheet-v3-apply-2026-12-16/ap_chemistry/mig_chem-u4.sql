do $mig$
declare n int; total int := 0;
begin
update app.topic_explainers set core_idea = $v3$- Chemical change: new substances form, typically with different compositions.
- Physical change: state, form or mixture changes; the substances stay the same.
- Possible evidence of chemical change: heat or light, gas, precipitate, color change.$v3$, what_students_need_to_understand = $v3$- Chain of reasoning: observation → composition changed → particles rearranged into different substances.
- A cue alone is not the definition: a phase or temperature change by itself does not show new substances.$v3$, how_this_becomes_points = $v3$1. State whether composition changes.
2. Name the observation that supports it.
3. Say what happened to the substances, not just how it looked.$v3$, answer_move = $v3$Full credit: (1) A solid forming points to a composition change. (2) The precipitate is the evidence. (3) Ions in solution rearranged to form a new insoluble substance, so the observation supports new substances, not merely a different look.$v3$, common_point_loss = $v3$Weak: “It is a chemical reaction because the mixture changed color and looked different.” It skips steps 1 and 3: it describes the look, never whether new substances formed.$v3$, practice_bridge = $v3$Topic 4.4 asks the same composition question at the particle level; topic 4.7 sorts true reactions by type.$v3$, quick_take = null where subject_key='ap_chemistry' and status='published' and topic_code='4.1' and md5(concat_ws('|',core_idea,what_students_need_to_understand,how_this_becomes_points,answer_move,common_point_loss,practice_bridge,quick_take)) = 'f86b18beef80ee40cffe9212458fbd98';
get diagnostics n = row_count; if n <> 1 then raise exception 'guard failed for 4.1'; end if; total := total + n;
update app.topic_explainers set core_idea = $v3$- Three forms of one reaction: molecular, complete ionic, net ionic.
- Complete ionic equation: strong aqueous electrolytes written as ions, with phases.
- Net ionic equation: only the species that change; atoms and total charge still balance.$v3$, what_students_need_to_understand = $v3$Decide species by species:

| Species | In the net ionic equation |
| Same formula, charge and phase on both sides | Cancel (spectator) |
| Changes phase, formula or charge | Keep |$v3$, how_this_becomes_points = $v3$1. In the complete ionic equation (strong aqueous electrolytes as ions, with phases), cancel only species identical on both sides in formula, charge and phase.
2. Check that atoms and total charge balance in what remains.$v3$, answer_move = $v3$Full credit: (1) Na⁺(aq) is identical on both sides (same charge, aqueous phase), so it is a spectator and cancels. (2) The net ionic equation keeps the species that react or change phase, and atoms and total charge must still balance.$v3$, common_point_loss = $v3$Weak: “Keep Na⁺ because every ion in the solution should appear in the final equation.” It breaks step 1: Na⁺(aq) is identical on both sides, so it is a spectator and cancels.$v3$, practice_bridge = $v3$Topic 4.3 shows the same equation as a particle picture, where spectator ions may be drawn or left out.$v3$, quick_take = null where subject_key='ap_chemistry' and status='published' and topic_code='4.2' and md5(concat_ws('|',core_idea,what_students_need_to_understand,how_this_becomes_points,answer_move,common_point_loss,practice_bridge,quick_take)) = '5aea72d761886588ee94ea840978fb70';
get diagnostics n = row_count; if n <> 1 then raise exception 'guard failed for 4.2'; end if; total := total + n;
update app.topic_explainers set core_idea = $v3$- Coefficients are particle ratios; the same atoms (and charge) appear before and after.
- Any form of a balanced equation can be translated into one consistent particulate model.
- Reactants are drawn before the change, products after.$v3$, what_students_need_to_understand = $v3$Spectator ions depend on the representation:

| Representation | Spectator ions |
| Complete particulate | May be shown |
| Net ionic | Omitted |$v3$, how_this_becomes_points = $v3$1. Read the coefficients as a particle ratio.
2. Draw reactants and products in that ratio, or a consistent multiple, with formulas and charges matching the equation.$v3$, answer_move = $v3$Full credit: (1) The coefficient 2 on AgNO₃ and 1 on the product make a 2 : 1 ratio. (2) The diagram must show two AgNO₃ formula units (or the ions they supply) for every one product unit, or a consistent multiple of that.$v3$, common_point_loss = $v3$Weak: “It can show one AgNO₃ particle because coefficients only balance the written equation.” It breaks step 1: a coefficient of 2 is a particle ratio, not just bookkeeping.$v3$, practice_bridge = $v3$Topic 4.2 supplies the net ionic form you draw here; topic 4.5 uses the same coefficient ratios as mole ratios.$v3$, quick_take = null where subject_key='ap_chemistry' and status='published' and topic_code='4.3' and md5(concat_ws('|',core_idea,what_students_need_to_understand,how_this_becomes_points,answer_move,common_point_loss,practice_bridge,quick_take)) = '69409c9be62cbd2b945ee433e20a5e36';
get diagnostics n = row_count; if n <> 1 then raise exception 'guard failed for 4.3'; end if; total := total + n;
update app.topic_explainers set core_idea = $v3$- Ask what changes at the particle level, not for a one-word rule.
- Intermolecular attractions usually change in physical changes; chemical bonds usually change in chemical changes.$v3$, what_students_need_to_understand = $v3$| Process | What changes | Composition |
| Melting ice | Intermolecular attractions | Unchanged (still H₂O) |
| Reaction forming new covalent or ionic substances | Chemical bonds | Changes |
| Dissolving an ionic solid | Ionic attractions and ion-dipole interactions | Needs a careful argument |$v3$, how_this_becomes_points = $v3$1. Name the interaction broken or formed.
2. Tie it to composition: no change means physical, a change means chemical.$v3$, answer_move = $v3$Full credit: (1) Melting ice weakens intermolecular attractions and changes the particle arrangement. (2) The molecules remain H₂O, so composition is unchanged and it is a physical change.$v3$, common_point_loss = $v3$Weak: “Chemical, because bonds are broken when the solid structure falls apart.” It breaks step 1: melting ice weakens intermolecular attractions, not the bonds inside the molecules.$v3$, practice_bridge = $v3$Topic 4.1 asks the same composition question from observations; topic 4.7 sorts true reactions by type.$v3$, quick_take = null where subject_key='ap_chemistry' and status='published' and topic_code='4.4' and md5(concat_ws('|',core_idea,what_students_need_to_understand,how_this_becomes_points,answer_move,common_point_loss,practice_bridge,quick_take)) = '39ea3d09f61a0203136373aab5cf35ae';
get diagnostics n = row_count; if n <> 1 then raise exception 'guard failed for 4.4'; end if; total := total + n;
update app.topic_explainers set core_idea = $v3$- Stoichiometry is conservation of atoms turned into calculation.
- Balanced coefficients are mole ratios, not mass ratios.
- Mass, gas volume or solution data must become moles before the equation is used.$v3$, what_students_need_to_understand = $v3$| Quantity | To moles | From moles |
| Mass | ÷ molar mass | × molar mass |
| Gas | n = PV/RT | V = nRT/P |
| Solution | n = M × V (L) | V = n ÷ M |$v3$, how_this_becomes_points = $v3$1. Convert the given quantity to moles.
2. Apply the coefficient ratio (wanted ÷ given); identify the limiting reactant first if amounts of several reactants are given.
3. Convert moles to the requested unit; stop at moles only if moles were asked.$v3$, answer_move = $v3$Full credit: (1) The amounts are already in moles: 3 mol Zn, 2 mol Al. (2) That ratio compares moles only. (3) Mass = moles × molar mass, so compare 3 mol × M(Zn) with 2 mol × M(Al); 3 > 2 alone does not decide it.$v3$, common_point_loss = $v3$Weak: “Yes. More moles of Zn means the mass change for Zn must be greater.” It stops at step 2: a mole ratio is not a mass comparison.$v3$, practice_bridge = $v3$Topic 4.6 runs this same pathway starting from a measured volume of solution.$v3$, quick_take = null where subject_key='ap_chemistry' and status='published' and topic_code='4.5' and md5(concat_ws('|',core_idea,what_students_need_to_understand,how_this_becomes_points,answer_move,common_point_loss,practice_bridge,quick_take)) = '745a3a2f2939ccdc7319bc6fc9413739';
get diagnostics n = row_count; if n <> 1 then raise exception 'guard failed for 4.5'; end if; total := total + n;
update app.topic_explainers set core_idea = $v3$- Titrant: solution of known concentration, added from a measured volume.
- Analyte: the species whose amount is found, through a specific balanced reaction.$v3$, what_students_need_to_understand = $v3$| Term | What it is |
| Equivalence point | Stoichiometric: the analyte is totally consumed by the titrant |
| Endpoint | Observed: the indicator or instrument change that signals it; may only approximate equivalence |$v3$, how_this_becomes_points = $v3$1. Titrant moles = M × V (L); the balanced mole ratio at equivalence gives analyte moles; divide by analyte volume for concentration.
2. Name the endpoint as the observed signal, which may only approximate equivalence.$v3$, answer_move = $v3$Full credit: (1) Titrant moles come from M × V; the mole ratio at equivalence turns them into analyte moles, the stoichiometric point where the analyte is consumed. (2) The endpoint is the observed color change used to signal that point, chosen to be close to equivalence.$v3$, common_point_loss = $v3$Weak: “They are the same because color change defines when all analyte is gone.” It breaks step 2: the color change is only the observed endpoint, a signal chosen to be close to equivalence.$v3$, practice_bridge = $v3$Topic 4.5 gave the mole pathway; here a measured volume of known solution supplies the moles.$v3$, quick_take = null where subject_key='ap_chemistry' and status='published' and topic_code='4.6' and md5(concat_ws('|',core_idea,what_students_need_to_understand,how_this_becomes_points,answer_move,common_point_loss,practice_bridge,quick_take)) = 'a8ccd313ebf80e05799e7043fd44acfc';
get diagnostics n = row_count; if n <> 1 then raise exception 'guard failed for 4.6'; end if; total := total + n;
update app.topic_explainers set core_idea = $v3$- Acid-base: H⁺ transfer. Redox: electron transfer. Precipitation: an insoluble or sparingly soluble ionic product forms.
- Combustion (reaction with O₂) is a redox subclass; complete hydrocarbon combustion gives CO₂ and H₂O.
- Always soluble: salts of Na⁺, K⁺, NH₄⁺, NO₃⁻.$v3$, what_students_need_to_understand = $v3$Look for the signature:

| Evidence | Supports |
| H⁺ transferred | Acid-base |
| Oxidation numbers change | Redox |
| Solid ionic product from mixed aqueous ions | Precipitation (redox only if oxidation numbers also change) |$v3$, how_this_becomes_points = $v3$1. Find the signature: H⁺ transfer, oxidation-number change, CO₂ and H₂O from a hydrocarbon burning, or a solid from mixed ions.
2. Check it against the formulas (oxidation numbers, the always-soluble ions), then name the type and cite that evidence.$v3$, answer_move = $v3$Full credit: (1) Mixing aqueous ions gives a solid product, the precipitation signature. (2) That supports a precipitation reaction; calling it redox would need evidence of oxidation-number changes.$v3$, common_point_loss = $v3$Weak: “It must be redox because a new solid formed from ions.” It breaks step 2: no oxidation-number change is shown, and solid formation alone is not electron transfer.$v3$, practice_bridge = $v3$Topics 4.8 and 4.9 take the acid-base and redox signatures one at a time.$v3$, quick_take = null where subject_key='ap_chemistry' and status='published' and topic_code='4.7' and md5(concat_ws('|',core_idea,what_students_need_to_understand,how_this_becomes_points,answer_move,common_point_loss,practice_bridge,quick_take)) = 'e5baa9838fbd0f3ed5f299d2d9b2a398';
get diagnostics n = row_count; if n <> 1 then raise exception 'guard failed for 4.7'; end if; total := total + n;
update app.topic_explainers set core_idea = $v3$- Brønsted-Lowry acid: H⁺ donor. Base: H⁺ acceptor.
- Water can donate or accept H⁺, so it can be the acid or the base.
- Outside this topic: Lewis acid-base ideas.$v3$, what_students_need_to_understand = $v3$Track the transferred proton(s); name each species by what it does to H⁺:

| Species | H⁺ | Becomes |
| Acid | Loses | Conjugate base |
| Base | Gains | Conjugate acid |$v3$, how_this_becomes_points = $v3$1. Draw an arrow for the H⁺ transfer: which species loses it, which gains it.
2. Label the donor as acid and the acceptor as base, and pair each with its conjugate.$v3$, answer_move = $v3$Full credit: (1) NH₃ gains H⁺ from water and becomes NH₄⁺. (2) NH₃ is the base (NH₄⁺ is its conjugate acid); water donates H⁺, so it acts as the acid in this direction (OH⁻ is its conjugate base).$v3$, common_point_loss = $v3$Weak: “H₂O is the base because it contains oxygen and becomes OH⁻.” It breaks step 1: it never tracks H⁺; H₂O loses H⁺ to become OH⁻, so it is the acid here.$v3$, practice_bridge = $v3$Topic 4.7 uses H⁺ transfer as the acid-base signature when classifying reactions.$v3$, quick_take = null where subject_key='ap_chemistry' and status='published' and topic_code='4.8' and md5(concat_ws('|',core_idea,what_students_need_to_understand,how_this_becomes_points,answer_move,common_point_loss,practice_bridge,quick_take)) = '11787af9fbf59c3bf5f4214e167ab041';
get diagnostics n = row_count; if n <> 1 then raise exception 'guard failed for 4.8'; end if; total := total + n;
update app.topic_explainers set core_idea = $v3$- Redox is electron transfer from the species oxidized to the species reduced.
- Oxidation numbers identify which is which.
- Balanced redox equations conserve atoms and charge.$v3$, what_students_need_to_understand = $v3$| Half-reaction | Oxidation number | Electrons appear |
| Oxidation | Increases | As products |
| Reduction | Decreases | As reactants |$v3$, how_this_becomes_points = $v3$1. Assign oxidation numbers; identify what is oxidized and what is reduced.
2. Write each half-reaction with electrons on the correct side.
3. Check atoms and charge; to combine half-reactions, scale them so electrons cancel.$v3$, answer_move = $v3$Full credit: (1) Al goes from 0 to +3, so Al is oxidized. (2) Al(s) → Al³⁺(aq) + 3e⁻, with electrons as products. (3) Charge balances: 0 = +3 + 3(−1).$v3$, common_point_loss = $v3$Weak: “Electrons should be reactants because aluminum needs electrons to become positive.” It breaks steps 1 and 2: Al goes from 0 to +3, which is loss of electrons, so they belong on the product side.$v3$, practice_bridge = $v3$Topic 4.7 recognizes redox by the same oxidation-number change assigned here.$v3$, quick_take = null where subject_key='ap_chemistry' and status='published' and topic_code='4.9' and md5(concat_ws('|',core_idea,what_students_need_to_understand,how_this_becomes_points,answer_move,common_point_loss,practice_bridge,quick_take)) = 'ff3345e9836623a33b177414192dad1b';
get diagnostics n = row_count; if n <> 1 then raise exception 'guard failed for 4.9'; end if; total := total + n;
if total <> 9 then raise exception 'expected 9, got %', total; end if;
end
$mig$;
