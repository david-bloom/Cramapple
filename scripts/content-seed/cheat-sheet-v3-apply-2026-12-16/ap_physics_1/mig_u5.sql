do $mig$
declare n int; total int := 0;
begin
update app.topic_explainers set core_idea = $v3$- Δθ = θ − θ₀ in radians; average ω = Δθ/Δt, average α = Δω/Δt.
- Constant α: ω = ω₀ + αt; θ = θ₀ + ω₀t + ½αt²; ω² = ω₀² + 2α(θ − θ₀).
- Directions are CW or CCW about a given axis only; neither is positive by rule.
- One object can be a point for one motion and a rotating rigid body for another.$v3$, what_students_need_to_understand = $v3$Each linear quantity has an angular twin, and the graphs read the same way:

| Linear | Rotational |
| x (m) | θ (rad) |
| v (m/s) | ω (rad/s) |
| a (m/s²) | α (rad/s²) |
| Slope of x–t graph is v | Slope of θ–t graph is ω |
| Area under a–t graph is Δv | Area under α–t graph is Δω |
| Sign from the +x choice | Sign from the +CW or +CCW choice |$v3$, how_this_becomes_points = $v3$1. Name the axis and write +CW or +CCW before substituting anything.
2. Give ω₀, ω and α their signs from that choice, with angles in radians.
3. Use the constant-α equation that links the knowns to the unknown.$v3$, answer_move = $v3$Full credit: (1) About the wheel's axis, CCW is positive. (2) The wheel turns CCW and speeds up from rest, so α > 0. (3) ω = ω₀ + αt = 0 + αt > 0, so ω is positive. Had CW been chosen positive, the same motion would give a negative ω.$v3$, common_point_loss = $v3$Weak: “ω is negative because rotation is usually negative.” It breaks step 2: the sign comes from the stated +CCW convention, not from a universal rule.$v3$, practice_bridge = $v3$5.2 turns this ω and α, shared by every point of a rigid body, into each point's own speed and tangential acceleration.$v3$, quick_take = null where subject_key='ap_physics_1' and status='published' and topic_code='5.1' and md5(concat_ws('|',core_idea,what_students_need_to_understand,how_this_becomes_points,answer_move,common_point_loss,practice_bridge,quick_take)) = '349613d141a210791bb66b4b4250fba6';
get diagnostics n = row_count; if n <> 1 then raise exception 'guard failed for 5.1'; end if; total := total + n;
update app.topic_explainers set core_idea = $v3$- Δs = rΔθ; v = rω; a_T = rα, as magnitudes, with θ in radians.
- a_T = rα is the tangential acceleration only, not the total acceleration.
- Every point of a rigid system shares the same ω and α; s, v and a_T depend on the point's distance r from the axis.$v3$, what_students_need_to_understand = $v3$Two points on one rigid disk, same instant:

| Quantity | Point at r | Point at 2r |
| Δθ, ω, α | same | same |
| Arc length Δs | Δs | 2Δs |
| Speed v | v | 2v |
| Tangential acceleration a_T | a_T | 2a_T |$v3$, how_this_becomes_points = $v3$1. Identify the point and measure its r from the axis.
2. Apply the shared Δθ, ω or α with Δs = rΔθ, v = rω or a_T = rα for that point.
3. Compare points through the ratio of their radii.$v3$, answer_move = $v3$Full credit: (1) The marks are at r = R and r = 2R and share the angular speed ω. (2) Inner mark: v = Rω; outer mark: v = 2Rω. (3) 2Rω ÷ Rω = 2: the outer mark moves twice as fast. Shared ω does not mean shared v.$v3$, common_point_loss = $v3$Weak: “They have the same speed because they are on the same rigid disk.” It skips step 1: it never uses each mark's own radius, so it treats a shared ω as a shared v.$v3$, practice_bridge = $v3$5.6 uses a_T = rα as the constraint that ties a linear acceleration to an angular one.$v3$, quick_take = null where subject_key='ap_physics_1' and status='published' and topic_code='5.2' and md5(concat_ws('|',core_idea,what_students_need_to_understand,how_this_becomes_points,answer_move,common_point_loss,practice_bridge,quick_take)) = 'd337994c6aa048a9deb9a960ec0e0df4';
get diagnostics n = row_count; if n <> 1 then raise exception 'guard failed for 5.2'; end if; total := total + n;
update app.topic_explainers set core_idea = $v3$- τ = rF⊥ = rF sin θ, with r from the axis to where the force acts and θ the angle between r and F.
- Lever arm = perpendicular distance from the axis to the force's line of action.
- A force whose line of action passes through the axis exerts zero torque.
- Not tested: the direction of torque as a vector; magnitude with a CW or CCW sign is expected.$v3$, what_students_need_to_understand = $v3$Same force F, same point at distance r, different direction:

| Force direction relative to r | F⊥ | τ |
| Perpendicular (θ = 90°) | F | rF, the largest |
| At angle θ | F sin θ | rF sin θ |
| Along r, toward or away from the axis | 0 | 0 |$v3$, how_this_becomes_points = $v3$1. Choose the axis, mark where each force acts and draw its line of action.
2. Find F⊥ or the perpendicular lever arm, then τ = rF sin θ.
3. Give each torque a CW or CCW sign for the net-torque sum.$v3$, answer_move = $v3$Full credit: (1) Axis at the hinge; the force acts at distance r, and its line of action runs along the rod through the hinge. (2) The lever arm is 0 (equivalently θ = 180°, so F⊥ = F sin 180° = 0), so τ = r × 0 = 0.$v3$, common_point_loss = $v3$Weak: “The torque is rF because the force acts a distance r from the hinge.” It breaks step 2: it uses the full distance when the force points along the rod, where F⊥ = 0.$v3$, practice_bridge = $v3$5.5 sets the signed torques found here to a zero sum for equilibrium, and 5.6 divides their nonzero sum by I to get α.$v3$, quick_take = null where subject_key='ap_physics_1' and status='published' and topic_code='5.3' and md5(concat_ws('|',core_idea,what_students_need_to_understand,how_this_becomes_points,answer_move,common_point_loss,practice_bridge,quick_take)) = 'f27ee2dddc3f8c8231e7ff997bfd67b3';
get diagnostics n = row_count; if n <> 1 then raise exception 'guard failed for 5.3'; end if; total := total + n;
update app.topic_explainers set core_idea = $v3$- Point mass: I = mr²; several masses: I = Σmᵢrᵢ², each r from the axis.
- Among parallel axes, I is smallest through the center of mass; parallel axis: I′ = I_cm + Md², d = distance from the center-of-mass axis.
- Not tested: calculating I for more than five objects or outside a 2-D arrangement; extended-object I values are provided on the exam.$v3$, what_students_need_to_understand = $v3$Distance from the axis counts squared:

| Change | Effect on I |
| One point mass moved from r to 2r | Its mr² quadruples |
| Hoop vs solid disk, same mass and radius, central axis | Hoop is larger: more of its mass is far from the axis |$v3$, how_this_becomes_points = $v3$1. Locate the axis and measure each mass's own r from it.
2. Square each r and form mr² for every mass.
3. Add the contributions to get the total I.$v3$, answer_move = $v3$Full credit: (1) Masses m at R and m at 2R from the axis. (2) mR² and m(2R)² = 4mR². (3) I = mR² + 4mR² = 5mR²; the farther mass contributes four times as much.$v3$, common_point_loss = $v3$Weak: “The total is 2mR² because there are two masses and the radius is R.” It breaks step 1: the second mass is 2R from the axis, not R.$v3$, practice_bridge = $v3$5.6 uses this I, about the same axis, as the rotational resistance in α = Στ/I.$v3$, quick_take = null where subject_key='ap_physics_1' and status='published' and topic_code='5.4' and md5(concat_ws('|',core_idea,what_students_need_to_understand,how_this_becomes_points,answer_move,common_point_loss,practice_bridge,quick_take)) = '0e21d41e0558b8c728bcfb47177355c8';
get diagnostics n = row_count; if n <> 1 then raise exception 'guard failed for 5.4'; end if; total := total + n;
update app.topic_explainers set core_idea = $v3$- Rotational equilibrium: Στ = 0 about the axis, so ω is constant (an object that is not rotating stays not rotating).
- Unbalanced torques mean ω must be changing.
- Rotational and translational equilibrium are separate conditions: either can hold without the other.$v3$, what_students_need_to_understand = $v3$Force balance and torque balance control different motions:

| ΣF | Στ | Result |
| 0 | 0 | Center-of-mass velocity and ω both constant |
| 0 | not 0 | ω changes, e.g. equal, opposite forces at different lever arms |
| not 0 | 0 | Center of mass accelerates; ω constant |$v3$, how_this_becomes_points = $v3$1. Choose an axis; a force acting at that axis exerts zero torque about it.
2. Sum torques with CW/CCW signs and test or set Στ = 0.
3. Write ΣF = 0 on a separate line only if translational equilibrium is also asked.$v3$, answer_move = $v3$Full credit: Not necessarily. (1) Axis at the pivot. (2) With both forces on one side of the pivot at perpendicular lever arms d₁ ≠ d₂, their torques Fd₁ and Fd₂ are in opposite senses, so Στ has magnitude F|d₂ − d₁| ≠ 0; on opposite sides the torques are in the same sense and add. (3) ΣF = 0 shows translational balance only.$v3$, common_point_loss = $v3$Weak: “Yes, because equal and opposite forces mean the forces balance.” It skips step 2: it checks ΣF only and never sums torques.$v3$, practice_bridge = $v3$When Στ is not zero, 5.6 gives the resulting angular acceleration, α = Στ/I.$v3$, quick_take = null where subject_key='ap_physics_1' and status='published' and topic_code='5.5' and md5(concat_ws('|',core_idea,what_students_need_to_understand,how_this_becomes_points,answer_move,common_point_loss,practice_bridge,quick_take)) = '09dbf3cea4248098d49f5a8dd72ec1f1';
get diagnostics n = row_count; if n <> 1 then raise exception 'guard failed for 5.5'; end if; total := total + n;
update app.topic_explainers set core_idea = $v3$- α = Στ/I, with the net torque and I about the same axis.
- For the same I, a larger net torque gives a larger α; for the same torque, a larger I gives a smaller α.
- A rotating rigid system may need a linear analysis and a rotational analysis done separately.$v3$, what_students_need_to_understand = $v3$The same force can appear in both analyses, in different roles:

| Asked for | Equation | Resistance |
| Linear acceleration of the center of mass | ΣF = ma | Mass m |
| Angular acceleration | Στ = Iα | I about the axis |
| Link, e.g. a string that does not slip on a pulley | a_T = rα | A constraint between the two |$v3$, how_this_becomes_points = $v3$1. Sum torques about the rotation axis with a stated +CW or +CCW.
2. Use I about that same axis and solve α = Στ/I.
3. Connect to a linear acceleration only through a valid constraint such as a_T = rα.$v3$, answer_move = $v3$Full credit: (1) CW is positive; the net torque has magnitude τ and is clockwise, so Στ = +τ. (2) α = Στ/I = +τ/I, a clockwise angular acceleration.$v3$, common_point_loss = $v3$Weak: “α is τ divided by mass because torque is a force-like quantity.” It breaks step 2: the rotational resistance is I about the axis, not the mass.$v3$, practice_bridge = $v3$6.3 multiplies a constant (or average) net torque by Δt to get the change in angular momentum (angular impulse).$v3$, quick_take = null where subject_key='ap_physics_1' and status='published' and topic_code='5.6' and md5(concat_ws('|',core_idea,what_students_need_to_understand,how_this_becomes_points,answer_move,common_point_loss,practice_bridge,quick_take)) = 'e4df005557229d3a7ccb1324c4bb4d19';
get diagnostics n = row_count; if n <> 1 then raise exception 'guard failed for 5.6'; end if; total := total + n;
if total <> 6 then raise exception 'expected 6, got %', total; end if;
end
$mig$;
