do $mig$
declare n int; total int := 0;
begin
update app.topic_explainers set core_idea = $v3$- Average rate of change of f on [a, b]: (f(b) − f(a))/(b − a), which needs two inputs, b ≠ a.
- Instantaneous rate at x = a: the value that average rates over intervals containing a approach as the interval width approaches 0.$v3$, what_students_need_to_understand = $v3$Read the wording before computing:

| Wording | Rate asked for | Tool |
| over [a, b], from a to b | average | one difference quotient, b ≠ a |
| at x = a, at that instant | instantaneous | limit of average rates as the width → 0 |$v3$, how_this_becomes_points = $v3$1. Decide whether the question asks about an interval (two inputs) or one instant.
2. For an interval, divide the change in output by the change in input.
3. For an instant, use the limit of those average rates as the interval width approaches 0; never divide by a zero change.$v3$, answer_move = $v3$Full credit: (1) “At exactly t = 4” is an instant, not an interval. (2) On any interval [a, b] containing 4, the average velocity is (s(b) − s(a))/(b − a). (3) The velocity at t = 4 is the limit of these average velocities as the interval width approaches 0; the speed is its absolute value.$v3$, common_point_loss = $v3$Weak: “Use position divided by time at t = 4.” It breaks step 3: one position reading divided by a time is not a rate at the instant; the instant needs a limit of average velocities.$v3$, practice_bridge = $v3$2.1 and 2.2 name this limit of average rates the derivative, f′(a).$v3$, quick_take = null where subject_key='ap_calculus_ab' and status='published' and topic_code='1.1' and md5(concat_ws('|',core_idea,what_students_need_to_understand,how_this_becomes_points,answer_move,common_point_loss,practice_bridge,quick_take)) = 'cfd1ae341db474c5d49297b68467e105';
get diagnostics n = row_count; if n <> 1 then raise exception 'guard failed for 1.1'; end if; total := total + n;
update app.topic_explainers set core_idea = $v3$- lim x→c f(x) = L reads: as x approaches c, f(x) approaches L.
- Only inputs near c, not c itself, count: f(c) may differ from L or be undefined.
- Not tested: the epsilon-delta definition of a limit is not assessed on the AP Calculus AB or BC Exam.$v3$, what_students_need_to_understand = $v3$| Statement | Claim it makes |
| lim x→2 f(x) = 5 | f(x) is close to 5 for x close to 2, either side, x ≠ 2 |
| lim x→2⁻ f(x) = 5 | the same, using only x < 2 |
| lim x→2⁺ f(x) = 5 | the same, using only x > 2 |
| f(2) = 5 | the output at x = 2 itself |$v3$, how_this_becomes_points = $v3$1. Read each symbol: the input c, the direction (⁻, ⁺ or both sides) and the value L.
2. Write the claim in words about f(x) for x near c, not at c.
3. Say what the statement does not tell you, such as the value f(c).$v3$, answer_move = $v3$Full credit: (1) x approaches 2 from both sides; the limit value is 5. (2) As x gets close to 2, f(x) gets close to 5. (3) This by itself does not tell us f(2).$v3$, common_point_loss = $v3$Weak: “f(2) = 5.” It breaks step 2: it turns a claim about x near 2 into a claim about the output at x = 2.$v3$, practice_bridge = $v3$1.3 and 1.4 read this same claim from a graph and a table, and 1.11 asks when the limit and f(c) are equal.$v3$, quick_take = null where subject_key='ap_calculus_ab' and status='published' and topic_code='1.2' and md5(concat_ws('|',core_idea,what_students_need_to_understand,how_this_becomes_points,answer_move,common_point_loss,practice_bridge,quick_take)) = 'a91174c3d59839b9b209e29288bf6282';
get diagnostics n = row_count; if n <> 1 then raise exception 'guard failed for 1.2'; end if; total := total + n;
update app.topic_explainers set core_idea = $v3$- A filled dot at x = c shows f(c); an open circle marks a height the graph does not take at c.
- The limit is read from the heights the curve approaches as x moves toward c, not from any dot at c.$v3$, what_students_need_to_understand = $v3$| Graph at x = c | Left, right limits | lim x→c f(x) | f(c) |
| Both sides approach an open circle at height L; filled dot at another height | L, L | L | the dot's height |
| Jump: left side heads to L₁, right side to L₂ ≠ L₁ | L₁, L₂ | does not exist | the dot's height, if there is one |$v3$, how_this_becomes_points = $v3$1. Trace the curve toward x = c from the left and state the height it approaches.
2. Do the same from the right.
3. If the heights agree, that is the limit; if not, it does not exist. Only then read f(c) from the dot.$v3$, answer_move = $v3$Full credit: (1) From the left, the graph approaches y = 4. (2) From the right, it also approaches y = 4. (3) Both sides agree, so lim x→3 f(x) = 4; the filled point gives f(3) = 1, which is not the limit.$v3$, common_point_loss = $v3$Weak: “The limit is 1 because the filled point is at y = 1.” It skips steps 1 and 2: it reads f(3) from the dot instead of tracing the curve toward x = 3.$v3$, practice_bridge = $v3$1.10 classifies the hole and the jump read here as removable and jump discontinuities.$v3$, quick_take = null where subject_key='ap_calculus_ab' and status='published' and topic_code='1.3' and md5(concat_ws('|',core_idea,what_students_need_to_understand,how_this_becomes_points,answer_move,common_point_loss,practice_bridge,quick_take)) = 'a0e4bb64a2e87993dcfc37d5f9bb84d3';
get diagnostics n = row_count; if n <> 1 then raise exception 'guard failed for 1.3'; end if; total := total + n;
update app.topic_explainers set core_idea = $v3$- Use x-values on both sides of c and close to c; the limit estimate is the value f(x) trends toward, not any one entry.
- A table is evidence, not proof: state the estimate as what the limit appears to be.$v3$, what_students_need_to_understand = $v3$| Table near x = c | Supported claim |
| Both sides trend toward the same value L | the limit appears to be L |
| The two sides trend toward different values | the two-sided limit appears not to exist |
| Values from one side only | an estimate of that one-sided limit only |$v3$, how_this_becomes_points = $v3$1. Read the entries from the left of c toward c, then from the right of c toward c.
2. State the value each side approaches.
3. If both sides agree, state that value as the estimate the table supports.$v3$, answer_move = $v3$Full credit: (Illustrative x-values, chosen for this model answer: x = 1.9, 1.99, 2.01, 2.1.) (1) Left of 2: 4.9, 4.99; right of 2: 5.01, 5.1. (2) The left values rise toward 5 and the right values fall toward 5. (3) The limit appears to be 5.$v3$, common_point_loss = $v3$Weak: “The limit is 5.1 because that is in the table.” It skips steps 1 and 2: it picks one entry instead of following the trend from both sides.$v3$, practice_bridge = $v3$2.3 reads tables again, this time estimating a derivative at a point from difference quotients of nearby values.$v3$, quick_take = null where subject_key='ap_calculus_ab' and status='published' and topic_code='1.4' and md5(concat_ws('|',core_idea,what_students_need_to_understand,how_this_becomes_points,answer_move,common_point_loss,practice_bridge,quick_take)) = '2480fc0b7e143218ace08e4f1db0b1a9';
get diagnostics n = row_count; if n <> 1 then raise exception 'guard failed for 1.4'; end if; total := total + n;
update app.topic_explainers set core_idea = $v3$If lim x→c f(x) = A and lim x→c g(x) = B, both real numbers:

- lim(f ± g) = A ± B; lim(kf) = kA for a constant k; lim(fg) = AB.
- lim(f/g) = A/B, provided B ≠ 0.
- lim f(g(x)) = f(B) when f is continuous at B.$v3$, what_students_need_to_understand = $v3$Quotients, sorted by the two limits:

| lim f, lim g at c | lim f/g |
| A, B with B ≠ 0 | A/B |
| 0, 0 | not decided yet: rewrite first (1.6) |
| A ≠ 0, 0 | not a real number: unbounded or does not exist |$v3$, how_this_becomes_points = $v3$1. Split the expression along its operations (sum, constant multiple, product, quotient, composite).
2. Check that each part's limit exists; for a quotient, that the denominator's limit is not 0; for a composite, that the outer function is continuous at the inner limit.
3. Substitute the known limits and compute.$v3$, answer_move = $v3$Full credit: (1) lim(f(x) + 4g(x)) = lim f(x) + 4 lim g(x), by the sum and constant multiple properties. (2) Both limits exist: 3 and 2. (3) 3 + 4(2) = 11.$v3$, common_point_loss = $v3$Weak: “It is 7.” It skips step 1: a bare number with no property setup, and it is wrong (the limit is 11).$v3$, practice_bridge = $v3$2.6's sum and constant multiple rules for derivatives rest on these same limit properties.$v3$, quick_take = null where subject_key='ap_calculus_ab' and status='published' and topic_code='1.5' and md5(concat_ws('|',core_idea,what_students_need_to_understand,how_this_becomes_points,answer_move,common_point_loss,practice_bridge,quick_take)) = 'a269466cbbd0c4bb26ab50287eddb882';
get diagnostics n = row_count; if n <> 1 then raise exception 'guard failed for 1.5'; end if; total := total + n;
update app.topic_explainers set core_idea = $v3$- Direct substitution giving 0/0 does not mean the limit is undefined: the limit is not yet decided.
- Cancel only common factors, never terms that are added or subtracted.$v3$, what_students_need_to_understand = $v3$Why the rewrite is legal:

- If g(x) = f(x) for every x near c except c itself, then lim x→c f(x) = lim x→c g(x), because a limit never uses x = c.
- The rewrite changes the form, not the limit; f(c) can still be undefined (a hole in the graph).$v3$, how_this_becomes_points = $v3$1. Substitute; if it gives 0/0, the limit is not yet determined.
2. Rewrite to a form equal to f(x) for x ≠ c: factor and cancel, multiply by a conjugate, or use a trig identity.
3. Substitute if the rewritten form is continuous at c (as a polynomial is); otherwise keep analyzing.$v3$, answer_move = $v3$Full credit: (1) At x = 3: (9 − 9)/(3 − 3) = 0/0. (2) (x² − 9)/(x − 3) = (x − 3)(x + 3)/(x − 3) = x + 3 for x ≠ 3. (3) lim x→3 (x + 3) = 6.$v3$, common_point_loss = $v3$Weak: “It is undefined because plugging in 3 gives 0/0.” It stops at step 1: 0/0 calls for a rewrite; it does not show that the limit fails to exist.$v3$, practice_bridge = $v3$2.2's difference quotients give 0/0 at h = 0, and algebraic rewrites like this one often evaluate those limits.$v3$, quick_take = null where subject_key='ap_calculus_ab' and status='published' and topic_code='1.6' and md5(concat_ws('|',core_idea,what_students_need_to_understand,how_this_becomes_points,answer_move,common_point_loss,practice_bridge,quick_take)) = 'b4cff4469e21b225630a8b1e5e64f63a';
get diagnostics n = row_count; if n <> 1 then raise exception 'guard failed for 1.6'; end if; total := total + n;
update app.topic_explainers set core_idea = $v3$- The method is decided by the form found when c is substituted and by the representation given (graph, table or expression), not by habit.
- In Unit 1, a 0/0 form calls first for algebra (factoring, a common factor, a conjugate) or the squeeze theorem; L’Hospital’s Rule comes in 4.7.$v3$, what_students_need_to_understand = $v3$| Cue at x = c | Method |
| Polynomial, or rational with denominator ≠ 0 at c | substitute (1.5) |
| 0/0, polynomials | factor, cancel the common factor |
| 0/0 with a radical sum or difference | multiply by the conjugate |
| Bounded trig factor times something → 0 | squeeze theorem |
| Nonzero number over 0 | no real limit; check each side's sign |$v3$, how_this_becomes_points = $v3$1. Note the function type, substitute c and classify the result: a real number, 0/0, or a nonzero number over 0.
2. Match the form to its method in the table, and name that method before calculating.$v3$, answer_move = $v3$Full credit: (1) Substitution gives 0/0 in a rational expression. (2) That form calls first for algebraic simplification: factor and cancel a common factor, or multiply by a conjugate if a radical sum or difference is present.$v3$, common_point_loss = $v3$Weak: “Use L’Hospital’s Rule.” It skips step 2: it reaches for a familiar later rule instead of matching the rational 0/0 form to a Unit 1 rewrite.$v3$, practice_bridge = $v3$4.7 adds L’Hospital’s Rule to this menu for 0/0 and ∞/∞ forms.$v3$, quick_take = null where subject_key='ap_calculus_ab' and status='published' and topic_code='1.7' and md5(concat_ws('|',core_idea,what_students_need_to_understand,how_this_becomes_points,answer_move,common_point_loss,practice_bridge,quick_take)) = 'a1760e8faae49f5559e99a6f4cf909f0';
get diagnostics n = row_count; if n <> 1 then raise exception 'guard failed for 1.7'; end if; total := total + n;
update app.topic_explainers set core_idea = $v3$- If g(x) ≤ f(x) ≤ h(x) for all x near c (x = c may be left out) and lim x→c g(x) = lim x→c h(x) = L, then lim x→c f(x) = L.
- Bounds often come from −1 ≤ sin u ≤ 1 or −1 ≤ cos u ≤ 1, multiplied through by a factor that is ≥ 0.$v3$, what_students_need_to_understand = $v3$Both conditions carry the proof:

| Condition | If it fails |
| g(x) ≤ f(x) ≤ h(x) for all x near c | f is not trapped; no conclusion |
| lim g = lim h at c | f can sit anywhere between two different limits; no conclusion |$v3$, how_this_becomes_points = $v3$1. Write the bounds g(x) ≤ f(x) ≤ h(x) and say where they hold (near c).
2. Find lim g and lim h at c and show they are equal.
3. Conclude lim f = L, naming the squeeze theorem.$v3$, answer_move = $v3$Full credit: (1) −x² ≤ h(x) ≤ x² near x = 0. (2) lim x→0 (−x²) = 0 and lim x→0 x² = 0. (3) h(x) is trapped between them, so by the squeeze theorem lim x→0 h(x) = 0.$v3$, common_point_loss = $v3$Weak: “The limit is 0 by the squeeze theorem.” It skips steps 1 and 2: the theorem is named, but the bounds and the matching outer limits are never shown.$v3$, practice_bridge = $v3$The squeeze limits in Reference (sin x/x → 1 and (1 − cos x)/x → 0 as x → 0) are the limits behind the derivatives of sin x and cos x in 2.7.$v3$, quick_take = null where subject_key='ap_calculus_ab' and status='published' and topic_code='1.8' and md5(concat_ws('|',core_idea,what_students_need_to_understand,how_this_becomes_points,answer_move,common_point_loss,practice_bridge,quick_take)) = 'beac496807429b865476d9aa4f75fc50';
get diagnostics n = row_count; if n <> 1 then raise exception 'guard failed for 1.8'; end if; total := total + n;
if total <> 8 then raise exception 'expected 8, got %', total; end if;
end
$mig$;
