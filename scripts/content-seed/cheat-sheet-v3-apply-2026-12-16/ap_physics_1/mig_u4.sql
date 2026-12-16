do $mig$
declare n int; total int := 0;
begin
update app.topic_explainers set core_idea = $v3$- p = mv: momentum is a vector in the direction of the velocity.
- In one dimension, choose a positive direction; each momentum is then a signed value in kg·m/s.
- System momentum is the sum of the objects' momenta.
- "Momentum" means linear momentum unless a question states otherwise.$v3$, what_students_need_to_understand = $v3$Why momentum suits interactions:

- Collision model: the forces between the objects are much larger than the net external force during the interaction, so only the states just before and just after need analysis.
- Explosion model: internal forces push objects within the system apart.$v3$, how_this_becomes_points = $v3$1. Choose a positive direction.
2. Write p = mv for each object, giving each velocity its sign.
3. Add the signed momenta to get the system total.$v3$, answer_move = $v3$Full credit: (1) Right is positive. (2) Cart A: p = (2 kg)(+3 m/s) = +6 kg·m/s; cart B: p = (1 kg)(−6 m/s) = −6 kg·m/s. (3) System total = +6 + (−6) = 0 kg·m/s.$v3$, common_point_loss = $v3$Weak: “Both carts have momentum 6 kg·m/s, so the total is 12 kg·m/s.” It breaks step 2: cart B moves left, so its momentum is −6 kg·m/s; adding magnitudes loses the direction.$v3$, practice_bridge = $v3$4.3 sets this signed system total before a collision or explosion equal to the total after it, when the external impulse on the system is negligible.$v3$, quick_take = null where subject_key='ap_physics_1' and status='published' and topic_code='4.1' and md5(concat_ws('|',core_idea,what_students_need_to_understand,how_this_becomes_points,answer_move,common_point_loss,practice_bridge,quick_take)) = '41f8d81d16983781042c9b3a261657c7';
get diagnostics n = row_count; if n <> 1 then raise exception 'guard failed for 4.1'; end if; total := total + n;
update app.topic_explainers set core_idea = $v3$- Impulse: J = FΔt = Δp, with F the average net force over Δt and Δp = final momentum − initial momentum.
- J points in the direction of the net force; 1 N·s = 1 kg·m/s.
- Not required: quantitative analysis of systems whose mass changes with time.$v3$, what_students_need_to_understand = $v3$Read impulse and force from graphs:

| Graph | Feature | Gives |
| Net force vs time | signed area | impulse = Δp |
| Momentum vs time | slope | net force |

With constant mass, Δp/Δt = mΔv/Δt = ma: Newton's second law follows from the impulse-momentum theorem.$v3$, how_this_becomes_points = $v3$1. Choose a positive direction; write the initial and final momentum with signs.
2. Find Δp = final − initial (or the signed area under a net force-vs-time graph).
3. State the impulse as Δp, in N·s, with its sign or direction.$v3$, answer_move = $v3$Full credit: (1) Right is positive: initial p = (0.50 kg)(+4 m/s) = +2 kg·m/s; final p = 0 (the cart stops). (2) Δp = 0 − (+2) = −2 kg·m/s. (3) J = −2 N·s: 2 N·s leftward, the direction of the net force.$v3$, common_point_loss = $v3$Weak: “The impulse is (0.50)(4) = +2 kg·m/s, the cart's starting momentum.” It skips step 2: it never subtracts, so it reports p, not Δp, and gets the sign wrong.$v3$, practice_bridge = $v3$4.3 shows that the equal and opposite impulses two colliding objects exert on each other cancel, so the system's total momentum stays constant when the external impulse is negligible.$v3$, quick_take = null where subject_key='ap_physics_1' and status='published' and topic_code='4.2' and md5(concat_ws('|',core_idea,what_students_need_to_understand,how_this_becomes_points,answer_move,common_point_loss,practice_bridge,quick_take)) = 'dc5f85e2c4e97b35eb47eff8ecc2e24e';
get diagnostics n = row_count; if n <> 1 then raise exception 'guard failed for 4.2'; end if; total := total + n;
update app.topic_explainers set core_idea = $v3$- Zero net external force on a chosen system: total momentum and center-of-mass velocity (Σmv/Σm) stay constant.
- A nonzero net external force transfers momentum to or from the environment.
- Scope: 1-D quantitative; 2-D semiquantitative (set up equations, reason how a changed mass, speed or angle affects others); no simultaneous-equation solving.$v3$, what_students_need_to_understand = $v3$The system choice decides what is conserved:

| System | Impulse from the other cart | Momentum during the collision |
| Cart A alone | external | changes |
| Carts A + B | internal, equal and opposite pair (Newton's third law) | total constant if external impulse is negligible |$v3$, how_this_becomes_points = $v3$1. Name the system and check that the external impulse on it is negligible during the interaction.
2. Set total momentum just before = total just after, each term signed.
3. Solve that system equation for the unknown, or judge the claim for the whole system, not for one object.$v3$, answer_move = $v3$Full credit: (1) System: carts A and B; on the nearly frictionless track, external impulse from friction is negligible during the short collision. (2) A's impulse on B is equal and opposite to B's impulse on A, so A's loss equals B's gain: total before = total after. (3) The claim is wrong: momentum is conserved for the two-cart system, not for each cart separately.$v3$, common_point_loss = $v3$Weak: “The student is right: cart A lost momentum, so conservation was broken.” It skips step 1: it treats cart A alone as the system, so B's equal gain is never counted.$v3$, practice_bridge = $v3$4.4 keeps this equation for elastic, inelastic and stick-together collisions; total kinetic energy separates elastic from inelastic, and sticking together marks perfectly inelastic.$v3$, quick_take = null where subject_key='ap_physics_1' and status='published' and topic_code='4.3' and md5(concat_ws('|',core_idea,what_students_need_to_understand,how_this_becomes_points,answer_move,common_point_loss,practice_bridge,quick_take)) = '65ff1b7a8fa8dc8b88e7110023a528fb';
get diagnostics n = row_count; if n <> 1 then raise exception 'guard failed for 4.3'; end if; total := total + n;
update app.topic_explainers set core_idea = $v3$- Elastic: total system kinetic energy after = before (each object's KE can still change).
- Inelastic: total system KE decreases; nonconservative forces transform it into other forms of energy.
- Perfectly inelastic: the objects stick and share one final velocity.$v3$, what_students_need_to_understand = $v3$Two separate tests:

| Question | Test | Depends on collision type? |
| Is momentum conserved? | Is external impulse negligible? | No |
| Elastic or inelastic? | Compare total KE before and after | Yes: it defines the type |
| Center-of-mass velocity? | Σmv/Σm | No: same in elastic and inelastic versions of an isolated collision |$v3$, how_this_becomes_points = $v3$1. With negligible external impulse, use momentum conservation for the system to find or compare final velocities.
2. Compare total KE before and after to classify the collision.
3. Use KE conservation as an equation only if the collision is elastic.$v3$, answer_move = $v3$Full credit: (1) On the nearly frictionless track, treat the net external impulse during the collision as negligible: total momentum of the two-cart system is conserved, and it gives the shared final velocity. (2) The carts stick, so the collision is perfectly inelastic: some KE is transformed into other forms, and total KE decreases. (3) So KE conservation cannot be used here, and the KE loss does not mean momentum was lost.$v3$, common_point_loss = $v3$Weak: “The student is right: if kinetic energy is lost, momentum must be lost too.” It skips step 1: losing KE only classifies the collision; it says nothing about whether momentum is conserved.$v3$, practice_bridge = $v3$6.4 runs the same system test for rotation: angular momentum stays constant when the net external torque is zero.$v3$, quick_take = null where subject_key='ap_physics_1' and status='published' and topic_code='4.4' and md5(concat_ws('|',core_idea,what_students_need_to_understand,how_this_becomes_points,answer_move,common_point_loss,practice_bridge,quick_take)) = '19ff9f1749bf22c8607f8e5e8f712b57';
get diagnostics n = row_count; if n <> 1 then raise exception 'guard failed for 4.4'; end if; total := total + n;
if total <> 4 then raise exception 'expected 4, got %', total; end if;
end
$mig$;
