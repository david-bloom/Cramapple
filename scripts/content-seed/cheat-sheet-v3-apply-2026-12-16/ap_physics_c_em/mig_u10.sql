do $mig$
declare n int; total int := 0;
begin
update app.topic_explainers set core_idea = $v3$- Electrostatic equilibrium: E = 0 inside the conductor; excess charge sits on its surface.
- The whole conductor is one equipotential; E just outside is perpendicular to the surface.
- Isolated irregular conductor: σ is not uniform; it is greater at points and edges than on flat or gently curved regions.
- Tested in words; no formula is given.$v3$, what_students_need_to_understand = $v3$| Fact | Why it holds in equilibrium |
| E = 0 inside | free charges would move in any interior field, so they rearrange until it is zero |
| E ⊥ surface just outside | a component along the surface would push surface charge along it |
| E just outside, compared | larger where σ is larger, so strongest at the sharpest points |$v3$, how_this_becomes_points = $v3$1. Name the most sharply curved region and compare σ there with gently curved or flat regions.
2. State the field inside the conductor: zero everywhere, at that region too.
3. State the field just outside: perpendicular to the surface, stronger where σ is greater.$v3$, answer_move = $v3$Full credit: (1) The needle tip is the most sharply curved region, so its σ is much greater than on the smooth spherical part; the charge is not uniform. (2) Just inside the surface E = 0, near the tip too, because the conductor is in electrostatic equilibrium. (3) Just outside, E is perpendicular to the surface everywhere and is strongest near the tip, where σ is greatest.$v3$, common_point_loss = $v3$Weak: “One connected conductor with +8 nC, so the charge spreads evenly and σ and the outside field are the same everywhere, tip included.” It skips step 1: it never compares curvature, so it treats σ as uniform.$v3$, practice_bridge = $v3$10.2 uses the equipotential fact: conductors joined by a wire end at one shared potential, and that condition sets how their charge splits.$v3$, quick_take = null where subject_key='ap_physics_c_em' and status='published' and topic_code='10.1' and md5(concat_ws('|',core_idea,what_students_need_to_understand,how_this_becomes_points,answer_move,common_point_loss,practice_bridge,quick_take)) = '421c3f6e9de777d22b97c56157d456d0';
get diagnostics n = row_count; if n <> 1 then raise exception 'guard failed for 10.1'; end if; total := total + n;
update app.topic_explainers set core_idea = $v3$- Conductors joined by a wire: charge moves until both are at the same potential.
- Total charge is conserved: the final charges add to the initial total.
- Equal final potential is not equal final charge.
- Spheres far enough apart to treat as isolated: each has V = kQ/R, with its own radius.$v3$, what_students_need_to_understand = $v3$- Equal potential kQ_A/R_A = kQ_B/R_B gives Q_A/Q_B = R_A/R_B: the larger sphere holds more charge (in magnitude) at the same potential.
- Then σ = Q/(4πR²) ∝ 1/R: the smaller sphere ends with the larger |σ|, the 10.1 sharp-curvature pattern.$v3$, how_this_becomes_points = $v3$1. Write charge conservation: the final charges add to the initial total.
2. Write equal final potential with each conductor's own potential and radius: kQ_A/R_A = kQ_B/R_B.
3. Solve the two equations together for each final charge.$v3$, answer_move = $v3$Full credit: (1) Q_A + Q_B = 6 nC. (2) kQ_A/(0.05 m) = kQ_B/(0.15 m), so Q_B = 3Q_A. (3) Q_A + 3Q_A = 6 nC, so Q_A = 1.5 nC and Q_B = 4.5 nC: the larger sphere holds three times the charge at the same potential.$v3$, common_point_loss = $v3$Weak: “The wire shares the +6 nC, so each sphere ends with 3 nC.” It skips step 2: with no equal-potential equation, the equal split is assumed, not derived.$v3$, practice_bridge = $v3$10.3 makes charge per unit potential difference a property of geometry: capacitance C = Q/ΔV for a pair of conductors.$v3$, quick_take = null where subject_key='ap_physics_c_em' and status='published' and topic_code='10.2' and md5(concat_ws('|',core_idea,what_students_need_to_understand,how_this_becomes_points,answer_move,common_point_loss,practice_bridge,quick_take)) = '99a60067e96d76bea3306d7a13082b47';
get diagnostics n = row_count; if n <> 1 then raise exception 'guard failed for 10.2'; end if; total := total + n;
update app.topic_explainers set core_idea = $v3$- The CED “only expects the quantitative analysis and description of parallel-plate capacitors, concentric spherical capacitors, and coaxial cylindrical capacitors”.
- C = κε₀A/d: flat, evenly spaced plates only, edges ignored.
- Other allowed geometries: ΔV from their own field, then C = Q/ΔV.
- Coaxial (length L, filled with κ): C = 2πκε₀L/ln(R₂/R₁).$v3$, what_students_need_to_understand = $v3$E in the gap from Gauss's law, then the magnitude ΔV = ∫ from R₁ to R₂ of E dr (vacuum gap, edge and end effects ignored):

| Geometry | E in the gap | ΔV |
| Parallel plates | σ/ε₀, uniform | Qd/(ε₀A) |
| Coaxial, λ = Q/L | λ/(2πε₀r) | (λ/(2πε₀)) ln(R₂/R₁) |
| Concentric spheres | kQ/r² | kQ(1/R₁ − 1/R₂) |$v3$, how_this_becomes_points = $v3$1. Name the geometry and write its own ΔV from the field between the conductors.
2. Write C = Q/ΔV with that ΔV, symbolically.
3. Substitute the given values and evaluate, with units.$v3$, answer_move = $v3$Full credit: (1) Coaxial: with λ = Q/L on the inner conductor, ΔV = (λ/(2πκε₀)) ln(R₂/R₁). (2) C = Q/ΔV = 2πκε₀L/ln(R₂/R₁). (3) C = 2π(2.5)(8.85 × 10⁻¹² F/m)(0.3 m)/ln(0.02/0.005) = (4.17 × 10⁻¹¹ F)/1.386 = 3.01 × 10⁻¹¹ F, about 30.1 pF.$v3$, common_point_loss = $v3$Weak: “Unroll the cylinders: C = κε₀(2πR₂L − 2πR₁L)/(R₂ − R₁) = 4.17 × 10⁻¹¹ F.” It skips step 1: it forces the parallel-plate formula onto a coaxial capacitor instead of using the coaxial ΔV.$v3$, practice_bridge = $v3$10.4 fills the gap with a dielectric: C rises by the factor κ, and whether Q or ΔV stays fixed then decides how U_C = ½QΔV changes.$v3$, quick_take = null where subject_key='ap_physics_c_em' and status='published' and topic_code='10.3' and md5(concat_ws('|',core_idea,what_students_need_to_understand,how_this_becomes_points,answer_move,common_point_loss,practice_bridge,quick_take)) = '940d92d2bae89a170fcaf6aada03cf2f';
get diagnostics n = row_count; if n <> 1 then raise exception 'guard failed for 10.3'; end if; total := total + n;
update app.topic_explainers set core_idea = $v3$- An external field polarizes a dielectric; the induced dipoles' field opposes the applied field, so for the same free charge the field inside is smaller.
- A dielectric adds no free charge to the plates.
- Needed: this mechanism and the κ relations, no molecular-dipole derivation.
- Disconnected capacitor: Q fixed. Still connected to a battery: ΔV fixed.$v3$, what_students_need_to_understand = $v3$Fill the gap with dielectric κ (starting values C₀, Q₀, ΔV₀, U₀):

| Quantity | Disconnected (Q fixed) | Connected (ΔV fixed) |
| C | κC₀ | κC₀ |
| ΔV | ΔV₀/κ | ΔV₀ |
| Q | Q₀ | κQ₀ |
| U_C = ½QΔV | U₀/κ, falls | κU₀, rises |$v3$, how_this_becomes_points = $v3$1. Decide what is fixed: Q if the capacitor is disconnected, ΔV if it stays connected.
2. Find C = κC₀, then the changed quantity from C = Q/ΔV.
3. Compute U_C = ½QΔV from the new values and compare it with the starting energy.$v3$, answer_move = $v3$Full credit: (1) Disconnected, so Q stays 4 nC. (2) C₀ = 4 nC/8 V = 0.5 nF, C = 4 × 0.5 nF = 2 nF, so ΔV = 4 nC/2 nF = 2 V. (3) U = ½(4 × 10⁻⁹ C)(2 V) = 4 × 10⁻⁹ J, against U₀ = ½(4 × 10⁻⁹ C)(8 V) = 1.6 × 10⁻⁸ J: the energy falls to a quarter.$v3$, common_point_loss = $v3$Weak: “C = κC₀ = 2 nF, so U = ½(2 × 10⁻⁹ F)(8 V)² = 6.4 × 10⁻⁸ J: the energy rises.” It skips step 1: the capacitor was disconnected, so Q is fixed and ΔV is no longer 8 V.$v3$, practice_bridge = $v3$Back in 10.3, a dielectric filling a coaxial or spherical gap scales C by the same κ, as the coaxial result 2πκε₀L/ln(R₂/R₁) shows.$v3$, quick_take = null where subject_key='ap_physics_c_em' and status='published' and topic_code='10.4' and md5(concat_ws('|',core_idea,what_students_need_to_understand,how_this_becomes_points,answer_move,common_point_loss,practice_bridge,quick_take)) = 'ae7ce58e61a03b2ff894b50c444a2ee8';
get diagnostics n = row_count; if n <> 1 then raise exception 'guard failed for 10.4'; end if; total := total + n;
if total <> 4 then raise exception 'expected 4, got %', total; end if;
end
$mig$;
