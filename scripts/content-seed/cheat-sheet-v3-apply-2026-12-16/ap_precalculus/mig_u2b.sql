do $mig$
declare n int; total int := 0;
begin
update app.topic_explainers set core_idea = $v3$- log_b c is an exponent: the power of b that gives c (b > 0, b ≠ 1, c > 0).
- log_b 1 = 0 and log_b b = 1 for every valid base.
- No-calculator answers must be exact: log₂ 8 = 3, written as 3, not ≈ 3.$v3$, what_students_need_to_understand = $v3$Exact or approximate? (illustrative values)

| Argument and base | Value |
| Powers of one number: log₄ 8 → 4ʸ = 8, so 2²ʸ = 2³ | exact: 3/2 |
| Argument a power of the base: log₃(1/9) → 3ʸ = 3⁻² | exact: −2 |
| No common-power rewrite: log₂ 5 | between 2 and 3 (4 < 5 < 8); calculator ≈ 2.322 |$v3$, how_this_becomes_points = $v3$1. Set the log equal to y and rewrite it in exponential form: log_b c = y becomes bʸ = c.
2. When base and argument are powers of one number, write both sides as powers of it and equate the exponents.
3. State the exact value, with no decimal estimate.$v3$, answer_move = $v3$Full credit: (1) log₂ 8 = y means 2ʸ = 8. (2) 8 = 2³, so 2ʸ = 2³ and y = 3. (3) log₂ 8 = 3 exactly, shown without a calculator.$v3$, common_point_loss = $v3$Weak: “About 3, found by calculator trial; the value is right, so any method is fine.” It skips steps 1 and 2: with no exponential rewrite, nothing shows the value is exact rather than an estimate.$v3$, practice_bridge = $v3$2.13 uses this rewrite to finish solving an exponential equation once the power is isolated: eˣ = 4 gives x = ln 4.$v3$, quick_take = null where subject_key='ap_precalculus' and status='published' and topic_code='2.9' and md5(concat_ws('|',core_idea,what_students_need_to_understand,how_this_becomes_points,answer_move,common_point_loss,practice_bridge,quick_take)) = 'f8537bdb89bbe657431cb15a111f2bfd';
get diagnostics n = row_count; if n <> 1 then raise exception 'guard failed for 2.9'; end if; total := total + n;
update app.topic_explainers set core_idea = $v3$- f(x) = bˣ (initial value 1, b > 0, b ≠ 1) has inverse f⁻¹(x) = log_b x.
- This topic derives the inverse from bˣ, not from the general abˣ.
- ln x is the inverse of eˣ.$v3$, what_students_need_to_understand = $v3$The swap exchanges inputs and outputs, so every feature trades places:

| Feature | y = bˣ | y = log_b x |
| Domain | all reals | x > 0 |
| Range | y > 0 | all reals |
| Anchor point | (0, 1) | (1, 0) |
| Asymptote | y = 0 | x = 0 |$v3$, how_this_becomes_points = $v3$1. Write y = bˣ and swap x and y: x = bʸ.
2. Rewrite with the definition of a logarithm to get y = log_b x, and state it as f⁻¹(x).$v3$, answer_move = $v3$Full credit: (1) y = 3ˣ; swapping gives x = 3ʸ. (2) By the definition of a logarithm, y = log₃ x, so f⁻¹(x) = log₃ x.$v3$, common_point_loss = $v3$Weak: “Handle the general a·3ˣ first, since that is the fully general form, then solve for a.” It breaks step 1: f(x) = 3ˣ has initial value 1, so the swap starts from y = 3ˣ; an extra constant a builds a different function.$v3$, practice_bridge = $v3$2.11 scales this inverse by a nonzero coefficient: f(x) = a·log_b x.$v3$, quick_take = null where subject_key='ap_precalculus' and status='published' and topic_code='2.10' and md5(concat_ws('|',core_idea,what_students_need_to_understand,how_this_becomes_points,answer_move,common_point_loss,practice_bridge,quick_take)) = '44493d595cffad96160c28667c8982ac';
get diagnostics n = row_count; if n <> 1 then raise exception 'guard failed for 2.10'; end if; total := total + n;
update app.topic_explainers set core_idea = $v3$- In f(x) = a·log_b x, a is the coefficient (a vertical dilation; a < 0 adds a reflection over the x-axis) and b is the base, written as the subscript.
- a and b are separate parameters; here a may be any nonzero number, unlike 2.10's initial-value-1 derivation.$v3$, what_students_need_to_understand = $v3$The signs of a and the side of 1 that b is on set the shape:

| a | b | Graph of a·log_b x |
| a > 0 | b > 1 | increasing, concave down |
| a > 0 | 0 < b < 1 | decreasing, concave up |
| a < 0 | b > 1 | decreasing, concave up |
| a < 0 | 0 < b < 1 | increasing, concave down |$v3$, how_this_becomes_points = $v3$1. Match the model to a·log_b x: a is the coefficient in front, b the subscript base.
2. Describe a: |a| > 1 stretches, 0 < |a| < 1 compresses, a < 0 reflects over the x-axis.
3. Combine a's sign with b > 1 or 0 < b < 1 to state increasing or decreasing.$v3$, answer_move = $v3$Full credit: (1) f(x) = −2·log₃ x has a = −2 and base b = 3. (2) |a| = 2: vertical stretch by a factor of 2; a < 0: reflection over the x-axis. (3) a < 0 and b = 3 > 1, so f is decreasing.$v3$, common_point_loss = $v3$Weak: “For f(x) = −2·log₃ x, the base is −2, the number attached to the logarithm.” It breaks step 1: −2 is the coefficient a; the base is the subscript 3, and a base is never negative.$v3$, practice_bridge = $v3$2.14 fits this form to context data whose increases shrink over equal input steps.$v3$, quick_take = null where subject_key='ap_precalculus' and status='published' and topic_code='2.11' and md5(concat_ws('|',core_idea,what_students_need_to_understand,how_this_becomes_points,answer_move,common_point_loss,practice_bridge,quick_take)) = 'f22aea66efe0fce38c7efb2405428be9';
get diagnostics n = row_count; if n <> 1 then raise exception 'guard failed for 2.11'; end if; total := total + n;
update app.topic_explainers set core_idea = $v3$- For x, y > 0 the quotient rewrite is derived, not given: log_b(x/y) = log_b(x·y⁻¹) = log_b x + (−1)·log_b y = log_b x − log_b y.
- For k > 0, log_b(kx) = log_b k + log_b x: a horizontal dilation of a log graph is a vertical translation.
- No-calculator answers combine logs: ln 3 + ln 5 = ln 15.$v3$, what_students_need_to_understand = $v3$Look-alikes that are not equal (x, y > 0):

| Expression | Equals | Does not equal |
| n·log_b x | log_b(xⁿ) | log_b(nx) |
| log_b(x/y) | log_b x − log_b y | log_b x ÷ log_b y |
| log_b(x + y) | no property splits a sum | log_b x + log_b y |$v3$, how_this_becomes_points = $v3$1. Name the property that matches the expression's form (product, power or change of base).
2. Apply it as a written step; for a quotient, write x/y as x·y⁻¹ and use the product, then the power property.$v3$, answer_move = $v3$Full credit: (1) A coefficient times a log matches the power property, log_b(xⁿ) = n·log_b x. (2) Read right to left: 3·log_b x = log_b(x³). By the product property, log_b(3x) = log_b 3 + log_b x, a different expression.$v3$, common_point_loss = $v3$Weak: “3·log_b x = log_b(3x), the power property in reverse.” It breaks step 2: reversed, the power property makes the coefficient an exponent, x³, not a factor, 3x.$v3$, practice_bridge = $v3$2.15 uses the product and power properties to turn log(abˣ) into log a + x·log b, a straight line in x.$v3$, quick_take = null where subject_key='ap_precalculus' and status='published' and topic_code='2.12' and md5(concat_ws('|',core_idea,what_students_need_to_understand,how_this_becomes_points,answer_move,common_point_loss,practice_bridge,quick_take)) = '4d9eca2de194bc23aae3da06d6b00af8';
get diagnostics n = row_count; if n <> 1 then raise exception 'guard failed for 2.12'; end if; total := total + n;
update app.topic_explainers set core_idea = $v3$- e²ˣ = (eˣ)², so e²ˣ − eˣ − 12 = 0 is a quadratic in u = eˣ.
- eˣ > 0 for every real x: a root u ≤ 0 is rejected in writing, never carried as ln(−3).
- In log equations, reject any x that makes a log argument ≤ 0.
- No-calculator solutions must be real numbers.$v3$, what_students_need_to_understand = $v3$Each root of the quadratic in u gives:

| Root u = eˣ | Solutions for x |
| u > 0 | exactly one: x = ln u |
| u ≤ 0 | none: eˣ is never 0 or negative |$v3$, how_this_becomes_points = $v3$1. Substitute u = eˣ (so e²ˣ = u²) and solve the quadratic in u.
2. Reject any u ≤ 0 in writing, because eˣ > 0.
3. Solve eˣ = u for each remaining u: x = ln u.$v3$, answer_move = $v3$Full credit: (1) With u = eˣ: u² − u − 12 = 0, so (u − 4)(u + 3) = 0 and u = 4 or u = −3. (2) eˣ = −3 is impossible since eˣ > 0: reject u = −3. (3) eˣ = 4, so x = ln 4.$v3$, common_point_loss = $v3$Weak: “(u − 4)(u + 3) = 0, so x = ln 4 or x = ln(−3); the factoring was correct.” It skips step 2: u = −3 would need eˣ = −3, which is impossible, and ln(−3) is not a real number.$v3$, practice_bridge = $v3$2.14 uses the same inverse rewrite to solve a model for the input that gives a target output.$v3$, quick_take = null where subject_key='ap_precalculus' and status='published' and topic_code='2.13' and md5(concat_ws('|',core_idea,what_students_need_to_understand,how_this_becomes_points,answer_move,common_point_loss,practice_bridge,quick_take)) = '7c99c0b4f8e8f72dc0c1a06c5dc9c784';
get diagnostics n = row_count; if n <> 1 then raise exception 'guard failed for 2.13'; end if; total := total + n;
update app.topic_explainers set core_idea = $v3$- For increasing data, increases that shrink over equal input steps (a fast rise that slows) point to a logarithmic model; increases that grow point to exponential growth.
- “Increasing quickly” does not separate them: both can rise fast over a short stretch.
- Read model outputs in the context's units, within the contextual domain.$v3$, what_students_need_to_understand = $v3$| Check | Exponential growth (a > 0, b > 1) | Logarithmic (a > 0, b > 1) |
| Successive increases over equal input steps | grow | shrink |
| Concavity | up | down |
| Constant pattern | equal input steps: outputs × same ratio | inputs × same factor: outputs + same difference |$v3$, how_this_becomes_points = $v3$1. Compute the successive increases over equal input steps.
2. Name the pattern as the reason: growing increases point to exponential growth, shrinking increases to a logarithmic model.$v3$, answer_move = $v3$Full credit: (1) Over equal time steps, the increases are 90, 900 and 9000: each is 10 times the last. (2) The increases grow (outputs × 10 each step), which is exponential growth, not logarithmic; a logarithmic model needs increases that shrink.$v3$, common_point_loss = $v3$Weak: “For 10, 100, 1000, 10000, logarithmic fits, since the data is clearly increasing quickly.” It skips step 1: no increases are computed, and rising quickly fits both families.$v3$, practice_bridge = $v3$2.15 confirms the same call on a semi-log plot: log₁₀ of 10, 100, 1000, 10000 is 1, 2, 3, 4, a straight line.$v3$, quick_take = null where subject_key='ap_precalculus' and status='published' and topic_code='2.14' and md5(concat_ws('|',core_idea,what_students_need_to_understand,how_this_becomes_points,answer_move,common_point_loss,practice_bridge,quick_take)) = '9527e5a3e957e93372f0257b8ce04f84';
get diagnostics n = row_count; if n <> 1 then raise exception 'guard failed for 2.14'; end if; total := total + n;
update app.topic_explainers set core_idea = $v3$- A semi-log plot log-scales the y-axis with a base n > 1; exponential data with positive outputs (a > 0) then appear linear.
- log_n y = (log_n b)x + log_n a holds for any valid base; n > 1 is the semi-log plot's convention, not an algebraic need.
- Logs of outputs trending linear for large inputs support an exponential model.$v3$, what_students_need_to_understand = $v3$Read the line back into y = abˣ:

| Part of the line | Encodes | Recover it |
| Slope log_n b | base b | b = n raised to the slope |
| Intercept log_n a | initial value a | a = n raised to the intercept |$v3$, how_this_becomes_points = $v3$1. Take log_n of both sides with n > 1 (10 or e) and expand with the product and power properties.
2. Read the slope as log_n b and the intercept as log_n a.
3. Report them exactly without a calculator, or to three decimal places with one.$v3$, answer_move = $v3$Full credit: (1) y = 5·2ˣ with base n = 10 > 1: log y = log 5 + x·log 2. (2) Slope = log 2, intercept = log 5. (3) With a calculator: slope ≈ 0.301, intercept ≈ 0.699.$v3$, common_point_loss = $v3$Weak: “For y = 5·2ˣ, base n = 1/2 is fine, since the only requirement is n ≠ 1.” It breaks step 1: a semi-log plot uses n > 1. With n = 1/2 the algebra still holds, but the slope, log base 1/2 of 2, is −1, so growing data plot as a falling line.$v3$, practice_bridge = $v3$2.5 and 2.6 build and justify exponential models from data; a linear semi-log plot is the graphical case, and its slope and intercept give back b and a.$v3$, quick_take = null where subject_key='ap_precalculus' and status='published' and topic_code='2.15' and md5(concat_ws('|',core_idea,what_students_need_to_understand,how_this_becomes_points,answer_move,common_point_loss,practice_bridge,quick_take)) = '79e6f279a7aea76c6f47f0d764723fe0';
get diagnostics n = row_count; if n <> 1 then raise exception 'guard failed for 2.15'; end if; total := total + n;
if total <> 7 then raise exception 'expected 7, got %', total; end if;
end
$mig$;
