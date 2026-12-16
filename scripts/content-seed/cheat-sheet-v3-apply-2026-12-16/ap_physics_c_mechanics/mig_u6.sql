do $mig$
declare n int; total int := 0;
begin
update app.topic_explainers set core_idea = $v3$- K_rot = ½Iω², a scalar, with I about the rotation axis.
- Rigid system: total K = ½Mv_cm² (translation of the center of mass) + ½I_cmω² (rotation about the center of mass).
- K_rot can be nonzero while the center of mass is at rest: points of the body still have linear speed.$v3$, what_students_need_to_understand = $v3$Each point moves at v = rω about the axis, so ΣK = Σ½m(rω)² = ½(Σmr²)ω² = ½Iω².

| Motion | Kinetic-energy terms |
| Translating only | ½Mv_cm² |
| Spinning, center of mass at rest | ½Iω² only |
| Rolling or tumbling | ½Mv_cm² + ½I_cmω² |$v3$, how_this_becomes_points = $v3$1. Classify the motion: translating, rotating, or both.
2. Write every kinetic-energy term that motion carries, with I about the matching axis (I_cm beside ½Mv_cm²).
3. Use a link between v_cm and ω (such as v_cm = rω without slipping) only to relate the terms, never to drop ½Iω².$v3$, answer_move = $v3$Full credit: (1) The disk rolls without slipping: its center of mass translates and the disk rotates about it. (2) K = ½Mv_cm² + ½I_cmω², translation of the center of mass plus rotation about it. (3) Rolling without slipping relates v_cm and ω, but it does not remove the rotational term.$v3$, common_point_loss = $v3$Weak: “Use only ½mv², because the disk's center is moving across the table.” It breaks step 2: the rolling disk also rotates about its center, so ½I_cmω² is missing and the total K is too small.$v3$, practice_bridge = $v3$6.5 adds v_cm = rω for rolling without slipping, so an energy equation for a rolling object can carry both terms in one unknown speed.$v3$, quick_take = null where subject_key='ap_physics_c_mechanics' and status='published' and topic_code='6.1' and md5(concat_ws('|',core_idea,what_students_need_to_understand,how_this_becomes_points,answer_move,common_point_loss,practice_bridge,quick_take)) = 'fdd43502c7e2df9426a801cecae6af27';
get diagnostics n = row_count; if n <> 1 then raise exception 'guard failed for 6.1'; end if; total := total + n;
update app.topic_explainers set core_idea = $v3$- W = ∫ from θ₁ to θ₂ of τ dθ: a torque transfers energy over an angular displacement (θ in radians).
- W = signed area under a τ-vs-θ graph.
- W = τΔθ only when the torque is constant over that displacement.$v3$, what_students_need_to_understand = $v3$Read the graph's horizontal axis and the sense of rotation first:

| Graph or setup | What it gives |
| Area under τ vs θ | Work: energy into or out of the rotating system |
| Area under τ_net vs t | Angular impulse = ΔL, not work |
| τ in the same sense as the rotation | W > 0 |
| τ opposite to the rotation | W < 0 |$v3$, how_this_becomes_points = $v3$1. Check how the torque varies: with angle, with time, or not at all.
2. Write W = ∫ from θ₁ to θ₂ of τ(θ) dθ with the real angular limits; use τΔθ only for a constant torque.
3. Evaluate the integral (or the signed area) as its own step.$v3$, answer_move = $v3$Full credit: (1) τ(θ) = Cθ varies with angle, so a constant-torque product does not apply. (2) W = ∫ from 0 to Θ of Cθ dθ. (3) W = ½CΘ², the triangular area under the τ-vs-θ line.$v3$, common_point_loss = $v3$Weak: “W = CΘ × Θ, because the final torque acts through the whole angle.” It breaks step 2: the torque grows from 0, so final torque × angle treats the triangular τ-vs-θ area as a rectangle, twice the true work.$v3$, practice_bridge = $v3$6.1: for a rigid body turning about a fixed axis, the work done by the net torque equals the change in ½Iω², so W = ∫ τ dθ enters the energy equation.$v3$, quick_take = null where subject_key='ap_physics_c_mechanics' and status='published' and topic_code='6.2' and md5(concat_ws('|',core_idea,what_students_need_to_understand,how_this_becomes_points,answer_move,common_point_loss,practice_bridge,quick_take)) = 'efda81c0f8f4966bb49e6951fe16c28a';
get diagnostics n = row_count; if n <> 1 then raise exception 'guard failed for 6.2'; end if; total := total + n;
update app.topic_explainers set core_idea = $v3$- Rigid body about an axis: L = Iω.
- Particle about a point O: L⃗ = r⃗ × p⃗, r⃗ from O to the particle; magnitude rmv sin θ, direction by the right-hand rule.
- Angular impulse of the net torque: ∫ from t₁ to t₂ of τ⃗_net dt = ΔL⃗; it points along the torque when the torque keeps one direction.
- τ_net = dL/dt.$v3$, what_students_need_to_understand = $v3$| Situation | Reading |
| L vs t graph | Slope = net torque |
| τ_net vs t graph | Area = angular impulse = ΔL |
| Particle moving in a straight line | L about O is set by O's perpendicular distance from the line, so it depends on O |
| Unit vectors | î × ĵ = k̂, ĵ × k̂ = î, k̂ × î = ĵ; reversing the order flips the sign |$v3$, how_this_becomes_points = $v3$1. Name the point or axis (“about O”) and draw r⃗ from it.
2. Choose L = Iω (rigid body about an axis) or L⃗ = r⃗ × p⃗ (particle about a point); for a change in L, use ∫ τ_net dt.
3. Give the direction from the cross product, r⃗ first (right-hand rule or unit vectors).$v3$, answer_move = $v3$Full credit: (1) About point O: r⃗ is along +x and p⃗ along +y. (2) L⃗ = r⃗ × p⃗. (3) î × ĵ = k̂, so L⃗ about O points in the +z direction (the motion is counterclockwise as seen from +z).$v3$, common_point_loss = $v3$Weak: “Angular momentum is just positive because the particle moves counterclockwise about O.” It breaks step 3: “positive” names no axis or direction, and no r⃗ × p⃗ is used to find one.$v3$, practice_bridge = $v3$6.4: with zero net external torque on a system, ΔL = ∫ τ_net dt = 0, so the system's total angular momentum stays constant.$v3$, quick_take = null where subject_key='ap_physics_c_mechanics' and status='published' and topic_code='6.3' and md5(concat_ws('|',core_idea,what_students_need_to_understand,how_this_becomes_points,answer_move,common_point_loss,practice_bridge,quick_take)) = 'd034831cc1b8e946fb8061b90fac340c';
get diagnostics n = row_count; if n <> 1 then raise exception 'guard failed for 6.3'; end if; total := total + n;
update app.topic_explainers set core_idea = $v3$- Total L about an axis = sum of the parts' L about that same axis.
- Net external torque on the system about that axis zero: total L constant; nonzero: L transfers to or from the surroundings.
- Internal angular impulses are equal and opposite (Newton's third law): they move L between parts but do not change the total.$v3$, what_students_need_to_understand = $v3$A nonrigid system can change ω with L constant (L = Iω, with the parts sharing one ω):

| Change | I | ω | L |
| Mass moved toward the axis | decreases | increases | constant |
| Mass moved away from the axis | increases | decreases | constant |$v3$, how_this_becomes_points = $v3$1. Define the system and the axis; justify that the net external torque about that axis is zero or negligible.
2. Write total L before = total L after, summing every part that carries L.
3. Solve for the unknown ω or I; do not assume ω, or one part's L, stays constant just because the total L does.$v3$, answer_move = $v3$Full credit: (1) System: platform, student and mass; the external torque about the axis is negligible, so total L is constant. (2) With the parts sharing one ω, I₀ω₀ = I₁ω₁. (3) Pulling the mass inward lowers I, so ω₁ = (I₀/I₁)ω₀ > ω₀: the angular speed increases.$v3$, common_point_loss = $v3$Weak: “Angular speed is conserved because no external torque acts.” It breaks steps 2 and 3: it conserves ω instead of the system's total L, although pulling the mass inward lowers I.$v3$, practice_bridge = $v3$6.6: gravity on a satellite acts along the line to the central object (opposite to r⃗ drawn from it), so its torque r⃗ × F⃗ about that object is zero and the satellite's L stays constant, even in an elliptical orbit.$v3$, quick_take = null where subject_key='ap_physics_c_mechanics' and status='published' and topic_code='6.4' and md5(concat_ws('|',core_idea,what_students_need_to_understand,how_this_becomes_points,answer_move,common_point_loss,practice_bridge,quick_take)) = '53dfd2ea714cfd0410fd1cd2371e7c2f';
get diagnostics n = row_count; if n <> 1 then raise exception 'guard failed for 6.4'; end if; total := total + n;
update app.topic_explainers set core_idea = $v3$- K_total = ½Mv_cm² + ½I_cmω².
- Rolling without slipping: Δx_cm = rΔθ, v_cm = rω, a_cm = rα; ideally, friction dissipates no energy.
- Slipping: v_cm and ω are not directly related; kinetic friction dissipates energy (its contact point moves along the surface).
- Not tested: “Rolling friction is beyond the scope of AP Physics C: Mechanics.”$v3$, what_students_need_to_understand = $v3$Slipping on a level surface, kinetic friction the only horizontal force, v_cm > Rω; forward and forward spin positive. Two equations, joined only by friction:

| Equation | During slipping |
| Translation | Ma_cm = −μₖF_N: v_cm decreases |
| Rotation | I_cmα = μₖF_N·R: ω increases |
| Slipping ends | at v_cm = Rω; it then rolls without slipping |$v3$, how_this_becomes_points = $v3$1. State the contact condition: rolling without slipping (given or justified) or slipping.
2. Write ΣF = Ma_cm and Στ = I_cmα separately; add v_cm = rω and a_cm = rα only without slipping.
3. In an energy equation, keep both K terms, and include kinetic-friction dissipation only while the object slips.$v3$, answer_move = $v3$Full credit: (1) No: the sphere is still slipping, so v_cm and ω are not tied by v_cm = Rω. (2) Write separate translational and rotational equations, each with the kinetic friction force (and its torque about the center). (3) Kinetic friction dissipates energy while slipping; use v_cm = Rω only after slipping ends or when no slipping is stated.$v3$, common_point_loss = $v3$Weak: “Yes. Any object that is rolling or rotating on a surface must satisfy v = Rω.” It breaks step 1: it never checks the contact condition, so it applies the no-slip link to a sphere that is still slipping.$v3$, practice_bridge = $v3$5.6: Στ = I_cmα about the center of mass, joined to ΣF = Ma_cm by a_cm = rα, gives the acceleration of an object rolling without slipping.$v3$, quick_take = null where subject_key='ap_physics_c_mechanics' and status='published' and topic_code='6.5' and md5(concat_ws('|',core_idea,what_students_need_to_understand,how_this_becomes_points,answer_move,common_point_loss,practice_bridge,quick_take)) = '507f4b9325cdb9d5858f5d32be240d66';
get diagnostics n = row_count; if n <> 1 then raise exception 'guard failed for 6.5'; end if; total := total + n;
update app.topic_explainers set core_idea = $v3$- U_g = −GMm/r, zero at infinite separation, so U_g < 0 at any finite r.
- Satellite of negligible mass: the central object's motion is negligible.
- Circular orbit: K = −½U_g, E_total = −GMm/2r.
- Escape: total mechanical energy = 0, so v_esc = √(2GM/r), M the central mass.
- Not tested: Kepler's first or second laws (CED 2.10).$v3$, what_students_need_to_understand = $v3$Name the orbit type, then read off what is constant:

| Quantity | Circular orbit | Elliptical orbit |
| Total mechanical energy | Constant | Constant |
| Satellite's angular momentum | Constant | Constant |
| U_g, K and speed | Constant | Change with r: K is largest where r is smallest |$v3$, how_this_becomes_points = $v3$1. Choose the satellite-central-object system and name the orbit type.
2. Use U_g = −GMm/r (zero at infinity), not mgh with a zero at the surface.
3. Conserve only what the orbit keeps constant: in an ellipse, K + U_g and L, not K; use K = −½U_g only for a circular orbit.$v3$, answer_move = $v3$Full credit: (1) Elliptical orbit; the system is the satellite and the planet. (2) As r decreases, U_g = −GMm/r becomes more negative. (3) K + U_g stays constant, so K increases; the satellite's angular momentum about the planet is also constant.$v3$, common_point_loss = $v3$Weak: “Kinetic energy stays constant because total mechanical energy is conserved.” It breaks step 3: it conserves K, which is constant only in a circular orbit.$v3$, practice_bridge = $v3$Back in 2.10, gravity alone is the centripetal force in a circular orbit: GMm/r² = mv²/r gives K = GMm/2r, the source of K = −½U_g.$v3$, quick_take = null where subject_key='ap_physics_c_mechanics' and status='published' and topic_code='6.6' and md5(concat_ws('|',core_idea,what_students_need_to_understand,how_this_becomes_points,answer_move,common_point_loss,practice_bridge,quick_take)) = '0386475981fb901c9312922ecdeea1d7';
get diagnostics n = row_count; if n <> 1 then raise exception 'guard failed for 6.6'; end if; total := total + n;
if total <> 6 then raise exception 'expected 6, got %', total; end if;
end
$mig$;
