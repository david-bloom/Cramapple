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
3. State the size of the rate with output units per input unit, all in one sentence.$v3$, answer_move = $v3$Full credit: (1) At t = 6 minutes, the water depth (2) is decreasing (3) at a rate of 0.4 feet per minute.$v3$, common_point_loss = $v3$Weak: “h′(6) = −0.4.” It skips step 1: a bare number names no quantity, no time and no units, so it is not an interpretation.$v3$, practice_bridge = $v3$4.2 reads the same kind of sentence for a moving object, where the derivatives are velocity and acceleration.$v3$, quick_take = null where subject_key='ap_calculus_ab' and status='published' and topic_code='4.1' and md5(concat_ws('|',core_idea,what_students_need_to_understand,how_this_becomes_points,answer_move,common_point_loss,practice_bridge,quick_take)) = '10e67fc4c52b1e90a34036af085a09b1';
get diagnostics n = row_count; if n <> 1 then raise exception 'guard failed for 4.1'; end if; total := total + n;
update app.topic_explainers set core_idea = $v3$- v(t) = x′(t) and a(t) = v′(t) = x″(t).
- Speed = |v(t)|: a negative velocity means motion in the negative direction, not a smaller speed.
- Speeding up or slowing down depends on the signs of v and a together, never on one alone.$v3$, what_students_need_to_understand = $v3$| Sign of v(t) | Sign of a(t) | Speed is |
| + | + | increasing (speeding up) |
| − | − | increasing (speeding up) |
| + | − | decreasing (slowing down) |
| − | + | decreasing (slowing down) |$v3$, how_this_becomes_points = $v3$1. Evaluate v(t) and a(t) at the given time.
2. Compare their signs: same sign means speeding up, opposite signs mean slowing down.
3. State the conclusion and cite both signs as the reason.$v3$, answer_move = $v3$Full credit: (1) v(3) = −5 and a(3) = −2. (2) Both are negative, the same sign. (3) The particle is speeding up at t = 3, because v(3) and a(3) have the same sign.$v3$, common_point_loss = $v3$Weak: “Slowing down, because acceleration is negative.” It skips step 2: it uses the sign of a(t) alone and never compares it with the sign of v(t).$v3$, practice_bridge = $v3$8.2 runs this chain backward: it integrates velocity to get displacement and acceleration to get velocity.$v3$, quick_take = null where subject_key='ap_calculus_ab' and status='published' and topic_code='4.2' and md5(concat_ws('|',core_idea,what_students_need_to_understand,how_this_becomes_points,answer_move,common_point_loss,practice_bridge,quick_take)) = '704a4b4b33a7206363d9a52bc512e06b';
get diagnostics n = row_count; if n <> 1 then raise exception 'guard failed for 4.2'; end if; total := total + n;
update app.topic_explainers set core_idea = $v3$- Outside motion, dy/dx is still a rate: the change in y per unit change in x.
- The same symbol changes meaning with the scenario: dV/dt for a filling tank is not dV/dt for a shrinking ice cube.$v3$, what_students_need_to_understand = $v3$Read the two variables from the problem's own sentence:

| In the problem | In dy/dx |
| The quantity described as changing | y, the dependent variable; its units go on top |
| What change is measured against (usually time) | x, the independent variable; its units go below |$v3$, how_this_becomes_points = $v3$1. Identify the dependent and independent quantities from the scenario before writing notation.
2. State the rate with the problem's own vocabulary, full units (dependent per independent) and the input value.$v3$, answer_move = $v3$Full credit: (1) P is the bacteria population in thousands; t is time in hours. (2) At t = 5 hours, the population is increasing at 12 thousand bacteria per hour.$v3$, common_point_loss = $v3$Weak: “P′(5) = 12 thousand.” It skips step 2: the units are partial (no “per hour”), and it never says what is changing or at what time.$v3$, practice_bridge = $v3$4.4 links two such rates through one equation, so a known rate gives an unknown one (related rates).$v3$, quick_take = null where subject_key='ap_calculus_ab' and status='published' and topic_code='4.3' and md5(concat_ws('|',core_idea,what_students_need_to_understand,how_this_becomes_points,answer_move,common_point_loss,practice_bridge,quick_take)) = '4bb8c1a0aff915e4cf853f0ef455c371';
get diagnostics n = row_count; if n <> 1 then raise exception 'guard failed for 4.3'; end if; total := total + n;
update app.topic_explainers set core_idea = $v3$- Related rates: the changing quantities in the relationship are all functions of t; differentiate the whole equation with respect to t.
- Each variable keeps its own rate: d/dt(x²) = 2x(dx/dt).
- The relationship may be a geometric formula or, as in recent released exams, a given curve equation.$v3$, what_students_need_to_understand = $v3$In released scoring (2025), two paths earned credit; citing the identity alone earned none:

| Path | Credit |
| Differentiate with respect to t, substitute, solve for dy/dt | yes |
| Find dy/dx at the point, then multiply by dx/dt | yes, if the product is computed |
| Write dy/dt = (dy/dx)(dx/dt) and stop | none |$v3$, how_this_becomes_points = $v3$1. Differentiate the relationship with respect to t, keeping d/dt on every variable.
2. Substitute the given point and the given rate.
3. Solve for the unknown rate as a number.$v3$, answer_move = $v3$Full credit: For x² + 3xy = 28 with dx/dt = 2: (1) 2x(dx/dt) + 3x(dy/dt) + 3y(dx/dt) = 0. (2) At x = 2, y = 4: 8 + 6(dy/dt) + 24 = 0. (3) dy/dt = −32/6 = −16/3.$v3$, common_point_loss = $v3$Weak: “dy/dt = (dy/dx)(dx/dt), so the method is shown.” It skips step 1: the relationship is never differentiated, so no number for dy/dt follows, and stating the identity alone earned no points in released scoring.$v3$, practice_bridge = $v3$4.5 carries the same setup through product and logarithm terms (2xy, ln y), where one dropped term lost the execution point in released scoring.$v3$, quick_take = null where subject_key='ap_calculus_ab' and status='published' and topic_code='4.4' and md5(concat_ws('|',core_idea,what_students_need_to_understand,how_this_becomes_points,answer_move,common_point_loss,practice_bridge,quick_take)) = 'f133b873c450570fbb9254eda890d5fe';
get diagnostics n = row_count; if n <> 1 then raise exception 'guard failed for 4.4'; end if; total := total + n;
update app.topic_explainers set core_idea = $v3$- At the snapshot, one rate is unknown; any variable value not given is found from the original equation first.
- Released scoring (2025): the setup point allowed at most one error in the d/dt step; the execution point needed every product-rule and chain-rule term.$v3$, what_students_need_to_understand = $v3$| Term | d/dt |
| 2xy | 2x(dy/dt) + 2y(dx/dt) |
| ln y | (1/y)(dy/dt) |
| ln y, with y = 1 substituted first | ln 1 is a constant: d/dt gives 0, so the dy/dt term is lost |$v3$, how_this_becomes_points = $v3$1. Differentiate the full equation with respect to t: two terms per product, a chain-rule factor per composition.
2. Substitute the snapshot values into the completed equation.
3. Solve for the unknown rate.$v3$, answer_move = $v3$Full credit: For 2xy + ln y = 8 with x = 4, y = 1, dx/dt = 3: (1) 2x(dy/dt) + 2y(dx/dt) + (1/y)(dy/dt) = 0. (2) 8(dy/dt) + 6 + 1(dy/dt) = 0. (3) 9(dy/dt) = −6, so dy/dt = −2/3.$v3$, common_point_loss = $v3$Weak: “2(dy/dt) + ln(dy/dt) = 0.” It breaks step 1: 2xy loses its two product-rule terms, and ln y becomes ln(dy/dt) instead of (1/y)(dy/dt).$v3$, practice_bridge = $v3$This is 3.2's implicit differentiation with t as the variable: every term in x or y gets its rate factor (dx/dt or dy/dt), and constants give 0.$v3$, quick_take = null where subject_key='ap_calculus_ab' and status='published' and topic_code='4.5' and md5(concat_ws('|',core_idea,what_students_need_to_understand,how_this_becomes_points,answer_move,common_point_loss,practice_bridge,quick_take)) = '182376a160ed43cb034a6e6dbef789f7';
get diagnostics n = row_count; if n <> 1 then raise exception 'guard failed for 4.5'; end if; total := total + n;
update app.topic_explainers set core_idea = $v3$- Tangent line at x = a: L(x) = f(a) + f′(a)(x − a).
- For x near a, f(x) ≈ L(x).
- Released scoring (2025) gave the slope value f′(a) and the build-and-evaluate mechanics two separate points.$v3$, what_students_need_to_understand = $v3$With follow-through, the mechanics point survived a wrong slope used consistently:

| Response | Slope point | Mechanics point |
| Correct f′(a), L evaluated to one number | yes | yes |
| Wrong f′(a) used consistently, evaluated to one number | no | yes |
| Expression left unresolved, no final number | slope only if correct | no |$v3$, how_this_becomes_points = $v3$1. Compute f(a) and f′(a).
2. Build L(x) = f(a) + f′(a)(x − a).
3. Substitute the nearby x-value and simplify to one final number, even if unsure of the slope.$v3$, answer_move = $v3$Full credit: (Illustrative numbers, chosen for this model answer: f(2) = 4.) (1) f(2) = 4 and f′(2) = 3. (2) L(x) = 4 + 3(x − 2). (3) L(1.9) = 4 + 3(−0.1) = 3.7.$v3$, common_point_loss = $v3$Weak: (Illustrative numbers: f(2) = 4.) “f′(2) = 5, so L(1.9) = 4 + 5(−0.1) = 3.5.” It breaks step 1: the slope is wrong (f′(2) = 3), so the slope point is lost; steps 2 and 3 are carried through consistently, so the mechanics point is still earned.$v3$, practice_bridge = $v3$5.6's concavity tells whether this tangent-line estimate lies above or below the true value of f.$v3$, quick_take = null where subject_key='ap_calculus_ab' and status='published' and topic_code='4.6' and md5(concat_ws('|',core_idea,what_students_need_to_understand,how_this_becomes_points,answer_move,common_point_loss,practice_bridge,quick_take)) = '503d33071a58628ebe9a692c5c2c80a9';
get diagnostics n = row_count; if n <> 1 then raise exception 'guard failed for 4.6'; end if; total := total + n;
update app.topic_explainers set core_idea = $v3$- If lim x→a f(x)/g(x) has the form 0/0 or ∞/∞ (a may be ±∞), f and g are differentiable near a, and g′(x) ≠ 0 near a (except possibly at a), then it equals lim x→a f′(x)/g′(x) when that limit exists or is ±∞.
- Never write lim f(x)/g(x) = 0/0: the form is a label.
- Not assessed: other indeterminate forms, such as ∞ − ∞.$v3$, what_students_need_to_understand = $v3$Substitute first; the result decides the move:

| Substitution gives | Move |
| f(a)/g(a), f and g continuous at a, g(a) ≠ 0 | that value is the limit; the rule does not apply |
| 0/0 or ∞/∞ | state the form in words, then apply the rule |
| 0/0 or ∞/∞ again after one use | check the conditions, apply again |$v3$, how_this_becomes_points = $v3$1. Substitute and state in words that the form is 0/0 or ∞/∞.
2. Differentiate the numerator and the denominator separately, not with the quotient rule.
3. Evaluate the new limit; if it is still 0/0 or ∞/∞, repeat.$v3$, answer_move = $v3$Full credit: (1) As x → ∞, eˣ → ∞ and x² → ∞, so the limit has the form ∞/∞ and the rule applies. (2) Differentiating separately gives eˣ/(2x), still ∞/∞. (3) Again: eˣ/2 → ∞, so lim x→∞ eˣ/x² = ∞ (it grows without bound).$v3$, common_point_loss = $v3$Weak: “lim eˣ/x² = ∞/∞, so apply the quotient rule to eˣ and x².” It breaks step 2: the rule takes f′/g′, not the quotient rule; and step 1 writes the form with an equals sign as if it were a value.$v3$, practice_bridge = $v3$It gives a second route to limits like those in 1.6 and 1.15 when substitution gives 0/0 or ∞/∞.$v3$, quick_take = null where subject_key='ap_calculus_ab' and status='published' and topic_code='4.7' and md5(concat_ws('|',core_idea,what_students_need_to_understand,how_this_becomes_points,answer_move,common_point_loss,practice_bridge,quick_take)) = '15c08f67219be9dfff2e69cf683a458a';
get diagnostics n = row_count; if n <> 1 then raise exception 'guard failed for 4.7'; end if; total := total + n;
if total <> 7 then raise exception 'expected 7, got %', total; end if;
end
$mig$;
