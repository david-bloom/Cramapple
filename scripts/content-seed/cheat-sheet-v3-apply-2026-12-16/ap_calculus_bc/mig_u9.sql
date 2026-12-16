do $mig$
declare n int; total int := 0;
begin
update app.topic_explainers set core_idea = $v3$- For x = x(t), y = y(t): dy/dx = (dy/dt)/(dx/dt), provided dx/dt ≠ 0.
- The slope comes out as a function of t: evaluate it at the t-value of the point.$v3$, what_students_need_to_understand = $v3$Each rate answers a different question:

| Expression | What it measures |
| dx/dt | horizontal change per unit t |
| dy/dt | vertical change per unit t, not the slope |
| (dy/dt)/(dx/dt) | slope: y-change per unit x |$v3$, how_this_becomes_points = $v3$1. Differentiate each component: dx/dt and dy/dt, on separate lines.
2. Divide with dy/dt on top and dx/dt below.
3. Simplify and state that the result holds only where dx/dt ≠ 0.$v3$, answer_move = $v3$Full credit: For x(t) = t², y(t) = t³: (1) dx/dt = 2t and dy/dt = 3t². (2) dy/dx = (3t²)/(2t). (3) dy/dx = 3t/2, for t ≠ 0, where dx/dt = 2t ≠ 0.$v3$, common_point_loss = $v3$Weak: “dy/dx = 3t² because y′ is the slope.” It breaks step 2: 3t² is dy/dt, the change in y per unit t, and it was never divided by dx/dt.$v3$, practice_bridge = $v3$9.2 differentiates this t-expression again and divides by dx/dt a second time to get concavity.$v3$, quick_take = null where subject_key='ap_calculus_bc' and status='published' and topic_code='9.1' and md5(concat_ws('|',core_idea,what_students_need_to_understand,how_this_becomes_points,answer_move,common_point_loss,practice_bridge,quick_take)) = '2c60ea679132c78852dd5c9c090981ec';
get diagnostics n = row_count; if n <> 1 then raise exception 'guard failed for 9.1'; end if; total := total + n;
update app.topic_explainers set core_idea = $v3$- d²y/dx² = [d/dt (dy/dx)] ÷ (dx/dt), provided dx/dt ≠ 0.
- d²y/dx² > 0: concave up; d²y/dx² < 0: concave down.$v3$, what_students_need_to_understand = $v3$- d/dt (dy/dx) is the slope's change per unit t; dividing by dx/dt converts it to change per unit x.
- The sign can flip: where dx/dt < 0, d²y/dx² has the opposite sign of d/dt (dy/dx).$v3$, how_this_becomes_points = $v3$1. Find dy/dx as a function of t.
2. Differentiate dy/dx with respect to t.
3. Divide that result by dx/dt; read its sign for concavity if asked.$v3$, answer_move = $v3$Full credit: (Illustrative curve, chosen to match the given values.) x = 2t, y = 2t³. (1) dx/dt = 2, dy/dt = 6t², so dy/dx = 6t²/2 = 3t². (2) d/dt (dy/dx) = 6t. (3) d²y/dx² = 6t ÷ 2 = 3t, so the curve is concave up for t > 0.$v3$, common_point_loss = $v3$Weak: “d²y/dx² = 6t, because that is the derivative of the slope.” It stops after step 2: 6t is d/dt (dy/dx), and it was never divided by dx/dt.$v3$, practice_bridge = $v3$9.6 uses the same idea for motion: a(t) is the t-derivative of velocity, while concavity of the path needs the extra ÷ dx/dt.$v3$, quick_take = null where subject_key='ap_calculus_bc' and status='published' and topic_code='9.2' and md5(concat_ws('|',core_idea,what_students_need_to_understand,how_this_becomes_points,answer_move,common_point_loss,practice_bridge,quick_take)) = '7f173e53de60be20c2c715bdf400dc73';
get diagnostics n = row_count; if n <> 1 then raise exception 'guard failed for 9.2'; end if; total := total + n;
update app.topic_explainers set core_idea = $v3$- Arc length for a ≤ t ≤ b: L = ∫ from a to b √((dx/dt)² + (dy/dt)²) dt.
- It counts path length, so a curve traced twice on [a, b] is counted twice.$v3$, what_students_need_to_understand = $v3$The integrand decides what is measured:

| Integral from a to b | Gives |
| ∫ dx/dt dt | net horizontal change x(b) − x(a) only |
| ∫ √((dx/dt)² + (dy/dt)²) dt | length along the curve, never negative |$v3$, how_this_becomes_points = $v3$1. Take the t-bounds from the problem.
2. Find dx/dt and dy/dt.
3. Integrate √((dx/dt)² + (dy/dt)²) over those bounds.$v3$, answer_move = $v3$Full credit: (Illustrative numbers, chosen for this model answer.) x = t², y = t³. (1) 0 ≤ t ≤ 1. (2) dx/dt = 2t, dy/dt = 3t². (3) L = ∫ from 0 to 1 √(4t² + 9t⁴) dt = (13√13 − 8)/27 ≈ 1.440.$v3$, common_point_loss = $v3$Weak: “x′(t) alone is enough, because x controls the horizontal position, so it gives the whole length.” It breaks step 3: the integrand drops dy/dt, so vertical motion is ignored.$v3$, practice_bridge = $v3$The integrand is the speed of 9.6, so the same integral gives a particle's total distance traveled.$v3$, quick_take = null where subject_key='ap_calculus_bc' and status='published' and topic_code='9.3' and md5(concat_ws('|',core_idea,what_students_need_to_understand,how_this_becomes_points,answer_move,common_point_loss,practice_bridge,quick_take)) = '4ff1c05ac4314a7f12acb182fdb8e100';
get diagnostics n = row_count; if n <> 1 then raise exception 'guard failed for 9.3'; end if; total := total + n;
update app.topic_explainers set core_idea = $v3$- r(t) = ⟨x(t), y(t)⟩ has derivative r′(t) = ⟨x′(t), y′(t)⟩: differentiate each component.
- If r(t) is position, r′(t) is velocity and r″(t) is acceleration.$v3$, what_students_need_to_understand = $v3$The question decides whether the answer stays a vector:

| Asked for | Answer is |
| r′(t) or velocity | a vector ⟨x′(t), y′(t)⟩ |
| speed | a scalar: √((x′(t))² + (y′(t))²) |
| slope of the path | a scalar: y′(t)/x′(t), where x′(t) ≠ 0 |$v3$, how_this_becomes_points = $v3$1. Differentiate each component with respect to t.
2. Write the result in vector form ⟨ , ⟩.
3. Interpret it in context (velocity, when r is position).$v3$, answer_move = $v3$Full credit: For r(t) = ⟨t², sin t⟩: (1) d/dt (t²) = 2t and d/dt (sin t) = cos t. (2) r′(t) = ⟨2t, cos t⟩. (3) If r(t) is a position, r′(t) is the velocity vector at time t.$v3$, common_point_loss = $v3$Weak: “r′(t) = 2t, because that is the derivative of the first component.” It breaks step 1: the sin t component was never differentiated, so half the vector is missing.$v3$, practice_bridge = $v3$9.5 runs this in reverse: integrating each component of velocity gives displacement.$v3$, quick_take = null where subject_key='ap_calculus_bc' and status='published' and topic_code='9.4' and md5(concat_ws('|',core_idea,what_students_need_to_understand,how_this_becomes_points,answer_move,common_point_loss,practice_bridge,quick_take)) = '2108c6351685589ecebfe71d31fc9ab8';
get diagnostics n = row_count; if n <> 1 then raise exception 'guard failed for 9.4'; end if; total := total + n;
update app.topic_explainers set core_idea = $v3$- ∫ from a to b ⟨x(t), y(t)⟩ dt = ⟨∫ from a to b x(t) dt, ∫ from a to b y(t) dt⟩.
- Position: r(b) = r(a) + ∫ from a to b v(t) dt.$v3$, what_students_need_to_understand = $v3$Velocity and speed integrate to different things:

| Integral from a to b of | Gives | Type |
| velocity v(t) | displacement (net change in position) | vector |
| speed | total distance traveled | scalar |$v3$, how_this_becomes_points = $v3$1. Integrate each component of v(t).
2. Apply the bounds to each component.
3. Call the vector result displacement; for total distance, integrate speed instead.$v3$, answer_move = $v3$Full credit: (Illustrative numbers, chosen for this model answer.) v(t) = ⟨2t, cos t⟩, 0 ≤ t ≤ π/2. (1) ∫ 2t dt = t², ∫ cos t dt = sin t. (2) Displacement = ⟨π²/4 − 0, 1 − 0⟩ = ⟨π²/4, 1⟩. (3) This is the net change in position; total distance would be ∫ from 0 to π/2 √(4t² + cos² t) dt.$v3$, common_point_loss = $v3$Weak: “∫ from a to b v(t) dt is the total distance traveled, because velocity describes motion.” It breaks step 3: the vector integral is displacement, not distance.$v3$, practice_bridge = $v3$9.6 decides from the question's wording whether to use this integral, the speed integral or a derivative.$v3$, quick_take = null where subject_key='ap_calculus_bc' and status='published' and topic_code='9.5' and md5(concat_ws('|',core_idea,what_students_need_to_understand,how_this_becomes_points,answer_move,common_point_loss,practice_bridge,quick_take)) = '6bb45ab99aa685dc09e3610db79a6b86';
get diagnostics n = row_count; if n <> 1 then raise exception 'guard failed for 9.5'; end if; total := total + n;
update app.topic_explainers set core_idea = $v3$- Position r(t) → velocity v(t) = r′(t) → acceleration a(t) = v′(t): all vectors.
- Speed = |v(t)| = √((x′(t))² + (y′(t))²), a scalar.
- A particle that moves and returns to its start has displacement ⟨0, 0⟩ but positive distance traveled.$v3$, what_students_need_to_understand = $v3$Match the wording to the operation:

| Wording | Operation | Result |
| velocity, acceleration at t | differentiate r(t) once, twice | vector |
| position at t = b | r(a) + ∫ from a to b v(t) dt | vector |
| displacement, net change | ∫ from a to b v(t) dt | vector |
| total distance traveled | ∫ from a to b speed dt | scalar |$v3$, how_this_becomes_points = $v3$1. Name the quantity asked: position, velocity, acceleration, displacement, speed or distance.
2. Apply the matching operation.
3. State the result as a vector or a scalar, with units when they are given.$v3$, answer_move = $v3$Full credit: (1) Displacement is asked: the net change in position. (2) Final position − initial position = ⟨0, 0⟩, because the particle returns to its start. (3) Displacement is the zero vector; the total distance traveled is the path length, which is not zero.$v3$, common_point_loss = $v3$Weak: “Its displacement is the length of the curve it traveled.” It breaks step 2: path length is total distance, the speed integral, not the net change in position.$v3$, practice_bridge = $v3$9.7 turns a polar curve into this parametric form, with θ as the parameter: x = r cos θ, y = r sin θ.$v3$, quick_take = null where subject_key='ap_calculus_bc' and status='published' and topic_code='9.6' and md5(concat_ws('|',core_idea,what_students_need_to_understand,how_this_becomes_points,answer_move,common_point_loss,practice_bridge,quick_take)) = '09aeeebff1fe030ee6a114c921ed853d';
get diagnostics n = row_count; if n <> 1 then raise exception 'guard failed for 9.6'; end if; total := total + n;
update app.topic_explainers set core_idea = $v3$- Polar curve r = f(θ): x(θ) = r(θ)cos θ, y(θ) = r(θ)sin θ.
- Slope: dy/dx = (dy/dθ)/(dx/dθ), provided dx/dθ ≠ 0.
- r alone is the signed distance from the origin, not x or y.$v3$, what_students_need_to_understand = $v3$Pick the derivative:

| Question about the curve | Use |
| moving toward or away from the origin | signs of r and dr/dθ: same sign, away as θ increases |
| x-coordinate (distance from the y-axis is its absolute value) | x(θ) and dx/dθ |
| y-coordinate (distance from the x-axis is its absolute value) | y(θ) and dy/dθ |
| slope | (dy/dθ)/(dx/dθ) |$v3$, how_this_becomes_points = $v3$1. Write x(θ) = r(θ)cos θ or y(θ) = r(θ)sin θ.
2. Differentiate with respect to θ (product rule), forming dy/dx = (dy/dθ)/(dx/dθ) if slope is asked.
3. Interpret the sign or value for the curve.$v3$, answer_move = $v3$Full credit: For r(θ) = 2 sin θ: (1) x(θ) = r(θ)cos θ = 2 sin θ cos θ. (2) dx/dθ = 2cos²θ − 2sin²θ = 2cos(2θ). (3) (Illustrative angle.) At θ = π/6, dx/dθ = 2cos(π/3) = 1 > 0, so x is increasing as θ increases there.$v3$, common_point_loss = $v3$Weak: “x(θ) = 2 sin θ, because r is the horizontal coordinate.” It breaks step 1: r is the signed radial coordinate, not the horizontal one, so x(θ) needs the cos θ factor.$v3$, practice_bridge = $v3$A farthest point from the y-axis is a global question: maximize |x(θ)| with the Candidates Test (5.5), checking critical points and endpoints.$v3$, quick_take = null where subject_key='ap_calculus_bc' and status='published' and topic_code='9.7' and md5(concat_ws('|',core_idea,what_students_need_to_understand,how_this_becomes_points,answer_move,common_point_loss,practice_bridge,quick_take)) = 'aa62908c52d63edbe61bf9ccbbfd4d74';
get diagnostics n = row_count; if n <> 1 then raise exception 'guard failed for 9.7'; end if; total := total + n;
update app.topic_explainers set core_idea = $v3$- Area = ½ ∫ from α to β r(θ)² dθ.
- The θ-interval must trace the region exactly once.$v3$, what_students_need_to_understand = $v3$- Each slice is a thin sector of area ½r²Δθ, not a rectangle; adding sectors as Δθ → 0 gives ½ ∫ r² dθ.
- Bounds come from the tracing: a loop that starts and ends at the origin often runs between consecutive θ where r = 0.$v3$, how_this_becomes_points = $v3$1. Find θ-bounds that trace the region once.
2. Square r(θ) and multiply by ½.
3. Integrate over those bounds and evaluate.$v3$, answer_move = $v3$Full credit: (Illustrative numbers, chosen for this model answer.) r = 2 sin θ. (1) r = 0 at θ = 0 and θ = π; 0 ≤ θ ≤ π traces the circle once (0 to 2π traces it twice). (2) ½(2 sin θ)² = 2sin²θ. (3) Area = ∫ from 0 to π 2sin²θ dθ = π.$v3$, common_point_loss = $v3$Weak: “Area = ∫ r(θ) dθ, because r is the height of the region.” It breaks step 2: r is a sector radius, so the integrand must be ½r(θ)², not r(θ).$v3$, practice_bridge = $v3$9.9 subtracts squared radii, ½ ∫ (R² − r²) dθ, over θ-bounds read from the region, often where the two curves meet.$v3$, quick_take = null where subject_key='ap_calculus_bc' and status='published' and topic_code='9.8' and md5(concat_ws('|',core_idea,what_students_need_to_understand,how_this_becomes_points,answer_move,common_point_loss,practice_bridge,quick_take)) = 'ff1dbf3cf4e9f5e72d0d224d3f9ae082';
get diagnostics n = row_count; if n <> 1 then raise exception 'guard failed for 9.8'; end if; total := total + n;
update app.topic_explainers set core_idea = $v3$- Area between curves = ½ ∫ from α to β (R(θ)² − r(θ)²) dθ, R the outer curve, r the inner.
- Bounds often come from where the curves meet: R(θ) = r(θ) finds same-θ meetings; check the origin separately.
- Split the integral where the outer curve changes.$v3$, what_students_need_to_understand = $v3$Why squared radii: a sector's area is ½(radius)²Δθ.

| Integrand | Verdict |
| ½(R² − r²) | correct: outer sector minus inner sector |
| ½(R − r)² | wrong: (R − r)² ≠ R² − r² |
| ½(R² − c) for an inner circle r = c | wrong: square the constant too, c² |$v3$, how_this_becomes_points = $v3$1. Find the θ-bounds from the region, often where the curves meet; test an angle between them to find the outer curve.
2. Square each radius: R² − r².
3. Multiply by ½, split where the outer curve changes, and integrate.$v3$, answer_move = $v3$Full credit: (Illustrative numbers, chosen for this model answer.) Inside r = 2 sin θ, outside r = 1. (1) 2 sin θ = 1 at θ = π/6, 5π/6; at θ = π/2, 2 > 1, so 2 sin θ is outer. (2) (2 sin θ)² − 1² = 4sin²θ − 1. (3) No switch, so Area = ½ ∫ from π/6 to 5π/6 (4sin²θ − 1) dθ = π/3 + √3/2 ≈ 1.913.$v3$, common_point_loss = $v3$Weak: “The integrand is outer radius − inner radius, because area is the distance between the curves.” It breaks step 2: sector area depends on the radius squared, so the radii must be squared before subtracting.$v3$, practice_bridge = $v3$This is the polar version of 8.6: where top − bottom switches there, the outer curve switches here, and both need a split.$v3$, quick_take = null where subject_key='ap_calculus_bc' and status='published' and topic_code='9.9' and md5(concat_ws('|',core_idea,what_students_need_to_understand,how_this_becomes_points,answer_move,common_point_loss,practice_bridge,quick_take)) = 'e38b16b472ffe259898f282adf32e4cd';
get diagnostics n = row_count; if n <> 1 then raise exception 'guard failed for 9.9'; end if; total := total + n;
if total <> 9 then raise exception 'expected 9, got %', total; end if;
end
$mig$;
