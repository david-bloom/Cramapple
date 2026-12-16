do $mig$
declare n int; total int := 0;
begin
update app.topic_explainers set core_idea = $v3$- Average rate over [a, b]: the slope of the secant line through the two endpoint values.
- Instantaneous rate at x = a: the limit of those secant slopes as the second point moves toward a; this limit is f′(a).
- The prompt's wording decides which one is asked.$v3$, what_students_need_to_understand = $v3$Read the wording before choosing a formula:

| Prompt says | Quantity | Compute |
| over the interval [a, b] | average rate | (f(b) − f(a))/(b − a) |
| at x = a, at that instant | instantaneous rate | f′(a), or a local slope estimate |$v3$, how_this_becomes_points = $v3$1. Mark whether each part asks over an interval or at a point.
2. Interval: use the endpoint values. Point: use the derivative at that point.
3. Label each value with the quantity it answers.$v3$, answer_move = $v3$Full credit: (1) A car travels 180 miles in 3 hours: the data cover the whole trip, an interval. (2) Use the totals: 180 miles ÷ 3 hours = 60 miles per hour. (3) This is the average rate over the trip; an instantaneous rate would need information about a single moment.$v3$, common_point_loss = $v3$Weak: “It's the instantaneous rate, since it describes the car's speed.” It skips step 1: 180 miles in 3 hours describes the whole 3-hour interval, not a single moment.$v3$, practice_bridge = $v3$5.1's Mean Value Theorem links the two: if f is continuous on [a, b] and differentiable on (a, b), some c in (a, b) has f′(c) equal to the average rate.$v3$, quick_take = null where subject_key='ap_calculus_bc' and status='published' and topic_code='2.1' and md5(concat_ws('|',core_idea,what_students_need_to_understand,how_this_becomes_points,answer_move,common_point_loss,practice_bridge,quick_take)) = 'aaf9f1b0368642f06d23aee23f1f59aa';
get diagnostics n = row_count; if n <> 1 then raise exception 'guard failed for 2.1'; end if; total := total + n;
update app.topic_explainers set core_idea = $v3$- f′(a) is the instantaneous rate of change of f at x = a: the tangent-line slope, in output units per input unit.
- f′(a) and f(a) are different kinds of number.
- A derivative symbol, once defined, keeps its exact name; renaming it without defining the new name is a documented notation error that can cost a point.$v3$, what_students_need_to_understand = $v3$| Symbol | What it is | On the graph of f |
| f(a) | the output at x = a | the height of the point |
| f′(a) | the rate of change at x = a | the slope of the tangent line there |
| f′(x) | a new function of x | not the graph of f |$v3$, how_this_becomes_points = $v3$1. Read which quantity is asked: the function's value, f(a), or its rate of change, f′(a).
2. Use the number that belongs to that exact symbol; never substitute one for the other.
3. State the answer with its meaning: a value of f, or a rate.$v3$, answer_move = $v3$Full credit: (1) “The function's value at x = 2” asks for f(2), not f′(2). (2) f(2) = 10 is given; f′(2) = 3 is the rate of change there, so it is not the answer. (3) The student's 3 is incorrect: the value is 10.$v3$, common_point_loss = $v3$Weak: “That's correct, since 3 is the number associated with x = 2.” It skips step 1: 3 is f′(2), the rate of change at x = 2, but the question asked for the function's value.$v3$, practice_bridge = $v3$4.6's tangent line y − f(a) = f′(a)(x − a) needs both numbers: f(a) for the point and f′(a) for the slope.$v3$, quick_take = null where subject_key='ap_calculus_bc' and status='published' and topic_code='2.2' and md5(concat_ws('|',core_idea,what_students_need_to_understand,how_this_becomes_points,answer_move,common_point_loss,practice_bridge,quick_take)) = 'ebfb4fb7c4acae9d7dbbc54df8e4d5e5';
get diagnostics n = row_count; if n <> 1 then raise exception 'guard failed for 2.2'; end if; total := total + n;
update app.topic_explainers set core_idea = $v3$- From a table, f′(a) is estimated by a difference quotient: the slope between two nearby data points.
- The result is an estimate (≈), in output units per input unit; the table alone does not give the exact derivative.$v3$, what_students_need_to_understand = $v3$Choosing the two rows for f′(a):

| Table shows | Use |
| a between two listed x-values | the listed values just either side of a |
| a listed, with data on both sides | the nearest point on each side of a (generally better than one side only) |$v3$, how_this_becomes_points = $v3$1. Find the two table rows closest to the target x-value, one on each side when possible.
2. Compute (change in output)/(change in input) between them.
3. Write the result as an estimate (≈), with units when the table has them.$v3$, answer_move = $v3$Full credit: (1) The closest rows around x = 5 are x = 3 (f = 8) and x = 7 (f = 38). (2) (38 − 8)/(7 − 3) = 30/4 = 7.5. (3) f′(5) ≈ 7.5, an estimate built from the nearest points; the table does not give the exact value.$v3$, common_point_loss = $v3$Weak: “Using f(1) and f(7): (38 − 2)/(7 − 1) = 6.” It breaks step 1: x = 1 and x = 7 are not the closest rows around x = 5; x = 3 and x = 7 are.$v3$, practice_bridge = $v3$4.1 asks for this same table estimate in context, where the units and the meaning of the rate are scored.$v3$, quick_take = null where subject_key='ap_calculus_bc' and status='published' and topic_code='2.3' and md5(concat_ws('|',core_idea,what_students_need_to_understand,how_this_becomes_points,answer_move,common_point_loss,practice_bridge,quick_take)) = 'ad49d0fde127346675964ee57bb6b678';
get diagnostics n = row_count; if n <> 1 then raise exception 'guard failed for 2.3'; end if; total := total + n;
update app.topic_explainers set core_idea = $v3$- f′(a) exists only if the left- and right-hand limits of the difference quotient at a are equal and finite.
- Not continuous at a means not differentiable at a.
- Continuity alone never proves differentiability: corners, cusps and vertical tangents can occur on a continuous graph.$v3$, what_students_need_to_understand = $v3$| Continuous at a? | One-sided derivatives at a | Conclusion |
| No | not needed | not differentiable |
| Yes | unequal, or not finite | not differentiable |
| Yes | equal and finite | differentiable |$v3$, how_this_becomes_points = $v3$1. Check continuity at the point: lim x→a f(x) = f(a).
2. Compute the left- and right-hand derivatives separately.
3. Conclude differentiable only if f is continuous and the one-sided derivatives are equal and finite.$v3$, answer_move = $v3$Full credit: (1) f(x) = |x| is continuous at x = 0: lim x→0 |x| = 0 = f(0). (2) Left of 0, f(x) = −x, so the left-hand slope is −1; right of 0, f(x) = x, so the right-hand slope is 1. (3) −1 ≠ 1, so f′(0) does not exist, even though f is continuous there: x = 0 is a corner.$v3$, common_point_loss = $v3$Weak: “Yes, since the function is continuous at x = 0, the derivative exists there too.” It skips step 2: continuity alone never shows that the one-sided slopes agree.$v3$, practice_bridge = $v3$5.1's Mean Value Theorem requires f differentiable on (a, b); a corner like this one inside the interval breaks that hypothesis.$v3$, quick_take = null where subject_key='ap_calculus_bc' and status='published' and topic_code='2.4' and md5(concat_ws('|',core_idea,what_students_need_to_understand,how_this_becomes_points,answer_move,common_point_loss,practice_bridge,quick_take)) = 'f9d54184d5556436199403f16fdc5bce';
get diagnostics n = row_count; if n <> 1 then raise exception 'guard failed for 2.4'; end if; total := total + n;
update app.topic_explainers set core_idea = $v3$- The power rule also covers negative and fractional exponents; writing each term as c·xⁿ first makes it apply reliably.
- Rewrites: 1/x² = x⁻², √x = x^(1/2), 1/√x = x^(−1/2).
- The coefficient stays attached: c·xⁿ becomes c·n·xⁿ⁻¹.$v3$, what_students_need_to_understand = $v3$Subtract 1 from the exponent after rewriting: −3 − 1 = −4, not −2.

| Written | As a power | Derivative |
| 1/x³ | x⁻³ | −3x⁻⁴ |
| ∛x | x^(1/3) | (1/3)x^(−2/3) |
| 1/√x | x^(−1/2) | −(1/2)x^(−3/2) |$v3$, how_this_becomes_points = $v3$1. Rewrite each root and reciprocal as a power of x, coefficient in front.
2. Apply n·xⁿ⁻¹ to each term, keeping every coefficient and sign.
3. Rewriting back as a fraction or radical is optional: answers need not be simplified.$v3$, answer_move = $v3$Full credit: (1) f(x) = 1/x² = x⁻². (2) f′(x) = −2x⁻³: the exponent drops by one, from −2 to −3. (3) Optionally, f′(x) = −2/x³.$v3$, common_point_loss = $v3$Weak: “f′(x) = −2/x², keeping the same exponent.” It breaks step 2: n·xⁿ⁻¹ lowers the exponent from −2 to −3; the answer keeps −2.$v3$, practice_bridge = $v3$3.1's chain rule extends this rule to powers of an inner function, such as (x² + 1)^(1/2).$v3$, quick_take = null where subject_key='ap_calculus_bc' and status='published' and topic_code='2.5' and md5(concat_ws('|',core_idea,what_students_need_to_understand,how_this_becomes_points,answer_move,common_point_loss,practice_bridge,quick_take)) = '2bd0fd310f765fce8710a7f7d96ffe02';
get diagnostics n = row_count; if n <> 1 then raise exception 'guard failed for 2.5'; end if; total := total + n;
update app.topic_explainers set core_idea = $v3$- Differentiate a sum or difference term by term; each coefficient and sign stays with its term.
- A standalone constant term differentiates to exactly 0; a constant multiplier is kept.
- A multi-term result that multiplies another factor needs parentheses: (2x + 1)·cos x, not 2x + 1·cos x.
- Products and quotients need 2.8 and 2.9.$v3$, what_students_need_to_understand = $v3$Why the rules hold, read from the graph:

| Piece | Effect on the graph | Effect on the slope |
| + c (constant term) | shifts it up or down | none: derivative 0 |
| c·f(x) | scales it vertically by c | multiplies f′ by c |
| f(x) + g(x) | adds the heights | adds the slopes: f′ + g′ |$v3$, how_this_becomes_points = $v3$1. Differentiate each term, keeping its coefficient and sign; a standalone constant becomes 0.
2. If the result has more than one term and multiplies another factor, wrap it in parentheses before writing that factor.$v3$, answer_move = $v3$Full credit: (1) For g(t) = (2t² − 4t)eᵗ, the first factor's derivative is d/dt (2t² − 4t) = 4t − 4. (2) It multiplies eᵗ, so it is grouped: g′(t) = (4t − 4)eᵗ + (2t² − 4t)eᵗ. Written as 4t − 4·eᵗ, it would be a different, incorrect expression.$v3$, common_point_loss = $v3$Weak: calling “4t − 4·eᵗ + (2t² − 4t)eᵗ” correct “since the numbers match the product rule”. It skips step 2: without parentheses only the 4 multiplies eᵗ, so the expression means something else.$v3$, practice_bridge = $v3$2.7 uses the same term-by-term split on sine, exponential and logarithm terms, such as 3 sin x − 2eˣ + 5 ln x.$v3$, quick_take = null where subject_key='ap_calculus_bc' and status='published' and topic_code='2.6' and md5(concat_ws('|',core_idea,what_students_need_to_understand,how_this_becomes_points,answer_move,common_point_loss,practice_bridge,quick_take)) = 'c7cc14450739b50f12e98be87aa26f74';
get diagnostics n = row_count; if n <> 1 then raise exception 'guard failed for 2.6'; end if; total := total + n;
update app.topic_explainers set core_idea = $v3$- d/dx sin x = cos x; d/dx cos x = −sin x.
- d/dx eˣ = eˣ; d/dx ln x = 1/x (x > 0).
- Of these four, only cosine's derivative carries a minus sign.
- For e^(g(x)), the derivative keeps e^(g(x)) and multiplies it by g′(x), the exponent's derivative (chain rule, 3.1).$v3$, what_students_need_to_understand = $v3$The graphs confirm each fact:

| Graph fact | Derivative fact |
| sin x is flat at its peak, x = π/2 | cos(π/2) = 0 |
| cos x falls through 0 at x = π/2 | −sin(π/2) = −1 |
| eˣ rises ever faster | eˣ > 0 and grows |
| ln x rises ever more slowly | 1/x > 0 and shrinks |$v3$, how_this_becomes_points = $v3$1. Name each term's family (sine, cosine, exponential or logarithm) and check whether its input is exactly x.
2. Write that family's exact derivative, sign included, at the same input.
3. If the input is not just x, multiply by the input's derivative, never by the input itself.$v3$, answer_move = $v3$Full credit: (1) f(x) = e^(x²) is exponential, and its exponent is x², not x. (2) The exponential is its own derivative: e^(x²). (3) Multiply by (x²)′ = 2x: f′(x) = 2x·e^(x²).$v3$, common_point_loss = $v3$Weak: “f′(x) = x²·e^(x²).” It breaks step 3: it multiplies by the exponent x² itself, not by its derivative 2x.$v3$, practice_bridge = $v3$2.8 and 2.9 combine these facts with the product and quotient rules, as in f(x) = x²eˣ.$v3$, quick_take = null where subject_key='ap_calculus_bc' and status='published' and topic_code='2.7' and md5(concat_ws('|',core_idea,what_students_need_to_understand,how_this_becomes_points,answer_move,common_point_loss,practice_bridge,quick_take)) = '59b4f29593c06d9cda71c6e258d02b01';
get diagnostics n = row_count; if n <> 1 then raise exception 'guard failed for 2.7'; end if; total := total + n;
update app.topic_explainers set core_idea = $v3$- Product rule: (uv)′ = u′v + uv′; at x = a, f′(a) = u(a)v′(a) + v(a)u′(a).
- AP scoring guidelines score the structure and the value as separate points: a correct number with no structure shown can lose the structure point.$v3$, what_students_need_to_understand = $v3$Why it is not u′·v′: test u = v = x.

| Method | Result |
| d/dx (x·x) = d/dx x² | 2x |
| u′v + uv′ = 1·x + x·1 | 2x (matches) |
| u′·v′ = 1·1 | 1 (wrong) |$v3$, how_this_becomes_points = $v3$1. Name u and v, with their values and derivatives at the point.
2. Write the structure line f′(a) = u(a)v′(a) + v(a)u′(a), both terms, before any number.
3. Substitute and evaluate; if a calculator value is required, give three places after the decimal point.$v3$, answer_move = $v3$Full credit: (1) u(3) = 5, u′(3) = 2, v(3) = 4, v′(3) = −1. (2) (uv)′(3) = u(3)v′(3) + v(3)u′(3). (3) = 5·(−1) + 4·2 = −5 + 8 = 3.$v3$, common_point_loss = $v3$Weak: “(uv)′(3) = u(3)v′(3) = −5, using only the first term.” It breaks step 2: the structure line keeps only one of its two terms, so v(3)u′(3) = 8 is never added.$v3$, practice_bridge = $v3$3.2's implicit differentiation applies this rule to products of x and y, such as d/dx (xy) = y + x·dy/dx.$v3$, quick_take = null where subject_key='ap_calculus_bc' and status='published' and topic_code='2.8' and md5(concat_ws('|',core_idea,what_students_need_to_understand,how_this_becomes_points,answer_move,common_point_loss,practice_bridge,quick_take)) = '444b1d3617b10d08a7ceeccfb7bb3c8d';
get diagnostics n = row_count; if n <> 1 then raise exception 'guard failed for 2.8'; end if; total := total + n;
update app.topic_explainers set core_idea = $v3$- Quotient rule numerator order is fixed: u′v − uv′; swapping it flips the sign of the whole derivative.
- The denominator is v², not v.
- It applies where v(x) ≠ 0.$v3$, what_students_need_to_understand = $v3$Compared with the product rule:

| Rule | Numerator | Order | Denominator |
| Product u·v | u′v + uv′ | either order | none |
| Quotient u/v | u′v − uv′ | fixed (subtraction) | v² |$v3$, how_this_becomes_points = $v3$1. Name u (top) and v (bottom), with their values and derivatives at the point.
2. Write (u′v − uv′)/v² in that order before substituting.
3. Substitute and evaluate, with the denominator squared.$v3$, answer_move = $v3$Full credit: (1) u(2) = 5, u′(2) = 4, v(2) = 2, v′(2) = 1. (2) (u/v)′(2) = (v(2)u′(2) − u(2)v′(2))/v(2)². (3) = (2·4 − 5·1)/2² = 3/4.$v3$, common_point_loss = $v3$Weak: “(u/v)′(2) = (u(2)v′(2) − v(2)u′(2))/v(2)² = (5·1 − 2·4)/4 = −3/4.” It breaks step 2: the numerator order is reversed, so the sign of the answer flips.$v3$, practice_bridge = $v3$2.10 gets the derivatives of tan x = sin x/cos x and sec x = 1/cos x from this rule.$v3$, quick_take = null where subject_key='ap_calculus_bc' and status='published' and topic_code='2.9' and md5(concat_ws('|',core_idea,what_students_need_to_understand,how_this_becomes_points,answer_move,common_point_loss,practice_bridge,quick_take)) = '8ca6eb504a61393db3954b7f384b758b';
get diagnostics n = row_count; if n <> 1 then raise exception 'guard failed for 2.9'; end if; total := total + n;
update app.topic_explainers set core_idea = $v3$- d/dx tan x = sec²x; d/dx cot x = −csc²x (squared forms).
- d/dx sec x = sec x tan x; d/dx csc x = −csc x cot x (two-factor forms).
- The co-functions, cot and csc, carry the minus sign.$v3$, what_students_need_to_understand = $v3$Each fact comes from the quotient rule:

| Function | Rewrite | Quotient rule gives |
| tan x | sin x/cos x | (cos²x + sin²x)/cos²x = sec²x |
| sec x | 1/cos x | (0 − (−sin x))/cos²x = sec x tan x |$v3$, how_this_becomes_points = $v3$1. Name the function and its form: tan and cot give a squared derivative, sec and csc a two-factor product.
2. Write its exact derivative with its sign (minus for cot and csc), keeping any coefficient.$v3$, answer_move = $v3$Full credit: (1) cot x is a co-function with the squared form, built on csc²x. (2) Its sign is minus: f′(x) = −csc²x.$v3$, common_point_loss = $v3$Weak: “f′(x) = csc²x.” It breaks step 2: the squared form is right, but cot's derivative carries a minus sign.$v3$, practice_bridge = $v3$6.8 reverses these facts: ∫ sec²x dx = tan x + C and ∫ sec x tan x dx = sec x + C.$v3$, quick_take = null where subject_key='ap_calculus_bc' and status='published' and topic_code='2.10' and md5(concat_ws('|',core_idea,what_students_need_to_understand,how_this_becomes_points,answer_move,common_point_loss,practice_bridge,quick_take)) = '98a3032c4aa6cae13841ca98e49da33f';
get diagnostics n = row_count; if n <> 1 then raise exception 'guard failed for 2.10'; end if; total := total + n;
if total <> 10 then raise exception 'expected 10, got %', total; end if;
end
$mig$;
