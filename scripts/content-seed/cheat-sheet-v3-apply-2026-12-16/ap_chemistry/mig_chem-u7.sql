do $mig$
declare n int; total int := 0;
begin
update app.topic_explainers set core_idea = $v3$- Dynamic equilibrium: forward and reverse processes continue at equal rates, so amounts stay constant.
- Examples: evaporation and condensation, dissolution and precipitation, proton transfer, electron transfer.$v3$, what_students_need_to_understand = $v3$Reading approach-to-equilibrium graphs:

| Graph | At equilibrium |
| Concentration or partial pressure vs. time | Curves level off to constant values |
| Rate vs. time | Forward and reverse rates meet and stay equal |$v3$, how_this_becomes_points = $v3$1. Name the forward and reverse processes.
2. State that their rates are equal.
3. Say both continue; never say the reaction stopped.$v3$, answer_move = $v3$Full credit: No. (1) Evaporation and condensation both occur. (2) Their rates are equal. (3) Both continue, so the vapor amount stays constant.$v3$, common_point_loss = $v3$Weak: “Yes, because the amount of vapor is no longer changing.” It skips steps 2 and 3: a constant amount is read as no change, and no rates are compared.$v3$, practice_bridge = $v3$Topic 7.2 asks what happens when the two rates are not equal.$v3$, quick_take = null where subject_key='ap_chemistry' and status='published' and topic_code='7.1' and md5(concat_ws('|',core_idea,what_students_need_to_understand,how_this_becomes_points,answer_move,common_point_loss,practice_bridge,quick_take)) = 'c52f55301e756ad0f4556b0a1aa5335a';
get diagnostics n = row_count; if n <> 1 then raise exception 'guard failed for 7.1'; end if; total := total + n;
update app.topic_explainers set core_idea = $v3$- Direction comes from comparing the forward and reverse rates (or Q with K), not from which side has more.
- The shift continues until the two rates are equal.$v3$, what_students_need_to_understand = $v3$| Rates now | Net change | Product amount |
| Forward > reverse | Reactants to products | Increases |
| Reverse > forward | Products to reactants | Decreases |
| Equal | None (equilibrium) | Constant |$v3$, how_this_becomes_points = $v3$1. Name the net direction from which rate is larger.
2. State the ending condition: equal rates at dynamic equilibrium.$v3$, answer_move = $v3$Full credit: (1) The forward rate is larger, so there is net forward change. (2) Product increases until the forward and reverse rates become equal.$v3$, common_point_loss = $v3$Weak: “The reaction must already be at equilibrium because both directions exist.” It breaks step 1: having both directions does not make their rates equal; equilibrium needs equal rates.$v3$, practice_bridge = $v3$Topics 7.3 and 7.7 find the same direction by comparing Q with K.$v3$, quick_take = null where subject_key='ap_chemistry' and status='published' and topic_code='7.2' and md5(concat_ws('|',core_idea,what_students_need_to_understand,how_this_becomes_points,answer_move,common_point_loss,practice_bridge,quick_take)) = '3f98f577164e93a7e54cc24b6edf2957';
get diagnostics n = row_count; if n <> 1 then raise exception 'guard failed for 7.2'; end if; total := total + n;
update app.topic_explainers set core_idea = $v3$- Qc, Qp and Ksp share one form: product terms over reactant terms, each raised to its coefficient.
- Solids and pure liquids are left out.
- Not tested: converting between Kc and Kp.$v3$, what_students_need_to_understand = $v3$Q against K gives the net change:

| Compare | Net change |
| Q < K | Reactants consumed, products formed |
| Q > K | Products consumed, reactants formed |
| Q = K | Dynamic equilibrium |$v3$, how_this_becomes_points = $v3$1. Cross out solids and pure liquids.
2. Write products over reactants, coefficients as exponents.
3. Compare Q with K to state the direction.$v3$, answer_move = $v3$Full credit: (1) AgCl(s) is a solid, so it is excluded. (2) Ksp = [Ag⁺][Cl⁻]: dissolved ions only, each with exponent 1. (3) If Q < K, net change is forward: AgCl dissolves (provided enough solid is present) until Q = K.$v3$, common_point_loss = $v3$Weak: “Yes, because AgCl is the reactant in the equation.” It breaks step 1: a solid never appears in Ksp.$v3$, practice_bridge = $v3$Topic 7.4 puts equilibrium values into this expression; topic 7.11 applies it to Ksp.$v3$, quick_take = null where subject_key='ap_chemistry' and status='published' and topic_code='7.3' and md5(concat_ws('|',core_idea,what_students_need_to_understand,how_this_becomes_points,answer_move,common_point_loss,practice_bridge,quick_take)) = '09216c828a983fdb2bf07da34d10071b';
get diagnostics n = row_count; if n <> 1 then raise exception 'guard failed for 7.3'; end if; total := total + n;
update app.topic_explainers set core_idea = $v3$- K takes equilibrium concentrations or partial pressures only.
- Of the initial, change and equilibrium rows, only the last goes into K.$v3$, what_students_need_to_understand = $v3$| Value you have | What to do |
| At equilibrium | Substitute directly into K |
| Before equilibrium | Build an equilibrium setup first, then substitute |$v3$, how_this_becomes_points = $v3$1. Label each value initial or equilibrium.
2. Substitute equilibrium values only into the K expression from the balanced equation.$v3$, answer_move = $v3$Full credit: No. (1) Initial values describe the mixture before equilibrium. (2) K describes equilibrium composition, so only equilibrium concentrations or pressures go into its expression.$v3$, common_point_loss = $v3$Weak: “Yes, any concentrations from the reaction can be used.” It breaks step 1: initial values are not equilibrium values.$v3$, practice_bridge = $v3$Topic 7.7 builds equilibrium values from initial ones with a change row.$v3$, quick_take = null where subject_key='ap_chemistry' and status='published' and topic_code='7.4' and md5(concat_ws('|',core_idea,what_students_need_to_understand,how_this_becomes_points,answer_move,common_point_loss,practice_bridge,quick_take)) = '9c010f28b19eae5f621ba9f28027e201';
get diagnostics n = row_count; if n <> 1 then raise exception 'guard failed for 7.4'; end if; total := total + n;
update app.topic_explainers set core_idea = $v3$- K compares product terms to reactant terms at equilibrium: it measures extent.
- K does not measure how fast equilibrium is reached.$v3$, what_students_need_to_understand = $v3$| K | At equilibrium | Speed |
| Much greater than 1 | Products dominate | Not given by K |
| Much less than 1 | Reactants dominate | Not given by K |$v3$, how_this_becomes_points = $v3$1. Compare K to 1.
2. State which side dominates at equilibrium, in extent language, not rate language.$v3$, answer_move = $v3$Full credit: (1) K = 1.0×10⁸, much greater than 1. (2) Products are favored at equilibrium; this says nothing by itself about how fast equilibrium is reached.$v3$, common_point_loss = $v3$Weak: “Reactants, because the number is hard to reach.” It breaks step 1: K = 1.0×10⁸ is far greater than 1.$v3$, practice_bridge = $v3$Topic 7.8 estimates the size of K from a particle diagram.$v3$, quick_take = null where subject_key='ap_chemistry' and status='published' and topic_code='7.5' and md5(concat_ws('|',core_idea,what_students_need_to_understand,how_this_becomes_points,answer_move,common_point_loss,practice_bridge,quick_take)) = '5e8d668d7b0b881d3abad9cccef4cac6';
get diagnostics n = row_count; if n <> 1 then raise exception 'guard failed for 7.5'; end if; total := total + n;
update app.topic_explainers set core_idea = $v3$- Reverse the reaction: K becomes 1/K.
- Multiply coefficients by c: K becomes Kᶜ.
- Add reactions: multiply their K values.$v3$, what_students_need_to_understand = $v3$- K is a ratio of product terms to reactant terms, so reversing swaps them and scaling coefficients scales the exponents.
- Adding equations cancels species that appear on opposite sides and leaves the product of the K expressions, never a sum.$v3$, how_this_becomes_points = $v3$1. Write the changed equation.
2. Name the operation: reverse, scale or add.
3. Transform K to match that exact equation.$v3$, answer_move = $v3$Full credit: (1) Write the reversed equation: the old products on the left, the old reactants on the right. (2) Operation: reverse. (3) K becomes 1/K; for example, K = 4 becomes 0.25.$v3$, common_point_loss = $v3$Weak: “K changes sign like ΔH.” It breaks step 3: K is a ratio, so reversal gives the reciprocal.$v3$, practice_bridge = $v3$The combined K values from here feed the Q-versus-K comparisons in 7.7 and 7.10.$v3$, quick_take = null where subject_key='ap_chemistry' and status='published' and topic_code='7.6' and md5(concat_ws('|',core_idea,what_students_need_to_understand,how_this_becomes_points,answer_move,common_point_loss,practice_bridge,quick_take)) = '58065e3f23f85d098edea261f05120bf';
get diagnostics n = row_count; if n <> 1 then raise exception 'guard failed for 7.6'; end if; total := total + n;
update app.topic_explainers set core_idea = $v3$- Q against K gives the direction: Q < K forward, Q > K reverse.
- Changes follow the balanced coefficients, and the final values must satisfy K.$v3$, what_students_need_to_understand = $v3$Changes scale with coefficients, shown for A ⇌ 2B shifting forward:

| Species | Change |
| A (coefficient 1) | −x |
| B (coefficient 2) | +2x |$v3$, how_this_becomes_points = $v3$1. Compare Q with K to pick the direction.
2. Write each change as its coefficient times x, signs set by the direction; final values must satisfy K.$v3$, answer_move = $v3$Full credit: (1) Q < K, so the shift is forward: product terms rise relative to reactant terms until Q = K. (2) For A ⇌ 2B, A changes by −x and B by +2x.$v3$, common_point_loss = $v3$Weak: “Reverse, because Q is smaller and needs to get bigger by making reactants.” It breaks step 1: making reactants would lower Q further, so Q < K means forward.$v3$, practice_bridge = $v3$Topic 7.10 uses the same Q-versus-K comparison after a stress.$v3$, quick_take = null where subject_key='ap_chemistry' and status='published' and topic_code='7.7' and md5(concat_ws('|',core_idea,what_students_need_to_understand,how_this_becomes_points,answer_move,common_point_loss,practice_bridge,quick_take)) = '788e3335a967f63baaf2d641a195a9b3';
get diagnostics n = row_count; if n <> 1 then raise exception 'guard failed for 7.7'; end if; total := total + n;
update app.topic_explainers set core_idea = $v3$- A particle diagram gives relative counts of reactants and products before and at equilibrium.
- K is found by turning the equilibrium particle counts into the concentrations or pressures the K expression needs, in the form for the written equation.
- Equilibrium does not mean equal counts.$v3$, what_students_need_to_understand = $v3$For a one-to-one equation such as A ⇌ B:

| At equilibrium the diagram shows | Likely K |
| More product particles | Greater than 1 |
| More reactant particles | Less than 1 |$v3$, how_this_becomes_points = $v3$1. Count reactant and product particles at equilibrium.
2. Relate the counts to the K expression for the written equation.$v3$, answer_move = $v3$Full credit: (1) Many product particles, few reactant particles. (2) Products are more abundant than reactants at equilibrium, so K is likely greater than 1.$v3$, common_point_loss = $v3$Weak: “K must be exactly 1 because equilibrium was reached.” It breaks step 2: equilibrium does not mean equal counts; the counts decide.$v3$, practice_bridge = $v3$Topic 7.9 asks how a stress changes these counts.$v3$, quick_take = null where subject_key='ap_chemistry' and status='published' and topic_code='7.8' and md5(concat_ws('|',core_idea,what_students_need_to_understand,how_this_becomes_points,answer_move,common_point_loss,practice_bridge,quick_take)) = '9e6c038c60d1ae8f3e932f9caa381768';
get diagnostics n = row_count; if n <> 1 then raise exception 'guard failed for 7.8'; end if; total := total + n;
update app.topic_explainers set core_idea = $v3$- A disturbance shifts the equilibrium when it makes Q differ from K, and the shift reduces its effect.
- Stresses: add or remove a species, change volume or pressure of a gas-phase system, dilute, change temperature.
- Only temperature changes K.$v3$, what_students_need_to_understand = $v3$| Stress | Changes first | Shift |
| Add a species in Q | Q | Consumes what was added |
| Remove a species in Q | Q | Replaces what was removed |
| Change temperature | K | Responds to the new K |$v3$, how_this_becomes_points = $v3$1. Name the stress.
2. State the shift that counters it.
3. Explain how the shift counters it (for an added or removed species: consumes or replaces it).$v3$, answer_move = $v3$Full credit: (1) Product is removed. (2) The system shifts toward products. (3) It replaces some of what was removed and moves back toward equilibrium.$v3$, common_point_loss = $v3$Weak: “Toward reactants because product is lower.” It breaks step 2: the shift replaces the removed product, so it goes toward products.$v3$, practice_bridge = $v3$Topic 7.10 restates these shifts as Q moving back toward K.$v3$, quick_take = null where subject_key='ap_chemistry' and status='published' and topic_code='7.9' and md5(concat_ws('|',core_idea,what_students_need_to_understand,how_this_becomes_points,answer_move,common_point_loss,practice_bridge,quick_take)) = '1369bae8e7e1a16dc574ee781f80b0e8';
get diagnostics n = row_count; if n <> 1 then raise exception 'guard failed for 7.9'; end if; total := total + n;
update app.topic_explainers set core_idea = $v3$- A stress makes Q differ from K; the system shifts to restore Q = K.
- Concentration-type stresses change Q only; a temperature change changes K itself.
- At constant temperature, K is constant.$v3$, what_students_need_to_understand = $v3$| Stress | Q or K | Q versus K | Shift |
| Add a reactant in Q | Q falls | Q < K | Forward |
| Add a product in Q | Q rises | Q > K | Reverse |
| Change temperature | K changes | Q ≠ new K | Until Q = new K |$v3$, how_this_becomes_points = $v3$1. Classify the stress: does Q change, K change, or both?
2. Compare Q with K (the new K after a temperature change).
3. Predict the shift that moves Q back toward K.$v3$, answer_move = $v3$Full credit: No. (1) At constant temperature K is unchanged; an added reactant that appears in Q changes Q. (2) Reactants sit in the denominator of Q, so Q falls below K. (3) The system shifts forward until Q again equals K.$v3$, common_point_loss = $v3$Weak: “Yes, K changes because the mixture composition changed.” It breaks step 1: composition changes Q; only temperature changes K.$v3$, practice_bridge = $v3$Topics 7.7 and 7.12 reuse this Q-versus-K comparison.$v3$, quick_take = null where subject_key='ap_chemistry' and status='published' and topic_code='7.10' and md5(concat_ws('|',core_idea,what_students_need_to_understand,how_this_becomes_points,answer_move,common_point_loss,practice_bridge,quick_take)) = 'af22633c841cc8853d6bd147808cdae6';
get diagnostics n = row_count; if n <> 1 then raise exception 'guard failed for 7.10'; end if; total := total + n;
update app.topic_explainers set core_idea = $v3$- Saturated solution in contact with undissolved solid: dissolution and precipitation are in equilibrium with its dissolved ions.
- Ksp is the constant for that equilibrium; the solid is not in it.$v3$, what_students_need_to_understand = $v3$Exponent = coefficient of the dissolved ion:

| Dissolution | Ion exponents in Ksp |
| AgCl(s) ⇌ Ag⁺ + Cl⁻ | 1 and 1 |
| CaF₂(s) ⇌ Ca²⁺ + 2F⁻ | 1 and 2 |$v3$, how_this_becomes_points = $v3$1. Write the dissolution equation.
2. Leave out the solid.
3. Copy each dissolved ion's coefficient as its exponent.$v3$, answer_move = $v3$Full credit: (1) CaF₂(s) ⇌ Ca²⁺ + 2F⁻. (2) The solid is excluded. (3) Coefficient 2 becomes exponent 2: Ksp = [Ca²⁺][F⁻]².$v3$, common_point_loss = $v3$Weak: “One, because F⁻ is one type of ion.” It breaks step 3: the exponent is the coefficient 2, not the number of ion types.$v3$, practice_bridge = $v3$Topic 7.12 changes an ion concentration and asks how Q compares with this Ksp.$v3$, quick_take = null where subject_key='ap_chemistry' and status='published' and topic_code='7.11' and md5(concat_ws('|',core_idea,what_students_need_to_understand,how_this_becomes_points,answer_move,common_point_loss,practice_bridge,quick_take)) = '4fa6f557980e4ae53a2d44d2bfb7eb3e';
get diagnostics n = row_count; if n <> 1 then raise exception 'guard failed for 7.11'; end if; total := total + n;
update app.topic_explainers set core_idea = $v3$- Common-ion effect: a salt is less soluble in a solution that already contains one of its ions.
- Removing an ion (acid consuming a basic ion such as OH⁻) can let more solid dissolve.$v3$, what_students_need_to_understand = $v3$Starting from a saturated solution:

| Ion of the salt | Q versus Ksp | Result |
| Added | Q > Ksp | More solid forms |
| Removed | Q < Ksp | More solid dissolves (if solid remains) |$v3$, how_this_becomes_points = $v3$1. Find the salt ion whose concentration the added substance changes.
2. Decide whether it is added or removed.
3. Compare Q with Ksp to say whether more solid forms or dissolves.$v3$, answer_move = $v3$Full credit: (1) The affected salt ion is OH⁻. (2) Acid removes OH⁻. (3) Q falls below Ksp, so more solid dissolves and solubility increases.$v3$, common_point_loss = $v3$Weak: “It decreases because acid is an added substance.” It breaks step 2: acid removes OH⁻; the answer names a rule, not the ion-level shift.$v3$, practice_bridge = $v3$Same Q-versus-K reasoning as 7.10, with Ksp as the constant.$v3$, quick_take = null where subject_key='ap_chemistry' and status='published' and topic_code='7.12' and md5(concat_ws('|',core_idea,what_students_need_to_understand,how_this_becomes_points,answer_move,common_point_loss,practice_bridge,quick_take)) = '958ef6fc87a8fbe9ebbd8fa681995cf9';
get diagnostics n = row_count; if n <> 1 then raise exception 'guard failed for 7.12'; end if; total := total + n;
if total <> 12 then raise exception 'expected 12, got %', total; end if;
end
$mig$;
