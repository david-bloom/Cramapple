do $mig$
declare n int; total int := 0;
begin
update app.topic_explainers set core_idea = $v3$- Average rate of change of f on [a, b]: (f(b) − f(a))/(b − a), which needs two inputs, b ≠ a.
- Instantaneous rate at x = a: the value that average rates over intervals containing a approach as the interval width approaches 0.$v3$, what_students_need_to_understand = $v3$Read the wording before computing:

| Wording | Rate asked for | Tool |
| over [a, b], from a to b | average | one difference quotient, b ≠ a |
| at x = a, at that instant | instantaneous | limit of average rates as the width → 0 |$v3$, how_this_becomes_points = $v3$1. Decide whether the question asks about an interval (two inputs) or one instant.
2. For an interval, divide the change in output by the change in input.
3. For an instant, use the limit of those average rates as the interval width approaches 0; never divide by a zero change.$v3$, answer_move = $v3$Full credit: (1) “Exactly t = 5” is an instant, not an interval. (2) With volume V(t), the average rate on an interval [a, b] containing 5 is (V(b) − V(a))/(b − a). (3) The instantaneous rate at t = 5 is the value these average rates approach as the interval width approaches 0, not a quotient at a single instant.$v3$, common_point_loss = $v3$Weak: “Divide the volume change by zero seconds at t = 5.” It breaks step 3: an interval of zero width gives no quotient; the instant needs the limit of average rates.$v3$, practice_bridge = $v3$2.1 and 2.2 name this limit of average rates the derivative, f′(a).$v3$, quick_take = null where subject_key='ap_calculus_bc' and status='published' and topic_code='1.1' and md5(concat_ws('|',core_idea,what_students_need_to_understand,how_this_becomes_points,answer_move,common_point_loss,practice_bridge,quick_take)) = '8c22f009a5e604c369c93d7eea6a874a';
get diagnostics n = row_count; if n <> 1 then raise exception 'guard failed for 1.1'; end if; total := total + n;
update app.topic_explainers set core_idea = $v3$- lim x→c f(x) = L reads: as x approaches c, f(x) approaches L.
- Only inputs near c, not c itself, count: f(c) may differ from L or be undefined.
- Not tested: the epsilon-delta definition of a limit is not assessed on the AP Calculus AB or BC Exam.$v3$, what_students_need_to_understand = $v3$| Statement | Claim it makes |
| lim x→2 f(x) = 5 | f(x) is close to 5 for x close to 2, either side, x ≠ 2 |
| lim x→2⁻ f(x) = 5 | the same, using only x < 2 |
| lim x→2⁺ f(x) = 5 | the same, using only x > 2 |
| f(2) = 5 | the output at x = 2 itself |$v3$, how_this_becomes_points = $v3$1. Read each symbol: the input c, the direction (⁻, ⁺ or both sides) and the value L.
2. Write the claim in words about f(x) for x near c, not at c.
3. Support it with that notation and approach language; an epsilon-delta proof is not an expected method.$v3$, answer_move = $v3$Full credit: (1) lim x→3 (2x + 1) = 7: input 3, both sides, value 7. (2) As x approaches 3, 2x + 1 approaches 7. (3) No: that statement in limit notation and approach language is what is expected; the epsilon-delta definition is not assessed on this exam.$v3$, common_point_loss = $v3$Weak: “Yes, an epsilon-delta proof is the most rigorous way.” It breaks step 3: it reaches for a proof the exam does not assess in place of the notation-and-approach statement.$v3$, practice_bridge = $v3$1.3 and 1.4 read this same claim from a graph and a table, and 1.11 asks when the limit and f(c) are equal.$v3$, quick_take = null where subject_key='ap_calculus_bc' and status='published' and topic_code='1.2' and md5(concat_ws('|',core_idea,what_students_need_to_understand,how_this_becomes_points,answer_move,common_point_loss,practice_bridge,quick_take)) = 'd7cd03bddb9e2ab3ff6c450d282327c1';
get diagnostics n = row_count; if n <> 1 then raise exception 'guard failed for 1.2'; end if; total := total + n;
update app.topic_explainers set core_idea = $v3$- A filled dot at x = c shows f(c); an open circle marks a height the graph does not take at c.
- The limit is read from the heights the curve approaches as x moves toward c, not from any dot at c.$v3$, what_students_need_to_understand = $v3$| Graph at x = c | Left, right limits | lim x→c f(x) | f(c) |
| Both sides approach an open circle at height L; filled dot at another height | L, L | L | the dot's height |
| Jump: left side heads to L₁, right side to L₂ ≠ L₁ | L₁, L₂ | does not exist | the dot's height, if there is one |$v3$, how_this_becomes_points = $v3$1. Trace the curve toward x = c from the left and state the height it approaches.
2. Do the same from the right.
3. If the heights agree, that is the limit; if not, it does not exist. Only then read f(c) from the dot.$v3$, answer_move = $v3$Full credit: (1) From the left, the graph approaches y = 2. (2) From the right, it approaches y = 6. (3) 2 ≠ 6, so lim x→5 f(x) does not exist. The open circle at (5, 2) is a height the graph does not take at x = 5, so it gives neither the limit nor f(5).$v3$, common_point_loss = $v3$Weak: “Yes, the limit is 2, matching the open circle.” It skips steps 2 and 3: it reads the circle's height and never traces the right side, which approaches 6.$v3$, practice_bridge = $v3$1.10 classifies the hole and the jump read here as removable and jump discontinuities.$v3$, quick_take = null where subject_key='ap_calculus_bc' and status='published' and topic_code='1.3' and md5(concat_ws('|',core_idea,what_students_need_to_understand,how_this_becomes_points,answer_move,common_point_loss,practice_bridge,quick_take)) = '96995ff8bea8379eefb501fa62aabb28';
get diagnostics n = row_count; if n <> 1 then raise exception 'guard failed for 1.3'; end if; total := total + n;
update app.topic_explainers set core_idea = $v3$- Use x-values on both sides of c and close to c; the limit estimate is the value f(x) trends toward, not any one entry.
- A table is evidence, not proof: state the estimate as what the limit appears to be.$v3$, what_students_need_to_understand = $v3$| Table near x = c | Supported claim |
| Both sides trend toward the same value L | the limit appears to be L |
| The two sides trend toward different values | the two-sided limit appears not to exist |
| Values from one side only | an estimate of that one-sided limit only |$v3$, how_this_becomes_points = $v3$1. Read the entries from the left of c toward c, then from the right of c toward c.
2. State the value each side approaches.
3. If both sides agree, state that value as the estimate the table supports.$v3$, answer_move = $v3$Full credit: (1) Left of 2: f(1.9) = 5.98, f(1.99) = 5.998; right of 2: f(2.01) = 6.002, f(2.1) = 6.02. (2) The left values rise toward 6 and the right values fall toward 6. (3) The limit appears to be 6.$v3$, common_point_loss = $v3$Weak: “The limit is 6.002, since that is the entry closest to x = 2.” It skips steps 1 and 2: it picks one entry instead of following the trend from both sides.$v3$, practice_bridge = $v3$2.3 reads tables again, this time estimating a derivative at a point from difference quotients of nearby values.$v3$, quick_take = null where subject_key='ap_calculus_bc' and status='published' and topic_code='1.4' and md5(concat_ws('|',core_idea,what_students_need_to_understand,how_this_becomes_points,answer_move,common_point_loss,practice_bridge,quick_take)) = '88df5963e984065e92204568579961b3';
get diagnostics n = row_count; if n <> 1 then raise exception 'guard failed for 1.4'; end if; total := total + n;
update app.topic_explainers set core_idea = $v3$If lim x→c f(x) = A and lim x→c g(x) = B, both real numbers:

- lim(f ± g) = A ± B; lim(kf) = kA for a constant k; lim(fg) = AB.
- lim(f/g) = A/B, provided B ≠ 0.
- lim f(g(x)) = f(B) when f is continuous at B.$v3$, what_students_need_to_understand = $v3$Quotients, sorted by the two limits:

| lim f, lim g at c | lim f/g |
| A, B with B ≠ 0 | A/B |
| 0, 0 | not decided yet: rewrite first (1.6) |
| A ≠ 0, 0 | not a real number: unbounded or does not exist |$v3$, how_this_becomes_points = $v3$1. Split it into sums, multiples, products, quotients and composites.
2. Check that each part's limit exists; for a quotient, the denominator's limit ≠ 0; for a composite, the outer function is continuous at the inner limit.
3. Substitute and compute only if all checks pass; otherwise the property gives no value.$v3$, answer_move = $v3$Full credit: (1) f(x)/g(x) is a quotient. (2) lim x→2 f(x) = 5 exists, but lim x→2 g(x) = 0, so the quotient property's condition fails. (3) The property gives no value. f/g has no finite limit at 2; whether it is ∞, −∞ or neither depends on g near x = 2, which needs more information.$v3$, common_point_loss = $v3$Weak: “Correct: the quotient property gives 5/0.” It skips step 2: it never checks that the denominator's limit is nonzero, and 5/0 is not a limit value.$v3$, practice_bridge = $v3$2.6's sum and constant multiple rules for derivatives rest on these same limit properties.$v3$, quick_take = null where subject_key='ap_calculus_bc' and status='published' and topic_code='1.5' and md5(concat_ws('|',core_idea,what_students_need_to_understand,how_this_becomes_points,answer_move,common_point_loss,practice_bridge,quick_take)) = 'ffd431c0f74461d93cf52f3c36eed7ac';
get diagnostics n = row_count; if n <> 1 then raise exception 'guard failed for 1.5'; end if; total := total + n;
update app.topic_explainers set core_idea = $v3$- Direct substitution giving 0/0 does not mean the limit is undefined: the limit is not yet decided.
- Cancel only common factors, never terms that are added or subtracted.$v3$, what_students_need_to_understand = $v3$Why the rewrite is legal:

- If g(x) = f(x) for every x near c except c itself, then lim x→c f(x) = lim x→c g(x), because a limit never uses x = c.
- The rewrite changes the form, not the limit; f(c) can still be undefined (a hole in the graph).$v3$, how_this_becomes_points = $v3$1. Substitute; if it gives 0/0, the limit is not yet determined.
2. Rewrite to a form equal to f(x) for x ≠ c: factor and cancel, multiply by a conjugate, or use a trig identity.
3. Substitute if the rewritten form is continuous at c (as a polynomial is); otherwise keep analyzing.$v3$, answer_move = $v3$Full credit: (1) At x = 3: (9 − 9)/(3 − 3) = 0/0. (2) (x² − 9)/(x − 3) = (x − 3)(x + 3)/(x − 3) = x + 3 for x ≠ 3. (3) x + 3 is a polynomial, so lim x→3 (x + 3) = 3 + 3 = 6.$v3$, common_point_loss = $v3$Weak: “Substituting x = 3 gives 0/0, so the limit does not exist.” It stops at step 1: 0/0 calls for a rewrite; it does not show that the limit fails to exist.$v3$, practice_bridge = $v3$2.2's difference quotients give 0/0 at h = 0, and algebraic rewrites like this one often evaluate those limits.$v3$, quick_take = null where subject_key='ap_calculus_bc' and status='published' and topic_code='1.6' and md5(concat_ws('|',core_idea,what_students_need_to_understand,how_this_becomes_points,answer_move,common_point_loss,practice_bridge,quick_take)) = 'e65d7df63e7483df59b9e54e7895dfcb';
get diagnostics n = row_count; if n <> 1 then raise exception 'guard failed for 1.6'; end if; total := total + n;
update app.topic_explainers set core_idea = $v3$- The method is decided by the form found when c is substituted and by the representation given (graph, table or expression), not by habit.
- In Unit 1, a 0/0 form calls for algebra (factoring, a conjugate), one-sided limits (absolute value, piecewise) or the squeeze theorem; L’Hospital’s Rule comes in 4.7.$v3$, what_students_need_to_understand = $v3$| Cue at x = c | Method |
| Polynomial; rational with denominator ≠ 0 | substitute (1.5) |
| 0/0, polynomials | factor, cancel |
| 0/0, radical sum or difference | conjugate |
| Absolute value or piecewise switch at c | one-sided limits |
| Bounded trig factor × something → 0 | squeeze theorem |
| Nonzero number over 0 | no real limit; check each side |$v3$, how_this_becomes_points = $v3$1. Note the function type, substitute c and classify the result: a real number, 0/0, a nonzero number over 0, or undefined another way (as in x² sin(1/x)).
2. Match the form to its method in the table, and name that method before calculating.
3. Carry out the method and state the limit, or that it does not exist.$v3$, answer_move = $v3$Full credit: (1) |x|/x contains an absolute value, and x = 0 gives 0/0. (2) The absolute value switches rule at 0, so use one-sided limits. (3) For x < 0, |x|/x = −1; for x > 0, it is 1. The left-hand limit −1 and the right-hand limit 1 disagree, so lim x→0 |x|/x does not exist.$v3$, common_point_loss = $v3$Weak: “Direct substitution: plug in 0 to get 0/0, and simplify.” It skips step 2: it treats 0/0 as a cue for algebra and misses the absolute value cue, which calls for one-sided limits.$v3$, practice_bridge = $v3$4.7 adds L’Hospital’s Rule to this menu for 0/0 and ∞/∞ forms.$v3$, quick_take = null where subject_key='ap_calculus_bc' and status='published' and topic_code='1.7' and md5(concat_ws('|',core_idea,what_students_need_to_understand,how_this_becomes_points,answer_move,common_point_loss,practice_bridge,quick_take)) = '69a13d2bc0a45d139ec36ece0ebd965e';
get diagnostics n = row_count; if n <> 1 then raise exception 'guard failed for 1.7'; end if; total := total + n;
update app.topic_explainers set core_idea = $v3$- If g(x) ≤ f(x) ≤ h(x) for all x near c (x = c may be left out) and lim x→c g(x) = lim x→c h(x) = L, then lim x→c f(x) = L.
- Bounds often come from −1 ≤ sin u ≤ 1 or −1 ≤ cos u ≤ 1, multiplied through by a factor that is ≥ 0.$v3$, what_students_need_to_understand = $v3$Both conditions carry the proof:

| Condition | If it fails |
| g(x) ≤ f(x) ≤ h(x) for all x near c | f is not trapped; no conclusion |
| lim g = lim h at c | f can sit anywhere between two different limits; no conclusion |$v3$, how_this_becomes_points = $v3$1. Write the bounds g(x) ≤ f(x) ≤ h(x) and say where they hold (near c).
2. Find lim g and lim h at c and show they are equal.
3. Conclude lim f = L, naming the squeeze theorem.$v3$, answer_move = $v3$Full credit: (1) −x² ≤ f(x) ≤ x² for all x, so near x = 0. (2) lim x→0 (−x²) = 0 and lim x→0 x² = 0: the outer limits match. (3) f(x) is trapped between them, so by the squeeze theorem lim x→0 f(x) = 0.$v3$, common_point_loss = $v3$Weak: “By the squeeze theorem, the limit is 0.” It skips steps 1 and 2: the theorem is named, but the bounds and the matching outer limits are never shown.$v3$, practice_bridge = $v3$2.7's derivatives of sin x and cos x rest on two squeeze-theorem limits as x → 0: sin x/x → 1 and (1 − cos x)/x → 0.$v3$, quick_take = null where subject_key='ap_calculus_bc' and status='published' and topic_code='1.8' and md5(concat_ws('|',core_idea,what_students_need_to_understand,how_this_becomes_points,answer_move,common_point_loss,practice_bridge,quick_take)) = '99e087a9364ab9547bf3df9eb36e7065';
get diagnostics n = row_count; if n <> 1 then raise exception 'guard failed for 1.8'; end if; total := total + n;
if total <> 8 then raise exception 'expected 8, got %', total; end if;
end
$mig$;
