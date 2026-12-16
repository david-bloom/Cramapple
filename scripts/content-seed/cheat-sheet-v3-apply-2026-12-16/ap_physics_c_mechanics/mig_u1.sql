do $mig$
declare n int; total int := 0;
begin
update app.topic_explainers set core_idea = $v3$- A resultant comes from adding matching components (î with î, ĵ with ĵ, k̂ with k̂); adding magnitudes gives the right size only when the vectors point the same way.
- Magnitude from components: |C| = √(C_x² + C_y²), with + C_z² in three dimensions.$v3$, what_students_need_to_understand = $v3$Why adding magnitudes fails: the resultant's size depends on the angle between them.

| A and B point | Magnitude of A + B |
| The same way | Sum of the magnitudes, the largest possible |
| Perpendicular | √(sum of the squared magnitudes) |
| Opposite ways | Larger magnitude minus the smaller |
| At any other angle | Between those extremes; use components |$v3$, how_this_becomes_points = $v3$1. Write each vector in î, ĵ (and k̂) components, keeping each sign tied to its axis.
2. Add or subtract matching components separately to get the resultant in unit-vector notation.
3. Only then recombine into a magnitude (and a direction, if asked).$v3$, answer_move = $v3$Full credit: (1) A = 3î + 4ĵ km and B = −1î + 2ĵ km. (2) C = (3 + (−1))î + (4 + 2)ĵ = 2î + 6ĵ km. (3) |C| = √(2² + 6²) = √40 ≈ 6.32 km, less than 7.24 km because A and B do not point the same way.$v3$, common_point_loss = $v3$Weak: “|A| = 5 km and |B| ≈ 2.24 km, so the total displacement is 5 + 2.24 = 7.24 km.” It skips step 2: it adds magnitudes of vectors that point different ways instead of adding matching components.$v3$, practice_bridge = $v3$Topic 1.4 adds a boat's velocity relative to the water and the water's velocity relative to the ground with this same component sum.$v3$, quick_take = null where subject_key='ap_physics_c_mechanics' and status='published' and topic_code='1.1' and md5(concat_ws('|',core_idea,what_students_need_to_understand,how_this_becomes_points,answer_move,common_point_loss,practice_bridge,quick_take)) = 'b5958899a054811a6be98c07edce22ab';
get diagnostics n = row_count; if n <> 1 then raise exception 'guard failed for 1.1'; end if; total := total + n;
update app.topic_explainers set core_idea = $v3$- Given a function of time, differentiate for a value at one instant (x → v → a, so a = d²x/dt²); integrate over an interval for a change (a → Δv, v → Δx).
- Average velocity and average acceleration depend only on the position or velocity at the interval's two ends.$v3$, what_students_need_to_understand = $v3$Average or instantaneous decides the method:

| Asked for | From a function x(t) | From two data points |
| Average velocity over [t₁, t₂] | [x(t₂) − x(t₁)]/(t₂ − t₁) | Δx/Δt |
| Velocity at one instant | dx/dt evaluated at that t | Not fixed by the data |
| Acceleration at one instant | dv/dt evaluated at that t | Not fixed by the data |$v3$, how_this_becomes_points = $v3$1. Decide whether the question asks for an average over an interval or a value at one instant.
2. For an instantaneous value from a function of time, differentiate: v = dx/dt, then a = dv/dt.
3. Evaluate at the requested time, with units.$v3$, answer_move = $v3$Full credit: (1) The question asks for instantaneous values at t = 2 s. (2) From x(t) = 2t³ − 6t² + 4t (x in m, t in s): v(t) = dx/dt = 6t² − 12t + 4; a(t) = dv/dt = 12t − 12. (3) v(2 s) = 24 − 24 + 4 = 4 m/s and a(2 s) = 24 − 12 = 12 m/s². The average from 0 to 2 s is 0 m/s only because x(0) = x(2 s).$v3$, common_point_loss = $v3$Weak: “x(0) = 0 m and x(2 s) = 0 m, so the average velocity is 0 m/s, and that's the velocity at t = 2 s.” It breaks step 1: it answers a question about one instant with an average over 2 s.$v3$, practice_bridge = $v3$Topic 1.3 runs this chain in reverse: when a(t) is not constant, Δv comes from integrating a(t) over the interval.$v3$, quick_take = null where subject_key='ap_physics_c_mechanics' and status='published' and topic_code='1.2' and md5(concat_ws('|',core_idea,what_students_need_to_understand,how_this_becomes_points,answer_move,common_point_loss,practice_bridge,quick_take)) = '98c1abc2c1a4ac3047ee3f34c0a8e71a';
get diagnostics n = row_count; if n <> 1 then raise exception 'guard failed for 1.2'; end if; total := total + n;
update app.topic_explainers set core_idea = $v3$- First decide the regime: constant acceleration (the three kinematic equations, along any one axis) or acceleration that varies with time (integrate, with the interval's limits).
- g ≈ 10 m/s² in numeric work; 9.8 or 9.81 m/s² is not penalized.$v3$, what_students_need_to_understand = $v3$Δv over an interval always equals the average acceleration × Δt; the shape of a(t) decides how to get that average:

| a(t) is | Δv from |
| Constant | a × Δt (v = v₀ + at) |
| Linear in t | ∫ a dt, or the midpoint value × Δt |
| Any other function of t | ∫ a dt; the midpoint value × Δt is not generally exact |$v3$, how_this_becomes_points = $v3$1. Check whether the acceleration is constant over the interval.
2. If it is constant, use the kinematic equations; if it is a function of time, set up Δv_x = ∫ a_x dt or Δx = ∫ v_x dt, with the interval's limits.
3. Do the algebra, or evaluate the antiderivative at both limits and subtract; give units.$v3$, answer_move = $v3$Full credit: (1) a_x(t) = 4t² changes with time, so the constant-acceleration equations do not apply. (2) Δv_x = ∫₀³ 4t² dt. (3) Δv_x = [4t³/3] from 0 to 3 = 4(27)/3 − 0 = 36 m/s.$v3$, common_point_loss = $v3$Weak: “a(1.5 s) = 4(1.5)² = 9 m/s², so Δv = 9 × 3 = 27 m/s.” It breaks step 2: a = 4t² is not constant, so Δv needs the integral; for this nonlinear a(t) the midpoint value is not the average acceleration.$v3$, practice_bridge = $v3$Topic 4.2 uses the same setup for a force that varies with time: Δp = ∫ F(t) dt, evaluated with the interaction's real limits.$v3$, quick_take = null where subject_key='ap_physics_c_mechanics' and status='published' and topic_code='1.3' and md5(concat_ws('|',core_idea,what_students_need_to_understand,how_this_becomes_points,answer_move,common_point_loss,practice_bridge,quick_take)) = 'ae2c7243880f82f1bf8bc2525a6aad18';
get diagnostics n = row_count; if n <> 1 then raise exception 'guard failed for 1.3'; end if; total := total + n;
update app.topic_explainers set core_idea = $v3$- Chain the frames as vectors: v(A rel C) = v(A rel B) + v(B rel C); the inner labels (B) match.
- Relative-velocity addition is not limited to one dimension: two-dimensional cases, such as a boat crossing a river, are added by components.$v3$, what_students_need_to_understand = $v3$Combining the object's velocity in the frame with the frame's velocity:

| The two velocities are | Resultant velocity |
| Parallel, same direction | Sum of the speeds, in that direction |
| Parallel, opposite | Difference of the speeds, toward the larger; zero if equal |
| Perpendicular | √(sum of the squares); direction from arctan of the components |$v3$, how_this_becomes_points = $v3$1. Write the frame equation with labels, for example v(boat rel ground) = v(boat rel water) + v(water rel ground).
2. Put every velocity in components on one set of axes and add matching components.
3. Recombine into a magnitude and a direction, and name the frame it is measured in.$v3$, answer_move = $v3$Full credit: (1) v(boat rel ground) = v(boat rel water) + v(water rel ground). (2) With east as î and north as ĵ: 4ĵ + 3î = 3î + 4ĵ m/s. (3) |v| = √(3² + 4²) = 5 m/s, at arctan(4/3) ≈ 53.1° north of east, relative to the ground.$v3$, common_point_loss = $v3$Weak: “The boat's speed relative to the ground is 4 m/s + 3 m/s = 7 m/s.” It breaks step 2: the two velocities are perpendicular, so their speeds cannot be added as plain numbers.$v3$, practice_bridge = $v3$Because acceleration is the same in every inertial frame, Newton's second law (Topic 2.5) gives the same net force from any inertial frame.$v3$, quick_take = null where subject_key='ap_physics_c_mechanics' and status='published' and topic_code='1.4' and md5(concat_ws('|',core_idea,what_students_need_to_understand,how_this_becomes_points,answer_move,common_point_loss,practice_bridge,quick_take)) = 'db3d011c720d7010815be0907ae0f416';
get diagnostics n = row_count; if n <> 1 then raise exception 'guard failed for 1.4'; end if; total := total + n;
update app.topic_explainers set core_idea = $v3$- Scope: the CED only expects you to quantitatively analyze motion in two dimensions.
- Launch components: v_x0 = v₀ cos θ and v_y0 = v₀ sin θ, with θ measured from the horizontal.
- The axes share only the time; at a projectile's peak v_y = 0 while v_x is unchanged.$v3$, what_students_need_to_understand = $v3$Which axis answers which question (projectile, up positive, no air drag):

| Asked for | Axis |
| Time to the peak | Vertical: v_y0/g |
| Maximum height above the launch | Vertical: v_y0²/(2g) |
| Range, equal launch and landing heights | Vertical gives time 2v_y0/g; then v_x0 × that time |
| Speed at an instant | Both, combined last: √(v_x² + v_y²) |$v3$, how_this_becomes_points = $v3$1. Resolve the launch velocity into v_x0 and v_y0.
2. For each quantity asked, pick the axis that governs it, with that axis's own acceleration and initial velocity.
3. Solve each axis on its own, passing only the shared time between them; combine components only if a single resultant is asked.$v3$, answer_move = $v3$Full credit: (1) v_x0 = (25 m/s) cos 37° ≈ 20 m/s; v_y0 = (25 m/s) sin 37° ≈ 15 m/s. (2) Both questions are vertical: a_y = −g, and v_y = 0 at the peak. (3) t = v_y0/g = (15 m/s)/(10 m/s²) = 1.5 s; H = v_y0²/(2g) = (225 m²/s²)/(20 m/s²) = 11.25 m. The horizontal 20 m/s is not needed for either.$v3$, common_point_loss = $v3$Weak: “Time to the peak is 25/10 = 2.5 s, and the maximum height is 625/20 = 31.25 m.” It skips step 1: it uses the full 25 m/s launch speed where only the vertical component belongs.$v3$, practice_bridge = $v3$Topic 2.5 applies the same split to forces: Newton's second law is written separately along each axis, with components found by the same sine and cosine.$v3$, quick_take = null where subject_key='ap_physics_c_mechanics' and status='published' and topic_code='1.5' and md5(concat_ws('|',core_idea,what_students_need_to_understand,how_this_becomes_points,answer_move,common_point_loss,practice_bridge,quick_take)) = '54080dfa34f88ffdd42486265945e746';
get diagnostics n = row_count; if n <> 1 then raise exception 'guard failed for 1.5'; end if; total := total + n;
if total <> 5 then raise exception 'expected 5, got %', total; end if;
end
$mig$;
