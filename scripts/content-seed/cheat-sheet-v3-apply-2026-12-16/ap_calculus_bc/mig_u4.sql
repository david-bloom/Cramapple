do $mig$
declare n int; total int := 0;
begin
update app.topic_explainers set core_idea = $v3$- f′(a) is the rate of change of f with respect to its input at the input value a.
- Its units are (units of f) per (units of the input).
- Its sign says increasing (+) or decreasing (−).$v3$, what_students_need_to_understand = $v3$Every piece of the symbol becomes a piece of the sentence:

| In f′(a) | In the sentence |
| f | the quantity, named in context |
| a | the input value, with its units |
| sign of f′(a) | increasing or decreasing |
| size of f′(a) | the rate, in output units per input unit |$v3$, how_this_becomes_points = $v3$1. Name the quantity f measures and the input value a, with units.
2. Read the sign as increasing or decreasing.
3. State the size of the rate with output units per input unit, all in one sentence.$v3$, answer_move = $v3$Full credit: (1) At t = 4 minutes after brewing, the coffee's temperature (2) is decreasing (3) at a rate of 3.2 degrees Celsius per minute.$v3$, common_point_loss = $v3$Weak: “C′(4) = −3.2.” It skips step 1: a bare number names no quantity, no time and no units, so it is not an interpretation.$v3$, practice_bridge = $v3$4.2 reads the same kind of sentence for a moving object, where the derivatives are velocity and acceleration.$v3$, quick_take = null where subject_key='ap_calculus_bc' and status='published' and topic_code='4.1' and md5(concat_ws('|',core_idea,what_students_need_to_understand,how_this_becomes_points,answer_move,common_point_loss,practice_bridge,quick_take)) = '990d501ddbc2d8d774445fa49e7c15ff';
get diagnostics n = row_count; if n <> 1 then raise exception 'guard failed for 4.1'; end if; total := total + n;
update app.topic_explainers set core_idea = $v3$- v(t) = x′(t) and a(t) = v′(t) = x″(t).
- Speed = |v(t)|: a negative velocity means motion in the negative direction, not a smaller speed.
- Speeding up or slowing down depends on the signs of v and a together, never on one alone.$v3$, what_students_need_to_understand = $v3$| Sign of v(t) | Sign of a(t) | Speed is |
| + | + | increasing (speeding up) |
| − | − | increasing (speeding up) |
| + | − | decreasing (slowing down) |
| − | + | decreasing (slowing down) |$v3$, how_this_becomes_points = $v3$1. Evaluate v(t) and a(t) at the given time.
2. Compare their signs: same sign means speeding up, opposite signs mean slowing down.
3. State the conclusion and cite both signs as the reason.$v3$, answer_move = $v3$Full credit: (1) v(5) = 3 ft/sec and a(5) = −2 ft/sec². (2) v(5) > 0 and a(5) < 0 have opposite signs. (3) The elevator is slowing down at t = 5, because v(5) and a(5) have opposite signs, even though its velocity is still positive.$v3$, common_point_loss = $v3$Weak: “Speeding up, because velocity is positive.” It skips step 2: it uses the sign of v(5) alone and never compares it with the sign of a(5).$v3$, practice_bridge = $v3$8.2 runs this chain backward: it integrates velocity to get displacement and acceleration to get velocity.$v3$, quick_take = null where subject_key='ap_calculus_bc' and status='published' and topic_code='4.2' and md5(concat_ws('|',core_idea,what_students_need_to_understand,how_this_becomes_points,answer_move,common_point_loss,practice_bridge,quick_take)) = '155651c64633b8008f0f962f03cf9179';
get diagnostics n = row_count; if n <> 1 then raise exception 'guard failed for 4.2'; end if; total := total + n;
update app.topic_explainers set core_idea = $v3$- Outside motion, dy/dx is still a rate: the change in y per unit change in x.
- The same symbol changes meaning with the scenario: dV/dt for a filling tank is not dV/dt for a shrinking ice cube.$v3$, what_students_need_to_understand = $v3$Read the two variables from the problem's own sentence:

| In the problem | In dy/dx |
| The quantity described as changing | y, the dependent variable; its units go on top |
| What change is measured against (usually time) | x, the independent variable; its units go below |$v3$, how_this_becomes_points = $v3$1. Identify the dependent and independent quantities from the scenario before writing notation.
2. State the rate with the problem's own vocabulary, full units (dependent per independent) and the input value.$v3$, answer_move = $v3$Full credit: (1) V is the tank's volume in gallons; t is time in minutes. (2) At t = 8 minutes, the volume of the tank is decreasing at 15 gallons per minute.$v3$, common_point_loss = $v3$Weak: “V′(8) = −15 gallons.” It skips step 2: the units are partial (no “per minute”), and it never says what is changing, in which direction, or at what time.$v3$, practice_bridge = $v3$4.4 links two such rates through one equation, so a known rate gives an unknown one (related rates).$v3$, quick_take = null where subject_key='ap_calculus_bc' and status='published' and topic_code='4.3' and md5(concat_ws('|',core_idea,what_students_need_to_understand,how_this_becomes_points,answer_move,common_point_loss,practice_bridge,quick_take)) = 'c9bb930703e06b0e1d33f09b2ab0e6e0';
get diagnostics n = row_count; if n <> 1 then raise exception 'guard failed for 4.3'; end if; total := total + n;
update app.topic_explainers set core_idea = $v3$- Related rates: the changing quantities in the relationship are all functions of t; differentiate the whole equation with respect to t.
- Each variable keeps its own rate: d/dt(x²) = 2x(dx/dt).
- The relationship may be a geometric formula or a given curve equation.$v3$, what_students_need_to_understand = $v3$In released AP scoring (2025), two paths earned credit; citing the identity alone earned none:

| Path | Credit |
| Differentiate with respect to t, substitute, solve for the unknown rate | yes |
| Find dy/dx at the point, then multiply by dx/dt | yes, if the product is computed |
| Write dy/dt = (dy/dx)(dx/dt) and stop | none |$v3$, how_this_becomes_points = $v3$1. Differentiate the relationship with respect to t, keeping d/dt on every variable.
2. Substitute the given point and the given rate.
3. Solve for the unknown rate as a number.$v3$, answer_move = $v3$Full credit: For x³ + 2xy = 12 with dy/dt = −3 at (2, 1), the curve's point with x = 2: (1) 3x²(dx/dt) + 2y(dx/dt) + 2x(dy/dt) = 0. (2) 12(dx/dt) + 2(dx/dt) + 4(−3) = 0. (3) 14(dx/dt) = 12, so dx/dt = 6/7.$v3$, common_point_loss = $v3$Weak: “dx/dt = (dx/dy)(dy/dt)”, then stop, as if stating the relationship were enough. It stops before step 1: nothing is differentiated and nothing is evaluated, so dx/dt never becomes a number, and a cited identity alone earns no credit.$v3$, practice_bridge = $v3$4.5 carries the same setup through product and composite terms such as 3xy² and eʸ, where every product-rule and chain-rule term must appear.$v3$, quick_take = null where subject_key='ap_calculus_bc' and status='published' and topic_code='4.4' and md5(concat_ws('|',core_idea,what_students_need_to_understand,how_this_becomes_points,answer_move,common_point_loss,practice_bridge,quick_take)) = 'ecf72ffbe7c99951ad962d845b38a82f';
get diagnostics n = row_count; if n <> 1 then raise exception 'guard failed for 4.4'; end if; total := total + n;
update app.topic_explainers set core_idea = $v3$- At the snapshot, one rate is unknown; any variable value not given is found from the original equation first.
- In released AP scoring (2025), the setup point allowed at most one error in the d/dt step; the execution point needed every product-rule and chain-rule term.$v3$, what_students_need_to_understand = $v3$| Term | d/dt |
| 2xy | 2x(dy/dt) + 2y(dx/dt) |
| ln y | (1/y)(dy/dt) |
| ln y, with y = 1 substituted first | ln 1 is a constant: d/dt gives 0, so the dy/dt term is lost |$v3$, how_this_becomes_points = $v3$1. Differentiate the full equation with respect to t: two terms per product, a chain-rule factor per composition.
2. Substitute the snapshot values into the completed equation.
3. Solve for the unknown rate.$v3$, answer_move = $v3$Full credit: (Constant corrected to 12 + e², so that the point (1, 2) is on the curve.) For 3xy² + eʸ = 12 + e² with x = 1, y = 2, dx/dt = 5: (1) 3y²(dx/dt) + 6xy(dy/dt) + eʸ(dy/dt) = 0. (2) 60 + 12(dy/dt) + e²(dy/dt) = 0. (3) dy/dt = −60/(12 + e²) ≈ −3.095.$v3$, common_point_loss = $v3$Weak: “3(dy/dt) + eʸ(dy/dt) = 0.” It breaks step 1: 3xy² yields one term instead of its two product-rule terms, 3y²(dx/dt) + 6xy(dy/dt).$v3$, practice_bridge = $v3$This is 3.2's implicit differentiation with t as the variable: every term in x or y gets its rate factor (dx/dt or dy/dt), and constants give 0.$v3$, quick_take = null where subject_key='ap_calculus_bc' and status='published' and topic_code='4.5' and md5(concat_ws('|',core_idea,what_students_need_to_understand,how_this_becomes_points,answer_move,common_point_loss,practice_bridge,quick_take)) = '50c4e6268f23a507f3d5c2b0dbe48613';
get diagnostics n = row_count; if n <> 1 then raise exception 'guard failed for 4.5'; end if; total := total + n;
update app.topic_explainers set core_idea = $v3$- Tangent line at x = a: L(x) = f(a) + f′(a)(x − a).
- For x near a, f(x) ≈ L(x).
- In released AP scoring (2025), the slope value f′(a) and the build-and-evaluate mechanics earned two separate points.$v3$, what_students_need_to_understand = $v3$With follow-through, the mechanics point survived a wrong slope used consistently:

| Response | Slope point | Mechanics point |
| Correct f′(a), L evaluated to one number | yes | yes |
| Wrong f′(a) used consistently, evaluated to one number | no | yes |
| Expression left unresolved, no final number | slope only if correct | no |$v3$, how_this_becomes_points = $v3$1. Compute f(a) and f′(a).
2. Build L(x) = f(a) + f′(a)(x − a).
3. Substitute the nearby x-value and simplify to one final number, even if unsure of the slope.$v3$, answer_move = $v3$Full credit: (Illustrative value, chosen for this model answer: g(5) = 1.) (1) The slope −2 is wrong (g′(5) = −4), so the slope point is lost. (2) L(4.8) = 1 + (−2)(4.8 − 5) is built at a = 5 (3) and evaluated to one number, 1.4, so the mechanics point is earned. The correct estimate is 1 + (−4)(−0.2) = 1.8.$v3$, common_point_loss = $v3$Weak: “No credit at all, since the slope was computed incorrectly.” It misreads steps 2 and 3: the mechanics point rewards building L and evaluating it to one number, which this response did with its slope used consistently.$v3$, practice_bridge = $v3$5.6's concavity, where it holds on the whole interval between a and x, tells whether this tangent-line estimate lies above or below the true value of f.$v3$, quick_take = null where subject_key='ap_calculus_bc' and status='published' and topic_code='4.6' and md5(concat_ws('|',core_idea,what_students_need_to_understand,how_this_becomes_points,answer_move,common_point_loss,practice_bridge,quick_take)) = '9677d0ccd2ef9f808638aaf5384a9da2';
get diagnostics n = row_count; if n <> 1 then raise exception 'guard failed for 4.6'; end if; total := total + n;
update app.topic_explainers set core_idea = $v3$- If lim x→a f(x)/g(x) has the form 0/0 or ∞/∞ (a may be ±∞), f and g are differentiable near a, and g′(x) ≠ 0 near a (except possibly at a), then it equals lim x→a f′(x)/g′(x) when that limit exists or is ±∞.
- Never write lim f(x)/g(x) = 0/0: the form is a label.
- Not assessed: other indeterminate forms, such as ∞ − ∞.$v3$, what_students_need_to_understand = $v3$Substitute first; the result decides the move:

| Substitution gives | Move |
| f(a)/g(a), f and g continuous at a, g(a) ≠ 0 | that value is the limit; the rule does not apply |
| 0/0 or ∞/∞ | state the form in words, then apply the rule |
| 0/0 or ∞/∞ again after one use | check the conditions, apply again |$v3$, how_this_becomes_points = $v3$1. Substitute and state in words that the form is 0/0 or ∞/∞.
2. Differentiate the numerator and the denominator separately, not with the quotient rule.
3. Evaluate the new limit; if it is still 0/0 or ∞/∞, repeat.$v3$, answer_move = $v3$Full credit: (1) As x → 1, ln x → 0 and x − 1 → 0, so the limit has the form 0/0 and L'Hospital's Rule applies. (2) Differentiating separately gives (1/x)/1. (3) As x → 1, (1/x)/1 → 1, so lim x→1 ln x/(x − 1) = 1.$v3$, common_point_loss = $v3$Weak: “ln(1)/(1 − 1) = 0/0, so apply the quotient rule to ln x and x − 1.” It breaks step 2: the rule takes f′/g′, not the quotient rule; and step 1 writes the form with an equals sign as if it were a value.$v3$, practice_bridge = $v3$It gives a second route to limits like those in 1.6 and 1.15 when substitution gives 0/0 or ∞/∞.$v3$, quick_take = null where subject_key='ap_calculus_bc' and status='published' and topic_code='4.7' and md5(concat_ws('|',core_idea,what_students_need_to_understand,how_this_becomes_points,answer_move,common_point_loss,practice_bridge,quick_take)) = '948ee3fec3ec0797e1788bb09976e99b';
get diagnostics n = row_count; if n <> 1 then raise exception 'guard failed for 4.7'; end if; total := total + n;
if total <> 7 then raise exception 'expected 7, got %', total; end if;
end
$mig$;
