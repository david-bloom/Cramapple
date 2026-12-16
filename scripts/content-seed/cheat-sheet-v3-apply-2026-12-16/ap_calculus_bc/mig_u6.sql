do $mig$
declare n int; total int := 0;
begin
update app.topic_explainers set core_idea = $v3$- The area between a rate graph and the t-axis over [a, b] is the accumulated change in the amount over [a, b].
- Area below the axis counts as negative change.
- Units: rate units × time units, e.g. (L/min) × min = L.$v3$, what_students_need_to_understand = $v3$| Given | What it tells you |
| Rate r(t) at one instant | How fast the amount changes then, not how much it changed |
| Signed area between r and the t-axis over [a, b] | How much the amount changed over [a, b] |
| r(t) > 0 or r(t) < 0 | The amount is rising or falling |$v3$, how_this_becomes_points = $v3$1. Name the rate, its units, and the interval.
2. Find the area between the rate graph and the axis over that interval, counting area below the axis as negative.
3. State the result as the change in the amount over the interval, with units.$v3$, answer_move = $v3$Full credit: Water flows in at r(t) = 3 + 2t gallons per minute. (1) The rate r(t) is accumulated over [0, 5] minutes. (2) ∫ from 0 to 5 of (3 + 2t) dt is a trapezoid under the line: 5 × (3 + 13)/2 = 40. (3) 40 gallons of water flowed into the tank from t = 0 to t = 5 minutes.$v3$, common_point_loss = $v3$Weak: “The tank gained about 40 gallons,” with no work shown. It skips steps 1 and 2: it never names r(t) or the interval [0, 5], and never shows the accumulation, so the 40 has no visible source.$v3$, practice_bridge = $v3$6.2 approximates this area with rectangles when the rate is given only as a table.$v3$, quick_take = null where subject_key='ap_calculus_bc' and status='published' and topic_code='6.1' and md5(concat_ws('|',core_idea,what_students_need_to_understand,how_this_becomes_points,answer_move,common_point_loss,practice_bridge,quick_take)) = '75957ea9b117b741d4360e378c65c3f4';
get diagnostics n = row_count; if n <> 1 then raise exception 'guard failed for 6.1'; end if; total := total + n;
update app.topic_explainers set core_idea = $v3$- Left, right or midpoint sum: each rectangle's height is f at the left end, right end or midpoint of its subinterval.
- Trapezoidal sum: each piece is width × (left value + right value)/2.
- Each width is that subinterval's own length; table data may have unequal widths.$v3$, what_students_need_to_understand = $v3$If f is increasing or decreasing on the whole interval:

| f on the interval | Left sum | Right sum |
| Increasing | Underestimate | Overestimate |
| Decreasing | Overestimate | Underestimate |$v3$, how_this_becomes_points = $v3$1. Read each subinterval's width from the given endpoints; do not assume equal widths.
2. Take each height from the method asked for (left, right, midpoint, or trapezoid average).
3. Write each width × height product, add them, and attach units.$v3$, answer_move = $v3$Full credit: v(t) is given at t = 0, 2, 5, 9. (1) Widths: 2 − 0 = 2, 5 − 2 = 3, 9 − 5 = 4. (2) Right-endpoint heights: v(2), v(5), v(9). (3) Right sum = 2·v(2) + 3·v(5) + 4·v(9), with each product shown before adding, in v's units × time units.$v3$, common_point_loss = $v3$Weak: A right sum for v(t) at t = 0, 2, 5, 9 reported as one final number, with no breakdown. It skips steps 1 and 3: the unequal widths 2, 3, 4 and the width × height products are never shown.$v3$, practice_bridge = $v3$Rate-in-context FRQs in Unit 8 (8.3) can ask for this kind of sum when the rate is given only as a table.$v3$, quick_take = null where subject_key='ap_calculus_bc' and status='published' and topic_code='6.2' and md5(concat_ws('|',core_idea,what_students_need_to_understand,how_this_becomes_points,answer_move,common_point_loss,practice_bridge,quick_take)) = '7c228a8a5c102878185bdf5e0d1e1f4b';
get diagnostics n = row_count; if n <> 1 then raise exception 'guard failed for 6.2'; end if; total := total + n;
update app.topic_explainers set core_idea = $v3$- ∫ from a to b of f(x) dx = lim (max Δxᵢ → 0) Σ f(xᵢ*)Δxᵢ; either form can be rewritten as the other.
- With n equal widths: Δx = (b − a)/n and right endpoints xᵢ = a + iΔx.
- A definite integral is a number (an accumulation), not a family of antiderivatives.$v3$, what_students_need_to_understand = $v3$Match each piece of a right-endpoint sum to the integral:

| In the sum | In the integral |
| Δx = (b − a)/n | dx, and the interval length b − a |
| xᵢ = a + iΔx | x, starting at the lower limit a |
| f(xᵢ) | The integrand f(x) |
| lim n → ∞ of Σ | ∫ from a to b |$v3$, how_this_becomes_points = $v3$1. Match the pieces: integrand f(x) to f(xᵢ), variable x, limits a and b to the start a and Δx = (b − a)/n.
2. Write the other form: ∫ from a to b of f(x) dx = lim (max Δxᵢ → 0) Σ f(xᵢ*)Δxᵢ, a single number.
3. Evaluate only by a justified route: areas, the limit, or F(b) − F(a) with F′ = f.$v3$, answer_move = $v3$Full credit: ∫ from 2 to 7 of g(x) dx. (1) Integrand g(x), variable x, limits a = 2 and b = 7. (2) It equals lim (max Δxᵢ → 0) Σ g(xᵢ*)Δxᵢ over [2, 7]: the accumulation of g, a number. (3) g(7) − g(2) is not generally that number; the justified route is G(7) − G(2) with G′ = g.$v3$, common_point_loss = $v3$Weak: “∫ from 2 to 7 of g(x) dx asks for g(7) − g(2).” It skips step 2 and breaks step 3: g(7) − g(2) uses g itself, not an antiderivative of g, and the notation's claim (a limit of sums of g over [2, 7]) is never stated.$v3$, practice_bridge = $v3$6.7 evaluates the integral written here exactly, turning a limit of sums into F(b) − F(a).$v3$, quick_take = null where subject_key='ap_calculus_bc' and status='published' and topic_code='6.3' and md5(concat_ws('|',core_idea,what_students_need_to_understand,how_this_becomes_points,answer_move,common_point_loss,practice_bridge,quick_take)) = '4a91d954d3504e2f9abe04fec16003f1';
get diagnostics n = row_count; if n <> 1 then raise exception 'guard failed for 6.3'; end if; total := total + n;
update app.topic_explainers set core_idea = $v3$- If f is continuous and F(x) = ∫ from a to x of f(t) dt, then F′(x) = f(x).
- Variable upper limit g(x): d/dx ∫ from a to g(x) of f(t) dt = f(g(x))·g′(x) (chain rule).
- F(a) = 0.$v3$, what_students_need_to_understand = $v3$The limits decide the derivative (f continuous):

| Function of x | Its derivative |
| ∫ from a to x of f(t) dt | f(x) |
| ∫ from a to x² of f(t) dt | f(x²)·2x |
| ∫ from x to a of f(t) dt | −f(x) |$v3$, how_this_becomes_points = $v3$1. Write the general statement g′(x) = f(x) for the accumulation function, times the chain-rule factor if the upper limit is a function of x rather than x.
2. Substitute the requested x-value as a separate step after that statement.$v3$, answer_move = $v3$Full credit: g(x) = ∫ from 3 to x of f(t) dt; find g′(8). (1) By the Fundamental Theorem of Calculus, g′(x) = f(x). (2) g′(8) = f(8) = 5.$v3$, common_point_loss = $v3$Weak: “g′(8) = f(8) − f(6) = 5.” It skips step 1: g′(x) = f(x) is never stated, and f(8) − f(6) is a difference of f-values, not g′(8). The value can match, yet the FTC statement is missing.$v3$, practice_bridge = $v3$6.5 uses F′ = f to read where F increases, has extrema and changes concavity straight from a graph of f.$v3$, quick_take = null where subject_key='ap_calculus_bc' and status='published' and topic_code='6.4' and md5(concat_ws('|',core_idea,what_students_need_to_understand,how_this_becomes_points,answer_move,common_point_loss,practice_bridge,quick_take)) = 'b3f29fbcb45b5833543be5135191670d';
get diagnostics n = row_count; if n <> 1 then raise exception 'guard failed for 6.4'; end if; total := total + n;
update app.topic_explainers set core_idea = $v3$- For F(x) = ∫ from a to x of f(t) dt with f continuous: F′ = f, and F″ = f′ where f is differentiable.
- So the given graph of f is the graph of F′: F's behavior comes from f's sign and f's slope.$v3$, what_students_need_to_understand = $v3$| On the graph of f | Conclusion about F |
| f > 0 (or f < 0) | F increasing (or decreasing) |
| f changes + to − at c | F has a relative max at c |
| f changes − to + at c | F has a relative min at c |
| f increasing (or decreasing) | F concave up (or down) |
| f changes from increasing to decreasing, or the reverse | F has an inflection point |$v3$, how_this_becomes_points = $v3$1. State the link F′(x) = f(x).
2. Read the sign of f, or its slope for concavity, on the interval or at the x-value asked.
3. Conclude about F, naming f as the reason.$v3$, answer_move = $v3$Full credit: F(x) = ∫ from 0 to x of f(t) dt; f(x) > 0 and f is decreasing on (2, 5). (1) F′(x) = f(x). (2) On (2, 5), f(x) > 0 while f is decreasing. (3) F is increasing on (2, 5) because F′ = f > 0 there, and concave down there because F′ = f is decreasing.$v3$, common_point_loss = $v3$Weak: “F is decreasing on (2, 5) because f is decreasing there.” It breaks step 2: F rises or falls with the sign of f, not its slope; f > 0 on (2, 5).$v3$, practice_bridge = $v3$8.3 applies the same F′ = f reading to amounts in context, such as when a tank holds the most water.$v3$, quick_take = null where subject_key='ap_calculus_bc' and status='published' and topic_code='6.5' and md5(concat_ws('|',core_idea,what_students_need_to_understand,how_this_becomes_points,answer_move,common_point_loss,practice_bridge,quick_take)) = '7422195e605c1538369a4e11c4e26544';
get diagnostics n = row_count; if n <> 1 then raise exception 'guard failed for 6.5'; end if; total := total + n;
update app.topic_explainers set core_idea = $v3$- ∫ from a to b of f + ∫ from b to c of f = ∫ from a to c of f.
- ∫ from b to a of f = −∫ from a to b of f, and ∫ from a to a of f = 0.
- ∫(kf + g) = k∫f + ∫g over the same limits.
- If f ≤ 0 on [a, b], ∫ from a to b of f = −(area between f and the axis).$v3$, what_students_need_to_understand = $v3$From a graph made of known shapes, with a < b:

| You need | Rewrite it as |
| ∫ from b to a of f, from areas on [a, b] | −(area above − area below) |
| ∫ across a sign change of f | Area above − area below |
| ∫ from a to b of (3f(x) + 2) dx | 3∫ from a to b of f + 2(b − a) |$v3$, how_this_becomes_points = $v3$1. Write the requested integral in terms of the given integrals or areas, naming the property used (additivity, reversal, constant multiple).
2. Give each piece its sign: for a < b, area below the axis counts as negative; reversing the limits flips the sign.
3. Combine the pieces into one value.$v3$, answer_move = $v3$Full credit: ∫ from 1 to 6 of f(x) dx = 8 and ∫ from 1 to 4 of f(x) dx = 3; find ∫ from 4 to 1 of f(x) dx. (1) By reversal, ∫ from 4 to 1 of f = −∫ from 1 to 4 of f. (2) Reversing the limits flips the sign of the given value 3. (3) ∫ from 4 to 1 of f(x) dx = −3.$v3$, common_point_loss = $v3$Weak: “∫ from 4 to 1 of f(x) dx = 8 − 3 = 5.” It breaks step 1: 8 − 3 is ∫ from 4 to 6 of f by additivity, not the integral asked for; the reversal property is never used.$v3$, practice_bridge = $v3$An accumulation function F(x) = ∫ from a to x of f(t) dt from a graph (6.4, 6.5) is evaluated this way, including at x < a.$v3$, quick_take = null where subject_key='ap_calculus_bc' and status='published' and topic_code='6.6' and md5(concat_ws('|',core_idea,what_students_need_to_understand,how_this_becomes_points,answer_move,common_point_loss,practice_bridge,quick_take)) = 'a3f370b4e320d2812cbbc50cbf0016f0';
get diagnostics n = row_count; if n <> 1 then raise exception 'guard failed for 6.6'; end if; total := total + n;
update app.topic_explainers set core_idea = $v3$- If f is continuous on [a, b] and F′ = f, then ∫ from a to b of f(x) dx = F(b) − F(a).
- Any antiderivative works: the + C cancels.
- The result is a net (signed) change, so it can be negative.$v3$, what_students_need_to_understand = $v3$When the integrand is a rate r(t) of an amount A(t):

| Expression | Meaning |
| ∫ from a to b of r(t) dt | Net change in A from t = a to t = b, in A's units |
| A(a) + ∫ from a to b of r(t) dt | The amount A(b) |
| A negative integral | A net decrease |$v3$, how_this_becomes_points = $v3$1. Find an antiderivative F of the integrand (check that F′ is the integrand).
2. Compute F(b) − F(a): upper limit minus lower limit.
3. If the integrand is a rate, state the result as a change with units.$v3$, answer_move = $v3$Full credit: A particle has velocity v(t) = t − 4 on [0, 6]; find its displacement. (1) F(t) = t²/2 − 4t, since F′(t) = t − 4. (2) F(6) − F(0) = (18 − 24) − 0 = −6. (3) The displacement is −6: the particle ends 6 units to the left of where it started.$v3$, common_point_loss = $v3$Weak: “F(0) − F(6) = 0 − (−6) = 6, a positive distance.” It breaks step 2: it subtracts lower minus upper, so the sign is wrong.$v3$, practice_bridge = $v3$8.1 divides this result by b − a for average value, and 8.2 uses it to get displacement from velocity.$v3$, quick_take = null where subject_key='ap_calculus_bc' and status='published' and topic_code='6.7' and md5(concat_ws('|',core_idea,what_students_need_to_understand,how_this_becomes_points,answer_move,common_point_loss,practice_bridge,quick_take)) = '2e036b5de0882077e758e2c0b7b9e925';
get diagnostics n = row_count; if n <> 1 then raise exception 'guard failed for 6.7'; end if; total := total + n;
update app.topic_explainers set core_idea = $v3$- ∫ xⁿ dx = xⁿ⁺¹/(n + 1) + C for n ≠ −1; ∫ x⁻¹ dx = ln|x| + C.
- ∫ eˣ dx = eˣ + C; ∫ cos x dx = sin x + C; ∫ sin x dx = −cos x + C; ∫ sec²x dx = tan x + C.
- An indefinite integral is a family of functions that differ by a constant.$v3$, what_students_need_to_understand = $v3$Rewrite as powers before using the power rule:

| Integrand | Rewrite | Antiderivative |
| √x | x^(1/2) | (2/3)x^(3/2) + C |
| 1/x³ | x⁻³ | −1/(2x²) + C |
| (x³ + 1)/x² | x + x⁻² | x²/2 − x⁻¹ + C |$v3$, how_this_becomes_points = $v3$1. Rewrite the integrand as basic forms if needed (powers, eˣ, sin, cos, sec²) and reverse each derivative rule term by term.
2. Check by differentiating: the result must give back the integrand.
3. With no limits given, add + C for the whole family.$v3$, answer_move = $v3$Full credit: ∫ 6x² dx. (1) Power rule reversed: 6 · x³/3 = 2x³. (2) Check: d/dx(2x³) = 6x². (3) No limits are given, so ∫ 6x² dx = 2x³ + C.$v3$, common_point_loss = $v3$Weak: “∫ 6x² dx = 2x³, since d/dx(2x³) = 6x².” It breaks step 3: with no + C it names one antiderivative, not the family.$v3$, practice_bridge = $v3$7.6 integrates both sides of a separable differential equation with these rules; 7.7 then uses an initial condition to find C.$v3$, quick_take = null where subject_key='ap_calculus_bc' and status='published' and topic_code='6.8' and md5(concat_ws('|',core_idea,what_students_need_to_understand,how_this_becomes_points,answer_move,common_point_loss,practice_bridge,quick_take)) = '733dde98543f3c7fdebdebe5343ac00d';
get diagnostics n = row_count; if n <> 1 then raise exception 'guard failed for 6.8'; end if; total := total + n;
update app.topic_explainers set core_idea = $v3$- ∫ f(g(x))·g′(x) dx = ∫ f(u) du, with u = g(x) and du = g′(x) dx.
- A constant factor missing from du is fixed by dividing, e.g. x dx = (1/2) du when u = x² + 1.
- Definite integral: change the limits to g(a) and g(b), or return to x before evaluating.$v3$, what_students_need_to_understand = $v3$Choose u as the inside function whose derivative is a factor, up to a constant:

| Integrand | u | du |
| x(x² + 1)⁵ | x² + 1 | 2x dx |
| cos x · e^(sin x) | sin x | cos x dx |
| sin(3x) | 3x | 3 dx |$v3$, how_this_becomes_points = $v3$1. Choose u and compute du.
2. Rewrite every x and dx in terms of u; for a definite integral, change the limits to u-values.
3. Integrate in u, then write the answer in x or evaluate at the u-limits.$v3$, answer_move = $v3$Full credit: ∫ from 0 to 2 of x√(x² + 1) dx. (1) u = x² + 1, du = 2x dx, so x dx = (1/2) du. (2) x = 0 gives u = 1 and x = 2 gives u = 5: ∫ from 1 to 5 of (1/2)√u du. (3) (1/3)u^(3/2) from 1 to 5 = (5√5 − 1)/3 ≈ 3.393.$v3$, common_point_loss = $v3$Weak: “u = x² + 1, du = 2x dx,” then the u-integral is evaluated from 0 to 2. It breaks step 2: the limits were not changed; x = 0 and x = 2 give u = 1 and u = 5.$v3$, practice_bridge = $v3$Separable differential equations in 7.6 often need a substitution to integrate one side.$v3$, quick_take = null where subject_key='ap_calculus_bc' and status='published' and topic_code='6.9' and md5(concat_ws('|',core_idea,what_students_need_to_understand,how_this_becomes_points,answer_move,common_point_loss,practice_bridge,quick_take)) = 'c70eea6bca6a6ee62cd879212e9ba8ff';
get diagnostics n = row_count; if n <> 1 then raise exception 'guard failed for 6.9'; end if; total := total + n;
update app.topic_explainers set core_idea = $v3$- Rational integrand with numerator degree ≥ denominator degree: divide first.
- Constant numerator over a quadratic with no real roots: complete the square to reach ∫ du/(u² + a²) = (1/a) arctan(u/a) + C.
- Proper fraction whose denominator factors into distinct linear factors: linear partial fractions (6.12).$v3$, what_students_need_to_understand = $v3$Pick the rewrite from the shape of the fraction:

| Fraction | Rewrite first |
| Numerator degree ≥ denominator degree | Long division |
| Constant over x² + bx + c with no real roots | Complete the square |
| Numerator is a constant multiple of the denominator's derivative | None: substitute (6.9) |$v3$, how_this_becomes_points = $v3$1. Compare degrees and the denominator's form to choose the rewrite.
2. Rewrite: divide, or complete the square.
3. Integrate each piece with a basic rule or substitution.$v3$, answer_move = $v3$Full credit: ∫ (x² + 1)/(x² + 4) dx. (1) Degree 2 ≥ degree 2, so divide. (2) (x² + 1)/(x² + 4) = 1 − 3/(x² + 4). (3) ∫ 1 dx − 3∫ dx/(x² + 2²) = x − (3/2) arctan(x/2) + C.$v3$, common_point_loss = $v3$Weak: For ∫ (x² + 1)/(x² + 4) dx, “u = x² + 4,” then the work stalls because du = 2x dx does not match the numerator. It skips step 1: equal degrees call for long division first.$v3$, practice_bridge = $v3$6.14 decides when this rewrite is the right move among all the BC techniques, including parts (6.11) and partial fractions (6.12).$v3$, quick_take = null where subject_key='ap_calculus_bc' and status='published' and topic_code='6.10' and md5(concat_ws('|',core_idea,what_students_need_to_understand,how_this_becomes_points,answer_move,common_point_loss,practice_bridge,quick_take)) = 'fb8bb7aece592cfc8e57328973c4a814';
get diagnostics n = row_count; if n <> 1 then raise exception 'guard failed for 6.10'; end if; total := total + n;
update app.topic_explainers set core_idea = $v3$- Techniques: basic reverse rules (6.8), substitution (6.9), long division or completing the square (6.10), integration by parts (6.11), linear partial fractions (6.12).
- Partial fractions are tested only for linear, nonrepeating factors: not repeated linear factors or irreducible quadratic factors.$v3$, what_students_need_to_understand = $v3$| Integrand | Technique |
| Powers, eˣ, sin, cos, sec² | Basic rules |
| f(g(x)) × a constant times g′(x) | Substitution |
| Numerator degree ≥ denominator’s | Divide first |
| Constant over quadratic, no real roots | Complete the square |
| Proper fraction, distinct linear factors | Partial fractions |
| Polynomial × eˣ, sin or cos | Parts, u = polynomial |$v3$, how_this_becomes_points = $v3$1. Classify the integrand by its structure.
2. Apply that technique; if the result is still not a basic form, classify again.
3. Check the antiderivative by differentiating it.$v3$, answer_move = $v3$Full credit: ∫ x cos x dx. (1) A polynomial times a trig function: integration by parts, u = x, dv = cos x dx. (2) du = dx, v = sin x: x sin x − ∫ sin x dx = x sin x + cos x + C. (3) Check: d/dx gives sin x + x cos x − sin x = x cos x.$v3$, common_point_loss = $v3$Weak: For ∫ x cos x dx, “u = cos x, du = −sin x dx,” which does not match, so the attempt stalls and another technique is tried. It skips step 1: x cos x is a product of unrelated factors, not a composite, so it calls for parts from the start.$v3$, practice_bridge = $v3$When a later integral needs an antiderivative, from separable equations (7.6) and improper integrals (6.13) to area, volume and arc length (8.4 to 8.13), start with this classification.$v3$, quick_take = null where subject_key='ap_calculus_bc' and status='published' and topic_code='6.14' and md5(concat_ws('|',core_idea,what_students_need_to_understand,how_this_becomes_points,answer_move,common_point_loss,practice_bridge,quick_take)) = '1de4d41b52999dc5c0decfe8f6b91c32';
get diagnostics n = row_count; if n <> 1 then raise exception 'guard failed for 6.14'; end if; total := total + n;
if total <> 11 then raise exception 'expected 11, got %', total; end if;
end
$mig$;
