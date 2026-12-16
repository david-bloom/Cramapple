do $mig$
declare n int; total int := 0;
begin
update app.topic_explainers set core_idea = $v3$- SHM is a special case of periodic motion: repeating alone does not make it SHM.
- Equilibrium: where the net force is zero; x is the displacement from it.
- SHM condition: the restoring force points opposite x with magnitude proportional to x: m d²x/dt² = −kx, so d²x/dt² = −ω²x.$v3$, what_students_need_to_understand = $v3$Restoring is necessary, not sufficient:

| Net force or torque | Restoring? | SHM? |
| F = −kx | yes | yes: linear in x |
| F ∝ −x³ | yes | no: not proportional to x |
| τ = −mgd sin θ | yes | only for small θ, where sin θ ≈ θ |$v3$, how_this_becomes_points = $v3$1. Define the coordinate as displacement from equilibrium, where the net force is zero.
2. Write the net force (or torque) in terms of that displacement, keeping the sign.
3. Show it reduces to the linear form m d²x/dt² = −kx (or I d²θ/dt² = −kθ for rotation): first power, minus sign, before calling it SHM.$v3$, answer_move = $v3$Full credit: (1) x is measured from equilibrium, x = 0, where the net force is zero. (2) The net force is proportional to −x³, so it points toward equilibrium: it is restoring. (3) It is not proportional to x, so Newton's second law gives m d²x/dt² ∝ −x³, not m d²x/dt² = −kx. The motion is periodic but not SHM.$v3$, common_point_loss = $v3$Weak: “Yes, because the force points back toward equilibrium and the motion repeats.” It skips step 3: a restoring direction and repetition do not show the force is proportional to x.$v3$, practice_bridge = $v3$3.3 Potential Energy: F_x = −dU/dx, so the linear force F = −kx goes with U = ½kx², a parabolic well whose minimum is the stable equilibrium.$v3$, quick_take = null where subject_key='ap_physics_c_mechanics' and status='published' and topic_code='7.1' and md5(concat_ws('|',core_idea,what_students_need_to_understand,how_this_becomes_points,answer_move,common_point_loss,practice_bridge,quick_take)) = 'c2eedf50c63c616d3707779bd9d12a81';
get diagnostics n = row_count; if n <> 1 then raise exception 'guard failed for 7.1'; end if; total := total + n;
update app.topic_explainers set core_idea = $v3$- Once the motion reads d²x/dt² = −ω²x: T = 2π/ω = 1/f.
- Spring-object oscillator: ω² = k/m, so T = 2π√(m/k).
- Simple pendulum, small angle: ω² = g/ℓ, so T = 2π√(ℓ/g).
- Amplitude appears in neither period.$v3$, what_students_need_to_understand = $v3$For these oscillators (and often in more complex ones), ω² is a restoring constant over an inertia, so T ∝ √(inertia/restoring constant):

| Oscillator | T grows with | T shrinks with |
| Spring-object | √m | √k |
| Small-angle pendulum | √ℓ | √g |

f = 1/T changes by the inverse factor.$v3$, how_this_becomes_points = $v3$1. Identify the oscillator, or reduce its equation of motion to d²x/dt² = −ω²x, and read ω².
2. Convert: T = 2π/ω, f = 1/T.
3. For a comparison, find the factor change in the whole ratio under the root (m/k or ℓ/g); T changes by the square root of that factor.$v3$, answer_move = $v3$Full credit: (1) Spring-block oscillator: ω² = k/m, (2) so T = 2π/ω = 2π√(m/k). (3) m → 9m with k unchanged, so m/k grows by 9: 2π√(9m/k) = 3 × 2π√(m/k). The period becomes 3T, not 9T, and f = 1/T drops to one third.$v3$, common_point_loss = $v3$Weak: “The period becomes 9T because the mass is nine times larger.” It breaks step 3: T depends on √(m/k), so a factor of 9 in m changes T by √9, not 9.$v3$, practice_bridge = $v3$2.8 Spring Forces: for springs combined purely in series or purely in parallel, use k_eq in T = 2π√(m/k_eq); parallel springs raise k_eq and shorten the period.$v3$, quick_take = null where subject_key='ap_physics_c_mechanics' and status='published' and topic_code='7.2' and md5(concat_ws('|',core_idea,what_students_need_to_understand,how_this_becomes_points,answer_move,common_point_loss,practice_bridge,quick_take)) = '915e74e02d2d5fff43661c5d770cd3d3';
get diagnostics n = row_count; if n <> 1 then raise exception 'guard failed for 7.2'; end if; total := total + n;
update app.topic_explainers set core_idea = $v3$- x = A cos(ωt + φ) solves d²x/dt² = −ω²x, with ω = 2πf.
- v = dx/dt = −Aω sin(ωt + φ); a = dv/dt = −ω²x.
- v_max = Aω and a_max = Aω²; changing A does not change T.
- CED scope: know this solution and identify SHM; not expected “to mathematically prove that the solution is correct”.$v3$, what_students_need_to_understand = $v3$Initial conditions pick the form:

| At t = 0 | Natural form |
| x = +A, at rest | x = A cos(ωt) |
| x = 0, moving in +x | x = A sin(ωt) |
| x = −A, at rest | x = −A cos(ωt) |

v = 0 at x = ±A (turning points); a = 0 and speed is maximum at x = 0.$v3$, how_this_becomes_points = $v3$1. Read A (maximum displacement) and ω = 2π/T from the graph or the setup.
2. Choose the form from x(0) and v(0), and check both by evaluating x and dx/dt at t = 0.
3. Differentiate for v and a, and match signs: a = −ω²x points toward equilibrium.$v3$, answer_move = $v3$Full credit: (1) The amplitude is the release distance A, and ω = 2π/T. (2) Released from rest at x = +A, so use x = A cos(ωt): x(0) = A cos 0 = A, and v = dx/dt = −Aω sin(ωt) gives v(0) = 0. (3) a = dv/dt = −Aω² cos(ωt) = −ω²x, so at release a = −Aω², toward equilibrium.$v3$, common_point_loss = $v3$Weak: “Use x = A sin(ωt) because SHM is sinusoidal.” It breaks step 2: sin(ωt) gives x(0) = 0, not the release point x = +A.$v3$, practice_bridge = $v3$7.4: for a spring-object oscillator, ω² = k/m, so v_max = Aω gives ½mv_max² = ½kA², the same total energy counted at equilibrium instead of at a turning point.$v3$, quick_take = null where subject_key='ap_physics_c_mechanics' and status='published' and topic_code='7.3' and md5(concat_ws('|',core_idea,what_students_need_to_understand,how_this_becomes_points,answer_move,common_point_loss,practice_bridge,quick_take)) = '80278dc17c5479b40f72514fb46b8e9c';
get diagnostics n = row_count; if n <> 1 then raise exception 'guard failed for 7.3'; end if; total := total + n;
update app.topic_explainers set core_idea = $v3$- E_total = K + U is constant in ideal SHM: K is maximum where U is minimum, and K = 0 at the turning points.
- Spring-object system: E_total = ½kA².
- Changing A changes the maximum U, and so E_total.$v3$, what_students_need_to_understand = $v3$Timing and energy depend on different things (spring-object, k fixed):

| Change | T = 2π√(m/k) | E_total = ½kA² | v_max = A√(k/m) |
| m doubled | ×√2 | unchanged | ÷√2 |
| A doubled | unchanged | ×4 | ×2 |$v3$, how_this_becomes_points = $v3$1. Write E_total = K + U = constant for the oscillator.
2. Evaluate it where one term vanishes: K = 0 at a turning point, so E_total = ½kA².
3. Compare with E_total = ½kA² for energy and with T separately for timing.$v3$, answer_move = $v3$Full credit: (1) For the spring-block system, E_total = K + U is constant. (2) At a turning point K = 0, so E_total = ½kA². (3) Same k and A, so E_total is unchanged when m doubles; T grows by √2 and v_max falls by √2, but the total energy does not change.$v3$, common_point_loss = $v3$Weak: “Yes. A larger mass means larger energy because the period changes.” It breaks step 3: it reads energy from the period, but m is not in E_total = ½kA².$v3$, practice_bridge = $v3$3.3 Potential Energy: U = ½kx² holds at any position, so for a horizontal spring-object system ½kA² = ½mv² + ½kx² gives the speed anywhere between the turning points.$v3$, quick_take = null where subject_key='ap_physics_c_mechanics' and status='published' and topic_code='7.4' and md5(concat_ws('|',core_idea,what_students_need_to_understand,how_this_becomes_points,answer_move,common_point_loss,practice_bridge,quick_take)) = '3c949284479b3ec9edba7900dad4e88d';
get diagnostics n = row_count; if n <> 1 then raise exception 'guard failed for 7.4'; end if; total := total + n;
update app.topic_explainers set core_idea = $v3$- Physical pendulum: a rigid body oscillating about a fixed axis (the pivot).
- Small amplitudes: T = 2π√(I/(mgd)), with I about the pivot and d the pivot-to-center-of-mass distance.
- Simple pendulum: the special case of a point mass at ℓ (I = mℓ², d = ℓ), so T = 2π√(ℓ/g).$v3$, what_students_need_to_understand = $v3$Rotational SHM: Iα = restoring torque, so ω² = restoring constant/I:

| Oscillator | Restoring torque | ω² |
| Physical pendulum | −mgd sin θ ≈ −mgdθ | mgd/I |
| Torsion pendulum | −kΔθ | k/I |

sin θ ≈ θ (θ in radians) is what makes the pendulum torque linear; it holds only for small angles.$v3$, how_this_becomes_points = $v3$1. Choose the pivot; find d and I about the pivot.
2. Write τ = −mgd sin θ, use sin θ ≈ θ for small angles, and form I d²θ/dt² = −mgdθ.
3. Read ω² = mgd/I, then T = 2π/ω = 2π√(I/(mgd)).$v3$, answer_move = $v3$Full credit: (1) Pivot at one end: d = L/2 and I = ML²/3 (uniform rod about its end). (2) τ = −Mg(L/2) sin θ ≈ −Mg(L/2)θ for small θ, so (ML²/3) d²θ/dt² = −Mg(L/2)θ. (3) ω² = Mg(L/2)/(ML²/3) = 3g/(2L), so T = 2π√(2L/(3g)), not 2π√(L/g).$v3$, common_point_loss = $v3$Weak: “It is a pendulum, so every pendulum uses T = 2π√(L/g).” It skips step 1: it treats the rod as a point mass at distance L, ignoring I about the pivot and d.$v3$, practice_bridge = $v3$5.4 Rotational Inertia: I about the pivot comes from I = ∫r² dm or the parallel-axis form I′ = I_cm + Md², which for the end-pivoted rod gives ML²/12 + M(L/2)² = ML²/3.$v3$, quick_take = null where subject_key='ap_physics_c_mechanics' and status='published' and topic_code='7.5' and md5(concat_ws('|',core_idea,what_students_need_to_understand,how_this_becomes_points,answer_move,common_point_loss,practice_bridge,quick_take)) = '9b8c64626a07e8cb4afab53c5a55e39f';
get diagnostics n = row_count; if n <> 1 then raise exception 'guard failed for 7.5'; end if; total := total + n;
if total <> 5 then raise exception 'expected 5, got %', total; end if;
end
$mig$;
