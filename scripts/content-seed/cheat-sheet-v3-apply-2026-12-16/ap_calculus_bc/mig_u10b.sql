do $mig$
declare n int; total int := 0;
begin
update app.topic_explainers set core_idea = $v3$- Absolutely convergent: Σ|aₙ| converges. Then Σaₙ converges too.
- Conditionally convergent: Σaₙ converges but Σ|aₙ| diverges.
- If a series converges absolutely, any regrouping or rearrangement of its terms has the same value.$v3$, what_students_need_to_understand = $v3$Two series, two results, one classification:

| Σ of absolute values | Σaₙ | Classification |
| converges | converges (follows) | absolutely convergent |
| diverges | converges | conditionally convergent |
| diverges | diverges | divergent |$v3$, how_this_becomes_points = $v3$1. Test Σ|aₙ|; its terms are nonnegative, so comparison-type tests apply to it.
2. If Σ|aₙ| diverges, test Σaₙ itself, often with the alternating series test.
3. Classify, citing both results.$v3$, answer_move = $v3$Full credit: (Illustrative series, chosen for this model answer.) For Σ from n = 1 to ∞ of (−1)ⁿ⁺¹/n: (1) Σ|aₙ| = Σ1/n is the harmonic series, which diverges. (2) 1/n decreases to 0, so Σ(−1)ⁿ⁺¹/n converges by the alternating series test. (3) The series converges but not absolutely: conditionally convergent.$v3$, common_point_loss = $v3$Weak: “For conditional convergence, the absolute-value series must converge.” It breaks step 3: a convergent Σ|aₙ| means absolute convergence; conditional needs Σ|aₙ| to diverge while Σaₙ converges.$v3$, practice_bridge = $v3$In 10.13, an endpoint where the series converges only conditionally, such as Σ(−1)ⁿ/n, still belongs in the interval of convergence.$v3$, quick_take = null where subject_key='ap_calculus_bc' and status='published' and topic_code='10.9' and md5(concat_ws('|',core_idea,what_students_need_to_understand,how_this_becomes_points,answer_move,common_point_loss,practice_bridge,quick_take)) = 'a90d8ee9ff23b79da71612a68ff832a0';
get diagnostics n = row_count; if n <> 1 then raise exception 'guard failed for 10.9'; end if; total := total + n;
update app.topic_explainers set core_idea = $v3$- Applies when the terms alternate in sign and their magnitudes decrease to 0.
- If Sₙ is the sum of the first n terms and S the series' value: |S − Sₙ| ≤ |aₙ₊₁|, the magnitude of the first omitted term.
- It bounds the error; it is not necessarily the exact error.$v3$, what_students_need_to_understand = $v3$- Successive partial sums land alternately on either side of S (or on it), and the steps between them never grow.
- So S lies between Sₙ and Sₙ₊₁, and the gap between those two is |aₙ₊₁|.$v3$, how_this_becomes_points = $v3$1. Check that the terms alternate in sign and their magnitudes decrease to 0.
2. Find the first term not included in the partial sum used, and take its magnitude.
3. State that the error is at most that value (≤).$v3$, answer_move = $v3$Full credit: (Illustrative series, chosen for this model answer.) For Σ from n = 1 to ∞ of (−1)ⁿ⁺¹/n², approximated by S₄: (1) The signs alternate and 1/n² decreases to 0. (2) S₄ uses n = 1 to 4, so the first omitted term is the fifth: 1/5² = 0.04. (3) |S − S₄| ≤ 0.04: the error is at most 0.04.$v3$, common_point_loss = $v3$Weak: “With S₄, the bound is the fourth term, because it was the last term used.” It breaks step 2: S₄ includes the fourth term; the first omitted term is the fifth.$v3$, practice_bridge = $v3$When a Taylor series converges to f at the chosen x and its terms there alternate and shrink to 0, this bound can replace 10.12's Lagrange bound.$v3$, quick_take = null where subject_key='ap_calculus_bc' and status='published' and topic_code='10.10' and md5(concat_ws('|',core_idea,what_students_need_to_understand,how_this_becomes_points,answer_move,common_point_loss,practice_bridge,quick_take)) = '4373660b6862f775b353b88c03d217bf';
get diagnostics n = row_count; if n <> 1 then raise exception 'guard failed for 10.10'; end if; total := total + n;
update app.topic_explainers set core_idea = $v3$- Centered at x = a, the coefficient of the nth-degree term is f⁽ⁿ⁾(a)/n!.
- Pₙ(x) = f(a) + f′(a)(x − a) + f″(a)/2! · (x − a)² + … + f⁽ⁿ⁾(a)/n! · (x − a)ⁿ.
- Pₙ matches f and its first n derivatives at a; it is a local approximation, generally most useful near a.$v3$, what_students_need_to_understand = $v3$What the question asks for decides what to write:

| Asked for | Give |
| Degree-n polynomial | every term through (x − a)ⁿ; a zero coefficient drops its term |
| First k nonzero terms | skip zero terms, so the degree can exceed k − 1 |
| Approximate f(x₀) | Pₙ(x₀): put x₀ into each (x − a)ᵏ |$v3$, how_this_becomes_points = $v3$1. Divide each derivative value f⁽ᵏ⁾(a) by k! to get the coefficients.
2. Write each term with a power of (x − a), keeping the center.
3. Substitute the given x into the polynomial for the approximation.$v3$, answer_move = $v3$Full credit: (Illustrative numbers, chosen for this model answer.) f(2) = 3, f′(2) = −1, f″(2) = 4, f‴(2) = 12. (1) Coefficients: 3, −1, 4/2! = 2, 12/3! = 2. (2) P₃(x) = 3 − (x − 2) + 2(x − 2)² + 2(x − 2)³. (3) f(2.1) ≈ P₃(2.1) = 3 − 0.1 + 0.02 + 0.002 = 2.922.$v3$, common_point_loss = $v3$Weak: (Illustrative example.) “Use x because x is the variable: P₃(x) = 3 − x + 2x² + 2x³.” It breaks step 2: centered at x = 2, every term needs a power of (x − 2).$v3$, practice_bridge = $v3$10.12 bounds how far P₃(2.1) can be from f(2.1), using a bound on the next derivative, f⁽⁴⁾, between 2 and 2.1.$v3$, quick_take = null where subject_key='ap_calculus_bc' and status='published' and topic_code='10.11' and md5(concat_ws('|',core_idea,what_students_need_to_understand,how_this_becomes_points,answer_move,common_point_loss,practice_bridge,quick_take)) = '2321cf347e924315efaef35f73088522';
get diagnostics n = row_count; if n <> 1 then raise exception 'guard failed for 10.11'; end if; total := total + n;
update app.topic_explainers set core_idea = $v3$- |f(x) − Pₙ(x)| ≤ M/(n + 1)! · |x − a|ⁿ⁺¹, where M ≥ |f⁽ⁿ⁺¹⁾(z)| for every z between a and x.
- The result is a maximum possible error: the error is at most this value, not necessarily equal to it.$v3$, what_students_need_to_understand = $v3$Everything steps up one from the polynomial's degree:

| Polynomial | M bounds | Divide by | Exponent on the distance from x to a |
| P₁ | f″ | 2! | 2 |
| P₂ | f‴ | 3! | 3 |
| Pₙ | f⁽ⁿ⁺¹⁾ | (n + 1)! | n + 1 |$v3$, how_this_becomes_points = $v3$1. Take the degree n and a bound M on |f⁽ⁿ⁺¹⁾| between the center a and x.
2. Compute M/(n + 1)! · |x − a|ⁿ⁺¹.
3. Conclude |f(x) − Pₙ(x)| ≤ that value: the error is at most it.$v3$, answer_move = $v3$Full credit: For P₂ centered at x = 1, with max |f‴(x)| = 60 for x between 1 and 1.1: (1) n = 2, so use f‴ with M = 60. (2) 60/3! · |1.1 − 1|³ = 10 × 0.001 = 0.01. (3) |f(1.1) − P₂(1.1)| ≤ 0.01: the error is at most 0.01.$v3$, common_point_loss = $v3$Weak: “The error equals 0.01.” It breaks step 3: 0.01 is a maximum, so the conclusion must say the error is at most 0.01 (≤ 0.01).$v3$, practice_bridge = $v3$For eˣ, sin x and cos x this bound shrinks to 0 as n → ∞ at every x, which is why 10.14's Maclaurin series equal those functions everywhere.$v3$, quick_take = null where subject_key='ap_calculus_bc' and status='published' and topic_code='10.12' and md5(concat_ws('|',core_idea,what_students_need_to_understand,how_this_becomes_points,answer_move,common_point_loss,practice_bridge,quick_take)) = '03e25e65168565a7876db829e152c94b';
get diagnostics n = row_count; if n <> 1 then raise exception 'guard failed for 10.12'; end if; total := total + n;
update app.topic_explainers set core_idea = $v3$- Power series centered at a: Σ from n = 0 to ∞ of cₙ(x − a)ⁿ (the CED writes the center as r).
- Radius R: a distance. It gives the open interval a − R < x < a + R.
- Interval of convergence: a set of x-values; when 0 < R < ∞, it is found only after testing both endpoints.$v3$, what_students_need_to_understand = $v3$Ratio test on the whole nth term uₙ: L(x) = lim |uₙ₊₁/uₙ|.

| L(x) | Result |
| 0 for every x | R = ∞: converges for all x |
| k × (distance from x to a), k > 0 | R = 1/k; test both endpoints |
| ∞ for every x ≠ a | R = 0: converges only at x = a |$v3$, how_this_becomes_points = $v3$1. When the ratio-test limit exists, set it < 1 and solve for the open interval, centered at a.
2. For finite R > 0, substitute each endpoint and test that series with an assessed test, naming it.
3. State the interval, including each endpoint where the series converges.$v3$, answer_move = $v3$Full credit: (Illustrative series, chosen for this model answer.) For Σ from n = 1 to ∞ of (x − 4)ⁿ/(n·3ⁿ): (1) |uₙ₊₁/uₙ| = (n/(n + 1))·|x − 4|/3 → |x − 4|/3 < 1, so 1 < x < 7. (2) x = 7: Σ1/n, the harmonic series, diverges by the integral test. x = 1: Σ(−1)ⁿ/n converges by the alternating series test. (3) Interval: 1 ≤ x < 7.$v3$, common_point_loss = $v3$Weak: “Center 4, radius 3, so −3 < x < 3.” It breaks step 1: the interval is centered at 4, so it runs from 4 − 3 to 4 + 3: 1 < x < 7.$v3$, practice_bridge = $v3$A series in 10.14 and 10.15 can represent its function only on its interval of convergence; at x = 8 here the series diverges, so it represents nothing there.$v3$, quick_take = null where subject_key='ap_calculus_bc' and status='published' and topic_code='10.13' and md5(concat_ws('|',core_idea,what_students_need_to_understand,how_this_becomes_points,answer_move,common_point_loss,practice_bridge,quick_take)) = '0d7cfa9ee3d7ba56beeb35a59a847cce';
get diagnostics n = row_count; if n <> 1 then raise exception 'guard failed for 10.13'; end if; total := total + n;
update app.topic_explainers set core_idea = $v3$- Taylor series at a: Σ f⁽ⁿ⁾(a)/n! · (x − a)ⁿ. Maclaurin series: centered at 0.
- eˣ = 1 + x + x²/2! + x³/3! + …, all x
- sin x = x − x³/3! + x⁵/5! − …, all x
- cos x = 1 − x²/2! + x⁴/4! − …, all x
- 1/(1 − x) = 1 + x + x² + …, |x| < 1$v3$, what_students_need_to_understand = $v3$The pattern that keeps signs and factorials right:

| Series | Powers | Signs | Denominator of xⁿ |
| eˣ | all n | all + | n! |
| sin x | odd | alternate, start + | n! |
| cos x | even | alternate, start + | n! |
| 1/(1 − x) | all n | all + | 1 |$v3$, how_this_becomes_points = $v3$1. Write the foundational series, with its signs and factorials, centered at 0.
2. Transform it into the requested function: substitute, multiply, or differentiate or integrate term by term inside the interval of convergence.$v3$, answer_move = $v3$Full credit: (Illustrative function, chosen for this model answer.) Maclaurin series for x sin x: (1) sin x = x − x³/3! + x⁵/5! − …, centered at 0. (2) Multiply each term by x: x sin x = x² − x⁴/3! + x⁶/5! − … = x² − x⁴/6 + x⁶/120 − ….$v3$, common_point_loss = $v3$Weak: “A Maclaurin series can be centered at any value a.” It breaks step 1: a Maclaurin series is centered at 0, so its terms are powers of x; a Taylor series is the broader term for center a.$v3$, practice_bridge = $v3$Read derivatives back from a series with 10.11's coefficient formula: f⁽ⁿ⁾(0) = n! × (coefficient of xⁿ); for x sin x, f⁽⁴⁾(0) = 24 × (−1/6) = −4.$v3$, quick_take = null where subject_key='ap_calculus_bc' and status='published' and topic_code='10.14' and md5(concat_ws('|',core_idea,what_students_need_to_understand,how_this_becomes_points,answer_move,common_point_loss,practice_bridge,quick_take)) = '199911fa4f88f83c4e98277d305e58e9';
get diagnostics n = row_count; if n <> 1 then raise exception 'guard failed for 10.14'; end if; total := total + n;
update app.topic_explainers set core_idea = $v3$- A representation is the series plus the x-values where it equals the function.
- Parent: 1/(1 − u) = Σ from n = 0 to ∞ of uⁿ, valid for |u| < 1.
- Substitute, multiply or integrate/differentiate a known series term by term to build a new one.$v3$, what_students_need_to_understand = $v3$How each operation changes where the series is valid:

| Operation | Radius |
| Substitute u = kxᵐ for x (k ≠ 0, m a positive integer) | from the parent's condition on u |
| Multiply by a nonzero constant or xᵏ (k a positive integer) | unchanged |
| Differentiate or integrate term by term | unchanged; recheck endpoints |$v3$, how_this_becomes_points = $v3$1. Rewrite the function to match a parent series, e.g. 1/(1 − u).
2. Substitute u into each term and simplify.
3. State the interval from the parent's condition on u; after term-by-term differentiation or integration, recheck the endpoints.$v3$, answer_move = $v3$Full credit: (1) 1/(1 + 3x) = 1/(1 − (−3x)), so u = −3x in 1/(1 − u) = Σuⁿ. (2) 1/(1 + 3x) = Σ(−3x)ⁿ = 1 − 3x + 9x² − 27x³ + …. (3) Valid for |−3x| < 1, so −1/3 < x < 1/3.$v3$, common_point_loss = $v3$Weak: “Use x = 3x because the denominator has 3x.” It breaks step 1: 1/(1 + 3x) is not 1/(1 − 3x); matching 1/(1 − u) needs u = −3x.$v3$, practice_bridge = $v3$At a point such as x = 0.1, Σ(−3x)ⁿ alternates with terms shrinking to 0, so 10.10's bound caps the error of a partial sum.$v3$, quick_take = null where subject_key='ap_calculus_bc' and status='published' and topic_code='10.15' and md5(concat_ws('|',core_idea,what_students_need_to_understand,how_this_becomes_points,answer_move,common_point_loss,practice_bridge,quick_take)) = '118ae4a3899123194912a00a7cdc2e32';
get diagnostics n = row_count; if n <> 1 then raise exception 'guard failed for 10.15'; end if; total := total + n;
if total <> 7 then raise exception 'expected 7, got %', total; end if;
end
$mig$;
