do $mig$
declare n int; total int := 0;
begin
update app.topic_explainers set core_idea = $v3$- As a function, each input has exactly one output; one output may come from several inputs.
- Not tested: "Discriminating between open intervals and closed intervals as it relates to intervals on which a function is increasing or intervals on which a function is decreasing."$v3$, what_students_need_to_understand = $v3$Read a table, graph or verbal description like this:

| You see | Conclusion |
| One input paired with two outputs | Not a function of that input |
| Outputs rise as inputs increase on an interval | Increasing there |
| Outputs fall as inputs increase on an interval | Decreasing there |$v3$, how_this_becomes_points = $v3$1. Name the input (independent) and output (dependent) quantities.
2. Confirm each input gives exactly one output.
3. Describe, interval by interval, whether the output increases or decreases as the input increases; open or closed endpoints are both acceptable.$v3$, answer_move = $v3$Full credit: (3) Neither form is required. "Increasing on [2, 5]" and "increasing on (2, 5)" are both acceptable, because discriminating between open and closed intervals for increasing or decreasing behavior is outside the scope of the AP Precalculus course and exam.$v3$, common_point_loss = $v3$Weak: "The classmate is right: it must be the open interval (2, 5) for full credit." It adds a requirement to step 3 that the course excludes.$v3$, practice_bridge = $v3$1.4 uses these intervals: where a polynomial switches between increasing and decreasing, it has a local maximum or minimum.$v3$, quick_take = null where subject_key='ap_precalculus' and status='published' and topic_code='1.1' and md5(concat_ws('|',core_idea,what_students_need_to_understand,how_this_becomes_points,answer_move,common_point_loss,practice_bridge,quick_take)) = '8a70ef70ed59626bc3d55f8a5d34cf0b';
get diagnostics n = row_count; if n <> 1 then raise exception 'guard failed for 1.1'; end if; total := total + n;
update app.topic_explainers set core_idea = $v3$An average rate of change needs two inputs: it describes an interval [a, b], not a single point.$v3$, what_students_need_to_understand = $v3$The average rate uses only the endpoint outputs:

| Average rate on [a, b] | What it says |
| Positive | f(b) > f(a): the output rose overall |
| Negative | f(b) < f(a): the output fell overall |
| Zero | f(b) = f(a); the output may still vary between a and b |$v3$, how_this_becomes_points = $v3$1. Name the two distinct inputs a and b.
2. Evaluate f(a) and f(b) from the rule, table or graph.
3. Compute [f(b) − f(a)]/(b − a) and state it as the rate over [a, b].$v3$, answer_move = $v3$Full credit: (1) a = 1, b = 4. (2) f(1) = 1² = 1, f(4) = 4² = 16. (3) (16 − 1)/(4 − 1) = 15/3 = 5, the average rate of change of f(x) = x² on [1, 4].$v3$, common_point_loss = $v3$Weak: "Judging by how steep the curve looks halfway between x = 1 and x = 4, the rate is about ..." It skips step 2: no output is evaluated, and the steepness near one point is not a rate over [1, 4].$v3$, practice_bridge = $v3$1.3 puts several of these rates side by side, over consecutive equal-length intervals, to describe increasing behavior and concavity.$v3$, quick_take = null where subject_key='ap_precalculus' and status='published' and topic_code='1.2' and md5(concat_ws('|',core_idea,what_students_need_to_understand,how_this_becomes_points,answer_move,common_point_loss,practice_bridge,quick_take)) = 'e96622b8d6d798b8437de029aca7c952';
get diagnostics n = row_count; if n <> 1 then raise exception 'guard failed for 1.2'; end if; total := total + n;
update app.topic_explainers set core_idea = $v3$- Use this course's words: increasing, decreasing, concave up, concave down, or "the average rates of change increase over consecutive equal-length intervals".
- Not credited: describing a rate of change of a rate of change ("increasing at an increasing rate"); that language requires calculus.$v3$, what_students_need_to_understand = $v3$What average rates over consecutive equal-length intervals support (a firm concavity claim needs the pattern on all small-length intervals):

| Average rates | Supports |
| All positive | Increasing |
| All negative | Decreasing |
| Getting larger | Concave up |
| Getting smaller | Concave down |$v3$, how_this_becomes_points = $v3$1. Compute average rates of change over consecutive equal-length intervals.
2. Use their sign for increasing or decreasing, and their trend for concavity.
3. State the result in that vocabulary, never as a rate of a rate.$v3$, answer_move = $v3$Full credit: (Illustrative numbers, chosen for this model answer.) (1) For f(x) = x² on [0, 1], [1, 2], [2, 3]: average rates 1, 3, 5. (2) All positive, and getting larger. (3) On [0, 3], f(x) = x² is increasing and concave up: its average rates of change increase over consecutive equal-length intervals.$v3$, common_point_loss = $v3$Weak: "The rate of change of the function is increasing at an increasing rate." It breaks step 3: a rate of a rate is calculus language and does not earn the point.$v3$, practice_bridge = $v3$1.4 reads the switches: where a polynomial's graph switches between concave up and concave down, it has a point of inflection.$v3$, quick_take = null where subject_key='ap_precalculus' and status='published' and topic_code='1.3' and md5(concat_ws('|',core_idea,what_students_need_to_understand,how_this_becomes_points,answer_move,common_point_loss,practice_bridge,quick_take)) = '5a9bb9653f785f6f22876f8467982458';
get diagnostics n = row_count; if n <> 1 then raise exception 'guard failed for 1.3'; end if; total := total + n;
update app.topic_explainers set core_idea = $v3$- For outputs over equally spaced inputs, the least degree that fits is the least n for which the nth differences are constant (constant outputs: degree 0).
- Non-constant first differences rule out degree 1, not a polynomial.$v3$, what_students_need_to_understand = $v3$Each round of differences lowers the degree by one, so, for nonconstant outputs:

| First constant round | Degree |
| 1st differences | 1 (linear) |
| 2nd differences | 2 (quadratic) |
| 3rd differences | 3 (cubic) |
| nth differences | n |$v3$, how_this_becomes_points = $v3$1. Subtract consecutive outputs to get first differences.
2. If a round is not constant, take differences of that round; repeat.
3. The first constant round gives the degree: the least degree that fits the data.$v3$, answer_move = $v3$Full credit: (1) First differences: 2, 6, 12, 20. (2) Second differences: 4, 6, 8, not constant; third differences: 2, 2. (3) The third round is the first constant one, so the data fit a degree-3 (cubic) polynomial.$v3$, common_point_loss = $v3$Weak: "First differences 2, 6, 12, 20 are not constant, so the data are not polynomial." It stops before step 2: non-constant first differences only rule out degree 1.$v3$, practice_bridge = $v3$2.2 runs the same table test with ratios: over equally spaced inputs, outputs that change by a constant positive factor other than 1 support an exponential model.$v3$, quick_take = null where subject_key='ap_precalculus' and status='published' and topic_code='1.4' and md5(concat_ws('|',core_idea,what_students_need_to_understand,how_this_becomes_points,answer_move,common_point_loss,practice_bridge,quick_take)) = '7fe5109ad037056cd469f3bf7cac68f6';
get diagnostics n = row_count; if n <> 1 then raise exception 'guard failed for 1.4'; end if; total := total + n;
update app.topic_explainers set core_idea = $v3$- Count zeros with multiplicity: a degree-n polynomial has exactly n complex zeros.
- The conjugate pairing (a + bi and a − bi) needs real coefficients.
- So with real coefficients, nonreal zeros come in pairs, and an odd-degree polynomial has at least one real zero.$v3$, what_students_need_to_understand = $v3$Which zeros show on the graph:

| Zero | Graph near it |
| Real, odd multiplicity | Output changes sign; crosses the x-axis |
| Real, even multiplicity | Output keeps its sign; tangent to the x-axis |
| Nonreal | No x-intercept |$v3$, how_this_becomes_points = $v3$1. Use the degree: that many zeros, counting multiplicity.
2. With real coefficients, add the conjugate of every nonreal zero.
3. Check that the list matches the degree.$v3$, answer_move = $v3$Full credit: (1) Degree 4, so exactly 4 zeros counting multiplicity. (2) The coefficients are real, so 3 − 2i is a zero too. (3) Zeros: 2, −1, 3 + 2i, 3 − 2i, four in all, matching the degree.$v3$, common_point_loss = $v3$Weak: "2, −1 and 3 + 2i are the complete set of zeros." It skips step 2: 3 − 2i must also be a zero, and three zeros cannot complete a degree-4 polynomial.$v3$, practice_bridge = $v3$1.6 adds the ends: with the real zeros and their multiplicities fixed, the leading term decides where the graph comes from and where it goes.$v3$, quick_take = null where subject_key='ap_precalculus' and status='published' and topic_code='1.5' and md5(concat_ws('|',core_idea,what_students_need_to_understand,how_this_becomes_points,answer_move,common_point_loss,practice_bridge,quick_take)) = 'cb3541020802d9fe5dc718a6d67163ef';
get diagnostics n = row_count; if n <> 1 then raise exception 'guard failed for 1.5'; end if; total := total + n;
update app.topic_explainers set core_idea = $v3$- End behavior (x → ±∞) comes from the leading term aₙxⁿ: the highest degree, not the largest coefficient.
- Lower-degree terms shape the middle of the graph, not the ends.$v3$, what_students_need_to_understand = $v3$For a nonconstant polynomial (degree n ≥ 1), degree parity and the sign of aₙ give four patterns:

| Leading term | As x → −∞ | As x → ∞ |
| Even degree, aₙ > 0 | p(x) → ∞ | p(x) → ∞ |
| Even degree, aₙ < 0 | p(x) → −∞ | p(x) → −∞ |
| Odd degree, aₙ > 0 | p(x) → −∞ | p(x) → ∞ |
| Odd degree, aₙ < 0 | p(x) → ∞ | p(x) → −∞ |$v3$, how_this_becomes_points = $v3$1. Identify the leading term: the highest power of x, with its coefficient.
2. Note whether the degree is even or odd, and the sign of the coefficient.
3. State both ends, in limit notation.$v3$, answer_move = $v3$Full credit: (1) For f(x) = −2x³ + 100x² + 5, the leading term is −2x³. (2) Odd degree, negative coefficient. (3) lim x→−∞ f(x) = ∞ and lim x→∞ f(x) = −∞; the 100x² term does not change the ends.$v3$, common_point_loss = $v3$Weak: "Focus on 100x², since it has the biggest coefficient." It breaks step 1: the highest-degree term is −2x³.$v3$, practice_bridge = $v3$1.7 applies the same leading-term idea to a quotient: a rational function's end behavior comes from the ratio of its numerator's and denominator's leading terms.$v3$, quick_take = null where subject_key='ap_precalculus' and status='published' and topic_code='1.6' and md5(concat_ws('|',core_idea,what_students_need_to_understand,how_this_becomes_points,answer_move,common_point_loss,practice_bridge,quick_take)) = 'dcd9ee606d55306db8952c47925dff26';
get diagnostics n = row_count; if n <> 1 then raise exception 'guard failed for 1.6'; end if; total := total + n;
update app.topic_explainers set core_idea = $v3$- End behavior of r(x) = p(x)/q(x) comes from the quotient of the leading terms of p and q.
- A horizontal asymptote describes the ends only: the graph may cross it at moderate x-values.$v3$, what_students_need_to_understand = $v3$Compare the degrees first:

| Degrees | End behavior |
| Numerator < denominator | Horizontal asymptote y = 0 |
| Numerator = denominator | Horizontal asymptote y = ratio of leading coefficients |
| Numerator > denominator | No horizontal asymptote; ends follow the quotient of leading terms |$v3$, how_this_becomes_points = $v3$1. Find the degrees of the numerator and the denominator.
2. Match the comparison to its case.
3. State the end behavior, with the asymptote's value where there is one.$v3$, answer_move = $v3$Full credit: (1) 3x² + 1 and 5x² − 4 both have degree 2. (2) Equal degrees: the ratio of leading coefficients. (3) lim x→±∞ f(x) = 3/5, so the horizontal asymptote is y = 3/5.$v3$, common_point_loss = $v3$Weak: "The denominator grows without bound, so f(x) → 0." It skips step 1: that holds only when the denominator's degree is larger, and here both are 2.$v3$, practice_bridge = $v3$In a rational model (1.14), the horizontal asymptote is the long-run value the modeled quantity approaches.$v3$, quick_take = null where subject_key='ap_precalculus' and status='published' and topic_code='1.7' and md5(concat_ws('|',core_idea,what_students_need_to_understand,how_this_becomes_points,answer_move,common_point_loss,practice_bridge,quick_take)) = 'e72f9bc64d03d7b68d0410f237d71ea6';
get diagnostics n = row_count; if n <> 1 then raise exception 'guard failed for 1.7'; end if; total := total + n;
if total <> 7 then raise exception 'expected 7, got %', total; end if;
end
$mig$;
