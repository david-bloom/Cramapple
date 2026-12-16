do $mig$
declare n int; total int := 0;
begin
update app.topic_explainers set core_idea = $v3$- p = mv: a vector in the direction of v, in kg·m/s.
- System momentum is the vector sum of its objects' momenta.
- Collision model: forces between the objects are much larger than the net external force during the interaction, so only the states just before and just after need analysis.
- Explosion model: internal forces push objects in the system apart.$v3$, what_students_need_to_understand = $v3$How to add momenta for a system:

| Motion | System total |
| Along one line | choose a positive direction; add signed values mv |
| In two dimensions | add Σp_x and Σp_y separately; magnitude √((Σp_x)² + (Σp_y)²) and direction come last |$v3$, how_this_becomes_points = $v3$1. Choose axes: a positive x and y direction.
2. Write each object's momentum as signed components, p_x = mv_x and p_y = mv_y.
3. Sum each component, then combine into a magnitude and direction if asked.$v3$, answer_move = $v3$Full credit: (1) East = +x, north = +y. (2) Puck 1: p_x = mv, p_y = 0; puck 2: p_x = 0, p_y = mv. (3) Total = mv î + mv ĵ, magnitude √((mv)² + (mv)²) = √2·mv, at 45° between east and north.$v3$, common_point_loss = $v3$Weak: “mv + mv = 2mv,” for equal pucks moving east and north at speed v. It skips step 2: the momenta are perpendicular, so adding magnitudes loses the direction and overstates the total.$v3$, practice_bridge = $v3$4.3 sets these component totals before an interaction equal to the totals after it, one equation per component, when the external impulse on the system is zero or negligible.$v3$, quick_take = null where subject_key='ap_physics_c_mechanics' and status='published' and topic_code='4.1' and md5(concat_ws('|',core_idea,what_students_need_to_understand,how_this_becomes_points,answer_move,common_point_loss,practice_bridge,quick_take)) = '98294348aa42809a59b272527f7e3780';
get diagnostics n = row_count; if n <> 1 then raise exception 'guard failed for 4.1'; end if; total := total + n;
update app.topic_explainers set core_idea = $v3$- J = ∫ from t₁ to t₂ of F_net dt = Δp: a vector along Δp (the net force's direction, if that direction is fixed); 1 N·s = 1 kg·m/s.
- F_net = dp/dt; only for constant mass does it reduce to m dv/dt = ma.
- Variable mass is in scope, and ma alone misses it: a conveyor at constant v gaining mass that lands at rest needs F_net = (dm/dt)v.$v3$, what_students_need_to_understand = $v3$Read impulse and force from graphs:

| Graph | Feature | Gives |
| F_net vs t | signed area, ∫F_net dt | impulse J = Δp |
| p vs t | slope, dp/dt | F_net |

Force × time equals the area only for a constant force or a given average force; a force that varies with t needs the integral.$v3$, how_this_becomes_points = $v3$1. Write J = ∫ from t₁ to t₂ of F_net(t) dt, with the interaction's actual limits.
2. Evaluate the definite integral (the signed area under F-vs-t).
3. State J with its direction, and set it equal to Δp if a velocity change is asked.$v3$, answer_move = $v3$Full credit: (1) F varies with t, so J = ∫₀ᵀ Ct dt. (2) J = [½Ct²] from 0 to T = ½CT², the triangle's area. (3) J = ½CT² in the +x direction, equal to the cart's Δp.$v3$, common_point_loss = $v3$Weak: “J = F(T) × T = CT²” for F(t) = Ct from 0 to T. It skips step 1: final force times total time treats the triangle under the F-vs-t graph as a rectangle and doubles the impulse.$v3$, practice_bridge = $v3$6.3 is the rotational counterpart: angular impulse ∫τ dt = ΔL.$v3$, quick_take = null where subject_key='ap_physics_c_mechanics' and status='published' and topic_code='4.2' and md5(concat_ws('|',core_idea,what_students_need_to_understand,how_this_becomes_points,answer_move,common_point_loss,practice_bridge,quick_take)) = '39f7f3d3dc58fa6c84d5eb4ff4ddef52';
get diagnostics n = row_count; if n <> 1 then raise exception 'guard failed for 4.2'; end if; total := total + n;
update app.topic_explainers set core_idea = $v3$- Zero net external force on the chosen system: total momentum is constant, and so is v_cm = Σmᵢvᵢ/Σmᵢ.
- Nonzero net external force: momentum transfers between the system and its environment.
- Scope: quantitative analysis of collisions and interactions in one or two dimensions; three-dimensional collisions may be analyzed qualitatively.$v3$, what_students_need_to_understand = $v3$Why a system total survives a collision:

| System | Force from the other puck | Its momentum |
| One puck alone | external | changes |
| Both pucks | internal: equal and opposite impulses (Newton's third law) | constant if the external impulse is negligible |$v3$, how_this_becomes_points = $v3$1. Name the system and say why the external impulse is zero or negligible during the interaction.
2. Write one equation per component: Σp_x before = Σp_x after, Σp_y before = Σp_y after.
3. Solve the component equations together for the unknowns.$v3$, answer_move = $v3$Full credit: (1) System: both identical pucks (mass m; one moving east at v₀, one at rest); the external impulse during the brief collision is negligible. (2) East = +x, puck 1 deflected above the line, puck 2 below: x: mv₀ = mv₁ cos θ₁ + mv₂ cos θ₂; y: 0 = mv₁ sin θ₁ − mv₂ sin θ₂. Step 3 solves these together once enough of v₁, v₂, θ₁, θ₂ is given.$v3$, common_point_loss = $v3$Weak: “Initial momentum magnitude equals final momentum magnitude,” for a puck moving east that strikes an identical puck at rest, both then moving off at angles. It breaks step 2: one scalar equation replaces the separate x and y equations and loses a component constraint.$v3$, practice_bridge = $v3$4.4 keeps these equations for every collision type and decides whether a kinetic-energy equation may be added.$v3$, quick_take = null where subject_key='ap_physics_c_mechanics' and status='published' and topic_code='4.3' and md5(concat_ws('|',core_idea,what_students_need_to_understand,how_this_becomes_points,answer_move,common_point_loss,practice_bridge,quick_take)) = 'cc50841355e301855af1431f3e0ba907';
get diagnostics n = row_count; if n <> 1 then raise exception 'guard failed for 4.3'; end if; total := total + n;
update app.topic_explainers set core_idea = $v3$- Collision type is about kinetic energy: with negligible external impulse, momentum is conserved in every type.
- Kinetic energy lost in a collision is transformed by nonconservative forces into other forms: internal or thermal energy, sound, deformation.$v3$, what_students_need_to_understand = $v3$| Type | System K | Equations to solve with |
| Elastic | after = before (each object's K can change) | momentum + K_before = K_after |
| Inelastic | decreases | momentum only |
| Perfectly inelastic (objects stick) | decreases | momentum + one shared final velocity |$v3$, how_this_becomes_points = $v3$1. Check the external impulse is negligible, then write momentum conservation for the system.
2. Identify the collision type: stated elastic, the objects stick, or test it by comparing K_before and K_after.
3. Add only that type's condition: K_before = K_after if elastic; one shared v_f if they stick.$v3$, answer_move = $v3$Full credit: (1) Two-cart system on a frictionless track: external impulse negligible, so m₁v₁ + m₂v₂ = (m₁ + m₂)v_f. (2) The carts stick: perfectly inelastic, so some K becomes internal energy, sound or thermal energy; K_before = K_after is not valid. (3) Shared velocity only: v_f = (m₁v₁ + m₂v₂)/(m₁ + m₂).$v3$, common_point_loss = $v3$Weak: “Both p and K equations hold, because without friction no energy leaves,” for carts that stick. It breaks step 2: the net external impulse along the track is negligible, but sticking makes the collision perfectly inelastic, so K is not conserved.$v3$, practice_bridge = $v3$6.4 applies the same split to rotating collisions: angular momentum is conserved when the net external torque is zero, but kinetic energy only if the collision is elastic.$v3$, quick_take = null where subject_key='ap_physics_c_mechanics' and status='published' and topic_code='4.4' and md5(concat_ws('|',core_idea,what_students_need_to_understand,how_this_becomes_points,answer_move,common_point_loss,practice_bridge,quick_take)) = '485321aeb59797b9e72569dced47080a';
get diagnostics n = row_count; if n <> 1 then raise exception 'guard failed for 4.4'; end if; total := total + n;
if total <> 4 then raise exception 'expected 4, got %', total; end if;
end
$mig$;
