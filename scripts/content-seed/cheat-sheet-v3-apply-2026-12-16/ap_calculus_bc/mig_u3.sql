do $mig$
declare n int; total int := 0;
begin
update app.topic_explainers set core_idea = $v3$- A composite needs two separate factors: the outer function's derivative, evaluated at the untouched inner expression, times the inner expression's derivative.
- Every layer of nesting adds its own factor: sin²x, tan(2x − 1) and e^(x²) all need the chain rule.$v3$, what_students_need_to_understand = $v3$Split each composite into its two factors:

| Expression | Outer derivative at the inner | × inner derivative |
| e^(x²) | e^(x²) | 2x |
| sin²x = (sin x)² | 2 sin x | cos x |
| tan(2x − 1) | sec²(2x − 1) | 2 |$v3$, how_this_becomes_points = $v3$1. Name the inner expression u and the outer function.
2. Differentiate the outer function, leaving u untouched inside it.
3. Multiply by u′ as a separate, visible factor.$v3$, answer_move = $v3$Full credit: (1) For f(x) = sin²x = (sin x)²: inner u = sin x, outer function squaring. (2) The outer derivative is 2u, kept as 2 sin x. (3) f′(x) = 2 sin x·cos x.$v3$, common_point_loss = $v3$Weak: “f′(x) = 2 sin x.” It skips step 3: the outer derivative is right, but the inner derivative cos x is never multiplied in.$v3$, practice_bridge = $v3$3.2 applies the same rule to y itself: y depends on x, so differentiating any expression in y, such as y³, gives a dy/dx factor.$v3$, quick_take = null where subject_key='ap_calculus_bc' and status='published' and topic_code='3.1' and md5(concat_ws('|',core_idea,what_students_need_to_understand,how_this_becomes_points,answer_move,common_point_loss,practice_bridge,quick_take)) = 'e834562f0985a8bdfd43413a2653de75';
get diagnostics n = row_count; if n <> 1 then raise exception 'guard failed for 3.1'; end if; total := total + n;
update app.topic_explainers set core_idea = $v3$- Apply d/dx to both sides; y depends on x, so each derivative of y gives a dy/dx factor (product rule for x·y).
- A constant side differentiates to 0: keep the “= 0”.
- dy/dx is the derivative, d/dx the operator; dy alone is not dy/dx.
- Horizontal tangent: numerator of dy/dx = 0; vertical tangent: denominator = 0 (in each case with the other part nonzero).$v3$, what_students_need_to_understand = $v3$Which terms pick up dy/dx:

| Term | d/dx of it |
| x·y | y + x·dy/dx (product rule) |
| y³ | 3y²·dy/dx |
| sin y | cos y·dy/dx |
| A constant | 0 |$v3$, how_this_becomes_points = $v3$1. Differentiate both sides term by term; each derivative of y gives a dy/dx factor.
2. Solve for dy/dx as one fraction, factoring dy/dx out with its whole coefficient in parentheses.
3. Set the part the tangent needs to 0, solve with the curve's equation, and state which points meet any stated restriction.$v3$, answer_move = $v3$Full credit: (1) For x² + y² − 4x = 0: 2x + 2y·dy/dx − 4 = 0. (2) 2y·dy/dx = 4 − 2x, so dy/dx = (2 − x)/y. (3) Vertical tangent: denominator y = 0, so x² − 4x = 0 and x = 0 or x = 4; the numerator 2 − x is nonzero there, giving (0, 0) and (4, 0).$v3$, common_point_loss = $v3$Weak: “Set the numerator of dy/dx equal to zero and solve.” It breaks step 3: the numerator 2 − x = 0 locates horizontal tangents; a vertical tangent needs the denominator = 0.$v3$, practice_bridge = $v3$4.4 and 4.5 (related rates) differentiate the same way with respect to t, so each variable picks up its own rate, such as dx/dt or dy/dt.$v3$, quick_take = null where subject_key='ap_calculus_bc' and status='published' and topic_code='3.2' and md5(concat_ws('|',core_idea,what_students_need_to_understand,how_this_becomes_points,answer_move,common_point_loss,practice_bridge,quick_take)) = '4c41515b043d57fde77671b1d9fe6e96';
get diagnostics n = row_count; if n <> 1 then raise exception 'guard failed for 3.2'; end if; total := total + n;
update app.topic_explainers set core_idea = $v3$- To find (f⁻¹)′(a), work at b = f⁻¹(a), the x-value of f with f(b) = a; evaluate f′ at b, not automatically at a (the inputs b and a coincide only when f(a) = a).
- f⁻¹ means the inverse function, not 1/f.$v3$, what_students_need_to_understand = $v3$The graphs of f and f⁻¹ swap coordinates, so their slopes are reciprocals:

| Graph | Point | Slope there |
| f | (b, a) | f′(b) |
| f⁻¹ | (a, b) | 1/f′(b), when f′(b) ≠ 0 |$v3$, how_this_becomes_points = $v3$1. Find b with f(b) = a (solve, or read it from a given value or table).
2. Find f′(b), from a given value or by differentiating f.
3. Take the reciprocal: (f⁻¹)′(a) = 1/f′(b).$v3$, answer_move = $v3$Full credit: (1) g = f⁻¹ and f(3) = 7, so b = 3 and g(7) = 3. (2) f′(3) = 5 is given. (3) g′(7) = 1/f′(3) = 1/5.$v3$, common_point_loss = $v3$Weak: “g′(7) = 1/f′(7).” It skips step 1: it evaluates f′ at the inverse's input 7 instead of at b = 3, where f(3) = 7.$v3$, practice_bridge = $v3$3.4 uses the same inverse-function idea: each inverse trig derivative is a fixed template that comes from it.$v3$, quick_take = null where subject_key='ap_calculus_bc' and status='published' and topic_code='3.3' and md5(concat_ws('|',core_idea,what_students_need_to_understand,how_this_becomes_points,answer_move,common_point_loss,practice_bridge,quick_take)) = 'd2f3161fd40f817a1097a7c6f3c19f99';
get diagnostics n = row_count; if n <> 1 then raise exception 'guard failed for 3.3'; end if; total := total + n;
update app.topic_explainers set core_idea = $v3$- Derivative of an inverse trig function of u = its template, with u in place of x, × u′.
- arcsec u has its own form: u′/(|u|√(u² − 1)).$v3$, what_students_need_to_understand = $v3$Tell the templates apart by denominator and sign:

| Function | Denominator | Sign |
| arcsin u | √(1 − u²) | + |
| arccos u | √(1 − u²) | − |
| arctan u | 1 + u², no root | + |$v3$, how_this_becomes_points = $v3$1. Name the inverse trig function and write its template with u in place of x.
2. Multiply by u′ when the argument u is not simply x.$v3$, answer_move = $v3$Full credit: (1) f(x) = arctan(3x): template 1/(1 + u²) with u = 3x. (2) u′ = 3, so f′(x) = 3/(1 + (3x)²) = 3/(1 + 9x²).$v3$, common_point_loss = $v3$Weak: “f′(x) = sec²(3x)·3.” It breaks step 1: sec² is the derivative of tan, not the arctan template; only the chain factor 3 from step 2 is right.$v3$, practice_bridge = $v3$6.8 runs these templates backward: 1/(1 + x²) has antiderivative arctan x + C.$v3$, quick_take = null where subject_key='ap_calculus_bc' and status='published' and topic_code='3.4' and md5(concat_ws('|',core_idea,what_students_need_to_understand,how_this_becomes_points,answer_move,common_point_loss,practice_bridge,quick_take)) = '8383a63361d0a7dc9c9aa2990200da15';
get diagnostics n = row_count; if n <> 1 then raise exception 'guard failed for 3.4'; end if; total := total + n;
update app.topic_explainers set core_idea = $v3$- Rules nest: a product can contain a composite factor, a quotient can contain a product, and so on; the outer rule alone does not finish the derivative.
- Answers need not be simplified: an unsimplified but correct derivative is acceptable unless the prompt asks for a simplified form.$v3$, what_students_need_to_understand = $v3$The outer structure picks the first rule:

| Outer structure | Rule to start with |
| Sum or difference | Term by term |
| Product f·g of separate factors | Product rule |
| Quotient f/g | Quotient rule |
| Composition f(g(x)), incl. a power of an expression | Chain rule |
| Implicit relation in x and y (y not isolated) | Implicit differentiation |$v3$, how_this_becomes_points = $v3$1. Name the outer structure and apply its rule.
2. Check each factor or term for its own nested structure and apply that rule too (for example, a chain factor).$v3$, answer_move = $v3$Full credit: (1) h(x) = (3x + 1)⁵ is a composite: outer u⁵, inner u = 3x + 1, so h′(x) = 5(3x + 1)⁴·u′. (2) The inner 3x + 1 is a sum: u′ = 3, so h′(x) = 5(3x + 1)⁴·3 = 15(3x + 1)⁴.$v3$, common_point_loss = $v3$Weak: “Use the product rule, treating (3x + 1) and its 4th power as two factors.” It misses step 1: the outer structure of (3x + 1)⁵ is a power of one expression, so its rule is the chain rule. A product split can work, but only if (3x + 1)⁴ is then differentiated by the chain rule; this answer stops with no derivative.$v3$, practice_bridge = $v3$3.6 differentiates results like this again, so the product and chain rules often reappear one order higher.$v3$, quick_take = null where subject_key='ap_calculus_bc' and status='published' and topic_code='3.5' and md5(concat_ws('|',core_idea,what_students_need_to_understand,how_this_becomes_points,answer_move,common_point_loss,practice_bridge,quick_take)) = '20b201b404a063512837a5732cb79b30';
get diagnostics n = row_count; if n <> 1 then raise exception 'guard failed for 3.5'; end if; total := total + n;
update app.topic_explainers set core_idea = $v3$- Each order differentiates the previous result: f″ = (f′)′, then f‴ = (f″)′.
- Quick check: each order lowers a nonconstant polynomial's degree by one, so f″ of a degree-4 polynomial has degree 2.$v3$, what_students_need_to_understand = $v3$Why the order of work matters for a value such as f″(c):

| Order of work | Result |
| Differentiate to f″, then substitute c | f″(c), correct |
| Substitute c into f′, then differentiate | 0, the derivative of a constant: wrong |$v3$, how_this_becomes_points = $v3$1. Match the quantity asked for to its order: for position s, velocity is s′ and acceleration s″.
2. Differentiate one order at a time, labelling each result.
3. Substitute the value only at that order, and say what the number means.$v3$, answer_move = $v3$Full credit: (1) For s(t) = t³ − 6t² + 9t, acceleration is s″(t). (2) s′(t) = 3t² − 12t + 9, then s″(t) = 6t − 12. (3) s″(2) = 6·2 − 12 = 0: the acceleration at t = 2 is 0 (s′(2) = −3 is the velocity).$v3$, common_point_loss = $v3$Weak: “s′(2) = 3·2² − 12·2 + 9 = −3, so the acceleration is −3.” It breaks step 1: s′ is velocity, so it stops one derivative short of acceleration.$v3$, practice_bridge = $v3$5.6 reads the sign of f″ as concavity; for parametric curves (9.2), d²y/dx² is the t-derivative of dy/dx divided by dx/dt (where dx/dt ≠ 0).$v3$, quick_take = null where subject_key='ap_calculus_bc' and status='published' and topic_code='3.6' and md5(concat_ws('|',core_idea,what_students_need_to_understand,how_this_becomes_points,answer_move,common_point_loss,practice_bridge,quick_take)) = '86f12c3cf0722102fa2e5087fe5a5199';
get diagnostics n = row_count; if n <> 1 then raise exception 'guard failed for 3.6'; end if; total := total + n;
if total <> 6 then raise exception 'expected 6, got %', total; end if;
end
$mig$;
