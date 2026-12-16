do $mig$
declare n int; total int := 0;
begin
update app.topic_explainers set core_idea = $v3$- K_rot = ½Iω², a scalar, with I about the rotation axis.
- Total K of a rigid system = ½mv_cm² (center of mass) + ½Iω² (rotation about the center of mass).
- A system can have K_rot while its center of mass is at rest: its points still have linear speed.$v3$, what_students_need_to_understand = $v3$Classify the motion, then write every term it carries:

| Motion | Kinetic-energy terms |
| Translating only | ½mv_cm² |
| Spinning in place (center of mass at rest) | ½Iω² only |
| Rolling across a surface | ½mv_cm² + ½Iω² |$v3$, how_this_becomes_points = $v3$1. Mark the object as translating, rotating, or both.
2. Write every kinetic-energy term that motion carries, with I about the correct axis.
3. Use any link between v_cm and ω only to relate the terms, never to drop ½Iω².$v3$, answer_move = $v3$Full credit: (1) The solid object rolls without slipping, so it translates and rotates. (2) At the bottom, K = ½mv_cm² (center of mass) + ½Iω² (rotation about the center). (3) Rolling without slipping relates v_cm and ω, but it does not remove the rotational term.$v3$, common_point_loss = $v3$Weak: “Only ½mv² appears, because the whole object moves down the ramp.” It breaks step 2: the rolling object also rotates, so the ½Iω² term is missing and a speed or height found from that energy equation will generally be wrong.$v3$, practice_bridge = $v3$6.5 supplies the link v_cm = rω for rolling without slipping, so both terms can be written with one unknown speed.$v3$, quick_take = null where subject_key='ap_physics_1' and status='published' and topic_code='6.1' and md5(concat_ws('|',core_idea,what_students_need_to_understand,how_this_becomes_points,answer_move,common_point_loss,practice_bridge,quick_take)) = '151fe18664723fc69e6d704a8d481c9e';
get diagnostics n = row_count; if n <> 1 then raise exception 'guard failed for 6.1'; end if; total := total + n;
update app.topic_explainers set core_idea = $v3$- Constant torque over an angular displacement: W = τΔθ, with Δθ in radians.
- Varying torque: W = area under a torque-vs-angular-position graph.
- Pair rotational variables: torque with angular displacement, never with a linear distance.$v3$, what_students_need_to_understand = $v3$Read the axes and the sense of rotation before using a number:

| Situation | What it gives |
| Area under τ vs angular position | Work (energy transfer) |
| Area under τ vs time | Angular impulse, not work |
| τ in the same sense as Δθ | W > 0: energy into the system |
| τ opposite to Δθ | W < 0: energy out of the system |$v3$, how_this_becomes_points = $v3$1. Identify the torque and the angular displacement it acts through, in radians.
2. Use W = τΔθ for a constant torque, or the area under τ vs angular position for a varying one.
3. Sign the work from a stated positive sense (CW or CCW): same sense as Δθ is positive.$v3$, answer_move = $v3$Full credit: (1) A constant torque τ acts CCW through Δθ while the object turns CCW. (2) Constant torque, so W = τΔθ. (3) With CCW positive, τ and Δθ have the same sense, so W > 0: the torque transfers energy into the rotating system.$v3$, common_point_loss = $v3$Weak: “W = τ/Δθ, because the torque is spread over the angle.” It breaks step 2: work is the product τΔθ (an area under τ vs angle), not a quotient.$v3$, practice_bridge = $v3$In the energy equations of 6.1 and 6.5, τΔθ is the work term through which a torque adds energy to, or removes it from, a rotating system.$v3$, quick_take = null where subject_key='ap_physics_1' and status='published' and topic_code='6.2' and md5(concat_ws('|',core_idea,what_students_need_to_understand,how_this_becomes_points,answer_move,common_point_loss,practice_bridge,quick_take)) = 'c1d368699d5159ea539844775b28d70f';
get diagnostics n = row_count; if n <> 1 then raise exception 'guard failed for 6.2'; end if; total := total + n;
update app.topic_explainers set core_idea = $v3$- Rigid system about an axis: L = Iω.
- Object about a point: L = rmv sin θ, θ between r and v.
- Constant net torque: angular impulse τ_netΔt = ΔL.
- Not tested: “the direction of angular momentum and angular impulse”; magnitudes with one-dimensional (CW or CCW) signs are expected.$v3$, what_students_need_to_understand = $v3$| Situation | What sets the value |
| Object moving in a straight line past P | r sin θ = perpendicular distance from P to the line (d at closest approach) |
| Same object, another point | L can differ (it does if r sin θ differs): name the point |
| Net torque-vs-time graph | Area = angular impulse = ΔL |
| L-vs-time graph | Slope = net torque |$v3$, how_this_becomes_points = $v3$1. Name the axis or point first: write “about P” or “about the axis”.
2. Choose L = Iω (rigid rotation about an axis) or L = rmv sin θ (object moving past a point).
3. For a change in L, use angular impulse = ΔL (τ_netΔt if τ_net is constant, else the area under τ_net vs t) with a stated CW or CCW positive sense.$v3$, answer_move = $v3$Full credit: (1) Angular momentum about P. (2) An object moving past a point: L = rmv sin θ. At closest approach, r from P is perpendicular to v, so sin θ = 1 and L = dmv; a point at another perpendicular distance from the line would give a different L.$v3$, common_point_loss = $v3$Weak: “It is just mv, because angular momentum is the same as linear momentum.” It breaks steps 1 and 2: no reference point is named, and mv is linear momentum, missing r sin θ.$v3$, practice_bridge = $v3$6.4 adds the parts' angular momenta about one axis and keeps the total constant when the net external torque is zero.$v3$, quick_take = null where subject_key='ap_physics_1' and status='published' and topic_code='6.3' and md5(concat_ws('|',core_idea,what_students_need_to_understand,how_this_becomes_points,answer_move,common_point_loss,practice_bridge,quick_take)) = '7dbc613820595b0cd6c92c9a4d21b3d4';
get diagnostics n = row_count; if n <> 1 then raise exception 'guard failed for 6.3'; end if; total := total + n;
update app.topic_explainers set core_idea = $v3$- Total L about an axis = sum of the parts' L about that axis.
- Net external torque on the system zero: total L constant; nonzero: L transfers to or from the surroundings.
- Internal angular impulses are equal and opposite: they redistribute L among the parts but do not change the total.$v3$, what_students_need_to_understand = $v3$A nonrigid system can change ω with L constant, because L = Iω:

| Change in shape | I | ω | L |
| Mass moved closer to the axis | decreases | increases | constant |
| Mass moved farther from the axis | increases | decreases | constant |$v3$, how_this_becomes_points = $v3$1. Define the system and justify that the net external torque about the axis is zero or negligible.
2. Write total L before = total L after (sum over the parts); with one shared ω, I₀ω₀ = Iω.
3. Solve for the new ω or I; do not assume either stays constant.$v3$, answer_move = $v3$Full credit: (1) System: student, platform and held masses; the external torque about the axis is negligible (low friction), so L is constant. (2) I₀ω₀ = Iω. (3) Pulling the masses inward lowers I, so ω increases to keep Iω constant.$v3$, common_point_loss = $v3$Weak: “Angular momentum and angular speed both stay the same because no external torque acts.” It breaks step 3: it holds ω constant even though pulling the masses inward reduces I.$v3$, practice_bridge = $v3$6.6: a satellite's angular momentum about the central object is constant in circular and elliptical orbits, the same conservation applied to a gravitational system.$v3$, quick_take = null where subject_key='ap_physics_1' and status='published' and topic_code='6.4' and md5(concat_ws('|',core_idea,what_students_need_to_understand,how_this_becomes_points,answer_move,common_point_loss,practice_bridge,quick_take)) = '82a0590d0570e96bb2655ebab46b0849';
get diagnostics n = row_count; if n <> 1 then raise exception 'guard failed for 6.4'; end if; total := total + n;
update app.topic_explainers set core_idea = $v3$- K_total = ½mv_cm² + ½I_cmω², with I about the center of mass.
- Rolling without slipping: Δx_cm = rΔθ, v_cm = rω, a_cm = rα.
- Not tested: “Rolling friction”; the “precise mathematical relationships between linear and angular quantities” while rolling while slipping (qualitative explanation is expected).$v3$, what_students_need_to_understand = $v3$| Condition | Without slipping | Slipping |
| v_cm and ω | Linked: v_cm = rω | Not directly related |
| Friction | Static; dissipates no energy (ideal case) | Kinetic; dissipates energy |
| What you give | Quantitative answers | Qualitative explanation |$v3$, how_this_becomes_points = $v3$1. Check whether rolling without slipping is stated or can be justified.
2. If it is, use ω = v_cm/r to link the two kinetic-energy terms.
3. Keep both ½mv_cm² and ½Iω²; if the object slips, explain the changes qualitatively, with no rω link.$v3$, answer_move = $v3$Full credit: (1) The cylinder rolls without slipping, so the rolling constraint applies. (2) ω = v_cm/R. (3) K = ½mv_cm² + ½Iω², with ω = v_cm/R in the rotational term.$v3$, common_point_loss = $v3$Weak: “Use any angular speed, because the translational kinetic energy already accounts for the rolling.” It breaks step 2: rolling without slipping fixes ω = v_cm/R, and ½mv_cm² does not contain the rotational energy.$v3$, practice_bridge = $v3$With 5.6 (τ_net = Iα) and Newton's second law for the center of mass, a_cm = rα joins the two equations for the acceleration of an object rolling without slipping.$v3$, quick_take = null where subject_key='ap_physics_1' and status='published' and topic_code='6.5' and md5(concat_ws('|',core_idea,what_students_need_to_understand,how_this_becomes_points,answer_move,common_point_loss,practice_bridge,quick_take)) = '576f77cb0afb913ebbba4651e6042b3b';
get diagnostics n = row_count; if n <> 1 then raise exception 'guard failed for 6.5'; end if; total := total + n;
update app.topic_explainers set core_idea = $v3$- U_g = −Gm₁m₂/r, zero at infinite separation, so U_g < 0 at any finite r.
- Satellite of negligible mass: the central object's motion is negligible.
- Escape speed: total mechanical energy = 0, so v_esc = √(2GM/r), M the central mass.
- Not tested: Kepler's first or second laws (CED 2.9).$v3$, what_students_need_to_understand = $v3$Name the orbit type, then read off what is constant:

| Quantity | Circular orbit | Elliptical orbit |
| Total mechanical energy | Constant | Constant |
| Satellite's angular momentum | Constant | Constant |
| U_g, K and speed | Constant | Change with r |$v3$, how_this_becomes_points = $v3$1. Choose the satellite-central-object system and name the orbit type.
2. Use U_g = −Gm₁m₂/r (zero at infinity), not a zero at the planet's surface.
3. Conserve only what the orbit keeps constant: in an ellipse, K + U_g, not K.$v3$, answer_move = $v3$Full credit: (1) Elliptical orbit; the system is the satellite and the central object. (2) As r decreases, U_g = −Gm₁m₂/r becomes more negative. (3) K + U_g stays constant, so K increases: yes, the kinetic energy changes.$v3$, common_point_loss = $v3$Weak: “No. If total mechanical energy is conserved, kinetic energy must be constant too.” It breaks step 3: it conserves K, which stays constant only in a circular orbit.$v3$, practice_bridge = $v3$Back in 2.9, gravity alone is the centripetal net force on a satellite in a circular orbit (Gm₁m₂/r² = m₂v²/r); that sets the speed, and so the constant K used here.$v3$, quick_take = null where subject_key='ap_physics_1' and status='published' and topic_code='6.6' and md5(concat_ws('|',core_idea,what_students_need_to_understand,how_this_becomes_points,answer_move,common_point_loss,practice_bridge,quick_take)) = '288e0abc0528a286016981a775bc3b2a';
get diagnostics n = row_count; if n <> 1 then raise exception 'guard failed for 6.6'; end if; total := total + n;
if total <> 6 then raise exception 'expected 6, got %', total; end if;
end
$mig$;
