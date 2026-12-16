do $mig$
declare n int; total int := 0;
begin
update app.topic_explainers set core_idea = $v3$- Kw = [H₃O⁺][OH⁻] = 1.0×10⁻¹⁴ at 25°C.
- pH = −log[H₃O⁺]; pOH = −log[OH⁻].
- pH + pOH = 14 (pKw) holds at 25°C.
- H⁺(aq) and H₃O⁺(aq) are interchangeable; H₃O⁺ is preferred.$v3$, what_students_need_to_understand = $v3$Neutral means [H₃O⁺] = [OH⁻], not pH 7:

| Temperature | Neutral pH |
| 25°C | 7.0 |
| Other | Not 7.0 (Kw changes) |$v3$, how_this_becomes_points = $v3$1. Identify which of [H₃O⁺], [OH⁻], pH or pOH the prompt gives.
2. Check the temperature, then convert: at 25°C, pH + pOH = 14.00.$v3$, answer_move = $v3$Full credit: (1) The given quantity is pOH = 3.00. (2) At 25°C, pH = 14.00 − 3.00 = 11.00.$v3$, common_point_loss = $v3$Weak: “At 25°C, pOH is 3.00, so pH is 3.00 because pOH and pH are the same scale.” It skips step 2: pH and pOH are linked by pH + pOH = 14.00, not equal.$v3$, practice_bridge = $v3$Every later pH in Unit 8 starts from these relationships; 8.2 and 8.3 differ in how [H₃O⁺] or [OH⁻] is found.$v3$, quick_take = null where subject_key='ap_chemistry' and status='published' and topic_code='8.1' and md5(concat_ws('|',core_idea,what_students_need_to_understand,how_this_becomes_points,answer_move,common_point_loss,practice_bridge,quick_take)) = 'fbd4d622cc0780b0a63b4ff0ae8fdea8';
get diagnostics n = row_count; if n <> 1 then raise exception 'guard failed for 8.1'; end if; total := total + n;
update app.topic_explainers set core_idea = $v3$- Strong acids (HCl, HBr, HI, HClO₄, H₂SO₄, HNO₃) fully ionize, so treat [H₃O⁺] = initial acid concentration (a convention; H₂SO₄'s second ionization is only partial).
- Strong bases (Group I hydroxides and Group II hydroxides such as Ca(OH)₂) fully dissociate as far as they dissolve.$v3$, what_students_need_to_understand = $v3$Strong base, [OH⁻] from the dissolved hydroxide concentration:

| Hydroxide | [OH⁻] |
| Group I (e.g. NaOH) | 1 × initial |
| Group II (e.g. Ca(OH)₂) | 2 × initial |$v3$, how_this_becomes_points = $v3$1. Use full dissociation to get [H₃O⁺] or [OH⁻].
2. Take −log to get pH (acid) or pOH (base).
3. Convert if the prompt asks for the other (25°C: pH + pOH = 14.00); report the requested one.$v3$, answer_move = $v3$Full credit: (1) NaOH is a Group I hydroxide, so [OH⁻] = 0.010 M. (2) pOH = −log(0.010) = 2.00. (3) At 25°C, pH = 14.00 − 2.00 = 12.00.$v3$, common_point_loss = $v3$Weak: “pH is 2.00 because that came from the concentration” (0.010 M NaOH). It skips step 3: −log(0.010) = 2.00 is pOH, not pH.$v3$, practice_bridge = $v3$Topic 8.3 drops the full-dissociation step: a weak acid or base needs an equilibrium instead.$v3$, quick_take = null where subject_key='ap_chemistry' and status='published' and topic_code='8.2' and md5(concat_ws('|',core_idea,what_students_need_to_understand,how_this_becomes_points,answer_move,common_point_loss,practice_bridge,quick_take)) = '4a755bf72ba586de0bf67d52978de13f';
get diagnostics n = row_count; if n <> 1 then raise exception 'guard failed for 8.2'; end if; total := total + n;
update app.topic_explainers set core_idea = $v3$- HA + H₂O ⇌ H₃O⁺ + A⁻; Ka = [H₃O⁺][A⁻]/[HA].
- B + H₂O ⇌ HB⁺ + OH⁻; Kb = [OH⁻][HB⁺]/[B].
- Conjugate pair: Ka × Kb = Kw; pKa + pKb = pKw.$v3$, what_students_need_to_understand = $v3$Weak acid, initial versus equilibrium (typically):

| Quantity | Value |
| [H₃O⁺] | Much less than the initial concentration |
| HA | Most stays un-ionized |
| Percent ionization | Ionized amount ÷ initial amount × 100 |$v3$, how_this_becomes_points = $v3$1. Write the ionization equation.
2. Build the expression: products over reactants.
3. Find [H₃O⁺] or [OH⁻] from that equilibrium, not from the initial concentration.$v3$, answer_move = $v3$Full credit: (1) HA + H₂O ⇌ H₃O⁺ + A⁻. (2) Ka = [H₃O⁺][A⁻]/[HA]. (3) No: the acid partially ionizes, so [H₃O⁺] is below 0.10 M and must be found from Ka.$v3$, common_point_loss = $v3$Weak: “Yes, [H₃O⁺] is 0.10 M; acids produce the same concentration of H₃O⁺.” It skips step 3: a weak acid only partly ionizes.$v3$, practice_bridge = $v3$Topic 8.9 rearranges the Ka expression into the Henderson-Hasselbalch equation, relating pH to pKa and [A⁻]/[HA].$v3$, quick_take = null where subject_key='ap_chemistry' and status='published' and topic_code='8.3' and md5(concat_ws('|',core_idea,what_students_need_to_understand,how_this_becomes_points,answer_move,common_point_loss,practice_bridge,quick_take)) = '0f5a9c056dd88fdfa6b360d5458186b4';
get diagnostics n = row_count; if n <> 1 then raise exception 'guard failed for 8.3'; end if; total := total + n;
update app.topic_explainers set core_idea = $v3$- Strong acid + strong base: H⁺ + OH⁻ → H₂O, quantitatively.
- Weak acid + strong base: HA + OH⁻ → A⁻ + H₂O, to completion.
- Weak acid + weak base: HA + B ⇌ A⁻ + HB⁺, to equilibrium.$v3$, what_students_need_to_understand = $v3$After a weak acid reacts with a strong base (weak base with strong acid mirrors it):

| What remains | pH from |
| Excess strong reagent | Excess moles ÷ total volume |
| HA and A⁻ both | Henderson-Hasselbalch (buffer) |
| Equimolar | Conjugate-species equilibrium |$v3$, how_this_becomes_points = $v3$1. Mole table: with a strong acid or base present, react the limiting reagent completely.
2. Identify the species that remain.
3. Choose the pH method that fits those species.$v3$, answer_move = $v3$Full credit: (1) The strong base reacts completely with the weak acid: HA + OH⁻ → A⁻ + H₂O. (2) HA remains in excess, together with A⁻. (3) Appreciable HA and A⁻ means a buffer forms, so pH comes from Henderson-Hasselbalch.$v3$, common_point_loss = $v3$Weak: “A neutral solution because acid and base reacted.” It skips step 2: weak acid and its conjugate base both remain.$v3$, practice_bridge = $v3$Topic 8.5 titration curves pass through these same cases: buffer region, equivalence point, excess titrant.$v3$, quick_take = null where subject_key='ap_chemistry' and status='published' and topic_code='8.4' and md5(concat_ws('|',core_idea,what_students_need_to_understand,how_this_becomes_points,answer_move,common_point_loss,practice_bridge,quick_take)) = '92b743e698e761613e5edfc30534ce06';
get diagnostics n = row_count; if n <> 1 then raise exception 'guard failed for 8.4'; end if; total := total + n;
update app.topic_explainers set core_idea = $v3$- Curve: pH (vertical) versus titrant volume (horizontal).
- Equivalence (monoprotic): moles titrant = moles analyte.
- Half-equivalence (weak): [HA] = [A⁻] (weak base: [B] = [HB⁺]), so pH = pKa.
- Not tested: computing each species' concentration along a polyprotic titration curve.$v3$, what_students_need_to_understand = $v3$pH at the equivalence point:

| Titration | pH |
| Strong acid–strong base | Neutral |
| Weak acid–strong base | Basic (A⁻ reacts with water) |
| Weak base–strong acid | Acidic (HB⁺ reacts with water) |$v3$, how_this_becomes_points = $v3$1. Read the equivalence volume (moles titrant = moles analyte).
2. Halve that volume for a weak acid or base.
3. Read the pH there: it equals pKa (of HB⁺ for a weak base).$v3$, answer_move = $v3$Full credit: (1) Equivalence is at 20.0 mL. (2) Half-equivalence is 20.0 ÷ 2 = 10.0 mL. (3) There [HA] = [A⁻], so pH = pKa.$v3$, common_point_loss = $v3$Weak: “pKa is read at 20.0 mL because that is the equivalence point.” It skips step 2: pKa is read at half the equivalence volume.$v3$, practice_bridge = $v3$Topic 8.7 matches an indicator's pKa to the equivalence-point pH read from this curve.$v3$, quick_take = null where subject_key='ap_chemistry' and status='published' and topic_code='8.5' and md5(concat_ws('|',core_idea,what_students_need_to_understand,how_this_becomes_points,answer_move,common_point_loss,practice_bridge,quick_take)) = 'f91af40ac0537a5df973fa9c1565ffa2';
get diagnostics n = row_count; if n <> 1 then raise exception 'guard failed for 8.5'; end if; total := total + n;
update app.topic_explainers set core_idea = $v3$- Strong acids have very weak conjugate bases; strong bases have very weak conjugate acids.
- Conjugate-base stabilizers: electronegativity, inductive effects, resonance.
- Common weak acids: carboxylic acids. Common weak bases: nitrogen bases (e.g. NH₃), carboxylates.$v3$, what_students_need_to_understand = $v3$Acid strength follows conjugate-base stability, other things equal:

| Conjugate base | Acid |
| More stabilized | Proton loss easier: stronger |
| Less stabilized | Proton loss harder: weaker |$v3$, how_this_becomes_points = $v3$1. Name the conjugate base of the acid.
2. Identify what stabilizes it: electronegativity, inductive effect or resonance.
3. Link: more stable conjugate base, more favorable proton loss, stronger acid.$v3$, answer_move = $v3$Full credit: (1) Look at the conjugate base left after proton loss. (2) Resonance spreads its negative charge, stabilizing it. (3) Proton loss is then more favorable, so the acid is stronger.$v3$, common_point_loss = $v3$Weak: “Resonance makes the acid stronger because the acid has more bonds.” It skips steps 1 and 2: resonance acts on the conjugate base, not on the acid's bond count.$v3$, practice_bridge = $v3$Topic 8.7 uses the pKa this strength sets to predict which form dominates at a given pH.$v3$, quick_take = null where subject_key='ap_chemistry' and status='published' and topic_code='8.6' and md5(concat_ws('|',core_idea,what_students_need_to_understand,how_this_becomes_points,answer_move,common_point_loss,practice_bridge,quick_take)) = '2f4299519c4a7241eee6d5434caf5ecb';
get diagnostics n = row_count; if n <> 1 then raise exception 'guard failed for 8.6'; end if; total := total + n;
update app.topic_explainers set core_idea = $v3$- pH < pKa: acid form (HA) has the higher concentration.
- pH > pKa: base form (A⁻) has the higher concentration.
- pH = pKa: [HA] = [A⁻].$v3$, what_students_need_to_understand = $v3$Indicator for a titration:

| Indicator property | Link |
| Color differs between protonated and deprotonated forms | Color tracks pH relative to its pKa |
| Accurate endpoint | pKa close to the equivalence-point pH |$v3$, how_this_becomes_points = $v3$1. Compare the solution pH with the pKa.
2. Name the dominant form: acid form below pKa, base form above.$v3$, answer_move = $v3$Full credit: (1) pH is greater than pKa. (2) Above pKa the base form dominates: conditions are less proton-rich than at the pKa.$v3$, common_point_loss = $v3$Weak: “pH is above pKa, so the acid form dominates because there is more pH available.” It breaks step 2: above pKa the base form dominates.$v3$, practice_bridge = $v3$Topic 8.9 turns this comparison into a number, the ratio [A⁻]/[HA].$v3$, quick_take = null where subject_key='ap_chemistry' and status='published' and topic_code='8.7' and md5(concat_ws('|',core_idea,what_students_need_to_understand,how_this_becomes_points,answer_move,common_point_loss,practice_bridge,quick_take)) = 'ac2519f574e25f868832e9e15c15b916';
get diagnostics n = row_count; if n <> 1 then raise exception 'guard failed for 8.7'; end if; total := total + n;
update app.topic_explainers set core_idea = $v3$- Buffer: large concentrations of both members of a conjugate pair, HA and A⁻.
- Added base reacts with HA: HA + OH⁻ → A⁻ + H₂O.
- Added acid reacts with A⁻: A⁻ + H⁺ → HA.$v3$, what_students_need_to_understand = $v3$Why the pH barely moves:

- Each reaction converts one member into the other, so [A⁻]/[HA] changes only slightly.
- Large amounts relative to the stress keep the ratio, and the pH, nearly constant.$v3$, how_this_becomes_points = $v3$1. Name the conjugate acid and conjugate base present.
2. State which one reacts with the added stress.
3. Give the product and why the pH change is small.$v3$, answer_move = $v3$Full credit: (1) HA is the conjugate acid and A⁻ the conjugate base. (2) Added H⁺ reacts with A⁻: A⁻ + H⁺ → HA. (3) A⁻ is converted to HA, so the ratio and pH change little.$v3$, common_point_loss = $v3$Weak: “HA resists added acid by reacting with it.” It skips step 2: the acid member HA neutralizes added base; added acid reacts with A⁻.$v3$, practice_bridge = $v3$Topic 8.9 puts a number on the ratio this mechanism barely changes; 8.10 asks how much stress it can take.$v3$, quick_take = null where subject_key='ap_chemistry' and status='published' and topic_code='8.8' and md5(concat_ws('|',core_idea,what_students_need_to_understand,how_this_becomes_points,answer_move,common_point_loss,practice_bridge,quick_take)) = '8b6a3ecdda65b6aa88450bcb7430628f';
get diagnostics n = row_count; if n <> 1 then raise exception 'guard failed for 8.8'; end if; total := total + n;
update app.topic_explainers set core_idea = $v3$- pH = pKa + log([A⁻]/[HA]).
- pH = pKa when [A⁻] = [HA].
- Not tested: derivation of the equation; computing the pH change after acid or base is added to a buffer.$v3$, what_students_need_to_understand = $v3$pH compared with pKa:

| pH vs pKa | [A⁻]/[HA] |
| Above | Greater than 1 (base form exceeds acid form) |
| Equal | 1 |
| Below | Less than 1 (acid form exceeds base form) |$v3$, how_this_becomes_points = $v3$1. Substitute pH and pKa: log([A⁻]/[HA]) = pH − pKa.
2. Raise 10 to that power: [A⁻]/[HA] = 10 to the power (pH − pKa); log base 10, no sign flip.$v3$, answer_move = $v3$Full credit: (1) log([A⁻]/[HA]) = pH − pKa = 1.00. (2) [A⁻]/[HA] = 10¹·⁰⁰ = 10.$v3$, common_point_loss = $v3$Weak: “[A⁻]/[HA] = 0.10, because the acid is stronger.” It breaks step 2: the sign is flipped; pH above pKa gives a ratio above 1.$v3$, practice_bridge = $v3$Topic 8.4 uses this equation whenever a weak acid and its conjugate base both remain after a reaction.$v3$, quick_take = null where subject_key='ap_chemistry' and status='published' and topic_code='8.9' and md5(concat_ws('|',core_idea,what_students_need_to_understand,how_this_becomes_points,answer_move,common_point_loss,practice_bridge,quick_take)) = 'cb6d175e798d84dd5e3638cbd0d4ec33';
get diagnostics n = row_count; if n <> 1 then raise exception 'guard failed for 8.9'; end if; total := total + n;
update app.topic_explainers set core_idea = $v3$- Capacity: how much added acid or base the buffer can neutralize.
- The ratio [A⁻]/[HA] sets pH.
- The amounts of HA and A⁻ set capacity.$v3$, what_students_need_to_understand = $v3$Buffer changes:

| Change | Effect |
| Both components ×10, ratio constant | pH same; capacity larger |
| More HA than A⁻ | Greater capacity for added base |
| More A⁻ than HA | Greater capacity for added acid |$v3$, how_this_becomes_points = $v3$1. Compare the ratios: the same ratio gives the same pH.
2. Compare the amounts of HA and A⁻: more of both means greater capacity.$v3$, answer_move = $v3$Full credit: (1) Same [A⁻]/[HA] ratio, so the same pH. (2) The buffer ten times more concentrated has more HA and A⁻ available to neutralize added acid or base, so greater capacity.$v3$, common_point_loss = $v3$Weak: “They have the same capacity because their pH is the same.” It skips step 2: equal pH comes from the ratio, but capacity depends on the amounts.$v3$, practice_bridge = $v3$Pair with 8.8: the mechanism says which component answers each stress; capacity says how much of it is available.$v3$, quick_take = null where subject_key='ap_chemistry' and status='published' and topic_code='8.10' and md5(concat_ws('|',core_idea,what_students_need_to_understand,how_this_becomes_points,answer_move,common_point_loss,practice_bridge,quick_take)) = '76b2939cb0ec470604dd5b86bc2d7607';
get diagnostics n = row_count; if n <> 1 then raise exception 'guard failed for 8.10'; end if; total := total + n;
update app.topic_explainers set core_idea = $v3$- Solubility is pH-sensitive when a salt's ion is a weak acid, a weak base or hydroxide.
- Reasoning is qualitative, using Le Châtelier.
- Not tested: computing solubility as a function of pH.$v3$, what_students_need_to_understand = $v3$pH-sensitive salts:

| Salt contains | Effect of added acid (H⁺) |
| Basic anion or OH⁻ | H⁺ consumes it: solubility increases |
| Weak-acid or weak-base ion | Depends: does H⁺ or OH⁻ remove that ion? |$v3$, how_this_becomes_points = $v3$1. Write the dissolution equation.
2. Decide whether H⁺ or OH⁻ removes one dissolved ion.
3. If so, Q falls below Ksp and more solid dissolves.$v3$, answer_move = $v3$Full credit: (1) Metal hydroxide ⇌ metal ion + OH⁻. (2) H⁺ reacts with OH⁻, lowering [OH⁻]. (3) Q falls below Ksp, so more solid dissolves to restore Ksp.$v3$, common_point_loss = $v3$Weak: “Acid directly breaks the solid apart by force.” It skips steps 2 and 3: the mechanism is H⁺ removing an ion, not force.$v3$, practice_bridge = $v3$This is the same Q-versus-Ksp shift used in other solubility problems, with pH as the stress.$v3$, quick_take = null where subject_key='ap_chemistry' and status='published' and topic_code='8.11' and md5(concat_ws('|',core_idea,what_students_need_to_understand,how_this_becomes_points,answer_move,common_point_loss,practice_bridge,quick_take)) = '6a2bd34c75b73bb683d411a089710645';
get diagnostics n = row_count; if n <> 1 then raise exception 'guard failed for 8.11'; end if; total := total + n;
if total <> 11 then raise exception 'expected 11, got %', total; end if;
end
$mig$;
