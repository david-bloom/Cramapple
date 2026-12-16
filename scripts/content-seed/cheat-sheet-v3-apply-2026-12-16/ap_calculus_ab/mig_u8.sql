do $mig$
declare n int; total int := 0;
begin
update app.topic_explainers set core_idea = $v3$- Average value of f on [a, b] = (1/(b − a)) ∫ from a to b f(x) dx: the mean height of f over the interval.
- It is in f's units.
- It is not the average rate of change (f(b) − f(a))/(b − a).$v3$, what_students_need_to_understand = $v3$The two averages use different information:

| Asked for | Formula | Uses |
| Average value of f | (1/(b − a)) ∫ from a to b f(x) dx | every value of f on [a, b] |
| Average rate of change of f | (f(b) − f(a))/(b − a) | only the two endpoint values |$v3$, how_this_becomes_points = $v3$1. Write (1/(b − a)) ∫ from a to b f(x) dx with the interval's a and b before evaluating.
2. Evaluate the integral and divide by the interval length b − a.
3. State the result as the average value of f, in f's units.$v3$, answer_move = $v3$Full credit: (Illustrative numbers, chosen for this model answer.) Water flows in at r(t) = t² liters per hour, 0 ≤ t ≤ 2. (1) Average value = (1/(2 − 0)) ∫ from 0 to 2 t² dt. (2) = (1/2)(8/3) = 4/3. (3) The average flow rate over the 2 hours is 4/3 ≈ 1.333 liters per hour.$v3$, common_point_loss = $v3$Weak: “Average value = (r(2) − r(0))/(2 − 0) = 2.” It breaks step 1: that is the average rate of change of r, from the endpoints only, not (1/(b − a)) times the integral.$v3$, practice_bridge = $v3$8.3 integrates rates in context; dividing that total change by the elapsed time gives this average value of the rate.$v3$, quick_take = null where subject_key='ap_calculus_ab' and status='published' and topic_code='8.1' and md5(concat_ws('|',core_idea,what_students_need_to_understand,how_this_becomes_points,answer_move,common_point_loss,practice_bridge,quick_take)) = '8080a624e9ff87fa8139d5af2e3861f9';
get diagnostics n = row_count; if n <> 1 then raise exception 'guard failed for 8.1'; end if; total := total + n;
update app.topic_explainers set core_idea = $v3$- Displacement on [a, b] = ∫ from a to b v(t) dt; change in velocity = ∫ from a to b a(t) dt.
- Total distance traveled = ∫ from a to b |v(t)| dt, the integral of speed.
- Position at b = x(a) + ∫ from a to b v(t) dt.$v3$, what_students_need_to_understand = $v3$Distance equals |displacement| unless v changes sign (the particle changes direction):

| Sign of v on [a, b] | Distance vs displacement |
| v ≥ 0 throughout | distance = displacement |
| v ≤ 0 throughout | distance = −displacement |
| v changes sign | distance exceeds the size of the displacement; split at each sign change of v |$v3$, how_this_becomes_points = $v3$1. Decide what is asked: displacement (or change in velocity), total distance, or a position.
2. Integrate v for displacement; integrate |v| for distance, splitting where v changes sign.
3. For a position, add the given initial position.$v3$, answer_move = $v3$Full credit: (Illustrative numbers, chosen for this model answer.) v(t) = t − 2 m/s for 0 ≤ t ≤ 4; total distance is asked. (1) Distance, so integrate speed |v(t)|. (2) v changes sign at t = 2: ∫ from 0 to 2 (2 − t) dt + ∫ from 2 to 4 (t − 2) dt = 2 + 2 = 4 m. (The displacement is 0 m.)$v3$, common_point_loss = $v3$Weak: “Distance = ∫ from 0 to 4 (t − 2) dt = 0 m.” It breaks step 2: it integrates v, not |v|, so motion in opposite directions cancels.$v3$, practice_bridge = $v3$8.3 uses the same start-plus-accumulated-change structure for volume, population, temperature and cost.$v3$, quick_take = null where subject_key='ap_calculus_ab' and status='published' and topic_code='8.2' and md5(concat_ws('|',core_idea,what_students_need_to_understand,how_this_becomes_points,answer_move,common_point_loss,practice_bridge,quick_take)) = '5646e84cf7624492c68f00dc9daeb8b1';
get diagnostics n = row_count; if n <> 1 then raise exception 'guard failed for 8.2'; end if; total := total + n;
update app.topic_explainers set core_idea = $v3$- ∫ from a to b r(t) dt = the net change, from t = a to t = b, in the quantity whose rate of change is r(t).
- Its units are the accumulated quantity's: (gallons per hour) × hours = gallons, not the rate's units.$v3$, what_students_need_to_understand = $v3$Match the integral to what the question asks:

| Question asks for | Write |
| Change over [a, b] | ∫ from a to b r(t) dt |
| Amount at time b, given the amount at a | amount at a + ∫ from a to b r(t) dt |
| Net change with rate in R(t), rate out D(t) | ∫ from a to b (R(t) − D(t)) dt |$v3$, how_this_becomes_points = $v3$1. Identify the rate and its units.
2. Integrate it over the interval the question gives.
3. If an amount is asked, add the initial value; give the amount's units.$v3$, answer_move = $v3$Full credit: (Illustrative numbers, chosen for this model answer.) A tank holds 50 gallons at t = 0; water enters at r(t) = 6t gallons per hour. (1) r(t) is the rate, in gallons per hour. (2) ∫ from 0 to 3 6t dt = 27 gallons. (3) Amount at t = 3 hours: 50 + 27 = 77 gallons.$v3$, common_point_loss = $v3$Weak: “∫ from 0 to 3 6t dt = 27 gallons per hour.” It skips step 3: it never adds the initial 50 gallons, and it gives the rate's units.$v3$, practice_bridge = $v3$8.4 to 8.12 use the same idea, summing slices across an interval, to get areas and volumes.$v3$, quick_take = null where subject_key='ap_calculus_ab' and status='published' and topic_code='8.3' and md5(concat_ws('|',core_idea,what_students_need_to_understand,how_this_becomes_points,answer_move,common_point_loss,practice_bridge,quick_take)) = '6e9c2b5f771292b368e8ea4045316d92';
get diagnostics n = row_count; if n <> 1 then raise exception 'guard failed for 8.3'; end if; total := total + n;
update app.topic_explainers set core_idea = $v3$- Area = ∫ from a to b (top − bottom) dx, using vertical slices; a and b are often the x-values where the curves meet.
- With the right order, top − bottom is never negative on [a, b], so the area integral cannot come out negative.$v3$, what_students_need_to_understand = $v3$A vertical slice's height is top − bottom wherever the x-axis lies:

| Position of the region | Slice height |
| Both curves above the x-axis | top − bottom |
| Both curves below, or one on each side | still top − bottom: no extra signs or absolute values |
| Between y = f(x) ≥ 0 and the x-axis | f(x) − 0 |$v3$, how_this_becomes_points = $v3$1. Use the interval given, or solve f(x) = g(x) for the intersection bounds.
2. Test an x between consecutive bounds to find the top and bottom curves there.
3. Integrate (top − bottom) dx from a to b.$v3$, answer_move = $v3$Full credit: (Illustrative numbers, chosen for this model answer.) Region between y = x and y = x². (1) x = x² gives x = 0 and x = 1. (2) At x = 1/2, x = 0.5 > x² = 0.25, so y = x is on top. (3) Area = ∫ from 0 to 1 (x − x²) dx = 1/2 − 1/3 = 1/6.$v3$, common_point_loss = $v3$Weak: “Area = ∫ from 0 to 1 (x² − x) dx = −1/6.” It breaks step 2: x² is below x on (0, 1), so the subtraction is reversed and the area comes out negative.$v3$, practice_bridge = $v3$8.5 switches to horizontal slices, (right − left) dy, and 8.6 splits the integral where the top curve changes.$v3$, quick_take = null where subject_key='ap_calculus_ab' and status='published' and topic_code='8.4' and md5(concat_ws('|',core_idea,what_students_need_to_understand,how_this_becomes_points,answer_move,common_point_loss,practice_bridge,quick_take)) = '69b30063443e96896b042e0b4f5d8023';
get diagnostics n = row_count; if n <> 1 then raise exception 'guard failed for 8.4'; end if; total := total + n;
update app.topic_explainers set core_idea = $v3$- Area = ∫ from c to d (right − left) dy, using horizontal slices; c and d are y-values.
- Each boundary must be written as x = (an expression in y).$v3$, what_students_need_to_understand = $v3$Choose the slice that crosses the region with the same two boundaries:

| Across the whole region | Slice | Integrate |
| Same top curve and same bottom curve | vertical | (top − bottom) dx, x-bounds |
| Same right curve and same left curve | horizontal | (right − left) dy, y-bounds |$v3$, how_this_becomes_points = $v3$1. Write each curve as x in terms of y and solve for the y-bounds where they meet.
2. Test a y between the bounds to find the right and left curves.
3. Integrate (right − left) dy from c to d.$v3$, answer_move = $v3$Full credit: (Illustrative numbers, chosen for this model answer.) Region between x = y² and x = y + 2. (1) y² = y + 2 gives y = −1 and y = 2. (2) At y = 0, y + 2 = 2 > y² = 0, so x = y + 2 is on the right. (3) Area = ∫ from −1 to 2 (y + 2 − y²) dy = 10/3 − (−7/6) = 9/2.$v3$, common_point_loss = $v3$Weak: “The curves meet at (1, −1) and (4, 2), so Area = ∫ from 1 to 4 ((y + 2) − y²) dy.” It breaks step 1: it uses the x-coordinates 1 and 4 as the bounds of a dy integral.$v3$, practice_bridge = $v3$8.9 to 8.12 need the same x-in-terms-of-y curves and y-bounds when a region revolves about a vertical line.$v3$, quick_take = null where subject_key='ap_calculus_ab' and status='published' and topic_code='8.5' and md5(concat_ws('|',core_idea,what_students_need_to_understand,how_this_becomes_points,answer_move,common_point_loss,practice_bridge,quick_take)) = '03f1a1c4223e431a4c57b036ffdcd6a6';
get diagnostics n = row_count; if n <> 1 then raise exception 'guard failed for 8.5'; end if; total := total + n;
update app.topic_explainers set core_idea = $v3$- Where the curves cross inside [a, b], the top and bottom curves swap.
- Area = sum over the subintervals of ∫ (top − bottom) dx, equivalently ∫ from a to b |f(x) − g(x)| dx.$v3$, what_students_need_to_understand = $v3$Why one integral of f − g fails:

- ∫ from a to b (f(x) − g(x)) dx is a net signed value: pieces where g is on top count as negative and cancel the others.
- Splitting at every crossing (or integrating |f − g|) makes every piece count as positive area.$v3$, how_this_becomes_points = $v3$1. Solve f(x) = g(x) for every intersection in the interval.
2. Test each subinterval to find its top and bottom curves.
3. Add ∫ (top − bottom) dx over each subinterval.$v3$, answer_move = $v3$Full credit: (Illustrative numbers, chosen for this model answer.) Region between y = x³ and y = x. (1) x³ = x gives x = −1, 0, 1. (2) At x = −1/2, x³ = −1/8 > −1/2, so x³ is on top on (−1, 0); at x = 1/2, x is on top on (0, 1). (3) Area = ∫ from −1 to 0 (x³ − x) dx + ∫ from 0 to 1 (x − x³) dx = 1/4 + 1/4 = 1/2.$v3$, common_point_loss = $v3$Weak: “Area = ∫ from −1 to 1 (x − x³) dx = 0.” It skips step 2: x³ is on top on (−1, 0), so the two pieces cancel.$v3$, practice_bridge = $v3$8.11 and 8.12 need the same check: where boundary curves cross, retest which one is farther from the line of rotation.$v3$, quick_take = null where subject_key='ap_calculus_ab' and status='published' and topic_code='8.6' and md5(concat_ws('|',core_idea,what_students_need_to_understand,how_this_becomes_points,answer_move,common_point_loss,practice_bridge,quick_take)) = 'c800cf221bf6d9fa2c5d134327cb9dea';
get diagnostics n = row_count; if n <> 1 then raise exception 'guard failed for 8.6'; end if; total := total + n;
update app.topic_explainers set core_idea = $v3$- Volume = ∫ from a to b A(x) dx, where A(x) is the area of the cross section at x.
- Square with side s: A = s². Rectangle with base s and height h: A = s·h.
- s is the base region's width at the slice.$v3$, what_students_need_to_understand = $v3$The slice direction sets the base length and the variable:

| Cross sections perpendicular to | Base length s | Integrate in |
| x-axis | top − bottom at x | dx, x-bounds |
| y-axis | right − left at y | dy, y-bounds |$v3$, how_this_becomes_points = $v3$1. Find the base length s of a slice from the region.
2. Write the cross-sectional area A from s: s² for a square, s·h for a rectangle.
3. Integrate A over the region's bounds.$v3$, answer_move = $v3$Full credit: (Illustrative numbers, chosen for this model answer.) Base: the region under y = √x, 0 ≤ x ≤ 4; square cross sections perpendicular to the x-axis. (1) s = √x − 0 = √x. (2) A(x) = (√x)² = x. (3) V = ∫ from 0 to 4 x dx = 8.$v3$, common_point_loss = $v3$Weak: “V = ∫ from 0 to 4 √x dx.” It skips step 2: it integrates the side length, not the area s², so it is not a volume.$v3$, practice_bridge = $v3$8.8 keeps the same base length and swaps in a triangle or semicircle area formula.$v3$, quick_take = null where subject_key='ap_calculus_ab' and status='published' and topic_code='8.7' and md5(concat_ws('|',core_idea,what_students_need_to_understand,how_this_becomes_points,answer_move,common_point_loss,practice_bridge,quick_take)) = 'a0aa68a914fdc6e5c85a36d9411961f5';
get diagnostics n = row_count; if n <> 1 then raise exception 'guard failed for 8.7'; end if; total := total + n;
update app.topic_explainers set core_idea = $v3$With s = the base length in the region:

- Semicircle with diameter s: radius s/2, A = (1/2)π(s/2)² = πs²/8.
- Equilateral triangle with side s: A = (√3/4)s².
- Isosceles right triangle with leg s: A = s²/2; with hypotenuse s: A = s²/4.$v3$, what_students_need_to_understand = $v3$Each area is (constant) × s², so V = constant × ∫ s² dx (dy for slices perpendicular to the y-axis). The traps are which length s is:

| Question says | Trap |
| semicircle with diameter in the base | using s as the radius: 4 times too big |
| triangle with hypotenuse in the base | using the leg formula s²/2: 2 times too big |$v3$, how_this_becomes_points = $v3$1. Name the shape and which of its lengths lies in the base (diameter, side, leg or hypotenuse).
2. Write A(x) from that shape's formula, with s = the region's width at x.
3. Integrate A(x) over the bounds.$v3$, answer_move = $v3$Full credit: (Illustrative numbers, chosen for this model answer.) Base: the region under y = √x, 0 ≤ x ≤ 4; semicircles perpendicular to the x-axis with diameters in the base. (1) Semicircle, diameter s = √x. (2) A(x) = (1/2)π(√x/2)² = πx/8. (3) V = ∫ from 0 to 4 πx/8 dx = π.$v3$, common_point_loss = $v3$Weak: “A(x) = (√x)² = x, so V = 8.” It breaks step 2: it uses the square's area when the cross sections are semicircles.$v3$, practice_bridge = $v3$8.9 replaces a given cross section with the circle swept out by revolving the region; the area is integrated the same way.$v3$, quick_take = null where subject_key='ap_calculus_ab' and status='published' and topic_code='8.8' and md5(concat_ws('|',core_idea,what_students_need_to_understand,how_this_becomes_points,answer_move,common_point_loss,practice_bridge,quick_take)) = 'ee39ecfc3a9e4fe0950251974e56b16f';
get diagnostics n = row_count; if n <> 1 then raise exception 'guard failed for 8.8'; end if; total := total + n;
update app.topic_explainers set core_idea = $v3$- Disc method: every slice reaches from the axis to the curve, so it is a solid circle (no hole).
- About the x-axis: V = π ∫ from a to b [R(x)]² dx; about the y-axis: V = π ∫ from c to d [R(y)]² dy.
- R is a radius, perpendicular to the axis, not a diameter.$v3$, what_students_need_to_understand = $v3$For a region above the x-axis or right of the y-axis:

| Axis | Slice | Radius R | Integrate in |
| x-axis | vertical | the curve's y-value, f(x) | dx |
| y-axis | horizontal | the curve's x-value, written in y | dy |$v3$, how_this_becomes_points = $v3$1. Draw a radius from the axis to the curve, perpendicular to the axis, and write R.
2. Square it: slice area = πR².
3. Integrate over the bounds in the slice's variable.$v3$, answer_move = $v3$Full credit: (Illustrative numbers, chosen for this model answer.) Region under y = √x, 0 ≤ x ≤ 4, revolved about the x-axis. (1) R(x) = √x − 0 = √x. (2) Slice area = π(√x)² = πx. (3) V = ∫ from 0 to 4 πx dx = 8π.$v3$, common_point_loss = $v3$Weak: “The slice is 2√x across, so V = π ∫ from 0 to 4 (2√x)² dx = 32π.” It breaks step 1: 2√x is a diameter; the radius from the x-axis is √x.$v3$, practice_bridge = $v3$8.10 keeps πR² but measures R to a line of rotation that is not a coordinate axis.$v3$, quick_take = null where subject_key='ap_calculus_ab' and status='published' and topic_code='8.9' and md5(concat_ws('|',core_idea,what_students_need_to_understand,how_this_becomes_points,answer_move,common_point_loss,practice_bridge,quick_take)) = 'd78946680274e0c015c7c33b137761d1';
get diagnostics n = row_count; if n <> 1 then raise exception 'guard failed for 8.9'; end if; total := total + n;
update app.topic_explainers set core_idea = $v3$- R = the distance from the curve to the line of rotation, measured perpendicular to that line.
- Line y = k: R(x) = |f(x) − k|, integrate dx. Line x = h: R(y) = |g(y) − h|, integrate dy.
- Still a disc only when every slice reaches the line (no hole).$v3$, what_students_need_to_understand = $v3$Write R as larger coordinate minus smaller, so it is never negative:

| Line of rotation | R |
| y = k below the curve | f(x) − k |
| y = k above the curve | k − f(x) |
| x = h left of the curve | g(y) − h |
| x = h right of the curve | h − g(y) |$v3$, how_this_becomes_points = $v3$1. Write R as the distance from the curve to the line: larger coordinate minus smaller.
2. Square R inside πR².
3. Integrate over the bounds.$v3$, answer_move = $v3$Full credit: (Illustrative numbers, chosen for this model answer.) Region bounded by y = √x, y = 2 and x = 0, revolved about y = 2. (1) The line is above the curve: R(x) = 2 − √x. (2) Slice area = π(2 − √x)². (3) V = ∫ from 0 to 4 π(4 − 4√x + x) dx = π(16 − 64/3 + 8) = 8π/3.$v3$, common_point_loss = $v3$Weak: “R = √x, so V = π ∫ from 0 to 4 x dx = 8π.” It breaks step 1: √x is the distance to the x-axis, not to the line y = 2.$v3$, practice_bridge = $v3$8.12 uses the same distance-to-the-line rule for both radii of a washer.$v3$, quick_take = null where subject_key='ap_calculus_ab' and status='published' and topic_code='8.10' and md5(concat_ws('|',core_idea,what_students_need_to_understand,how_this_becomes_points,answer_move,common_point_loss,practice_bridge,quick_take)) = '146fc9a81c92ea2edf4f3df73b94c228';
get diagnostics n = row_count; if n <> 1 then raise exception 'guard failed for 8.10'; end if; total := total + n;
update app.topic_explainers set core_idea = $v3$- Washer method: a slice that does not reach the axis has a hole of inner radius r (r = 0 gives a disc).
- V = π ∫ from a to b ([R(x)]² − [r(x)]²) dx, with R the outer radius and r the inner radius.
- Square each radius, then subtract: R² − r², not (R − r)².$v3$, what_students_need_to_understand = $v3$For a region above the x-axis or to the right of the y-axis:

| Axis | Outer R | Inner r | Integrate in |
| x-axis | top curve | bottom curve | dx |
| y-axis | right curve, x in terms of y | left curve, x in terms of y | dy |$v3$, how_this_becomes_points = $v3$1. Find the bounds, then the outer radius R (farther curve) and the inner radius r (nearer curve).
2. Write the slice area π(R² − r²).
3. Integrate over the bounds.$v3$, answer_move = $v3$Full credit: (Illustrative numbers, chosen for this model answer.) Region between y = x and y = x², revolved about the x-axis. (1) x = x² gives x = 0 and x = 1; R = x (outer), r = x² (inner). (2) Slice area = π(x² − x⁴). (3) V = π ∫ from 0 to 1 (x² − x⁴) dx = π(1/3 − 1/5) = 2π/15.$v3$, common_point_loss = $v3$Weak: “V = π ∫ from 0 to 1 (x − x²)² dx = π/30.” It breaks step 2: it subtracts the radii before squaring.$v3$, practice_bridge = $v3$8.12 keeps R² − r² but measures both radii from a shifted line of rotation.$v3$, quick_take = null where subject_key='ap_calculus_ab' and status='published' and topic_code='8.11' and md5(concat_ws('|',core_idea,what_students_need_to_understand,how_this_becomes_points,answer_move,common_point_loss,practice_bridge,quick_take)) = 'b26bb77c90b10c201ee16343c7c2fed3';
get diagnostics n = row_count; if n <> 1 then raise exception 'guard failed for 8.11'; end if; total := total + n;
update app.topic_explainers set core_idea = $v3$- R and r are distances to the line of rotation, not coordinate values.
- Outer R reaches the boundary farther from the line; inner r reaches the nearer one.
- V = π ∫ from a to b (R² − r²) dx (or dy), each radius squared separately.$v3$, what_students_need_to_understand = $v3$Which curve is outer depends on the side the line is on:

| Line y = k | Outer R | Inner r |
| below the region | top − k | bottom − k |
| above the region | k − bottom | k − top |$v3$, how_this_becomes_points = $v3$1. Locate the line relative to the region; pick the farther and nearer boundaries.
2. Write R and r as distances to the line, including the shift.
3. Integrate π(R² − r²) over the bounds.$v3$, answer_move = $v3$Full credit: (Illustrative numbers, chosen for this model answer.) Region between y = x and y = x² (0 ≤ x ≤ 1), revolved about y = −1. (1) The line is below the region: y = x is farther, y = x² nearer. (2) R = x − (−1) = x + 1, r = x² + 1. (3) V = π ∫ from 0 to 1 ((x + 1)² − (x² + 1)²) dx = π ∫ from 0 to 1 (2x − x² − x⁴) dx = π(1 − 1/3 − 1/5) = 7π/15.$v3$, common_point_loss = $v3$Weak: “V = π ∫ from 0 to 1 (x² − x⁴) dx.” It breaks step 2: the radii leave out the shift; about y = −1 they are x + 1 and x² + 1.$v3$, practice_bridge = $v3$For a horizontal line of rotation, the bounds and the top and bottom curves found for area in 8.4 are the ones that set both radii here.$v3$, quick_take = null where subject_key='ap_calculus_ab' and status='published' and topic_code='8.12' and md5(concat_ws('|',core_idea,what_students_need_to_understand,how_this_becomes_points,answer_move,common_point_loss,practice_bridge,quick_take)) = '5242b6856640747fbc77c6c577032d2b';
get diagnostics n = row_count; if n <> 1 then raise exception 'guard failed for 8.12'; end if; total := total + n;
if total <> 12 then raise exception 'expected 12, got %', total; end if;
end
$mig$;
