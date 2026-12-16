do $mig$
declare n int; total int := 0;
begin
update app.topic_explainers set core_idea = $v3$- The system boundary decides which interactions are internal; if internal structure does not matter, model the system as one object at its center of mass.
- A nonuniform object's center of mass is not automatically its geometric center: it follows the mass distribution.
- Continuous body: build dm from the density function (dm = λ(x) dx for a rod).$v3$, what_students_need_to_understand = $v3$| Mass distribution | Setup | Where x_cm lands |
| Discrete particles | Σmᵢxᵢ ÷ Σmᵢ | Mass-weighted average; for two masses, nearer the larger |
| Uniform, symmetric body | Symmetry | On a line of symmetry |
| Rod, density rising toward one end | ∫x λ(x) dx ÷ ∫λ(x) dx | Past the midpoint, toward the denser end |$v3$, how_this_becomes_points = $v3$1. Define the system and choose a coordinate (origin and axis along the object).
2. Write dm in terms of the density and the integration variable, or list each mᵢ with its position.
3. Divide ∫x dm (or Σmᵢxᵢ) by the total mass ∫dm (or Σmᵢ) over the object's real limits, and evaluate.$v3$, answer_move = $v3$Full credit: (Illustrative density λ(x) = bx with b > 0, chosen for this model answer.) (1) System: the rod, with x from 0 at the light end to L. (2) dm = λ(x) dx = bx dx. (3) x_cm = ∫₀ᴸ x·bx dx ÷ ∫₀ᴸ bx dx = (bL³/3) ÷ (bL²/2) = 2L/3, right of the midpoint L/2 because the density rises to the right.$v3$, common_point_loss = $v3$Weak: “Use the midpoint, because a rod's center of mass is always at L/2.” It skips step 2: it never writes dm = λ(x) dx, so the rising density never enters the answer.$v3$, practice_bridge = $v3$Topic 5.4 reuses this dm = λ(x) dx build with r² in place of x: rotational inertia is I = ∫r² dm.$v3$, quick_take = null where subject_key='ap_physics_c_mechanics' and status='published' and topic_code='2.1' and md5(concat_ws('|',core_idea,what_students_need_to_understand,how_this_becomes_points,answer_move,common_point_loss,practice_bridge,quick_take)) = '576591d1d65fb7eb0d95f069da174225';
get diagnostics n = row_count; if n <> 1 then raise exception 'guard failed for 2.1'; end if; total := total + n;
update app.topic_explainers set core_idea = $v3$- One diagram per chosen object or system: each force the environment exerts on it, drawn once.
- Each force is its own straight arrow, starting on the dot and pointing in the force's direction; same-direction forces side by side, not overlapping.
- The diagram shows forces, not force components; components belong in the equations.$v3$, what_students_need_to_understand = $v3$| On the diagram | Not on the diagram |
| Gravity, normal, tension, friction, spring and applied forces | Velocity or acceleration arrows |
| The whole gravitational force mg, straight down | Its components along the chosen axes |
| Forces exerted on this object | Forces this object exerts on others |$v3$, how_this_becomes_points = $v3$1. Choose one object or system and draw its dot.
2. Draw each real force on it once, as a labelled straight arrow from the dot in its physical direction.
3. Choose axes (one along the acceleration) and resolve forces into components only in the equations.$v3$, answer_move = $v3$Full credit: No. (1) System: the block. (2) Arrows: mg straight down, the normal force perpendicular to the ramp, and kinetic friction up the ramp, opposing the sliding. (3) With one axis along the ramp, mg sin θ and mg cos θ appear only as terms in the component equations.$v3$, common_point_loss = $v3$Weak: “Yes. Also draw the component of gravity down the ramp, because it helps the block move.” It breaks step 2: a component is not a separate force, so the extra arrow double-counts gravity.$v3$, practice_bridge = $v3$Topic 2.5 resolves each arrow into its components in ΣF_x = ma_x and ΣF_y = ma_y; an extra arrow here double-counts a force there.$v3$, quick_take = null where subject_key='ap_physics_c_mechanics' and status='published' and topic_code='2.2' and md5(concat_ws('|',core_idea,what_students_need_to_understand,how_this_becomes_points,answer_move,common_point_loss,practice_bridge,quick_take)) = 'e865a389c9fa2402c5bfd23a240b613e';
get diagnostics n = row_count; if n <> 1 then raise exception 'guard failed for 2.2'; end if; total := total + n;
update app.topic_explainers set core_idea = $v3$- A third-law pair is one interaction seen from both sides: the force of A on B and the force of B on A, equal in magnitude and opposite in direction.
- The two forces act on different objects, so they never share one free-body diagram.
- When both objects are inside the chosen system, the pair is internal and cancels from the system's net external force.$v3$, what_students_need_to_understand = $v3$| | Third-law pair | Balanced forces |
| Act on | Two different objects | One object |
| Interactions | One interaction | Different interactions |
| In one object's net force | Never both: they act on different objects | They sum to zero along a line where the object does not accelerate |$v3$, how_this_becomes_points = $v3$1. Name every force as “force of X on Y”.
2. Put each force on the diagram of the object after “on”; its partner goes on the other object's diagram.
3. Draw the system boundary: a pair with both objects inside is internal and does not change the center-of-mass motion.$v3$, answer_move = $v3$Full credit: (1) The force is rope on cart; its partner is cart on rope. (2) Rope-on-cart goes on the cart's diagram and cart-on-rope on the rope's: equal in magnitude, opposite in direction. The cart's weight belongs to a different interaction, between Earth and the cart. (3) For the cart alone, rope-on-cart is external; for a rope-and-cart system, the pair is internal and cancels.$v3$, common_point_loss = $v3$Weak: “The partner is the cart's weight, because both act on the cart in different directions.” It skips step 1: without naming the interaction (rope on cart), it pairs two forces on the same object from different interactions.$v3$, practice_bridge = $v3$Topic 4.3 builds on this cancellation: with no net external force, the internal pairs cannot change the system's total momentum.$v3$, quick_take = null where subject_key='ap_physics_c_mechanics' and status='published' and topic_code='2.3' and md5(concat_ws('|',core_idea,what_students_need_to_understand,how_this_becomes_points,answer_move,common_point_loss,practice_bridge,quick_take)) = 'bf940425f14ad0af546754a62ffd5d6d';
get diagnostics n = row_count; if n <> 1 then raise exception 'guard failed for 2.3'; end if; total := total + n;
update app.topic_explainers set core_idea = $v3$- Net force zero ⇔ constant velocity, in an inertial frame; assume the frame is inertial unless the prompt says otherwise.
- Equilibrium is checked per component: zero acceleration along an axis gives ΣF = 0 along that axis only.
- Zero net force does not mean zero forces: balanced forces can act.$v3$, what_students_need_to_understand = $v3$| What the motion shows along one axis | Equation for that axis |
| No change in that velocity component | ΣF = 0 |
| That velocity component changing | ΣF = ma, not 0 |

Constant speed alone is not enough: a direction change also needs a net force.$v3$, how_this_becomes_points = $v3$1. Write the acceleration component on each axis first.
2. On each axis with zero acceleration, write ΣF = 0 for that axis; on an axis with acceleration, write ΣF = ma.
3. Conclude about the net force, not the individual forces: forces can be present and balanced.$v3$, answer_move = $v3$Full credit: (1) a_y = 0 and a_x ≠ 0. (2) Vertical: ΣF_y = F_N − mg = 0, so F_N = mg; horizontal: ΣF_x = ma_x ≠ 0. (3) The normal force and weight both act and balance; only the vertical net force is zero, while the horizontal net force accelerates the cart.$v3$, common_point_loss = $v3$Weak: “There are no vertical forces, because the cart moves horizontally.” It breaks step 3: it sets the individual vertical forces, not their sum, to zero.$v3$, practice_bridge = $v3$Topic 5.5 adds the rotational condition, Στ = 0, to ΣF = 0 for a rigid body in equilibrium.$v3$, quick_take = null where subject_key='ap_physics_c_mechanics' and status='published' and topic_code='2.4' and md5(concat_ws('|',core_idea,what_students_need_to_understand,how_this_becomes_points,answer_move,common_point_loss,practice_bridge,quick_take)) = '1e978201597840eed4301aa57d4e82bf';
get diagnostics n = row_count; if n <> 1 then raise exception 'guard failed for 2.4'; end if; total := total + n;
update app.topic_explainers set core_idea = $v3$- The net external force on the chosen system sets its center-of-mass acceleration; for constant mass, ΣF_x = ma_x and ΣF_y = ma_y.
- Each equation has one subject: one object with its own mass, or one defined system with its total mass.
- Constraints (shared acceleration, string length, pulley motion) link equations on separate lines.$v3$, what_students_need_to_understand = $v3$Two blocks, A and B, joined directly by a light string (no pulley):

| Equation for | Forces included | Mass |
| Block A | Only forces on A, including the string's pull on A | m_A |
| Block B | Only forces on B, including the string's pull on B | m_B |
| Two-block system | External forces only; the string forces are internal and cancel | m_A + m_B |$v3$, how_this_becomes_points = $v3$1. Name the subject of the equation (one object or a defined system) and draw its free-body diagram.
2. Sum that subject's forces by component, with that subject's mass: ΣF_x = ma_x.
3. Write constraints (shared acceleration, string length) on separate lines, then solve.$v3$, answer_move = $v3$Full credit: (1) Choose a subject: block A alone, or the two-block system. (2) For A: only forces on A, with m_A. For the system: external forces, including friction on B, with m_A + m_B. Friction on B with only m_A breaks Newton's second law. (3) On its own line: for motion along one straight line, the taut ideal string gives both blocks the same acceleration.$v3$, common_point_loss = $v3$Weak: “Nothing is wrong, because all the forces are part of the connected-block situation.” It skips step 1: with no named subject, forces on A and on B are mixed with A's mass alone.$v3$, practice_bridge = $v3$Topic 4.2 generalizes this law to F_net = dp/dt; ΣF = ma is its constant-mass case.$v3$, quick_take = null where subject_key='ap_physics_c_mechanics' and status='published' and topic_code='2.5' and md5(concat_ws('|',core_idea,what_students_need_to_understand,how_this_becomes_points,answer_move,common_point_loss,practice_bridge,quick_take)) = 'ad3aae5be555c3f89395b8d81c150d3e';
get diagnostics n = row_count; if n <> 1 then raise exception 'guard failed for 2.5'; end if; total := total + n;
update app.topic_explainers set core_idea = $v3$- Gravity is attractive. Near Earth's surface, F_g = mg (g ≈ 10 N/kg) while g barely changes over the motion; otherwise F_g = Gm₁m₂/r², with r between centers, for point masses or outside spherically symmetric bodies.
- Shell-theorem results may be used. Not expected: to mathematically prove or derive Newton's shell theorem.$v3$, what_students_need_to_understand = $v3$Apparent weight is the normal-force magnitude. A rider in an elevator accelerating with magnitude a:

| Elevator acceleration | Normal force |
| Upward, a | m(g + a), more than mg |
| Zero | mg |
| Downward, a < g | m(g − a), less than mg |
| Downward, a = g | 0: the rider appears weightless |$v3$, how_this_becomes_points = $v3$1. Identify what is asked: gravitational force, field, weight or apparent weight.
2. For force, use mg or GMm/r²; for the field outside a spherically symmetric body, g = GM/r²; for apparent weight, apply ΣF = ma to the object and solve for F_N.
3. State which force changed and which did not.$v3$, answer_move = $v3$Full credit: (1) Apparent weight is the normal force from the floor. (2) Up positive: F_N − mg = ma, so F_N = m(g + a), more than mg. (3) The normal force increased; the gravitational force on the rider is still about mg near Earth.$v3$, common_point_loss = $v3$Weak: “Gravity increased, because the rider feels heavier.” It skips step 1: it treats apparent weight as the gravitational force.$v3$, practice_bridge = $v3$Topic 7.1: the shell-theorem force inside a uniform sphere, F = −kr toward the center, is a linear restoring force, the form that defines simple harmonic motion.$v3$, quick_take = null where subject_key='ap_physics_c_mechanics' and status='published' and topic_code='2.6' and md5(concat_ws('|',core_idea,what_students_need_to_understand,how_this_becomes_points,answer_move,common_point_loss,practice_bridge,quick_take)) = 'a1252c7f39fe8821c1fbfb56b078ad15';
get diagnostics n = row_count; if n <> 1 then raise exception 'guard failed for 2.6'; end if; total := total + n;
update app.topic_explainers set core_idea = $v3$- First ask whether the surfaces slide relative to each other.
- Sliding: kinetic friction has the fixed size μₖF_N and opposes the relative motion.
- Not sliding: static friction takes whatever size and direction the other forces require, up to μₛF_N; it equals μₛF_N only at the threshold of slipping.$v3$, what_students_need_to_understand = $v3$A horizontal push P on a block at rest on a level surface:

| Push | Friction on the block |
| P = 0 | Zero |
| 0 < P ≤ μₛF_N | Static, size P, opposite the push; the block stays at rest |
| P > μₛF_N | The block slips; friction becomes kinetic, μₖF_N |$v3$, how_this_becomes_points = $v3$1. Decide whether the surfaces slide.
2. No sliding: solve Newton's second law for the static friction needed.
3. Compare that value with μₛF_N; only if it would exceed the maximum does the object slip, and then use μₖF_N.$v3$, answer_move = $v3$Full credit: (1) The block does not move, so the friction is static. (2) Horizontal: P − F_f,s = 0, so F_f,s = P, opposite the push. (3) This holds as long as P ≤ μₛF_N; μₛF_N is the maximum possible static friction, not the value present.$v3$, common_point_loss = $v3$Weak: “It is μₛF_N, because the block is static.” It skips step 2: it sets static friction to its maximum instead of solving for the friction needed.$v3$, practice_bridge = $v3$Topic 2.10 uses the same needed-versus-maximum check: on a flat curve, static friction supplies mv²/r, and the top speed is where that need reaches μₛF_N.$v3$, quick_take = null where subject_key='ap_physics_c_mechanics' and status='published' and topic_code='2.7' and md5(concat_ws('|',core_idea,what_students_need_to_understand,how_this_becomes_points,answer_move,common_point_loss,practice_bridge,quick_take)) = '299eb549e126946a26481b5d39d0c017';
get diagnostics n = row_count; if n <> 1 then raise exception 'guard failed for 2.7'; end if; total := total + n;
update app.topic_explainers set core_idea = $v3$- In F_s = −kΔx, Δx is the change in length from the relaxed length; the minus sign means the spring force opposes it.
- Ideal spring: negligible mass, force proportional to the change in length.
- Only expected: the effective spring constant of springs all in series or all in parallel, not of a system with springs in both series and parallel.$v3$, what_students_need_to_understand = $v3$| | Parallel | Series |
| Shared by every spring | The same displacement | The same force |
| What adds | The forces: k_eq = Σkᵢ | The stretches: 1/k_eq = Σ1/kᵢ |
| k_eq compared with the springs | Larger than the largest | Smaller than the smallest |$v3$, how_this_becomes_points = $v3$1. Identify what the springs share: the same displacement (parallel) or the same force (series).
2. Use the matching rule: k_eq = Σkᵢ for parallel, 1/k_eq = Σ1/kᵢ for series.
3. Apply F = −k_eq Δx, with Δx the stretch or compression from the relaxed length and the force opposing it.$v3$, answer_move = $v3$Full credit: (1) Both springs stretch by the same Δx and their forces add, so they are in parallel. (2) k_eq = k + k = 2k; the reciprocal rule (giving k/2) is for series springs, which carry the same force. (3) The force on the block has magnitude 2kΔx, opposite the stretch.$v3$, common_point_loss = $v3$Weak: “Use the series formula, so the equivalent constant is k/2.” It skips step 1: side-by-side springs that stretch by the same amount share the displacement, so they are in parallel.$v3$, practice_bridge = $v3$Topic 7.2 uses k_eq in the period of a mass-spring oscillator, T = 2π√(m/k_eq).$v3$, quick_take = null where subject_key='ap_physics_c_mechanics' and status='published' and topic_code='2.8' and md5(concat_ws('|',core_idea,what_students_need_to_understand,how_this_becomes_points,answer_move,common_point_loss,practice_bridge,quick_take)) = 'fd7d96d1800eb8a3dea8e9f86035de75';
get diagnostics n = row_count; if n <> 1 then raise exception 'guard failed for 2.8'; end if; total := total + n;
update app.topic_explainers set core_idea = $v3$- A resistive force depends on velocity and opposes it, so while v changes, the net force and the acceleration change too: constant-acceleration equations do not apply.
- Falling, down positive, with F_r = −kv: m dv/dt = mg − kv.
- Terminal velocity: the net force is zero, mg − kv = 0, so v_T = mg/k; v approaches it exponentially.$v3$, what_students_need_to_understand = $v3$Falling from rest with F_r = −kv:

| Quantity | Just after release | Long after release |
| Speed | 0 | Approaches mg/k |
| Resistive force | 0 | Approaches mg |
| Net force | mg | Approaches 0 |
| Acceleration | g | Approaches 0 |$v3$, how_this_becomes_points = $v3$1. Write Newton's second law with the velocity-dependent force and a stated positive direction.
2. Separate variables and integrate over the real limits (0 to t, initial v to v).
3. Solve for v(t), and find terminal velocity from net force zero.$v3$, answer_move = $v3$Full credit: (Starting from rest, v(0) = 0, added for this model answer.) (1) Down positive: m dv/dt = mg − kv. (2) ∫₀ᵛ dv′/(mg − kv′) = ∫₀ᵗ dt′/m. (3) v(t) = (mg/k)(1 − e^(−kt/m)); terminal velocity, from mg − kv = 0, is v_T = mg/k.$v3$, common_point_loss = $v3$Weak: “Gravity is constant, so the acceleration is constant and kinematics works.” It skips step 1: it leaves −kv out of the net force, so it misses that the acceleration changes with v.$v3$, practice_bridge = $v3$Topic 3.4: a resistive force is nonconservative, so the work it does takes mechanical energy out of the system during the fall.$v3$, quick_take = null where subject_key='ap_physics_c_mechanics' and status='published' and topic_code='2.9' and md5(concat_ws('|',core_idea,what_students_need_to_understand,how_this_becomes_points,answer_move,common_point_loss,practice_bridge,quick_take)) = 'a7ec9a8524671d374a9cba39037c9356';
get diagnostics n = row_count; if n <> 1 then raise exception 'guard failed for 2.9'; end if; total := total + n;
update app.topic_explainers set core_idea = $v3$- Centripetal acceleration v²/r points toward the center; any tangential acceleration (speed changing) adds to it as a vector.
- There is no separate centripetal force: real forces, or their components, supply the inward net force.
- Not expected: knowing Kepler's first or second laws of planetary motion.$v3$, what_students_need_to_understand = $v3$Radial equation, inward positive:

| Case | ΣF_radial = mv²/r |
| Flat curve, constant speed, no slipping | F_f,s = mv²/r, with F_f,s ≤ μₛF_N |
| Top of a vertical loop, inside the track | F_N + mg = mv²/r |
| Bottom of a vertical loop | F_N − mg = mv²/r |
| Circular orbit | GMm/r² = mv²/r |$v3$, how_this_becomes_points = $v3$1. Draw the free-body diagram with real forces only, and take inward (toward the center) as the positive radial direction.
2. Write ΣF_radial = mv²/r from the radial components of those forces.
3. Write any tangential equation separately (ΣF_tangential = ma_t when the speed changes), then solve.$v3$, answer_move = $v3$Full credit: (1) Taking the speed as constant, the real forces are mg down, F_N up, and static friction toward the center; inward is positive. (2) Radial: F_f,s = mv²/r; vertical: F_N = mg. Since F_f,s ≤ μₛmg, the car holds the curve only while v ≤ √(μₛgr).$v3$, common_point_loss = $v3$Weak: “There is a centripetal force in addition to friction, pointing toward the center.” It breaks step 1: it draws a force that comes from no interaction.$v3$, practice_bridge = $v3$Topic 6.6 starts from the orbit row, GMm/r² = mv²/r, and adds energy to analyze satellite motion.$v3$, quick_take = null where subject_key='ap_physics_c_mechanics' and status='published' and topic_code='2.10' and md5(concat_ws('|',core_idea,what_students_need_to_understand,how_this_becomes_points,answer_move,common_point_loss,practice_bridge,quick_take)) = 'fa5b254b49f149e0e8e3a98c64b85565';
get diagnostics n = row_count; if n <> 1 then raise exception 'guard failed for 2.10'; end if; total := total + n;
if total <> 10 then raise exception 'expected 10, got %', total; end if;
end
$mig$;
