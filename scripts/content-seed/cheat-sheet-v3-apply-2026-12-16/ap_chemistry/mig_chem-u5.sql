do $mig$
declare n int; total int := 0;
begin
update app.topic_explainers set core_idea = $v3$- Reaction rate = a species' rate of disappearance or appearance (a positive magnitude) ÷ its coefficient.
- Concentration, temperature, surface area, catalyst and other environment can change the rate.$v3$, what_students_need_to_understand = $v3$Species rates differ only by their coefficients:

| Species in the balanced equation | Rate of change of concentration |
| Reactant, coefficient a | disappears at a × reaction rate |
| Product, coefficient b | appears at b × reaction rate |$v3$, how_this_becomes_points = $v3$1. Identify the species whose rate is given and the species asked about.
2. Divide the given species' rate by its coefficient to get the reaction rate.
3. Multiply by the asked species' coefficient.$v3$, answer_move = $v3$Full credit: (1) For 2A → B, A falls at 0.20 M/s (coefficient 2); B is asked (coefficient 1). (2) Reaction rate = 0.20 M/s ÷ 2 = 0.10 M/s. (3) B rises at 1 × 0.10 M/s = 0.10 M/s.$v3$, common_point_loss = $v3$Weak: “B increases at 0.20 M/s because the reaction happens at one rate.” It skips step 2: it never divides by the coefficient, so it treats the two species' rates as equal.$v3$, practice_bridge = $v3$5.2 writes rate laws for the reaction rate defined here.$v3$, quick_take = null where subject_key='ap_chemistry' and status='published' and topic_code='5.1' and md5(concat_ws('|',core_idea,what_students_need_to_understand,how_this_becomes_points,answer_move,common_point_loss,practice_bridge,quick_take)) = 'c1b4f12180cbe740f3110653c9f3d68c';
get diagnostics n = row_count; if n <> 1 then raise exception 'guard failed for 5.1'; end if; total := total + n;
update app.topic_explainers set core_idea = $v3$- rate = k[A]ᵐ[B]ⁿ; the orders m and n come from experimental data; overall-equation coefficients do not generally give them.
- Overall order = m + n.
- Units of k follow the overall order: M s⁻¹ (0), s⁻¹ (1), M⁻¹ s⁻¹ (2).$v3$, what_students_need_to_understand = $v3$Double one concentration, others constant:

| Rate changes by | Order in that reactant |
| ×1 (no change) | 0 |
| ×2 | 1 |
| ×4 | 2 |$v3$, how_this_becomes_points = $v3$1. Pick two trials where only one concentration changes.
2. Solve rate factor = (concentration factor)^order for that reactant; repeat for each reactant, then write the rate law.$v3$, answer_move = $v3$Full credit: (1) Only [A] changes: it doubles (×2) and the rate quadruples (×4). (2) 4 = 2ᵐ, so m = 2: second order in A (rate ∝ [A]²).$v3$, common_point_loss = $v3$Weak: “First order, because A doubled and the rate changed.” It skips step 2: a change in rate alone does not give the order; the rate factor must be compared with the concentration factor.$v3$, practice_bridge = $v3$5.3 finds the same order from concentration-versus-time data, and 5.8 checks a slow-step rate law against the orders found here.$v3$, quick_take = null where subject_key='ap_chemistry' and status='published' and topic_code='5.2' and md5(concat_ws('|',core_idea,what_students_need_to_understand,how_this_becomes_points,answer_move,common_point_loss,practice_bridge,quick_take)) = 'ce7002f746169a1d19812f2792e0d40a';
get diagnostics n = row_count; if n <> 1 then raise exception 'guard failed for 5.2'; end if; total := total + n;
update app.topic_explainers set core_idea = $v3$- The order is the one whose plot ([A], ln[A] or 1/[A] against t) is linear.
- First order only: constant half-life, t½ = 0.693/k; radioactive decay is first order.$v3$, what_students_need_to_understand = $v3$| Linear plot | Order | Slope |
| [A] vs t | zero | −k |
| ln[A] vs t | first | −k |
| 1/[A] vs t | second | +k |$v3$, how_this_becomes_points = $v3$1. Choose the plot that is linear to get the order.
2. Take k from that plot's slope, using the matching integrated rate law.
3. Use t½ = 0.693/k only if the order is first.$v3$, answer_move = $v3$Full credit: (Illustrative numbers, chosen for this model answer.) (1) ln[A] vs t is linear with negative slope: first order. (2) ln[A]ₜ − ln[A]₀ = −kt, so slope = −k; for a slope of −0.0231 s⁻¹, k = 0.0231 s⁻¹. (3) t½ = 0.693 ÷ 0.0231 s⁻¹ = 30.0 s.$v3$, common_point_loss = $v3$Weak: “Second order because concentration is changing with time.” It skips step 1: concentration changes in every order; only which plot is linear identifies it.$v3$, practice_bridge = $v3$5.2 finds the order from trial comparisons and this finds it from one run over time; both feed the same rate law.$v3$, quick_take = null where subject_key='ap_chemistry' and status='published' and topic_code='5.3' and md5(concat_ws('|',core_idea,what_students_need_to_understand,how_this_becomes_points,answer_move,common_point_loss,practice_bridge,quick_take)) = '3ed55ed3b772fc8e0906afca07665fb7';
get diagnostics n = row_count; if n <> 1 then raise exception 'guard failed for 5.3'; end if; total := total + n;
update app.topic_explainers set core_idea = $v3$- An elementary reaction is a single molecular event.
- Collisions of three or more particles at once are rare.$v3$, what_students_need_to_understand = $v3$Does the coefficient shortcut apply?

| Equation | Powers in the rate law |
| One elementary step, A + B → products | Reactant coefficients: rate = k[A][B] |
| Overall equation of a multistep mechanism | Cannot be read from the overall coefficients (use data, or the mechanism: 5.8 gives the slow-step shortcut where it applies) |$v3$, how_this_becomes_points = $v3$1. Confirm the equation is a single elementary step.
2. Write rate = k × each reactant concentration raised to its coefficient; products never appear.$v3$, answer_move = $v3$Full credit: (1) NO₂ + CO → NO + CO₂ is given as one elementary step. (2) Reactants NO₂ and CO each have coefficient 1, so rate = k[NO₂][CO].$v3$, common_point_loss = $v3$Weak: “Only CO₂ appears because it is a product of the step.” It breaks step 2: the step rate law follows the colliding reactants, never the products.$v3$, practice_bridge = $v3$5.8 applies this same step rule to the slow step of a mechanism.$v3$, quick_take = null where subject_key='ap_chemistry' and status='published' and topic_code='5.4' and md5(concat_ws('|',core_idea,what_students_need_to_understand,how_this_becomes_points,answer_move,common_point_loss,practice_bridge,quick_take)) = '18f91e7bf0e5613e96220ef6a20765d0';
get diagnostics n = row_count; if n <> 1 then raise exception 'guard failed for 5.4'; end if; total := total + n;
update app.topic_explainers set core_idea = $v3$- A successful collision needs (a) energy at or above the activation energy and (b) a suitable orientation.
- In most reactions only a small fraction of collisions react.$v3$, what_students_need_to_understand = $v3$Other things equal:

| Change | Effect on successful collisions |
| Higher temperature | larger fraction at or above activation energy |
| Higher concentration or more exposed surface area | can increase collisions per second |
| Catalyst | lower barrier or more effective collisions |$v3$, how_this_becomes_points = $v3$1. Name the factor that changed.
2. Say which requirement it affects: collision frequency, fraction at or above activation energy, or orientation.
3. Conclude that successful collisions per second change, so the rate changes.$v3$, answer_move = $v3$Full credit: (1) Temperature rises. (2) The energy distribution shifts so a larger fraction of particles has energy at or above activation energy (collision frequency may also rise). (3) More collisions succeed per second, so the rate increases.$v3$, common_point_loss = $v3$Weak: “Because particles collide more often, and that is the only effect of temperature.” It applies step 2 incompletely: temperature also enlarges the fraction of particles at or above the activation energy.$v3$, practice_bridge = $v3$5.6 and 5.10 draw the activation-energy barrier that this fraction has to clear.$v3$, quick_take = null where subject_key='ap_chemistry' and status='published' and topic_code='5.5' and md5(concat_ws('|',core_idea,what_students_need_to_understand,how_this_becomes_points,answer_move,common_point_loss,practice_bridge,quick_take)) = 'bd9f0ebf39a84a2cb022c1681d434102';
get diagnostics n = row_count; if n <> 1 then raise exception 'guard failed for 5.5'; end if; total := total + n;
update app.topic_explainers set core_idea = $v3$- Profile: reactants → transition state (peak) → products.
- Forward Eₐ = peak − reactants; reverse Eₐ = peak − products; ΔE = products − reactants.
- Not tested: Arrhenius calculations (qualitative reasoning is).$v3$, what_students_need_to_understand = $v3$| Feature on the diagram | What it tells you |
| Peak height above reactants | the barrier (Eₐ) that affects rate |
| Products below reactants | ΔE negative: exothermic |
| Products above reactants | ΔE positive: endothermic |$v3$, how_this_becomes_points = $v3$1. Label reactants, transition state (peak) and products.
2. Measure Eₐ up from the starting level to the peak.
3. Measure the overall change as products − reactants; its sign gives exothermic or endothermic.$v3$, answer_move = $v3$Full credit: (1) The peak is the transition state; products sit below reactants. (2) Eₐ = peak − reactants, a positive barrier. (3) ΔE = products − reactants < 0, so the reaction is exothermic.$v3$, common_point_loss = $v3$Weak: “The activation energy is negative because products are lower.” It mixes up steps 2 and 3: the products-minus-reactants sign belongs to ΔE; Eₐ is measured up to the peak.$v3$, practice_bridge = $v3$5.10 stacks several of these barriers to show a mechanism, and 5.11 shows a catalyst changing the barrier.$v3$, quick_take = null where subject_key='ap_chemistry' and status='published' and topic_code='5.6' and md5(concat_ws('|',core_idea,what_students_need_to_understand,how_this_becomes_points,answer_move,common_point_loss,practice_bridge,quick_take)) = 'a0bf7750983a8ffb19948cd7394bae61';
get diagnostics n = row_count; if n <> 1 then raise exception 'guard failed for 5.6'; end if; total := total + n;
update app.topic_explainers set core_idea = $v3$- A mechanism is a set of elementary steps; added together they must match the overall equation.
- A species on both sides of the sum in equal amounts cancels and is absent from the overall equation.$v3$, what_students_need_to_understand = $v3$Classify a canceled species by the order of the steps:

| Species | Pattern across steps |
| Intermediate | produced first, consumed later |
| Catalyst | consumed first, regenerated later |$v3$, how_this_becomes_points = $v3$1. Add the steps, cancel species on both sides, and check the sum matches the overall equation.
2. For each canceled species, read the steps in order to decide intermediate or catalyst.$v3$, answer_move = $v3$Full credit: (1) The species is absent from the overall equation, so it cancels. (2) It is produced in step 1 and consumed in step 2: an intermediate (a catalyst would be consumed first and regenerated later).$v3$, common_point_loss = $v3$Weak: “It is a catalyst because it cancels out of the overall equation.” It skips step 2: intermediates and catalysts both cancel; the order of production and consumption decides.$v3$, practice_bridge = $v3$5.8 and 5.9 write rate laws from such mechanisms, and 5.11 uses the same step order to support identifying a catalyst.$v3$, quick_take = null where subject_key='ap_chemistry' and status='published' and topic_code='5.7' and md5(concat_ws('|',core_idea,what_students_need_to_understand,how_this_becomes_points,answer_move,common_point_loss,practice_bridge,quick_take)) = '67d73a0d96cd712833b3c008be397f4e';
get diagnostics n = row_count; if n <> 1 then raise exception 'guard failed for 5.7'; end if; total := total + n;
update app.topic_explainers set core_idea = $v3$- If every step is irreversible or the first step is slow, the slow (rate-determining) step sets the rate law.
- That step is elementary, so its reactant coefficients give its rate law; the overall equation's coefficients do not.$v3$, what_students_need_to_understand = $v3$Check what the slow step contains:

| Slow-step reactants | Rate law |
| Only species from the overall reaction | write it directly from the step |
| Includes an intermediate | rewrite the intermediate first (5.9) |$v3$, how_this_becomes_points = $v3$1. Identify the slow step.
2. Write rate = k × that step's reactant concentrations, each to its coefficient.
3. Check that no intermediate remains in the law.$v3$, answer_move = $v3$Full credit: (1) Step 1 is slow: A + B → C. (2) Its reactants set the law: rate = k[A][B]. (3) The law contains only A and B, the step's reactants; if either were an intermediate, 5.9 would apply.$v3$, common_point_loss = $v3$Weak: “Use the overall reaction coefficients instead of the slow step.” It breaks step 2: the powers come from the slow elementary step's reactants, not the overall equation.$v3$, practice_bridge = $v3$5.10 reads the slow step off an energy profile as generally the largest barrier.$v3$, quick_take = null where subject_key='ap_chemistry' and status='published' and topic_code='5.8' and md5(concat_ws('|',core_idea,what_students_need_to_understand,how_this_becomes_points,answer_move,common_point_loss,practice_bridge,quick_take)) = '8dc8c9f788ad15d396234faa11e47290';
get diagnostics n = row_count; if n <> 1 then raise exception 'guard failed for 5.8'; end if; total := total + n;
update app.topic_explainers set core_idea = $v3$- Intermediates should not usually appear in the observed rate law.
- A fast reversible step before the slow step gives an equilibrium expression that rewrites the intermediate in terms of earlier reactants.$v3$, what_students_need_to_understand = $v3$Illustrative mechanism (overall A + B → P), in mechanism order:

| Step | Result |
| 1 fast: A ⇌ I | K = [I]/[A], so [I] = K[A] |
| 2 slow: I + B → P | rate = k[I][B] |
| Substitute | rate = kK[A][B] |$v3$, how_this_becomes_points = $v3$1. Write the slow-step rate law.
2. Write the pre-equilibrium expression and solve for the intermediate.
3. Substitute it so the law contains only reactants.$v3$, answer_move = $v3$Full credit: (1) Slow step I + B → P: rate = k[I][B], which contains the intermediate I. (2) Fast step A ⇌ I: K = [I]/[A], so [I] = K[A]. (3) Substituting: rate = kK[A][B], in terms of reactants that can be controlled or measured.$v3$, common_point_loss = $v3$Weak: “No relationship is needed because intermediates can always appear in final rate laws.” It skips step 2: without the equilibrium expression the intermediate stays in the law.$v3$, practice_bridge = $v3$5.10 shows the intermediate as a well between two barriers on an energy profile.$v3$, quick_take = null where subject_key='ap_chemistry' and status='published' and topic_code='5.9' and md5(concat_ws('|',core_idea,what_students_need_to_understand,how_this_becomes_points,answer_move,common_point_loss,practice_bridge,quick_take)) = 'ab959771036a1f71ffff2bb67ec99ef8';
get diagnostics n = row_count; if n <> 1 then raise exception 'guard failed for 5.9'; end if; total := total + n;
update app.topic_explainers set core_idea = $v3$- A multistep profile has one peak (transition state) per elementary step.
- Each well between two peaks is an intermediate.
- Each step's Eₐ runs from that step's starting level up to its peak.$v3$, what_students_need_to_understand = $v3$| Feature | Reading |
| n peaks | n elementary steps, n − 1 intermediates |
| Largest barrier | usually the slowest step |
| Final valley | the products, not an intermediate |
| Reactants to products | overall ΔE, not a step barrier |$v3$, how_this_becomes_points = $v3$1. Count peaks (steps) and the wells between them (intermediates).
2. Measure each step's barrier from its own starting level to its peak.
3. Link the largest barrier (each measured from its own starting level) to the usually slowest step, not the overall ΔE.$v3$, answer_move = $v3$Full credit: (1) Two peaks mean two elementary steps; the valley between them is an intermediate, formed in step 1 and consumed in step 2. (2) Compare the two barriers, each from its own starting level. (3) The larger barrier usually marks the slow step.$v3$, common_point_loss = $v3$Weak: “It is the final product because it is lower than the first peak.” It breaks step 1: the products are the final level; a well between two peaks is an intermediate.$v3$, practice_bridge = $v3$5.8 starts its rate law from the slow step found here (5.9 handles an intermediate in it), and 5.11 shows how a catalyst changes the barriers.$v3$, quick_take = null where subject_key='ap_chemistry' and status='published' and topic_code='5.10' and md5(concat_ws('|',core_idea,what_students_need_to_understand,how_this_becomes_points,answer_move,common_point_loss,practice_bridge,quick_take)) = '9c2e35798fe2ba8874651c7ea7e46ad1';
get diagnostics n = row_count; if n <> 1 then raise exception 'guard failed for 5.10'; end if; total := total + n;
update app.topic_explainers set core_idea = $v3$- A catalyst provides a different pathway and is regenerated, so it is not consumed overall.
- It must increase effective collisions and/or lower the activation energy.$v3$, what_students_need_to_understand = $v3$| Claim | Evidence to cite |
| Catalyst | consumed in one step, regenerated in a later step |
| Intermediate | produced in one step, consumed in a later step |
| "Lowers Eₐ" only | not enough to identify a catalyst |$v3$, how_this_becomes_points = $v3$1. Cite the step where the species is consumed and the later step where it is regenerated.
2. Distinguish it from an intermediate (produced first, consumed later).
3. Connect the alternate pathway to the increased rate.$v3$, answer_move = $v3$Full credit: (1) X is consumed in step 1 and regenerated in step 2. (2) So it is not consumed overall; an intermediate is instead produced first and consumed later. (3) The alternate pathway lowers the barrier or raises effective collisions, so the rate rises.$v3$, common_point_loss = $v3$Weak: “X is a catalyst because catalysts lower activation energy and X is not in the overall reaction.” It skips step 1: no step shows X consumed and then regenerated.$v3$, practice_bridge = $v3$Lowering Eₐ links back to the barrier on the 5.6 profile and the successful-collision count in 5.5.$v3$, quick_take = null where subject_key='ap_chemistry' and status='published' and topic_code='5.11' and md5(concat_ws('|',core_idea,what_students_need_to_understand,how_this_becomes_points,answer_move,common_point_loss,practice_bridge,quick_take)) = '1228f54c3935086730c64af6d41125b3';
get diagnostics n = row_count; if n <> 1 then raise exception 'guard failed for 5.11'; end if; total := total + n;
if total <> 11 then raise exception 'expected 11, got %', total; end if;
end
$mig$;
