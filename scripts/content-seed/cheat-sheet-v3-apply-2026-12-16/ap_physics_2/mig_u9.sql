do $mig$
declare n int; total int := 0;
begin
update app.topic_explainers set core_idea = $v3$- Kelvin temperature is characterized by the atoms' average kinetic energy: K_avg ∝ T, while v_rms ∝ √T.
- Pressure exists throughout the gas, not only at its walls.
- Not expected: the functional form of the Maxwell-Boltzmann distribution. Expected: how its features relate to the gas temperature.$v3$, what_students_need_to_understand = $v3$K_avg ∝ T and K_avg ∝ v_rms², so speed moves by the square root of the temperature factor:

| Kelvin T | K_avg | v_rms | Maxwell-Boltzmann curve |
| × 2 | × 2 | × √2 ≈ 1.41 | peak at a higher speed; flatter, wider, more atoms in the high-speed tail |
| × 4 | × 4 | × 2 | same shift, larger |$v3$, how_this_becomes_points = $v3$1. Find K_avg = (3/2)k_BT with T in kelvin.
2. Scale the speed: K_avg ∝ v_rms², so v_rms changes by the square root of the temperature factor.
3. Describe the Maxwell-Boltzmann curve in words (peak position, spread, high-speed tail); no formula for the distribution is needed.$v3$, answer_move = $v3$Full credit: (1) K_avg = (3/2)(1.38 × 10⁻²³ J/K)(300 K) = 6.21 × 10⁻²¹ J; at 600 K it doubles to 1.24 × 10⁻²⁰ J. (2) K_avg ∝ v_rms², so v_rms rises by √2 ≈ 1.41, not by 2. (3) The Maxwell-Boltzmann peak moves to a higher speed and the curve flattens and widens, with more atoms in the high-speed tail.$v3$, common_point_loss = $v3$Weak: “K_avg = 6.21 × 10⁻²¹ J. At 600 K the energy doubles, so the peak speed doubles too.” It breaks step 2: the speed grows by √2, not 2.$v3$, practice_bridge = $v3$9.4 adds K_avg over all N atoms: U = (3/2)Nk_BT is the whole internal energy of a monatomic ideal gas.$v3$, quick_take = null where subject_key='ap_physics_2' and status='published' and topic_code='9.1' and md5(concat_ws('|',core_idea,what_students_need_to_understand,how_this_becomes_points,answer_move,common_point_loss,practice_bridge,quick_take)) = 'f40b39313f4f9aec142f79fff147d05d';
get diagnostics n = row_count; if n <> 1 then raise exception 'guard failed for 9.1'; end if; total := total + n;
update app.topic_explainers set core_idea = $v3$- Every temperature in an ideal-gas calculation is in kelvin: T(K) = T(°C) + 273.
- Fixed amount of gas: P₁V₁/T₁ = P₂V₂/T₂, valid even when P, V and T all change.
- Amount in moles: use R; amount as a number of atoms: use k_B.$v3$, what_students_need_to_understand = $v3$Holding one variable constant (fixed amount of gas) sets the graph shape:

| Held constant | Relationship | Graph |
| V (rigid container) | P ∝ T | P vs T: straight line; extrapolated to P = 0, it meets absolute zero |
| P | V ∝ T | V vs T: straight line toward 0 K |
| T (an isotherm) | P ∝ 1/V | P vs V: concave-up curve, not a straight line |$v3$, how_this_becomes_points = $v3$1. Convert every temperature to kelvin before substituting.
2. Name what stays constant (the amount of gas, plus V, P or T if one is fixed) and reduce PV = nRT to the matching ratio.
3. Solve, then convert back to °C only if the question asks for it.$v3$, answer_move = $v3$Full credit: (1) T₁ = 27 + 273 = 300 K. (2) Sealed, rigid container: n and V are fixed, so P₁/T₁ = P₂/T₂ and T₂ = (300 K)(3.0 × 10⁵ Pa / 2.0 × 10⁵ Pa) = 450 K. (3) T₂ = 450 − 273 = 177 °C.$v3$, common_point_loss = $v3$Weak: “P₁/T₁ = P₂/T₂, so 2.0 × 10⁵/27 = 3.0 × 10⁵/T₂ and T₂ = 40.5 °C.” It skips step 1: the ratio holds only for kelvin temperatures.$v3$, practice_bridge = $v3$9.4 uses PV = nRT to turn each point of a PV diagram into a temperature, so ΔU = (3/2)nRΔT can be read from the graph.$v3$, quick_take = null where subject_key='ap_physics_2' and status='published' and topic_code='9.2' and md5(concat_ws('|',core_idea,what_students_need_to_understand,how_this_becomes_points,answer_move,common_point_loss,practice_bridge,quick_take)) = '6d25cf5c4e2781e26eb5c58ac65513de';
get diagnostics n = row_count; if n <> 1 then raise exception 'guard failed for 9.2'; end if; total := total + n;
update app.topic_explainers set core_idea = $v3$- Net energy transfer runs spontaneously from the higher-temperature system to the lower one: in a collision, energy is more likely to pass from a higher-energy atom to a lower-energy atom.
- That is a statistical result of many collisions, not a rule for each one.
- Thermal processes: conduction, convection, radiation.$v3$, what_students_need_to_understand = $v3$Hot block A touching cold block B:

| | Before equilibrium | At thermal equilibrium |
| Average kinetic energy per atom | higher in A | equal (same temperature) |
| Collisions at the interface | transfer energy both ways | still transfer energy both ways |
| Net energy transfer | A → B | zero; the atoms keep moving |$v3$, how_this_becomes_points = $v3$1. Compare the temperatures (average kinetic energy per atom) to give the direction of net transfer.
2. Justify it with many random collisions: higher-energy atoms more likely give energy to lower-energy ones.
3. Describe equilibrium: equal temperatures, zero net transfer, atoms still moving and colliding.$v3$, answer_move = $v3$Full credit: (1) A at 80 °C has a higher average kinetic energy per atom than B at 20 °C, so net energy goes A → B. (2) At the interface, a higher-energy atom is more likely to give energy to a lower-energy atom; over billions of collisions the net flow is A → B. (3) At the common temperature, collisions still move energy both ways, but the net transfer is zero; the atoms do not stop.$v3$, common_point_loss = $v3$Weak: “Heat rises from the hot block to the cold block, and once they match, the atoms stop moving.” It skips step 2 (no collision reasoning) and breaks step 3 (motion never stops).$v3$, practice_bridge = $v3$9.5 puts numbers on this flow: for two objects exchanging energy only with each other, energy lost by the hotter one equals energy gained by the cooler one, which fixes the common final temperature.$v3$, quick_take = null where subject_key='ap_physics_2' and status='published' and topic_code='9.3' and md5(concat_ws('|',core_idea,what_students_need_to_understand,how_this_becomes_points,answer_move,common_point_loss,practice_bridge,quick_take)) = 'fec9f2788d4d6f2c9b1796538799b6e7';
get diagnostics n = row_count; if n <> 1 then raise exception 'guard failed for 9.3'; end if; total := total + n;
update app.topic_explainers set core_idea = $v3$- W is work done ON the gas. For a constant (or average) external pressure, W = −PΔV: a compression (ΔV < 0) gives W > 0, an expansion W < 0.
- Otherwise |W| = area under the P-V curve, with the sign from compression or expansion.
- Monatomic ideal gas: no internal potential energy, so ΔU = (3/2)nRΔT; U changes only when T does.$v3$, what_students_need_to_understand = $v3$Each special process simplifies ΔU = Q + W:

| Process | What is zero | First law becomes |
| Isovolumetric | W = 0 | ΔU = Q |
| Isothermal (ideal gas) | ΔU = 0 | Q = −W |
| Adiabatic | Q = 0 | ΔU = W |
| Isobaric | none | W = −PΔV, then ΔU = Q + W |$v3$, how_this_becomes_points = $v3$1. Write ΔV = V_f − V_i with its sign, then W = −PΔV for the constant external pressure (or ± the P-V area).
2. Give Q its sign: + for energy into the gas, − for energy out.
3. Add: ΔU = Q + W, and state whether the internal energy rises or falls.$v3$, answer_move = $v3$Full credit: (1) Constant external pressure; ΔV = 0.025 m³ − 0.040 m³ = −0.015 m³, so W = −(1.5 × 10⁵ Pa)(−0.015 m³) = +2250 J. (2) 900 J leaves as heat: Q = −900 J. (3) ΔU = −900 J + 2250 J = +1350 J: the internal energy rises even though the gas released heat, because the work done on it exceeds the energy lost.$v3$, common_point_loss = $v3$Weak: “W = −(1.5 × 10⁵ Pa)(0.015 m³) = −2250 J, so ΔU = −900 J − 2250 J = −3150 J.” It breaks step 1: a compression has ΔV = −0.015 m³, so W on the gas is positive.$v3$, practice_bridge = $v3$9.6 adds what the first law leaves open: energy conservation allows either direction, and the second law decides which way an isolated system's processes run.$v3$, quick_take = null where subject_key='ap_physics_2' and status='published' and topic_code='9.4' and md5(concat_ws('|',core_idea,what_students_need_to_understand,how_this_becomes_points,answer_move,common_point_loss,practice_bridge,quick_take)) = 'a10f61c1e5bebdfaa540eb86c0cd1cb3';
get diagnostics n = row_count; if n <> 1 then raise exception 'guard failed for 9.4'; end if; total := total + n;
update app.topic_explainers set core_idea = $v3$- Specific heat c is modeled as independent of temperature: one value across the whole ΔT.
- c and thermal conductivity k are intrinsic to the material (set by its atomic arrangement and interactions), not by the object's size.
- In Q/Δt = kAΔT/L, k is thermal conductivity, not the Coulomb constant.$v3$, what_students_need_to_understand = $v3$Mixing two objects in an insulated container (no phase change): the final temperature is the heat-capacity-weighted average, T = (m₁c₁T₁ + m₂c₂T₂)/(m₁c₁ + m₂c₂), so it sits nearer the object with the larger mc.

| Change, all else equal | Conduction rate Q/Δt |
| Area A doubled | × 2 |
| Thickness L doubled | × ½ |
| ΔT across the material doubled | × 2 |$v3$, how_this_becomes_points = $v3$1. Insulated system: set energy lost by the warmer object equal to energy gained by the cooler one, each as mcΔT with a positive temperature change.
2. Substitute and solve for the final temperature algebraically.
3. Check it lies between the starting temperatures, nearer the object with the larger mc.$v3$, answer_move = $v3$Full credit: (1) (0.50 kg)(450 J/(kg·°C))(90 − T) = (0.30 kg)(4186 J/(kg·°C))(T − 20). (2) 225(90 − T) = 1255.8(T − 20), so 45366 = 1480.8T and T ≈ 30.6 °C. (3) 30.6 °C is between 20 °C and 90 °C and near the water's start, because the water's heat capacity mc (1255.8 J/°C) is larger than the metal's (225 J/°C).$v3$, common_point_loss = $v3$Weak: “The final temperature is the average of the two: (90 + 20)/2 = 55 °C.” It skips step 1: masses and specific heats never enter.$v3$, practice_bridge = $v3$15.4 quantifies radiation, the third thermal process: the power an ideal blackbody emits, P = AσT⁴, depends on its kelvin temperature.$v3$, quick_take = null where subject_key='ap_physics_2' and status='published' and topic_code='9.5' and md5(concat_ws('|',core_idea,what_students_need_to_understand,how_this_becomes_points,answer_move,common_point_loss,practice_bridge,quick_take)) = 'd53bad9795ab0d8daa2b209c9d7774df';
get diagnostics n = row_count; if n <> 1 then raise exception 'guard failed for 9.5'; end if; total := total + n;
update app.topic_explainers set core_idea = $v3$- Entropy: qualitatively, the tendency of energy to spread; a state function, maximum at thermodynamic equilibrium.
- Second law: the total entropy of an isolated system never decreases; it stays constant only if every process is reversible.
- Only qualitative treatment of the second law is in scope.$v3$, what_students_need_to_understand = $v3$Whether entropy can fall depends on the system chosen:

| System | Its entropy |
| Isolated (coffee plus room, approximately) | never decreases; rises in a spontaneous, irreversible process |
| Closed, energy leaving (the coffee alone, cooling) | can decrease |
| Closed, energy entering (the room, warming) | can increase |$v3$, how_this_becomes_points = $v3$1. Name the system and say whether energy can cross its boundary (closed) or not (isolated).
2. For a closed part, use the energy flow: its entropy can fall when energy leaves.
3. For the isolated whole, argue in words: energy spreads from hotter to colder, so total entropy rises.$v3$, answer_move = $v3$Full credit: (1) The coffee alone is not isolated (thermal energy leaves it); coffee plus room is approximately isolated. (2) The coffee's entropy decreases as it cools. (3) Total entropy increases: energy spreads from the hotter coffee into the cooler room, and the same energy raises the cooler room's entropy more than it lowers the coffee's. The second law constrains only the isolated whole.$v3$, common_point_loss = $v3$Weak: “The second law says entropy never decreases, so the coffee's entropy and the room's entropy both increase.” It skips step 1: the coffee alone is not an isolated system.$v3$, practice_bridge = $v3$9.3 gives the mechanism behind this: hot-to-cold net transfer is the most probable outcome of many random collisions, the same energy spreading that entropy describes.$v3$, quick_take = null where subject_key='ap_physics_2' and status='published' and topic_code='9.6' and md5(concat_ws('|',core_idea,what_students_need_to_understand,how_this_becomes_points,answer_move,common_point_loss,practice_bridge,quick_take)) = 'b44f9273138805ca4d307404d85e4c6f';
get diagnostics n = row_count; if n <> 1 then raise exception 'guard failed for 9.6'; end if; total := total + n;
if total <> 6 then raise exception 'expected 6, got %', total; end if;
end
$mig$;
