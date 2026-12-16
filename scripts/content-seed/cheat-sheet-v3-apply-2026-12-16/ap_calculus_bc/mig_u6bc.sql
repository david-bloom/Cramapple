do $mig$
declare n int; total int := 0;
begin
update app.topic_explainers set core_idea = $v3$- ∫ u dv = uv − ∫ v du.
- The answer is finished only when ∫ v du is evaluated and combined with uv, + C.
- Definite form: ∫ from a to b u dv = [uv] from a to b − ∫ from a to b v du.$v3$, what_students_need_to_understand = $v3$Pick u so that ∫ v du is simpler than the original integral:

| Integral | Choice | Remaining ∫ v du |
| ∫ x eˣ dx | u = x, dv = eˣ dx | ∫ eˣ dx: basic |
| ∫ x eˣ dx | u = eˣ, dv = x dx | ∫ (x²/2)eˣ dx: harder |
| ∫ ln x dx | u = ln x, dv = dx | ∫ x · (1/x) dx = ∫ 1 dx |$v3$, how_this_becomes_points = $v3$1. Name u and dv, then find du and v.
2. Write uv − ∫ v du.
3. Evaluate ∫ v du and combine it with uv into one antiderivative, + C (or apply the limits).$v3$, answer_move = $v3$Full credit: ∫ x eˣ dx. (1) u = x, dv = eˣ dx, so du = dx and v = eˣ. (2) x eˣ − ∫ eˣ dx. (3) = x eˣ − eˣ + C.$v3$, common_point_loss = $v3$Weak: for ∫ x eˣ dx, "x eˣ − ∫ eˣ dx, complete because the formula is applied." It skips step 3: the remaining integral is never evaluated.$v3$, practice_bridge = $v3$In 6.13, ∫ from 0 to ∞ x e⁻ˣ dx needs parts inside the limit: lim b→∞ of [−x e⁻ˣ − e⁻ˣ] from 0 to b = 1.$v3$, quick_take = null where subject_key='ap_calculus_bc' and status='published' and topic_code='6.11' and md5(concat_ws('|',core_idea,what_students_need_to_understand,how_this_becomes_points,answer_move,common_point_loss,practice_bridge,quick_take)) = '358f65f45255279abf80914f4bed0837';
get diagnostics n = row_count; if n <> 1 then raise exception 'guard failed for 6.11'; end if; total := total + n;
update app.topic_explainers set core_idea = $v3$- For distinct a ≠ b: (px + q)/((x − a)(x − b)) = A/(x − a) + B/(x − b).
- Clearing denominators gives an identity in x; substituting x = a, then x = b, isolates one constant each time.
- ∫ A/(x − a) dx = A ln|x − a| + C.$v3$, what_students_need_to_understand = $v3$Check the integrand before splitting:

| Integrand | Move |
| distinct linear factors, lower-degree numerator | A/(x − a) + B/(x − b) |
| numerator degree ≥ denominator degree | long division first, then split |
| repeated linear factor, e.g. (x + 2)² | out of scope (CED: linear, nonrepeating factors only) |
| irreducible quadratic factor | out of scope |$v3$, how_this_becomes_points = $v3$1. Check the denominator has distinct linear factors and the numerator a lower degree (divide first if not).
2. Write A/(x − a) + B/(x − b), clear denominators and solve for A and B.
3. Integrate any polynomial quotient, and each fraction term to a logarithm, + C.$v3$, answer_move = $v3$Full credit: (1) (x + 2)² repeats, so the exam-scoped technique does not apply; the in-scope version is ∫ 1/((x − 1)(x + 2)) dx, with distinct factors and a constant numerator. (2) 1 = A(x + 2) + B(x − 1); x = 1 gives A = 1/3, x = −2 gives B = −1/3. (3) (1/3) ln|x − 1| − (1/3) ln|x + 2| + C.$v3$, common_point_loss = $v3$Weak: "1/((x − 1)(x + 2)²) = A/(x − 1) + B/(x + 2), since both factors are linear." It breaks step 1: (x + 2)² is a repeated linear factor, outside this technique's scope.$v3$, practice_bridge = $v3$Separating a logistic equation (7.9), dP/dt = kP(1 − P/K), leads to ∫ K/(P(K − P)) dP, which splits into 1/P + 1/(K − P).$v3$, quick_take = null where subject_key='ap_calculus_bc' and status='published' and topic_code='6.12' and md5(concat_ws('|',core_idea,what_students_need_to_understand,how_this_becomes_points,answer_move,common_point_loss,practice_bridge,quick_take)) = '53d058639bc73235e78c0206feffcf54';
get diagnostics n = row_count; if n <> 1 then raise exception 'guard failed for 6.12'; end if; total := total + n;
update app.topic_explainers set core_idea = $v3$- Infinite bound: ∫ from a to ∞ f(x) dx = lim b→∞ ∫ from a to b f(x) dx.
- Unbounded at an endpoint c: replace c with a variable and take the one-sided limit.
- Unbounded inside [a, b]: split there into two improper integrals; it converges only if both do.
- Converges: the limit is a finite number. Otherwise it diverges.$v3$, what_students_need_to_understand = $v3$The limit decides, not the look of the antiderivative:

| Integral | Proper version | Limit | Result |
| ∫ from 1 to ∞ 1/x² dx | 1 − 1/b | 1 | converges to 1 |
| ∫ from 1 to ∞ 1/x dx | ln b | ∞ | diverges |
| ∫ from −1 to 1 1/x² dx | left half: −1/t − 1 | ∞ as t→0⁻ | diverges (not −2) |$v3$, how_this_becomes_points = $v3$1. Rewrite the integral as a limit of a proper integral, splitting at any interior discontinuity.
2. Evaluate the proper integral, then the limit.
3. Conclude: converges to the finite value, or diverges.$v3$, answer_move = $v3$Full credit: (1) ∫ from 1 to ∞ 1/x² dx = lim b→∞ ∫ from 1 to b 1/x² dx. (2) = lim b→∞ (−1/b + 1) = 0 + 1 = 1. (3) The limit is finite, so the integral converges to 1.$v3$, common_point_loss = $v3$Weak: "∫ from 1 to ∞ 1/x² dx = [−1/x] from 1 to ∞ = 0 − (−1) = 1," plugging in ∞ directly. It skips step 1: no limit is written, so ∞ is treated as a number.$v3$, practice_bridge = $v3$The integral test (10.4) decides whether Σ 1/n² converges from whether ∫ from 1 to ∞ 1/x² dx does.$v3$, quick_take = null where subject_key='ap_calculus_bc' and status='published' and topic_code='6.13' and md5(concat_ws('|',core_idea,what_students_need_to_understand,how_this_becomes_points,answer_move,common_point_loss,practice_bridge,quick_take)) = '5f381b60d7f6496fb3ea6510cae23d72';
get diagnostics n = row_count; if n <> 1 then raise exception 'guard failed for 6.13'; end if; total := total + n;
if total <> 3 then raise exception 'expected 3, got %', total; end if;
end
$mig$;
