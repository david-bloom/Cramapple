do $mig$
declare n int; total int := 0;
begin
update app.topic_explainers set core_idea = $v3$- MVT: if f is continuous on [a, b] and differentiable on (a, b), then at least one c in (a, b) has f′(c) = (f(b) − f(a))/(b − a).
- Meaning: the instantaneous rate at c equals the average rate of change over [a, b].$v3$, what_students_need_to_understand = $v3$When the theorem guarantees c:

| Situation | Conclusion |
| Both hypotheses hold | at least one c in (a, b) exists |
| f not differentiable at even one interior point | no guarantee: such a c may not exist |
| f differentiable on an open interval containing [a, b], such as any polynomial | one sentence justifies both: differentiable implies continuous |$v3$, how_this_becomes_points = $v3$1. Check that f is continuous on the closed interval [a, b], with the reason.
2. Check separately that f is differentiable at every point of the open interval (a, b).
3. Only if both hold, conclude that some c in (a, b) has f′(c) equal to the average rate of change.$v3$, answer_move = $v3$Full credit: For f(x) = |x − 2| on [0, 4]: (1) f is continuous on [0, 4]. (2) f is not differentiable at x = 2, a corner inside (0, 4). (3) So MVT's hypotheses are not met and it guarantees no such c. In fact none exists: the average rate is (2 − 2)/4 = 0, but f′(x) is −1 or 1 wherever it exists.$v3$, common_point_loss = $v3$Weak: “Correct, since f is continuous on [0, 4].” It skips step 2: differentiability on (0, 4) is never checked, and it fails at x = 2.$v3$, practice_bridge = $v3$5.2's Extreme Value Theorem also needs continuity on a closed interval: state that hypothesis the same way there.$v3$, quick_take = null where subject_key='ap_calculus_bc' and status='published' and topic_code='5.1' and md5(concat_ws('|',core_idea,what_students_need_to_understand,how_this_becomes_points,answer_move,common_point_loss,practice_bridge,quick_take)) = 'a8be0a17a56979b91b9a9a3f53b484fe';
get diagnostics n = row_count; if n <> 1 then raise exception 'guard failed for 5.1'; end if; total := total + n;
update app.topic_explainers set core_idea = $v3$- EVT: if f is continuous on a closed interval [a, b], f has a global max and a global min on [a, b].
- EVT says the extrema exist; it does not locate them.
- Critical point: an x in the domain of f where f′(x) = 0 or f′(x) is undefined.$v3$, what_students_need_to_understand = $v3$Where a global extremum of a continuous f on [a, b] can occur:

| Candidate | Global extremum? |
| Critical point in (a, b) | possibly: a value comparison or an interval-wide f′ sign argument confirms it |
| Endpoint a or b | possibly: it must be on the list |
| Any other x | no |$v3$, how_this_becomes_points = $v3$1. Find f′(x).
2. Write f′(x) = 0 as its own equation, and note any x in the domain where f′ is undefined.
3. Solve, and state each critical point.$v3$, answer_move = $v3$Full credit: For f(x) = (x − 4)²: (1) f′(x) = 2(x − 4). (2) f′(x) = 2(x − 4) = 0; f′ is defined for every x. (3) x = 4 is the only critical point.$v3$, common_point_loss = $v3$Weak: “x = 4.” It skips step 2: no equation f′(x) = 0 is shown, so the critical-point point is not earned even though x = 4 is correct.$v3$, practice_bridge = $v3$5.4 takes the same critical points and classifies each one as a local max, a local min or neither.$v3$, quick_take = null where subject_key='ap_calculus_bc' and status='published' and topic_code='5.2' and md5(concat_ws('|',core_idea,what_students_need_to_understand,how_this_becomes_points,answer_move,common_point_loss,practice_bridge,quick_take)) = 'cd120b6c53b3cfffb4c229fc31ba8324';
get diagnostics n = row_count; if n <> 1 then raise exception 'guard failed for 5.2'; end if; total := total + n;
update app.topic_explainers set core_idea = $v3$- f′ > 0 on an interval ⇒ f is increasing there; f′ < 0 ⇒ f is decreasing.
- The sign chart for f′ breaks at every x where f′ = 0 or f′ is undefined.$v3$, what_students_need_to_understand = $v3$Why two values of f cannot prove it:

| Evidence | What it shows |
| f(3) > f(1) | only that f ends higher; f may dip in between |
| sign of f′ at a test point in each sign-chart interval | the sign of f′ on that whole interval |$v3$, how_this_becomes_points = $v3$1. Find the sign of f′ on each interval of the sign chart.
2. Name f increasing where f′ > 0 and decreasing where f′ < 0.
3. State each conclusion as an x-interval, citing the sign of f′.$v3$, answer_move = $v3$Full credit: (1) f′(x) > 0 on (2, 5). (2) So f is increasing there. (3) “f is increasing on the interval 2 < x < 5 because f′(x) > 0 there.”$v3$, common_point_loss = $v3$Weak: “f is increasing from y = 3 to y = 10.” It breaks step 3: the interval is given as output values of f, not as the x-interval where f′ > 0.$v3$, practice_bridge = $v3$5.4 reads this same f′ sign chart at each critical point to name local maxima and minima.$v3$, quick_take = null where subject_key='ap_calculus_bc' and status='published' and topic_code='5.3' and md5(concat_ws('|',core_idea,what_students_need_to_understand,how_this_becomes_points,answer_move,common_point_loss,practice_bridge,quick_take)) = 'c724f1a67d54c05c4ee45cd3fa26af67';
get diagnostics n = row_count; if n <> 1 then raise exception 'guard failed for 5.3'; end if; total := total + n;
update app.topic_explainers set core_idea = $v3$- f′(c) = 0 or f′(c) undefined makes c (in the domain of f) a critical point; it does not make c an extremum.
- Justify by naming f′ and its sign change: “f′ changes from positive to negative at x = −1, so f has a relative maximum there.”
- This is a local test: on its own it does not justify an absolute extremum (5.5).$v3$, what_students_need_to_understand = $v3$For f continuous at the critical point c, read f′ from left to right through c:

| f′ left of c | f′ right of c | f at c |
| positive | negative | local max |
| negative | positive | local min |
| positive | positive | neither |
| negative | negative | neither |$v3$, how_this_becomes_points = $v3$1. Find each critical point from f′(x) = 0 or where f′ is undefined.
2. Test the sign of f′ on both sides of each one.
3. Name a local max, a local min or neither from the sign change, citing f′.$v3$, answer_move = $v3$Full credit: (Illustrative derivative, chosen for this model answer: f′(x) = 3 − x.) (1) f′(x) = 3 − x = 0 gives x = 3. (2) f′(2) = 1 > 0 and f′(4) = −1 < 0. (3) f′ changes from positive to negative at x = 3, so f has a local maximum at x = 3.$v3$, common_point_loss = $v3$Weak: “f′(3) = 0, so f has a local maximum at x = 3.” It skips step 2: f′ is never tested on either side, so a max, a min or neither are all still possible.$v3$, practice_bridge = $v3$5.7 gives a second local test, the sign of f″(c), and falls back to this one when f″(c) = 0.$v3$, quick_take = null where subject_key='ap_calculus_bc' and status='published' and topic_code='5.4' and md5(concat_ws('|',core_idea,what_students_need_to_understand,how_this_becomes_points,answer_move,common_point_loss,practice_bridge,quick_take)) = 'a773240c126f52bfaaac4034fcfffd13';
get diagnostics n = row_count; if n <> 1 then raise exception 'guard failed for 5.4'; end if; total := total + n;
update app.topic_explainers set core_idea = $v3$- Candidates Test (f continuous on [a, b]): evaluate f, not f′, at every critical point in (a, b) and at both endpoints; the largest value is the absolute max, the smallest the absolute min.
- A local argument alone (First or Second Derivative Test) does not earn the justification point for an absolute extremum; it can still earn the answer point.$v3$, what_students_need_to_understand = $v3$CED global justifications, f continuous on [a, b]:

| Argument | Justifies an absolute extremum? |
| Table of f at all critical points and both endpoints | yes |
| f′ > 0 for a < x < c and f′ < 0 for c < x < b | yes (max at c) |
| Local max at c, the only critical point on the interval | yes |
| only a local f′ sign change at c | no |$v3$, how_this_becomes_points = $v3$1. List the candidates: critical points in (a, b) and both endpoints.
2. Evaluate f at each candidate.
3. Name the absolute max and min from that comparison, with each value and the x where it occurs.$v3$, answer_move = $v3$Full credit: (Illustrative values, chosen for this model answer: critical points x = 1 and x = 4 in (0, 6).) (1) Candidates x = 0, 1, 4, 6. (2) f = 3, 1, 7, 5 there. (3) The absolute maximum on [0, 6] is f(4) = 7, the largest candidate value; the absolute minimum is f(1) = 1.$v3$, common_point_loss = $v3$Weak: “f′ changes from positive to negative at x = 4, so f has an absolute maximum at x = 4.” It skips step 1: the endpoints x = 0 and x = 6 never enter, so the sign change justifies only a local maximum.$v3$, practice_bridge = $v3$5.11 uses this global justification to show an optimization candidate really is the maximum or minimum.$v3$, quick_take = null where subject_key='ap_calculus_bc' and status='published' and topic_code='5.5' and md5(concat_ws('|',core_idea,what_students_need_to_understand,how_this_becomes_points,answer_move,common_point_loss,practice_bridge,quick_take)) = 'e21a6b2d8e5461926f312d701f1f5cd5';
get diagnostics n = row_count; if n <> 1 then raise exception 'guard failed for 5.5'; end if; total := total + n;
update app.topic_explainers set core_idea = $v3$- f″ > 0 on an interval ⇒ f is concave up there (f′ increasing); f″ < 0 ⇒ concave down (f′ decreasing).
- Concavity comes from the sign of f″, never from the sign of f′.$v3$, what_students_need_to_understand = $v3$Same chart method, different derivative:

| Question | Chart the sign of | Break points |
| Increasing or decreasing (5.3) | f′ | f′ = 0 or undefined |
| Concave up or down | f″ | f″ = 0 or undefined |$v3$, how_this_becomes_points = $v3$1. Find f″ and where f″ = 0 or is undefined.
2. Test the sign of f″ in each interval.
3. Report concave up where f″ > 0 and concave down where f″ < 0, as x-intervals.$v3$, answer_move = $v3$Full credit: (Illustrative function, chosen for this model answer: f(x) = x³ − 3x.) (1) f″(x) = 6x = 0 at x = 0. (2) f″(−1) = −6 < 0 and f″(1) = 6 > 0. (3) f is concave down on (−∞, 0) and concave up on (0, ∞). The sign of f′(x) = 3x² − 3 would only say where f increases or decreases.$v3$, common_point_loss = $v3$Weak: “Concavity from where f′(x) is positive or negative.” It breaks step 1: f″ is never found, so the chart shows increasing or decreasing, not concavity.$v3$, practice_bridge = $v3$5.7 uses the sign of f″ at a single critical point to classify a local extremum.$v3$, quick_take = null where subject_key='ap_calculus_bc' and status='published' and topic_code='5.6' and md5(concat_ws('|',core_idea,what_students_need_to_understand,how_this_becomes_points,answer_move,common_point_loss,practice_bridge,quick_take)) = '4cdd356735f69d109e639328272013fb';
get diagnostics n = row_count; if n <> 1 then raise exception 'guard failed for 5.6'; end if; total := total + n;
update app.topic_explainers set core_idea = $v3$- Second Derivative Test, at c with f′(c) = 0: f″(c) > 0 ⇒ local min; f″(c) < 0 ⇒ local max.
- f″(c) = 0 or undefined: the test is inconclusive; switch to the First Derivative Test (5.4).$v3$, what_students_need_to_understand = $v3$- Why it works: f′(c) = 0 and f″(c) > 0 force f′ < 0 just left of c and f′ > 0 just right of c, so a local min; f″(c) < 0 reverses the signs, so a local max.
- f″(c) = 0 fits any outcome: x⁴ has a local min at 0, while x³ has neither, so f″(c) = 0 alone decides nothing.$v3$, how_this_becomes_points = $v3$1. Confirm f′(c) = 0.
2. Evaluate f″(c) and check that it is nonzero.
3. Classify from the sign of f″(c); if f″(c) = 0 or is undefined, classify from the sign change of f′ instead.$v3$, answer_move = $v3$Full credit: (Illustrative function, chosen for this model answer: f(x) = −(x − 2)⁴.) (1) f′(x) = −4(x − 2)³ = 0 at x = 2. (2) f″(x) = −12(x − 2)² is 0 at x = 2: the test is inconclusive. (3) f′ > 0 for x < 2 and f′ < 0 for x > 2, so f has a local maximum at x = 2.$v3$, common_point_loss = $v3$Weak: “f″(2) = 0, so f has no local extremum at x = 2.” It breaks step 3: f″(2) = 0 makes the test inconclusive, so the sign change of f′ must decide, not f″.$v3$, practice_bridge = $v3$5.11 can use the sign of the objective's second derivative to show a candidate is a local max or min, then a global argument finishes it.$v3$, quick_take = null where subject_key='ap_calculus_bc' and status='published' and topic_code='5.7' and md5(concat_ws('|',core_idea,what_students_need_to_understand,how_this_becomes_points,answer_move,common_point_loss,practice_bridge,quick_take)) = 'ca3224f641e498d850b3e7a708f837b3';
get diagnostics n = row_count; if n <> 1 then raise exception 'guard failed for 5.7'; end if; total := total + n;
update app.topic_explainers set core_idea = $v3$- Every feature drawn traces back to a sign chart: f′ for increasing, decreasing and local extrema; f″ for concavity and inflection points.
- Inflection point: a point where f is continuous and its concavity changes, shown by a sign change of f″.$v3$, what_students_need_to_understand = $v3$The two charts together fix the shape of f:

| f′ | f″ | f is |
| + | + | increasing, concave up |
| + | − | increasing, concave down |
| − | + | decreasing, concave up |
| − | − | decreasing, concave down |$v3$, how_this_becomes_points = $v3$1. Build the f′ sign chart: increasing, decreasing, local max and min.
2. Build the concavity chart from f″, or from where f′ increases or decreases; with no such evidence, make no concavity or inflection-point claim.
3. Sketch so that every feature matches the evidence.$v3$, answer_move = $v3$Full credit: (1) f′ > 0 on (−∞, 2) and f′ < 0 on (2, ∞): f increases, then decreases, with a local maximum at x = 2 (assuming f is continuous there). (2) Nothing about f″, or about where f′ increases or decreases, is given, so no concavity change or inflection point can be claimed. (3) The sketch rises to a high point at x = 2, then falls, with no inflection point marked.$v3$, common_point_loss = $v3$Weak: An inflection point drawn at x = 2 “because the derivative changes sign there.” It skips step 2: no concavity evidence (f″, or where f′ increases or decreases) is given, so no inflection point is supported; a sign change of f′, with f continuous there, marks a local extremum.$v3$, practice_bridge = $v3$5.9 runs this in reverse: given only the graph of f′, read where f has its extrema and inflection points.$v3$, quick_take = null where subject_key='ap_calculus_bc' and status='published' and topic_code='5.8' and md5(concat_ws('|',core_idea,what_students_need_to_understand,how_this_becomes_points,answer_move,common_point_loss,practice_bridge,quick_take)) = 'e7afd99feed002f15c072ef34b5b3f6d';
get diagnostics n = row_count; if n <> 1 then raise exception 'guard failed for 5.8'; end if; total := total + n;
update app.topic_explainers set core_idea = $v3$- Name the function you mean (f, f′ or f″) in every justification, never “it” or “the function” (CED).
- Not “f is increasing because it's going up”: cite the sign of f′.$v3$, what_students_need_to_understand = $v3$Reading a graph of f′ as statements about f:

| Graph of f′ | f |
| above / below the x-axis | increasing / decreasing |
| crosses from − to + | local min |
| crosses from + to − | local max |
| rising / falling | concave up / concave down |
| peak or valley (rising to falling, or the reverse) | inflection point |$v3$, how_this_becomes_points = $v3$1. State which function's graph is shown.
2. Translate its features into features of f (sign changes of f′ give extrema; peaks or valleys of f′, where it switches between rising and falling, give inflection points).
3. Write each conclusion about f, naming the derivative used.$v3$, answer_move = $v3$Full credit: (1) The graph shown is f′, not f. (2) It crosses zero from positive to negative at x = 5. (3) So f has a local maximum at x = 5, because f′ changes from positive to negative there; the graph of f′ itself simply crosses zero there.$v3$, common_point_loss = $v3$Weak: “The graph has a local maximum at x = 5, since it changes direction there.” It skips step 1: it reads the graph of f′ as if it were the graph of f.$v3$, practice_bridge = $v3$6.5 reads a given graph of a continuous f as the derivative of g(x) = ∫ from a to x of f(t) dt, so this same translation applies to g.$v3$, quick_take = null where subject_key='ap_calculus_bc' and status='published' and topic_code='5.9' and md5(concat_ws('|',core_idea,what_students_need_to_understand,how_this_becomes_points,answer_move,common_point_loss,practice_bridge,quick_take)) = '275e0923aef8056a9547740792511129';
get diagnostics n = row_count; if n <> 1 then raise exception 'guard failed for 5.9'; end if; total := total + n;
update app.topic_explainers set core_idea = $v3$- The setup is complete only when the objective is a function of one variable, with the constraint substituted in and the domain stated.
- Differentiating a two-variable formula such as A = xy first does not earn the setup point.$v3$, what_students_need_to_understand = $v3$- Why substitution matters: y depends on x through the constraint. In the rectangle, treating y as a constant gives dA/dx = y = 20 − x, but A(x) = 20x − x² gives 20 − 2x.
- The domain comes from the constraint and the context, for example side lengths that cannot be negative.$v3$, how_this_becomes_points = $v3$1. Define each variable and what it measures.
2. Write the objective, then use the constraint to reduce it to one variable.
3. State the domain the constraint implies.$v3$, answer_move = $v3$Full credit: Rectangle with perimeter 40: (1) x and y are its side lengths. (2) 2x + 2y = 40, so y = 20 − x and A(x) = x(20 − x). (3) Domain 0 ≤ x ≤ 20 (the endpoints are zero-area rectangles); only now differentiate.$v3$, common_point_loss = $v3$Weak: “A = xy, so dA/dx = y,” treating y as a constant. It skips step 2: the perimeter constraint is never used to eliminate y.$v3$, practice_bridge = $v3$5.11 finishes this same rectangle: differentiate A(x), justify the maximum and state the maximum area.$v3$, quick_take = null where subject_key='ap_calculus_bc' and status='published' and topic_code='5.10' and md5(concat_ws('|',core_idea,what_students_need_to_understand,how_this_becomes_points,answer_move,common_point_loss,practice_bridge,quick_take)) = 'd978a2ccade6ac29961fd75d75e3a7fc';
get diagnostics n = row_count; if n <> 1 then raise exception 'guard failed for 5.10'; end if; total := total + n;
update app.topic_explainers set core_idea = $v3$- Setting the objective's derivative equal to 0 gives candidates, not a justified answer.
- Keep only candidates inside the domain set up in 5.10.$v3$, what_students_need_to_understand = $v3$Choosing the justification:

| Situation | Justify with |
| Objective continuous on a closed interval | compare the objective at critical points and endpoints (5.5) |
| Objective continuous on an interval with only one critical point | its local max or min (by the first or second derivative) is the absolute one |$v3$, how_this_becomes_points = $v3$1. Differentiate the objective and solve for its critical points.
2. Justify that the candidate gives the requested max or min.
3. Compute the quantity asked for and state it in context with units.$v3$, answer_move = $v3$Full credit: For A(x) = x(20 − x) on [0, 20]: (1) A′(x) = 20 − 2x = 0 gives x = 10. (2) A(0) = 0, A(10) = 100 and A(20) = 0, so x = 10 gives the maximum on [0, 20]. (3) The maximum area is 100 square units, for a 10-by-10 rectangle.$v3$, common_point_loss = $v3$Weak: “x = 10, so the maximum area is 100.” It skips step 2: nothing compares A(10) with the endpoint values or uses a global argument (an interval-wide sign of A′, or the only critical point with a derivative test), so 100 is not shown to be the maximum.$v3$, practice_bridge = $v3$Accumulation-function questions in Units 6 and 8 score the same justified extremum and answer in context.$v3$, quick_take = null where subject_key='ap_calculus_bc' and status='published' and topic_code='5.11' and md5(concat_ws('|',core_idea,what_students_need_to_understand,how_this_becomes_points,answer_move,common_point_loss,practice_bridge,quick_take)) = '18ca3b89c9b21b3c591f98665a1ecc73';
get diagnostics n = row_count; if n <> 1 then raise exception 'guard failed for 5.11'; end if; total := total + n;
update app.topic_explainers set core_idea = $v3$- Chain rule on y-terms: d/dx(y²) = 2y·dy/dx, because y depends on x.
- No need to solve for y first: dy/dx may contain both x and y.$v3$, what_students_need_to_understand = $v3$What each kind of term becomes under d/dx:

| Term | d/dx |
| x² | 2x |
| y³ | 3y²·dy/dx |
| xy | y + x·dy/dx |
| constant | 0 |$v3$, how_this_becomes_points = $v3$1. Differentiate each term with respect to x, attaching dy/dx wherever y is differentiated.
2. Solve algebraically for dy/dx.
3. For a horizontal tangent, set dy/dx = 0 and find the points on the relation where dy/dx is defined.$v3$, answer_move = $v3$Full credit: For x² + xy = 10: (1) 2x + x·dy/dx + y = 0. (2) dy/dx = −(2x + y)/x (x = 0 is not on the curve, since 0 ≠ 10). (3) dy/dx = 0 needs y = −2x; then x² − 2x² = 10 gives x² = −10, so the curve has no horizontal tangent.$v3$, common_point_loss = $v3$Weak: “2x + y = 0.” It breaks step 1: xy is differentiated as y alone, so the product rule's x·dy/dx term is missing.$v3$, practice_bridge = $v3$7.3's slope fields plot dy/dx expressions in both x and y, like −(2x + y)/x here, at points of the plane.$v3$, quick_take = null where subject_key='ap_calculus_bc' and status='published' and topic_code='5.12' and md5(concat_ws('|',core_idea,what_students_need_to_understand,how_this_becomes_points,answer_move,common_point_loss,practice_bridge,quick_take)) = '9d1c5e7e9d40916cf3e84efcc283ff1e';
get diagnostics n = row_count; if n <> 1 then raise exception 'guard failed for 5.12'; end if; total := total + n;
if total <> 12 then raise exception 'expected 12, got %', total; end if;
end
$mig$;
