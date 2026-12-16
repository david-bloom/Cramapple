do $mig$
declare n int; total int := 0;
begin
update app.topic_explainers set core_idea = $v3$- Arithmetic: consecutive terms differ by a constant d. Geometric: consecutive terms have a constant ratio r.
- Appearance misleads: steadily rising terms can be either type, and a sequence can fail both checks (neither).$v3$, what_students_need_to_understand = $v3$Positive, increasing terms:

| Feature | Arithmetic | Geometric |
| Each step | adds d | multiplies by r |
| Size of each step | the same every step | larger every step |
| From terms k and n | d = (aₙ − aₖ)/(n − k) | rⁿ⁻ᵏ = gₙ/gₖ |$v3$, how_this_becomes_points = $v3$1. Compute every consecutive difference given; if all are equal, it is arithmetic with that d.
2. If not, compute every consecutive ratio; if all are equal, it is geometric with that r.
3. State the type with the computed value, or neither if both checks fail.$v3$, answer_move = $v3$Full credit: (1) 3, 6, 12, 24: differences 3, 6, 12 are not constant, so not arithmetic. (2) Ratios 6/3 = 2, 12/6 = 2, 24/12 = 2 are constant. (3) Geometric, common ratio 2.$v3$, common_point_loss = $v3$Weak: “3, 6, 12, 24 is arithmetic, since the terms increase steadily.” It skips step 1: no difference is computed, and the differences 3, 6, 12 are not constant.$v3$, practice_bridge = $v3$2.2 carries the same difference and ratio checks from whole-number sequences to linear and exponential functions on real-number inputs.$v3$, quick_take = null where subject_key='ap_precalculus' and status='published' and topic_code='2.1' and md5(concat_ws('|',core_idea,what_students_need_to_understand,how_this_becomes_points,answer_move,common_point_loss,practice_bridge,quick_take)) = '94dfcf7901f7609aa5064bc0a31aa699';
get diagnostics n = row_count; if n <> 1 then raise exception 'guard failed for 2.1'; end if; total := total + n;
update app.topic_explainers set core_idea = $v3$- Over equal-length input intervals: outputs changing by a constant amount mean linear; outputs changing by a constant factor (positive, not 1) mean exponential.
- The justification is the computed differences or ratios; a regression statistic such as r² is not the reason.$v3$, what_students_need_to_understand = $v3$Sequences use whole-number inputs; these functions use all real inputs, with the same structure:

| Sequence | Function | Structure |
| aₙ = a₀ + dn | f(x) = b + mx | initial value plus repeated addition of d or m |
| gₙ = g₀rⁿ | f(x) = abˣ (a ≠ 0, b > 0, b ≠ 1) | initial value times repeated multiplication by r or b |$v3$, how_this_becomes_points = $v3$1. Confirm the input values are equally spaced.
2. Compute consecutive output differences or ratios from the data and show them.
3. Name the constant one as the reason: constant difference, linear; constant ratio (positive, not 1), exponential.$v3$, answer_move = $v3$Full credit: (1) The x-values are equally spaced; outputs 5, 10, 20, 40. (2) 10/5 = 2, 20/10 = 2, 40/20 = 2. (3) The outputs change by a constant ratio of 2 over equal-length intervals, so the data are exponential.$v3$, common_point_loss = $v3$Weak: “Exponential, because exponential regression gave r² = 0.999.” It skips step 2: no ratio is computed from the data, and a fit statistic does not show proportional change.$v3$, practice_bridge = $v3$2.5 uses the constant ratio per unit of input as the growth factor b of a model in context.$v3$, quick_take = null where subject_key='ap_precalculus' and status='published' and topic_code='2.2' and md5(concat_ws('|',core_idea,what_students_need_to_understand,how_this_becomes_points,answer_move,common_point_loss,practice_bridge,quick_take)) = '8dcca19f8c7be7d36cfec6bfb4e21f6d';
get diagnostics n = row_count; if n <> 1 then raise exception 'guard failed for 2.2'; end if; total := total + n;
update app.topic_explainers set core_idea = $v3$- f(x) = abˣ needs a ≠ 0, b > 0 and b ≠ 1.
- b = 1 gives the constant function a; b ≤ 0 leaves bˣ undefined for some real x, such as x = 1/2 when b = −4.
- a = f(0), the initial value.$v3$, what_students_need_to_understand = $v3$Signs of a and b fix the shape:

| a and b | Graph |
| a > 0, b > 1 | increasing, concave up (growth) |
| a > 0, 0 < b < 1 | decreasing, concave up (decay) |
| a < 0, b > 1 | decreasing, concave down |
| a < 0, 0 < b < 1 | increasing, concave down |$v3$, how_this_becomes_points = $v3$1. Identify a (the value at x = 0) and b (the factor per unit of x) from the given information.
2. Check a ≠ 0, b > 0 and b ≠ 1.
3. Accept f(x) = abˣ as exponential only if every restriction holds.$v3$, answer_move = $v3$Full credit: (1) a = 200 and the proposed b = 1. (2) b = 1 fails b ≠ 1: 1ˣ = 1 for every x, so f(x) = 200, a constant. (3) Not exponential; a valid model needs b > 0, b ≠ 1, such as f(x) = 200(1.05)ˣ for 5% growth.$v3$, common_point_loss = $v3$Weak: “f(x) = 200(1)ˣ is a valid exponential model, since it starts at 200.” It skips step 2: b = 1 is excluded.$v3$, practice_bridge = $v3$2.13 relies on bˣ > 0 for every x (from b > 0) to reject a solution such as eˣ = −3.$v3$, quick_take = null where subject_key='ap_precalculus' and status='published' and topic_code='2.3' and md5(concat_ws('|',core_idea,what_students_need_to_understand,how_this_becomes_points,answer_move,common_point_loss,practice_bridge,quick_take)) = 'd0a782a502f193cd2564ed2b837f4628';
get diagnostics n = row_count; if n <> 1 then raise exception 'guard failed for 2.3'; end if; total := total + n;
update app.topic_explainers set core_idea = $v3$- A sum in the exponent becomes a product of powers; a product in the exponent becomes a power of a power.
- In general bˣ + bᵏ ≠ b^(x+k) and (u + v)ⁿ ≠ uⁿ + vⁿ: no exponent law applies to a sum of terms.
- A test input that gives different outputs proves two forms differ; matching at one input does not prove they are equivalent.$v3$, what_students_need_to_understand = $v3$For b > 0, each rewrite reads as a graph transformation:

| Rewrite | Meaning |
| b^(x+k) = bᵏ·bˣ | horizontal shift = vertical dilation by bᵏ |
| b^(cx) = (bᶜ)ˣ, c ≠ 0 | horizontal dilation = new base bᶜ |
| b⁻ˣ = (1/b)ˣ | reflection over the y-axis = base 1/b |$v3$, how_this_becomes_points = $v3$1. Name the structure: a sum or a product in the exponent.
2. Apply the matching exponent law, one step at a time.
3. Check: substitute one input into both forms; different outputs mean they are not equivalent.$v3$, answer_move = $v3$Full credit: (1) 2^(x+3) has a sum in the exponent. (2) Product property: 2^(x+3) = 2ˣ·2³ = 8·2ˣ. (3) At x = 0 the original gives 2³ = 8, while 2ˣ + 2³ gives 1 + 8 = 9, so that rewrite is a different function; 8·2⁰ = 8 matches.$v3$, common_point_loss = $v3$Weak: “2^(x+3) = 2ˣ + 2³, since the exponent was expanded.” It breaks step 2: a sum in the exponent gives a product, 2ˣ·2³, not a sum.$v3$, practice_bridge = $v3$2.5 uses the power law to restate a model's rate over a different input unit, as in 2ᵈ = (2⁷)^(d/7).$v3$, quick_take = null where subject_key='ap_precalculus' and status='published' and topic_code='2.4' and md5(concat_ws('|',core_idea,what_students_need_to_understand,how_this_becomes_points,answer_move,common_point_loss,practice_bridge,quick_take)) = '9f326be52a5318703df431831d8a2bfd';
get diagnostics n = row_count; if n <> 1 then raise exception 'guard failed for 2.4'; end if; total := total + n;
update app.topic_explainers set core_idea = $v3$- A percent change per unit of input gives the base: b = 1 + rate for growth, b = 1 − rate for decay (rate as a decimal).
- a is the value when the input is 0.
- The power law restates the rate over another input unit: 2ᵈ = (2⁷)^(d/7) = 128^(d/7), a factor of 128 per 7 units of d.$v3$, what_students_need_to_understand = $v3$| Stated change per unit | b | Model |
| grows 5% | 1 + 0.05 = 1.05 | a(1.05)ˣ |
| decays 5% | 1 − 0.05 = 0.95 | a(0.95)ˣ |
| bare rate as b (error) | 0.05 | a(0.05)ˣ keeps 5% per unit: a 95% decay |$v3$, how_this_becomes_points = $v3$1. Convert the stated percent rate to b: 1 + rate for growth, 1 − rate for decay.
2. Take a as the value when the input is 0.
3. Write f(x) = abˣ and interpret outputs in the context's units and domain.$v3$, answer_move = $v3$Full credit: (1) 5% growth per year: b = 1 + 0.05 = 1.05. (2) a = 200, the population at the start (x = 0). (3) f(x) = 200(1.05)ˣ is the population x years after the start.$v3$, common_point_loss = $v3$Weak: “f(x) = 200(0.05)ˣ, since 0.05 is the 5% rate.” It skips step 1: the bare rate as b keeps only 5% each year, modeling rapid decay instead of growth.$v3$, practice_bridge = $v3$2.6 checks whether a model like this one is appropriate for real data, using residuals.$v3$, quick_take = null where subject_key='ap_precalculus' and status='published' and topic_code='2.5' and md5(concat_ws('|',core_idea,what_students_need_to_understand,how_this_becomes_points,answer_move,common_point_loss,practice_bridge,quick_take)) = '6158ff7b2496b61630279199d27eb985';
get diagnostics n = row_count; if n <> 1 then raise exception 'guard failed for 2.5'; end if; total := total + n;
update app.topic_explainers set core_idea = $v3$- residual = actual − predicted: positive means the model underestimates, negative means it overestimates.
- A residual plot without a pattern supports the model; a pattern suggests another model type.
- Context can favor one model; r² alone does not justify a choice.$v3$, what_students_need_to_understand = $v3$Over equal-length input intervals:

| Pattern in the outputs | Suggests |
| constant differences | linear |
| differences change by a constant nonzero amount | quadratic |
| constant ratios (positive, not 1) | exponential |
| none constant | none of these fits exactly: use residuals and context |$v3$, how_this_becomes_points = $v3$1. Compute consecutive differences, the differences of those, and consecutive ratios from the data.
2. Choose the model whose pattern is constant; if none is, say none fits exactly and use residuals and context.
3. Cite the computed values as the reason.$v3$, answer_move = $v3$Full credit: (1) Outputs 4, 7, 12, 19: differences 3, 5, 7; ratios 7/4 = 1.750, 12/7 ≈ 1.714, 19/12 ≈ 1.583. (2) Neither list is constant, so neither linear nor exponential fits exactly; the differences rise by a constant 2, a quadratic pattern. (3) Reason: the computed differences and ratios above.$v3$, common_point_loss = $v3$Weak: “Exponential, since the outputs grow faster and faster.” It skips step 1: speeding-up growth does not show a constant ratio, and here the ratios are not constant.$v3$, practice_bridge = $v3$2.15 gives one more check for an exponential model of positive data: the data look linear on a semi-log plot.$v3$, quick_take = null where subject_key='ap_precalculus' and status='published' and topic_code='2.6' and md5(concat_ws('|',core_idea,what_students_need_to_understand,how_this_becomes_points,answer_move,common_point_loss,practice_bridge,quick_take)) = '80ea85cf7d9d7c0236ce977b50648a39';
get diagnostics n = row_count; if n <> 1 then raise exception 'guard failed for 2.6'; end if; total := total + n;
update app.topic_explainers set core_idea = $v3$- f(g(x)) = (f∘g)(x): g acts first, and its whole output replaces every x in f.
- f(g(x)) and g(f(x)) are usually different functions.
- Decompose by naming the inner expression: (x − 3)² + 1 is f(g(x)) with g(x) = x − 3 and f(x) = x² + 1.$v3$, what_students_need_to_understand = $v3$| Notation | Inner (first) | Outer (second) |
| f(g(x)) | g | f |
| g(f(x)) | f | g |
| f(g(2)) from tables | read g(2) | read f at that value |$v3$, how_this_becomes_points = $v3$1. Read the notation: the innermost function acts first.
2. Substitute the inner function's whole expression for every x in the outer function.
3. Simplify.$v3$, answer_move = $v3$Full credit: (1) In f(g(x)), g(x) = x − 3 is inner and f(x) = x² + 1 is outer. (2) f(g(x)) = (x − 3)² + 1. (3) = x² − 6x + 9 + 1 = x² − 6x + 10, a different function from x² − 2.$v3$, common_point_loss = $v3$Weak: “f(g(x)) = (x² + 1) − 3 = x² − 2, since order does not matter.” It breaks step 1: that is g(f(x)), with f applied first.$v3$, practice_bridge = $v3$2.8 uses composition to confirm an inverse: f⁻¹(f(x)) = x for every x in the domain where f is invertible.$v3$, quick_take = null where subject_key='ap_precalculus' and status='published' and topic_code='2.7' and md5(concat_ws('|',core_idea,what_students_need_to_understand,how_this_becomes_points,answer_move,common_point_loss,practice_bridge,quick_take)) = '0c23df6b52c5b7065909d8e9d9ed8e00';
get diagnostics n = row_count; if n <> 1 then raise exception 'guard failed for 2.7'; end if; total := total + n;
update app.topic_explainers set core_idea = $v3$- f has an inverse on a domain only if each output there comes from exactly one input (one-to-one).
- If not, restrict the domain first; the inverse's domain is the restricted function's range.
- f⁻¹(x) means the inverse function, not 1/f(x).$v3$, what_students_need_to_understand = $v3$| f(x) = x² on | One-to-one? | Inverse |
| all real numbers | no: f(2) = f(−2) = 4 | none |
| x ≥ 0 | yes | f⁻¹(x) = √x |
| x ≤ 0 | yes | f⁻¹(x) = −√x |$v3$, how_this_becomes_points = $v3$1. Check that f is one-to-one on the given domain.
2. If it is not, restrict the domain so it is, and state the restriction.
3. Swap x and y, solve for y, and give the inverse with its domain.$v3$, answer_move = $v3$Full credit: (1) f(2) = f(−2) = 4, so f(x) = x² on all real numbers is not one-to-one and has no inverse. (2) Restrict to x ≥ 0. (3) x = y² with y ≥ 0 gives y = √x: f⁻¹(x) = √x, x ≥ 0, the inverse of x² for x ≥ 0 only.$v3$, common_point_loss = $v3$Weak: “y = √x is the inverse of f(x) = x² over all real numbers, since the swap-and-solve algebra is correct.” It skips step 1: x² on all reals is not one-to-one, so it has no inverse there.$v3$, practice_bridge = $v3$2.10 applies this to bˣ (b > 0, b ≠ 1), which is one-to-one on all real numbers, so its inverse needs no domain restriction.$v3$, quick_take = null where subject_key='ap_precalculus' and status='published' and topic_code='2.8' and md5(concat_ws('|',core_idea,what_students_need_to_understand,how_this_becomes_points,answer_move,common_point_loss,practice_bridge,quick_take)) = 'f0352c65ff06b472855096f23df9fb02';
get diagnostics n = row_count; if n <> 1 then raise exception 'guard failed for 2.8'; end if; total := total + n;
if total <> 8 then raise exception 'expected 8, got %', total; end if;
end
$mig$;
