do $mig$
declare n int; total int := 0;
begin
update app.topic_explainers set core_idea = $v3$- arcsin x, arccos x, arctan x (also sin⁻¹ x, cos⁻¹ x, tan⁻¹ x) take a trig value and return one angle.
- Each returns only the angle in its own restricted range; another angle with the same sine, cosine or tangent is not the inverse's output.
- arcsin and arccos accept only inputs in [−1, 1]; arctan accepts every real input.$v3$, what_students_need_to_understand = $v3$Where the output lands:

| Function | Input > 0 gives | Input < 0 gives |
| arcsin, range [−π/2, π/2] | (0, π/2] | [−π/2, 0) |
| arccos, range [0, π] | [0, π/2) | (π/2, π] |
| arctan, range (−π/2, π/2) | (0, π/2) | (−π/2, 0) |$v3$, how_this_becomes_points = $v3$1. Find an angle whose sine, cosine or tangent equals the input.
2. Check it against that function's range; if it is outside, replace it with the angle inside the range that has the same value.$v3$, answer_move = $v3$Full credit: (1) sin(3π/4) = √2/2, so 3π/4 is a candidate. (2) 3π/4 is outside arcsin's range [−π/2, π/2]; the angle in that range with sine √2/2 is π/4, so arcsin(√2/2) = π/4.$v3$, common_point_loss = $v3$Weak: “arcsin(√2/2) = 3π/4, since sin(3π/4) = √2/2.” It skips step 2: 3π/4 is outside [−π/2, π/2], so it cannot be arcsin's output.$v3$, practice_bridge = $v3$3.10 starts from this one in-range value and adds the equation's other solutions; 3.13 adds π to arctan's value when x < 0.$v3$, quick_take = null where subject_key='ap_precalculus' and status='published' and topic_code='3.9' and md5(concat_ws('|',core_idea,what_students_need_to_understand,how_this_becomes_points,answer_move,common_point_loss,practice_bridge,quick_take)) = '00a477e6d6c12c6227eda5e08a182634';
get diagnostics n = row_count; if n <> 1 then raise exception 'guard failed for 3.9'; end if; total := total + n;
update app.topic_explainers set core_idea = $v3$- An inverse gives one solution; symmetry and periodicity give the rest: list all in the stated interval or contextual domain.
- In one period, sin θ = k or cos θ = k (−1 < k < 1, k ≠ 0) has exactly two solutions with one reference angle.
- Inequality: split the interval at the equation's solutions and any undefined points; keep the pieces where it holds.$v3$, what_students_need_to_understand = $v3$For 0 < k < 1 with reference angle α, solutions in [0, 2π):

| Equation | Solutions |
| sin θ = k | α and π − α (QI, QII) |
| sin θ = −k | π + α and 2π − α (QIII, QIV) |
| cos θ = k | α and 2π − α (QI, QIV) |
| cos θ = −k | π − α and π + α (QII, QIII) |$v3$, how_this_becomes_points = $v3$1. Find the reference angle α (from the inverse or a known value).
2. Use every quadrant where the sign condition holds to get the solutions in one period.
3. Add or subtract whole periods to reach every solution in the stated interval, and no others.$v3$, answer_move = $v3$Full credit: (1) sin θ = 1/2 gives reference angle π/6. (2) Sine is positive in Quadrants I and II: θ = π/6 and θ = π − π/6 = 5π/6. (3) [0, 2π) is exactly one period, so the solution set is θ = π/6, 5π/6.$v3$, common_point_loss = $v3$Weak: “θ = π/6 satisfies sin θ = 1/2, so the solution on [0, 2π) is π/6.” It skips step 2: sine is also positive in Quadrant II, so the second solution is missing.$v3$, practice_bridge = $v3$3.15 needs the θ-intervals where r = f(θ) is positive or negative: solve f(θ) = 0 and test the pieces, as for an inequality here.$v3$, quick_take = null where subject_key='ap_precalculus' and status='published' and topic_code='3.10' and md5(concat_ws('|',core_idea,what_students_need_to_understand,how_this_becomes_points,answer_move,common_point_loss,practice_bridge,quick_take)) = '0ffb4abe9f4f9319be44cbcf15212a4e';
get diagnostics n = row_count; if n <> 1 then raise exception 'guard failed for 3.10'; end if; total := total + n;
update app.topic_explainers set core_idea = $v3$- sec θ = 1/cos θ, csc θ = 1/sin θ: evaluate the base function first, then take the reciprocal of that output.
- cot θ = cos θ/sin θ; it equals 1/tan θ only where tan θ is defined and nonzero (cot(π/2) = 0).
- Notation: cos⁻¹ x = arccos x (the inverse function), but (cos θ)⁻¹ = 1/cos θ = sec θ (the reciprocal).$v3$, what_students_need_to_understand = $v3$Reciprocal and inverse answer different questions:

| Feature | sec θ (reciprocal) | arccos x (inverse) |
| Input | an angle θ | a value x in [−1, 1] |
| Output | 1/cos θ, with absolute value ≥ 1 | an angle in [0, π] |
| Undefined when | cos θ = 0 | x is outside [−1, 1] |$v3$, how_this_becomes_points = $v3$1. Evaluate the base function at the given angle: cos θ for sec, sin θ for csc, both for cot.
2. Form 1/cos θ, 1/sin θ or cos θ/sin θ; where the denominator is 0, the function is undefined.$v3$, answer_move = $v3$Full credit: (1) cos(π/3) = 1/2. (2) sec(π/3) = 1/(1/2) = 2.$v3$, common_point_loss = $v3$Weak: “sec(π/3) = arccos(π/3), since secant is related to cosine.” It skips step 1: secant needs cos(π/3) first; arccos is a different function and does not even accept π/3 ≈ 1.047, which is outside [−1, 1].$v3$, practice_bridge = $v3$3.12 uses secant in tan²θ = sec²θ − 1, which is the Pythagorean identity divided by cos²θ.$v3$, quick_take = null where subject_key='ap_precalculus' and status='published' and topic_code='3.11' and md5(concat_ws('|',core_idea,what_students_need_to_understand,how_this_becomes_points,answer_move,common_point_loss,practice_bridge,quick_take)) = 'bcb500e23ceb5da1f694abdb9a41fae7';
get diagnostics n = row_count; if n <> 1 then raise exception 'guard failed for 3.11'; end if; total := total + n;
update app.topic_explainers set core_idea = $v3$- Given: the Pythagorean identity and the sine and cosine sum identities.
- Difference and double-angle forms are valid and usable but not given: derive them from the sum identities and show the step.
- Cosine is even and sine is odd: cos(−β) = cos β, sin(−β) = −sin β.$v3$, what_students_need_to_understand = $v3$| Needed form | Comes from | Move |
| cos(α − β) = cos α cos β + sin α sin β | cos(α + β) | β → −β |
| sin(α − β) = sin α cos β − cos α sin β | sin(α + β) | β → −β |
| sin 2α = 2 sin α cos α | sin(α + β) | β = α |
| cos 2α = cos²α − sin²α | cos(α + β) | β = α |$v3$, how_this_becomes_points = $v3$1. Name the given identity (Pythagorean or sum) that the needed form comes from.
2. Show the substitution (−β for β, or β = α) and simplify, using cos(−β) = cos β and sin(−β) = −sin β.$v3$, answer_move = $v3$Full credit: (1) Start from the given cos(α + β) = cos α cos β − sin α sin β. (2) Replace β with −β: cos(α − β) = cos α cos(−β) − sin α sin(−β) = cos α cos β + sin α sin β.$v3$, common_point_loss = $v3$Weak: “cos(α − β) is not given anywhere, so it cannot be used.” It skips step 1: cos(α − β) comes from the given sum identity for cos(α + β).$v3$, practice_bridge = $v3$3.10: when an equation mixes forms such as sin 2θ and cos θ, these identities can often rewrite it in a single function before solving.$v3$, quick_take = null where subject_key='ap_precalculus' and status='published' and topic_code='3.12' and md5(concat_ws('|',core_idea,what_students_need_to_understand,how_this_becomes_points,answer_move,common_point_loss,practice_bridge,quick_take)) = '666df391f2980e46a0b721a5b5777e59';
get diagnostics n = row_count; if n <> 1 then raise exception 'guard failed for 3.12'; end if; total := total + n;
update app.topic_explainers set core_idea = $v3$- arctan returns only angles in (−π/2, π/2), so arctan(y/x) alone gives the right θ only when x > 0.
- When x < 0, θ = arctan(y/x) + π. The course formula gives no case for x = 0 (points on the y-axis).
- r = √(x² + y²) needs no adjustment.$v3$, what_students_need_to_understand = $v3$Opposite points share y/x, so arctan alone cannot tell them apart:

| Point | y/x | arctan(y/x) | θ |
| (3, 3) | 1 | π/4 | π/4 |
| (−3, −3) | 1 | π/4 | π/4 + π = 5π/4 |$v3$, how_this_becomes_points = $v3$1. Find r = √(x² + y²).
2. Find arctan(y/x).
3. Check the sign of x: keep the value if x > 0, add π if x < 0; the angle's quadrant must match the point's.$v3$, answer_move = $v3$Full credit: (1) r = √((−3)² + 3²) = √18 = 3√2. (2) arctan(3/(−3)) = arctan(−1) = −π/4. (3) x < 0, so θ = −π/4 + π = 3π/4, in Quadrant II like (−3, 3): polar (3√2, 3π/4).$v3$, common_point_loss = $v3$Weak: “(−3, 3) has θ = arctan(−1) = −π/4.” It skips step 3: x = −3 < 0, and −π/4 points into Quadrant IV, opposite the point.$v3$, practice_bridge = $v3$3.14 graphs r = f(θ) by placing each (θ, r) pair at x = r cos θ, y = r sin θ, so a negative r lands opposite θ.$v3$, quick_take = null where subject_key='ap_precalculus' and status='published' and topic_code='3.13' and md5(concat_ws('|',core_idea,what_students_need_to_understand,how_this_becomes_points,answer_move,common_point_loss,practice_bridge,quick_take)) = 'a84c3c0d24accd01919be9baeef492a0';
get diagnostics n = row_count; if n <> 1 then raise exception 'guard failed for 3.13'; end if; total := total + n;
update app.topic_explainers set core_idea = $v3$- (r, θ) and (−r, θ + π) name the same point: polar (−2, 0) is the same point as polar (2, π), on the negative x-axis.
- To graph r = f(θ), tabulate (θ, r) pairs over the θ-interval and plot each with its sign; a restricted θ-interval draws only that piece.$v3$, what_students_need_to_understand = $v3$| Sign of r = f(θ) | Where the point goes |
| r > 0 | distance r along the ray at angle θ |
| r = 0 | the origin |
| r < 0 | distance −r along the opposite ray, angle θ + π |$v3$, how_this_becomes_points = $v3$1. Find r = f(θ) at each angle and note its sign.
2. Plot r > 0 at distance r on the θ ray; plot r < 0 at distance |r| on the opposite ray (θ + π).$v3$, answer_move = $v3$Full credit: (1) At θ = 0, r = −2 < 0. (2) Plot 2 units from the origin on the opposite ray, angle π: the point on the negative x-axis, the same point as polar (2, π).$v3$, common_point_loss = $v3$Weak: “Polar (−2, 0) is 2 units along the positive x-axis.” It breaks step 2: r < 0, so the point lies on the ray opposite angle 0.$v3$, practice_bridge = $v3$3.15 combines r's sign with whether r increases or decreases to say if the point moves toward or away from the origin.$v3$, quick_take = null where subject_key='ap_precalculus' and status='published' and topic_code='3.14' and md5(concat_ws('|',core_idea,what_students_need_to_understand,how_this_becomes_points,answer_move,common_point_loss,practice_bridge,quick_take)) = '92d3036c6e8dae3a21de3db16c917462';
get diagnostics n = row_count; if n <> 1 then raise exception 'guard failed for 3.14'; end if; total := total + n;
update app.topic_explainers set core_idea = $v3$- A rate of change of r = f(θ) here is an average rate of change of r with respect to θ over a θ-interval: change in r ÷ change in θ.
- State it as an average rate of change; no derivative or instantaneous-rate language.$v3$, what_students_need_to_understand = $v3$- Distance from the origin is |r|, so it grows when |r| grows: r > 0 and increasing, or r < 0 and decreasing.
- The sign of the average rate says only whether r went up or down over the interval; pair it with the sign of r before saying toward or away from the origin.$v3$, how_this_becomes_points = $v3$1. Evaluate r = f(θ) at both endpoints of the θ-interval.
2. Divide the change in r by the change in θ and state the result as the average rate of change of r with respect to θ.$v3$, answer_move = $v3$Full credit: (1) For r = 3 + cos θ: r(0) = 3 + 1 = 4 and r(π/2) = 3 + 0 = 3. (2) Average rate of change of r with respect to θ on [0, π/2] = (3 − 4)/(π/2 − 0) = −2/π.$v3$, common_point_loss = $v3$Weak: “The rate on [0, π/2] is the derivative of r with respect to θ.” It breaks step 2: the answer is a difference quotient over the interval; derivative language belongs to calculus, not this course.$v3$, practice_bridge = $v3$4.3 applies the same difference quotient to a parametric function's x(t) and y(t) (Unit 4: course content, not on the AP Exam).$v3$, quick_take = null where subject_key='ap_precalculus' and status='published' and topic_code='3.15' and md5(concat_ws('|',core_idea,what_students_need_to_understand,how_this_becomes_points,answer_move,common_point_loss,practice_bridge,quick_take)) = '09a6921240ba407ae51c5be4e517ee23';
get diagnostics n = row_count; if n <> 1 then raise exception 'guard failed for 3.15'; end if; total := total + n;
if total <> 7 then raise exception 'expected 7, got %', total; end if;
end
$mig$;
