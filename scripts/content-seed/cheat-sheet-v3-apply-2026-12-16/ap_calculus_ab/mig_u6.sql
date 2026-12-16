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
3. State the result as the change in the amount over the interval, with units.$v3$, answer_move = $v3$Full credit: (Illustrative example, chosen for this model answer.) (1) Water enters at r(t) L/min, rising linearly from 2 at t = 0 to 6 at t = 4 minutes. (2) The area under r on [0, 4] is a trapezoid: 4 × (2 + 6)/2 = 16. (3) 16 liters of water entered from t = 0 to t = 4 minutes.$v3$, common_point_loss = $v3$Weak: (Illustrative example.) “r(4) = 6 L/min, so 6 L entered from t = 0 to t = 4.” It breaks step 2: one rate value is not the accumulated total; the area over [0, 4] is.$v3$, practice_bridge = $v3$6.2 approximates this area with rectangles when the rate is given only as a table.$v3$, quick_take = null where subject_key='ap_calculus_ab' and status='published' and topic_code='6.1' and md5(concat_ws('|',core_idea,what_students_need_to_understand,how_this_becomes_points,answer_move,common_point_loss,practice_bridge,quick_take)) = '1a2bf79c59ef03feb801fe3088807c07';
get diagnostics n = row_count; if n <> 1 then raise exception 'guard failed for 6.1'; end if; total := total + n;
update app.topic_explainers set core_idea = $v3$- Left, right or midpoint sum: each rectangle's height is f at the left end, right end or midpoint of its subinterval.
- Trapezoidal sum: each piece is width × (left value + right value)/2.
- Each width is that subinterval's own length; table data may have unequal widths.$v3$, what_students_need_to_understand = $v3$If f is increasing or decreasing on the whole interval:

| f on the interval | Left sum | Right sum |
| Increasing | Underestimate | Overestimate |
| Decreasing | Overestimate | Underestimate |$v3$, how_this_becomes_points = $v3$1. Read each subinterval's width from the given endpoints; do not assume equal widths.
2. Take each height from the method asked for (left, right, midpoint, or trapezoid average).
3. Add width × height over all subintervals and attach units.$v3$, answer_move = $v3$Full credit: (Illustrative example, chosen for this model answer.) t = 0, 2, 5, 6 hours; r(t) = 3, 5, 9, 12 gallons per hour. (1) Widths: 2, 3, 1. (2) Right-endpoint heights: 5, 9, 12. (3) 2 × 5 + 3 × 9 + 1 × 12 = 10 + 27 + 12 = 49: a right-sum estimate of 49 gallons.$v3$, common_point_loss = $v3$Weak: (Illustrative example.) “Right sum = 2(5 + 9 + 12) = 52 gallons.” It breaks step 1: the widths are 2, 3 and 1, not all 2.$v3$, practice_bridge = $v3$Rate-in-context FRQs in Unit 8 (8.3) can ask for this kind of sum when the rate is given only as a table.$v3$, quick_take = null where subject_key='ap_calculus_ab' and status='published' and topic_code='6.2' and md5(concat_ws('|',core_idea,what_students_need_to_understand,how_this_becomes_points,answer_move,common_point_loss,practice_bridge,quick_take)) = '5374bccf2d521455c128d900e6d23652';
get diagnostics n = row_count; if n <> 1 then raise exception 'guard failed for 6.2'; end if; total := total + n;
update app.topic_explainers set core_idea = $v3$- ∫ from a to b of f(x) dx = lim (max Δxᵢ → 0) Σ f(xᵢ*)Δxᵢ; either form can be rewritten as the other.
- With n equal widths: Δx = (b − a)/n and right endpoints xᵢ = a + iΔx.
- A definite integral is a number (an accumulation), not a family of antiderivatives.$v3$, what_students_need_to_understand = $v3$Match each piece of a right-endpoint sum to the integral:

| In the sum | In the integral |
| Δx = (b − a)/n | dx, and the interval length b − a |
| xᵢ = a + iΔx | x, starting at the lower limit a |
| f(xᵢ) | The integrand f(x) |
| lim n → ∞ of Σ | ∫ from a to b |$v3$, how_this_becomes_points = $v3$1. Read Δx and the starting value a, then get b from Δx = (b − a)/n.
2. Match f(xᵢ) to the integrand f(x).
3. Write ∫ from a to b of f(x) dx, a single number.$v3$, answer_move = $v3$Full credit: (Illustrative example, chosen for this model answer.) lim n→∞ Σ (i = 1 to n) (1 + 2i/n)²(2/n). (1) Δx = 2/n and xᵢ = 1 + iΔx, so a = 1 and b = 1 + 2 = 3. (2) f(xᵢ) = xᵢ², so f(x) = x². (3) The limit is ∫ from 1 to 3 of x² dx, which equals 26/3.$v3$, common_point_loss = $v3$Weak: (Illustrative example.) “lim n→∞ Σ (i = 1 to n) (1 + 2i/n)²(2/n) = ∫ from 0 to 2 of x² dx.” It breaks step 1: xᵢ = 1 + 2i/n starts at a = 1, so the limits are 1 and 3.$v3$, practice_bridge = $v3$6.7 evaluates the integral written here exactly, turning a limit of sums into F(b) − F(a).$v3$, quick_take = null where subject_key='ap_calculus_ab' and status='published' and topic_code='6.3' and md5(concat_ws('|',core_idea,what_students_need_to_understand,how_this_becomes_points,answer_move,common_point_loss,practice_bridge,quick_take)) = '183368c4231209d09441559057d0fd28';
get diagnostics n = row_count; if n <> 1 then raise exception 'guard failed for 6.3'; end if; total := total + n;
update app.topic_explainers set core_idea = $v3$- If f is continuous and F(x) = ∫ from a to x of f(t) dt, then F′(x) = f(x).
- Variable upper limit g(x): d/dx ∫ from a to g(x) of f(t) dt = f(g(x))·g′(x) (chain rule).
- F(a) = 0.$v3$, what_students_need_to_understand = $v3$The limits decide the derivative (f continuous):

| Function of x | Its derivative |
| ∫ from a to x of f(t) dt | f(x) |
| ∫ from a to x² of f(t) dt | f(x²)·2x |
| ∫ from x to a of f(t) dt | −f(x) |$v3$, how_this_becomes_points = $v3$1. Write the general FTC statement F′(x) = f(x) for the accumulation function.
2. If the upper limit is g(x), multiply by g′(x).
3. Substitute the requested x-value.$v3$, answer_move = $v3$Full credit: (Illustrative example, chosen for this model answer.) h(x) = ∫ from 0 to x² of cos t dt. (1) For F(u) = ∫ from 0 to u of cos t dt, F′(u) = cos u. (2) h(x) = F(x²), so h′(x) = cos(x²)·2x. (3) h′(√π) = cos(π)·2√π = −2√π.$v3$, common_point_loss = $v3$Weak: (Illustrative example.) “h(x) = ∫ from 0 to x² of cos t dt, so h′(x) = cos(x²) and h′(√π) = −1.” It skips step 2: the chain-rule factor 2x is missing.$v3$, practice_bridge = $v3$6.5 uses F′ = f to read where F increases, has extrema and changes concavity straight from a graph of f.$v3$, quick_take = null where subject_key='ap_calculus_ab' and status='published' and topic_code='6.4' and md5(concat_ws('|',core_idea,what_students_need_to_understand,how_this_becomes_points,answer_move,common_point_loss,practice_bridge,quick_take)) = '0014d6bc37690a4d722143e335510c6d';
get diagnostics n = row_count; if n <> 1 then raise exception 'guard failed for 6.4'; end if; total := total + n;
update app.topic_explainers set core_idea = $v3$- For F(x) = ∫ from a to x of f(t) dt with f continuous: F′ = f, and F″ = f′ where f is differentiable.
- So the given graph of f is the graph of F′: F's behavior comes from f's sign and f's slope.$v3$, what_students_need_to_understand = $v3$| On the graph of f | Conclusion about F |
| f > 0 (or f < 0) | F increasing (or decreasing) |
| f changes + to − at c | F has a relative max at c |
| f changes − to + at c | F has a relative min at c |
| f increasing (or decreasing) | F concave up (or down) |
| f changes from increasing to decreasing, or the reverse | F has an inflection point |$v3$, how_this_becomes_points = $v3$1. State the link F′(x) = f(x).
2. Read the sign of f, or its slope for concavity, on the interval or at the x-value asked.
3. Conclude about F, naming f as the reason.$v3$, answer_move = $v3$Full credit: (Illustrative example, chosen for this model answer.) The graph of f is positive on (0, 5) and decreasing on (3, 5). (1) F′(x) = f(x). (2) On (3, 5), f(x) > 0 while f is decreasing. (3) F is increasing on (3, 5) because F′ = f > 0 there, and concave down there because F′ = f is decreasing.$v3$, common_point_loss = $v3$Weak: (Illustrative example.) “F is decreasing on (3, 5) because the graph of f is going down there.” It breaks step 2: F rises or falls with the sign of f, not its slope.$v3$, practice_bridge = $v3$8.3 applies the same F′ = f reading to amounts in context, such as when a tank holds the most water.$v3$, quick_take = null where subject_key='ap_calculus_ab' and status='published' and topic_code='6.5' and md5(concat_ws('|',core_idea,what_students_need_to_understand,how_this_becomes_points,answer_move,common_point_loss,practice_bridge,quick_take)) = 'b9dbddee6d452475a711e4c1b20589a1';
get diagnostics n = row_count; if n <> 1 then raise exception 'guard failed for 6.5'; end if; total := total + n;
update app.topic_explainers set core_idea = $v3$- ∫ from a to b of f + ∫ from b to c of f = ∫ from a to c of f.
- ∫ from b to a of f = −∫ from a to b of f, and ∫ from a to a of f = 0.
- ∫(kf + g) = k∫f + ∫g over the same limits.
- If f ≤ 0 on [a, b], ∫ from a to b of f = −(area between f and the axis).$v3$, what_students_need_to_understand = $v3$From a graph made of known shapes, with a < b:

| You need | Rewrite it as |
| ∫ from b to a of f, from areas on [a, b] | −(area above − area below) |
| ∫ across a sign change of f | Area above − area below |
| ∫ from a to b of (3f(x) + 2) dx | 3∫ from a to b of f + 2(b − a) |$v3$, how_this_becomes_points = $v3$1. Split or reverse the integral into pieces whose values are known (areas or given integrals).
2. Give each piece its sign: for a < b, area below the axis counts as negative; reversing the limits flips the sign.
3. Apply constant multiples and add.$v3$, answer_move = $v3$Full credit: (Illustrative example, chosen for this model answer.) On [0, 3], f is above the axis with area 4; on [3, 5], below it with area 2. (1) ∫ from 5 to 0 of f = −(∫ from 0 to 3 of f + ∫ from 3 to 5 of f). (2) The pieces are 4 and −2. (3) −(4 − 2) = −2.$v3$, common_point_loss = $v3$Weak: (Illustrative example.) “∫ from 5 to 0 of f(x) dx = 4 + 2 = 6.” It breaks step 2: the region below the axis counts as −2, and the reversed limits flip the sign.$v3$, practice_bridge = $v3$An accumulation function F(x) = ∫ from a to x of f(t) dt from a graph (6.4, 6.5) is evaluated this way, including at x < a.$v3$, quick_take = null where subject_key='ap_calculus_ab' and status='published' and topic_code='6.6' and md5(concat_ws('|',core_idea,what_students_need_to_understand,how_this_becomes_points,answer_move,common_point_loss,practice_bridge,quick_take)) = '32474b1e858c4345636fe4488428e4f8';
get diagnostics n = row_count; if n <> 1 then raise exception 'guard failed for 6.6'; end if; total := total + n;
update app.topic_explainers set core_idea = $v3$- If f is continuous on [a, b] and F′ = f, then ∫ from a to b of f(x) dx = F(b) − F(a).
- Any antiderivative works: the + C cancels.
- The result is a net (signed) change, so it can be negative.$v3$, what_students_need_to_understand = $v3$When the integrand is a rate r(t) of an amount A(t):

| Expression | Meaning |
| ∫ from a to b of r(t) dt | Net change in A from t = a to t = b, in A's units |
| A(a) + ∫ from a to b of r(t) dt | The amount A(b) |
| A negative integral | A net decrease |$v3$, how_this_becomes_points = $v3$1. Find an antiderivative F of the integrand (check that F′ is the integrand).
2. Compute F(b) − F(a): upper limit minus lower limit.
3. If the integrand is a rate, state the result as a change with units.$v3$, answer_move = $v3$Full credit: (Illustrative example, chosen for this model answer.) Water in a tank changes at r(t) = 2t − 6 gallons per hour; find ∫ from 1 to 3 of r(t) dt. (1) F(t) = t² − 6t, since F′(t) = 2t − 6. (2) F(3) − F(1) = (−9) − (−5) = −4. (3) The water decreased by 4 gallons from t = 1 to t = 3 hours.$v3$, common_point_loss = $v3$Weak: (Illustrative example.) “F(1) − F(3) = 4, so 4 gallons were added.” It breaks step 2: it subtracts lower minus upper, so the sign is wrong.$v3$, practice_bridge = $v3$8.1 divides this result by b − a for average value, and 8.2 uses it to get displacement from velocity.$v3$, quick_take = null where subject_key='ap_calculus_ab' and status='published' and topic_code='6.7' and md5(concat_ws('|',core_idea,what_students_need_to_understand,how_this_becomes_points,answer_move,common_point_loss,practice_bridge,quick_take)) = 'c8639ce5affcaf0232c37de1eeb1d524';
get diagnostics n = row_count; if n <> 1 then raise exception 'guard failed for 6.7'; end if; total := total + n;
update app.topic_explainers set core_idea = $v3$- ∫ xⁿ dx = xⁿ⁺¹/(n + 1) + C for n ≠ −1; ∫ x⁻¹ dx = ln|x| + C.
- ∫ eˣ dx = eˣ + C; ∫ cos x dx = sin x + C; ∫ sin x dx = −cos x + C; ∫ sec²x dx = tan x + C.
- An indefinite integral is a family of functions: always write + C.$v3$, what_students_need_to_understand = $v3$Rewrite as powers before using the power rule:

| Integrand | Rewrite | Antiderivative |
| √x | x^(1/2) | (2/3)x^(3/2) + C |
| 1/x³ | x⁻³ | −1/(2x²) + C |
| (x³ + 1)/x² | x + x⁻² | x²/2 − x⁻¹ + C |$v3$, how_this_becomes_points = $v3$1. Rewrite the integrand as a sum of basic forms (powers, eˣ, sin, cos, sec²).
2. Reverse each derivative rule term by term.
3. Add + C, and check by differentiating.$v3$, answer_move = $v3$Full credit: (Illustrative example, chosen for this model answer.) ∫ (3x² − 4/x³) dx. (1) Rewrite as 3x² − 4x⁻³. (2) 3·x³/3 − 4·x⁻²/(−2) = x³ + 2x⁻². (3) x³ + 2x⁻² + C; check: d/dx gives 3x² − 4x⁻³.$v3$, common_point_loss = $v3$Weak: (Illustrative example.) “∫ (3x² − 4x⁻³) dx = 6x + 12x⁻⁴.” It breaks step 2: it differentiates instead of reversing the rule, and it also drops + C (step 3).$v3$, practice_bridge = $v3$7.6 integrates both sides of a separable differential equation with these rules; 7.7 then uses an initial condition to find C.$v3$, quick_take = null where subject_key='ap_calculus_ab' and status='published' and topic_code='6.8' and md5(concat_ws('|',core_idea,what_students_need_to_understand,how_this_becomes_points,answer_move,common_point_loss,practice_bridge,quick_take)) = '3fe567c1701e404a67048f4d6c21c3a7';
get diagnostics n = row_count; if n <> 1 then raise exception 'guard failed for 6.8'; end if; total := total + n;
update app.topic_explainers set core_idea = $v3$- ∫ f(g(x))·g′(x) dx = ∫ f(u) du, with u = g(x) and du = g′(x) dx.
- A constant factor missing from du is fixed by dividing, e.g. x dx = (1/2) du when u = x² + 1.
- Definite integral: change the limits to g(a) and g(b), or return to x before evaluating.$v3$, what_students_need_to_understand = $v3$Choose u as the inside function whose derivative is a factor, up to a constant:

| Integrand | u | du |
| x(x² + 1)⁵ | x² + 1 | 2x dx |
| cos x · e^(sin x) | sin x | cos x dx |
| sin(3x) | 3x | 3 dx |$v3$, how_this_becomes_points = $v3$1. Choose u and compute du.
2. Rewrite every x and dx in terms of u; for a definite integral, change the limits to u-values.
3. Integrate in u, then write the answer in x or evaluate at the u-limits.$v3$, answer_move = $v3$Full credit: (Illustrative example, chosen for this model answer.) ∫ from 0 to 1 of 2x(x² + 1)³ dx. (1) u = x² + 1, du = 2x dx. (2) x = 0 gives u = 1 and x = 1 gives u = 2: ∫ from 1 to 2 of u³ du. (3) u⁴/4 from 1 to 2 = 16/4 − 1/4 = 15/4.$v3$, common_point_loss = $v3$Weak: (Illustrative example.) “u = x² + 1, so ∫ from 0 to 1 of 2x(x² + 1)³ dx = ∫ from 0 to 1 of u³ du = 1/4.” It breaks step 2: the limits were not changed to u-values.$v3$, practice_bridge = $v3$Separable differential equations in 7.6 often need a substitution to integrate one side.$v3$, quick_take = null where subject_key='ap_calculus_ab' and status='published' and topic_code='6.9' and md5(concat_ws('|',core_idea,what_students_need_to_understand,how_this_becomes_points,answer_move,common_point_loss,practice_bridge,quick_take)) = 'f4723dbcb7ab2fe541c6bd32f0886d72';
get diagnostics n = row_count; if n <> 1 then raise exception 'guard failed for 6.9'; end if; total := total + n;
update app.topic_explainers set core_idea = $v3$- Rational integrand with numerator degree ≥ denominator degree: divide first.
- Constant numerator over a quadratic with no real roots: complete the square to reach ∫ du/(u² + a²) = (1/a) arctan(u/a) + C.
- Not tested in AB: integration by linear partial fractions (BC only).$v3$, what_students_need_to_understand = $v3$Pick the rewrite from the shape of the fraction:

| Fraction | Rewrite first |
| Numerator degree ≥ denominator degree | Long division |
| Constant over x² + bx + c with no real roots | Complete the square |
| Numerator is a constant multiple of the denominator's derivative | None: substitute (6.9) |$v3$, how_this_becomes_points = $v3$1. Compare degrees and the denominator's form to choose the rewrite.
2. Rewrite: divide, or complete the square.
3. Integrate each piece with a basic rule or substitution.$v3$, answer_move = $v3$Full credit: (Illustrative example, chosen for this model answer.) ∫ (x² + 1)/(x + 1) dx. (1) Degree 2 ≥ degree 1, so divide. (2) (x² + 1)/(x + 1) = x − 1 + 2/(x + 1). (3) x²/2 − x + 2 ln|x + 1| + C.$v3$, common_point_loss = $v3$Weak: (Illustrative example.) “∫ (x² + 1)/(x + 1) dx = (x³/3 + x)/(x²/2 + x) + C.” It skips step 2: it integrates top and bottom separately instead of dividing first.$v3$, practice_bridge = $v3$6.14 decides when this rewrite is the right move among all the AB techniques.$v3$, quick_take = null where subject_key='ap_calculus_ab' and status='published' and topic_code='6.10' and md5(concat_ws('|',core_idea,what_students_need_to_understand,how_this_becomes_points,answer_move,common_point_loss,practice_bridge,quick_take)) = '6a053aa7a7177197a09da1550fae358c';
get diagnostics n = row_count; if n <> 1 then raise exception 'guard failed for 6.10'; end if; total := total + n;
update app.topic_explainers set core_idea = $v3$- AB techniques: basic reverse rules (6.8), substitution (6.9), algebraic rewrite (6.10).
- Not tested in AB: integration by parts (6.11) and linear partial fractions (6.12), both BC only.$v3$, what_students_need_to_understand = $v3$| Structure | Technique |
| Sum of powers, eˣ, sin, cos, sec² | Basic rules |
| Product, or whole-number power, of polynomials | Expand, then basic rules |
| f(g(x)) times a constant multiple of g′(x) | Substitution |
| Fraction with numerator degree ≥ denominator degree | Divide first |
| Constant over a quadratic with no real roots | Complete the square |$v3$, how_this_becomes_points = $v3$1. Classify the integrand by its structure.
2. Apply that technique; if the result is still not a basic form, classify again.
3. Check the antiderivative by differentiating it.$v3$, answer_move = $v3$Full credit: (Illustrative example, chosen for this model answer.) ∫ (x³ + 1)/x dx. (1) Numerator degree 3 ≥ denominator degree 1: divide. (2) (x³ + 1)/x = x² + x⁻¹, so the integral is x³/3 + ln|x| + C. (3) Check: d/dx gives x² + 1/x.$v3$, common_point_loss = $v3$Weak: (Illustrative example.) “Let u = x³ + 1, so ∫ (x³ + 1)/x dx = ∫ (u/x) dx = u²/(2x) + C.” It breaks step 2: u/x is integrated as if x were a constant, so x and dx are never converted to u. Step 1 also points to dividing first, since degree 3 ≥ degree 1.$v3$, practice_bridge = $v3$Integrals in Units 7 and 8 that need an antiderivative, from separable equations (7.6) to area and volume (8.4 to 8.12), start with this classification.$v3$, quick_take = null where subject_key='ap_calculus_ab' and status='published' and topic_code='6.14' and md5(concat_ws('|',core_idea,what_students_need_to_understand,how_this_becomes_points,answer_move,common_point_loss,practice_bridge,quick_take)) = 'c20f874ee7234add42f5e304b53d57fb';
get diagnostics n = row_count; if n <> 1 then raise exception 'guard failed for 6.14'; end if; total := total + n;
if total <> 11 then raise exception 'expected 11, got %', total; end if;
end
$mig$;
