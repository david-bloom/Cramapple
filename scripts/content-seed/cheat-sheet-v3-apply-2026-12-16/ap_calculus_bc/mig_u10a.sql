do $mig$
declare n int; total int := 0;
begin
update app.topic_explainers set core_idea = $v3$- Partial sum Sₙ = a₁ + a₂ + … + aₙ.
- Σ aₙ converges when lim n→∞ Sₙ is a finite number (the sum of the series); otherwise it diverges.
- The sequence {aₙ} is the list of terms; the series adds them.$v3$, what_students_need_to_understand = $v3$Two different limits, two different questions:

| Limit | What it decides |
| lim aₙ (terms) | Only divergence: if it is not 0 (or does not exist), Σ aₙ diverges |
| lim Sₙ (partial sums) | Convergence: finite means Σ aₙ converges |
| lim aₙ = 0 | Necessary, not sufficient: Σ 1/n has aₙ → 0 and diverges |$v3$, how_this_becomes_points = $v3$1. Say which object you mean: the terms aₙ or the partial sums Sₙ.
2. Decide convergence from lim Sₙ; use aₙ → 0 only as a necessary condition, never as proof.$v3$, answer_move = $v3$Full credit: (1) aₙ → 0 describes the terms; convergence is about the partial sums Sₙ. (2) No: aₙ → 0 is necessary but not sufficient. Σ aₙ converges only if Sₙ approaches a finite value, and Σ 1/n has terms → 0 yet diverges.$v3$, common_point_loss = $v3$Weak: “Yes, because the terms disappear.” It breaks step 2: it treats aₙ → 0 as proof that the partial sums approach a finite value.$v3$, practice_bridge = $v3$10.2 gives the exact sum of a geometric series; 10.3 to 10.8 test convergence without finding the sum.$v3$, quick_take = null where subject_key='ap_calculus_bc' and status='published' and topic_code='10.1' and md5(concat_ws('|',core_idea,what_students_need_to_understand,how_this_becomes_points,answer_move,common_point_loss,practice_bridge,quick_take)) = '93824ee08dad9cc1df27eb9f992fc227';
get diagnostics n = row_count; if n <> 1 then raise exception 'guard failed for 10.1'; end if; total := total + n;
update app.topic_explainers set core_idea = $v3$- Geometric series: a + ar + ar² + … = Σ from n = 0 to ∞ of arⁿ; a is the first term and r is the constant multiplier from each term to the next.
- If |r| < 1, it converges to a/(1 − r).
- If |r| ≥ 1 (and a ≠ 0), it diverges.$v3$, what_students_need_to_understand = $v3$The starting index changes the first term, not the ratio:

| Series as written | First term a | Ratio r |
| Σ from n = 0 of c·kⁿ | c | k |
| Σ from n = 1 of c·kⁿ | c·k | k |
| t₁ + t₂ + t₃ + … | t₁ | t₂ ÷ t₁ (t₁ ≠ 0) |$v3$, how_this_becomes_points = $v3$1. Read a (the first term) and r (the multiplier from each term to the next).
2. Check |r| < 1; if |r| ≥ 1 (and a ≠ 0), state that the series diverges.
3. If |r| < 1, give the sum a/(1 − r).$v3$, answer_move = $v3$Full credit: For 5 + 5/2 + 5/4 + …: (1) a = 5 and r = (5/2) ÷ 5 = 1/2. (2) |1/2| < 1, so the series converges. (3) Sum = 5/(1 − 1/2) = 10.$v3$, common_point_loss = $v3$Weak: “a = 5 and r = 2 because the denominators double.” It breaks step 1: r multiplies each term to give the next, so r = 1/2; with r = 2, step 2 would wrongly call the series divergent.$v3$, practice_bridge = $v3$The Maclaurin series for 1/(1 − x) (10.14) is this series with a = 1 and r = x, so it converges to 1/(1 − x) only for |x| < 1.$v3$, quick_take = null where subject_key='ap_calculus_bc' and status='published' and topic_code='10.2' and md5(concat_ws('|',core_idea,what_students_need_to_understand,how_this_becomes_points,answer_move,common_point_loss,practice_bridge,quick_take)) = '3f8c44a09bc917339ab40ee3c1093392';
get diagnostics n = row_count; if n <> 1 then raise exception 'guard failed for 10.2'; end if; total := total + n;
update app.topic_explainers set core_idea = $v3$- If lim n→∞ aₙ ≠ 0 or does not exist, Σ aₙ diverges.
- If lim aₙ = 0, the test is inconclusive: it never proves convergence.
- Equivalent form: if Σ aₙ converges, then aₙ → 0.$v3$, what_students_need_to_understand = $v3$| lim aₙ | Conclusion about Σ aₙ |
| A nonzero number | Diverges by the nth-term test |
| Does not exist (for example, aₙ = (−1)ⁿ) | Diverges by the nth-term test |
| 0 | No conclusion: use another assessed test (10.4 to 10.8) |$v3$, how_this_becomes_points = $v3$1. Compute lim n→∞ aₙ of the terms (not of the partial sums).
2. If it is nonzero or does not exist, conclude “Σ aₙ diverges by the nth-term test”; if it is 0, say the test is inconclusive.$v3$, answer_move = $v3$Full credit: (1) The term limit is lim aₙ = 0. (2) The nth-term test proves nothing by itself here; another test (for example integral, comparison or ratio) is needed to decide convergence.$v3$, common_point_loss = $v3$Weak: “lim aₙ = 0, so the nth-term test proves the series converges.” It breaks step 2: a zero term limit gives no conclusion.$v3$, practice_bridge = $v3$At an endpoint of an interval of convergence (10.13), a term limit that is not 0 settles divergence in one line.$v3$, quick_take = null where subject_key='ap_calculus_bc' and status='published' and topic_code='10.3' and md5(concat_ws('|',core_idea,what_students_need_to_understand,how_this_becomes_points,answer_move,common_point_loss,practice_bridge,quick_take)) = 'da7f5eb9fad4fe46161a43573309bdc6';
get diagnostics n = row_count; if n <> 1 then raise exception 'guard failed for 10.3'; end if; total := total + n;
update app.topic_explainers set core_idea = $v3$- If f is positive, continuous and decreasing on [k, ∞) and aₙ = f(n), then Σ from n = k to ∞ of aₙ and ∫ from k to ∞ of f(x) dx both converge or both diverge.
- The integral's value is not the sum of the series.$v3$, what_students_need_to_understand = $v3$Why decreasing matters (rectangles of width 1):

- Heights f(k), f(k + 1), … on the left of each interval lie above the curve, so ∫ from k to ∞ of f ≤ Σ from n = k of aₙ: a divergent integral forces divergence.
- Right-endpoint heights f(k + 1), f(k + 2), … lie below it, so Σ from n = k + 1 of aₙ ≤ ∫ from k to ∞ of f: a convergent integral caps the sum.$v3$, how_this_becomes_points = $v3$1. Check that f, with f(n) = aₙ, is positive, continuous and decreasing on [k, ∞).
2. Evaluate ∫ from k to ∞ of f(x) dx as lim b→∞ of ∫ from k to b.
3. Conclude: the integral converges (diverges), so the series converges (diverges) by the integral test.$v3$, answer_move = $v3$Full credit: (Illustrative series, chosen for this model answer.) Σ from n = 1 to ∞ of 1/(n² + 1). (1) f(x) = 1/(x² + 1) is positive, continuous and decreasing on [1, ∞). (2) lim b→∞ (arctan b − arctan 1) = π/2 − π/4 = π/4. (3) The integral converges, so the series converges by the integral test (its sum is not π/4).$v3$, common_point_loss = $v3$Weak: “The integral looks like the series and converges, so the series converges; the integral automatically decides any series.” It skips step 1: without positive, continuous and decreasing, the conclusion is not justified.$v3$, practice_bridge = $v3$10.5's p-series rule is this test applied to f(x) = 1/xᵖ.$v3$, quick_take = null where subject_key='ap_calculus_bc' and status='published' and topic_code='10.4' and md5(concat_ws('|',core_idea,what_students_need_to_understand,how_this_becomes_points,answer_move,common_point_loss,practice_bridge,quick_take)) = 'c7849a1b02553ab379308cea24baa704';
get diagnostics n = row_count; if n <> 1 then raise exception 'guard failed for 10.4'; end if; total := total + n;
update app.topic_explainers set core_idea = $v3$- p-series Σ from n = 1 to ∞ of 1/nᵖ converges if p > 1 and diverges if p ≤ 1.
- Harmonic series Σ 1/n (p = 1) diverges; the alternating harmonic series Σ (−1)ⁿ⁺¹/n converges (10.7).
- Rewrite powers first: 1/√n = 1/n^(1/2), so p = 1/2.$v3$, what_students_need_to_understand = $v3$Where the threshold p = 1 comes from (integral test, 10.4):

| p | ∫ from 1 to ∞ of x⁻ᵖ dx | Σ 1/nᵖ |
| p > 1 | 1/(p − 1), finite | Converges |
| p = 1 | lim ln b = ∞ | Diverges |
| 0 < p < 1 | lim (b^(1−p) − 1)/(1 − p) = ∞ | Diverges |
| p ≤ 0 | (test does not apply) | Diverges: aₙ ↛ 0 |$v3$, how_this_becomes_points = $v3$1. Rewrite the term: if it is exactly 1/nᵖ, read p; if not, pick the p-series it behaves like for large n.
2. For an exact p-series, compare p with 1; for a harmonic-like series, justify with comparison or limit comparison (10.6).$v3$, answer_move = $v3$Full credit: (1) 3/(n + 1) is not 1/nᵖ, but for large n it behaves like a multiple of 1/n, so compare with Σ 1/n (p = 1). (2) lim n→∞ [3/(n + 1)] ÷ (1/n) = lim 3n/(n + 1) = 3, finite and positive; Σ 1/n diverges, so Σ 3/(n + 1) diverges by the limit comparison test.$v3$, common_point_loss = $v3$Weak: “Σ 3/(n + 1) is exactly the harmonic series, so it diverges.” It breaks step 2: the series is not literally Σ 1/n, so the conclusion needs a comparison, not a name.$v3$, practice_bridge = $v3$p-series are the usual benchmarks Σ bₙ in 10.6's comparison and limit comparison tests.$v3$, quick_take = null where subject_key='ap_calculus_bc' and status='published' and topic_code='10.5' and md5(concat_ws('|',core_idea,what_students_need_to_understand,how_this_becomes_points,answer_move,common_point_loss,practice_bridge,quick_take)) = '69b699f2446d70b3afd1a226ad953568';
get diagnostics n = row_count; if n <> 1 then raise exception 'guard failed for 10.5'; end if; total := total + n;
update app.topic_explainers set core_idea = $v3$- Direct comparison: if 0 ≤ aₙ ≤ bₙ, then Σ bₙ converges ⇒ Σ aₙ converges, and Σ aₙ diverges ⇒ Σ bₙ diverges.
- Limit comparison: if aₙ > 0, bₙ > 0 and lim aₙ/bₙ = L with 0 < L < ∞, both series converge or both diverge.
- Both need positive terms.$v3$, what_students_need_to_understand = $v3$The inequality direction must match the goal:

| Goal | Show | Benchmark Σ bₙ must |
| Σ aₙ converges | 0 ≤ aₙ ≤ bₙ | Converge |
| Σ aₙ diverges | aₙ ≥ bₙ ≥ 0 | Diverge |
| (no conclusion) | aₙ ≤ bₙ, Σ bₙ diverges | (wrong direction) |
| Mixed signs | Apply it to the absolute values | Converge |$v3$, how_this_becomes_points = $v3$1. Check aₙ > 0; for mixed signs, test Σ |aₙ|: convergence gives absolute convergence, but divergence of Σ |aₙ| settles nothing about Σ aₙ.
2. Choose a benchmark Σ bₙ with known behavior (geometric or p-series).
3. Show the inequality in the direction the goal needs, or 0 < lim aₙ/bₙ < ∞, then state the conclusion.$v3$, answer_move = $v3$Full credit: (Illustrative series, chosen for this model answer.) Σ from n = 1 to ∞ of (−1)ⁿ/(n·2ⁿ). (1) Signs alternate, so compare |aₙ| = 1/(n·2ⁿ) > 0. (2) Benchmark Σ (1/2)ⁿ: geometric, |r| = 1/2 < 1, converges. (3) 1/(n·2ⁿ) ≤ (1/2)ⁿ for n ≥ 1, so Σ |aₙ| converges by direct comparison; hence Σ aₙ converges (absolutely).$v3$, common_point_loss = $v3$Weak: “Alternating signs make convergence automatic,” or a comparison applied straight to the signed terms. It skips step 1: comparison tests apply only to positive terms.$v3$, practice_bridge = $v3$When Σ |aₙ| diverges by comparison, 10.7's alternating series test can still show Σ aₙ converges (conditional convergence, 10.9).$v3$, quick_take = null where subject_key='ap_calculus_bc' and status='published' and topic_code='10.6' and md5(concat_ws('|',core_idea,what_students_need_to_understand,how_this_becomes_points,answer_move,common_point_loss,practice_bridge,quick_take)) = 'c6861f0f7308ea44afe5bb2bb34abe4d';
get diagnostics n = row_count; if n <> 1 then raise exception 'guard failed for 10.6'; end if; total := total + n;
update app.topic_explainers set core_idea = $v3$- Σ (−1)ⁿaₙ or Σ (−1)ⁿ⁺¹aₙ with aₙ > 0 converges if aₙ is decreasing (aₙ₊₁ ≤ aₙ) and lim n→∞ aₙ = 0.
- Alternating signs alone prove nothing: both conditions are required.$v3$, what_students_need_to_understand = $v3$| Check | If it fails |
| Signs alternate, aₙ > 0 | The test does not apply |
| aₙ decreasing | The test does not apply (no conclusion from it) |
| lim aₙ = 0 | The series diverges, by the nth-term test (10.3) |$v3$, how_this_becomes_points = $v3$1. Write the series as Σ (−1)ⁿaₙ or Σ (−1)ⁿ⁺¹aₙ with aₙ > 0.
2. Check that aₙ is decreasing and that lim aₙ = 0.
3. Conclude “converges by the alternating series test”, citing the checks; if a check fails, say the test does not apply.$v3$, answer_move = $v3$Full credit: For Σ (−1)ⁿ·n/(n + 1): (1) Signs alternate, with aₙ = n/(n + 1) > 0. (2) lim aₙ = 1 ≠ 0 (and aₙ increases), so the conditions fail. (3) The alternating series test does not apply; the series diverges by the nth-term test, since lim (−1)ⁿn/(n + 1) does not exist.$v3$, common_point_loss = $v3$Weak: “Yes, because the signs alternate.” It skips step 2: the magnitudes aₙ = n/(n + 1) approach 1, not 0.$v3$, practice_bridge = $v3$For a series that passes these checks, 10.10 bounds how far a partial sum is from the sum.$v3$, quick_take = null where subject_key='ap_calculus_bc' and status='published' and topic_code='10.7' and md5(concat_ws('|',core_idea,what_students_need_to_understand,how_this_becomes_points,answer_move,common_point_loss,practice_bridge,quick_take)) = 'bc3c705a55b90a2e3c5d649a35bfbcdc';
get diagnostics n = row_count; if n <> 1 then raise exception 'guard failed for 10.7'; end if; total := total + n;
update app.topic_explainers set core_idea = $v3$- L = lim n→∞ |aₙ₊₁/aₙ| (aₙ ≠ 0).
- L < 1: Σ aₙ converges (absolutely). L > 1 or L = ∞: diverges. L = 1: inconclusive.
- Assessed tests: nth-term, integral, comparison, limit comparison, alternating series and ratio. “Other methods are not assessed on the exam.”$v3$, what_students_need_to_understand = $v3$Why it fits factorials and exponentials:

| aₙ contains | aₙ₊₁/aₙ part |
| n! | (n + 1)!/n! = n + 1 |
| kⁿ | kⁿ⁺¹/kⁿ = k |
| nᵖ only | ((n + 1)/n)ᵖ → 1: inconclusive; use 10.5 or 10.6 |$v3$, how_this_becomes_points = $v3$1. Write |aₙ₊₁/aₙ| and simplify (cancel factorials and powers).
2. Find L = lim n→∞ |aₙ₊₁/aₙ|.
3. Compare L with 1; if L = 1, say the test is inconclusive and use another assessed test.$v3$, answer_move = $v3$Full credit: (Illustrative series, chosen for this model answer.) Σ from n = 1 to ∞ of 1/n². (1) |aₙ₊₁/aₙ| = n²/(n + 1)². (2) L = lim n²/(n + 1)² = 1. (3) L = 1, so the ratio test is inconclusive. Another assessed test is needed: as a p-series with p = 2 > 1, it converges (Σ 1/n also gives L = 1 and diverges).$v3$, common_point_loss = $v3$Weak: “The ratio limit is 1, which is not greater than 1, so the series converges.” It breaks step 3: L = 1 gives no conclusion.$v3$, practice_bridge = $v3$When 10.13's ratio test gives a finite, positive radius, L = 1 at both endpoints, so each endpoint needs another assessed test.$v3$, quick_take = null where subject_key='ap_calculus_bc' and status='published' and topic_code='10.8' and md5(concat_ws('|',core_idea,what_students_need_to_understand,how_this_becomes_points,answer_move,common_point_loss,practice_bridge,quick_take)) = '375ef60eb5e770526197729b2398f72f';
get diagnostics n = row_count; if n <> 1 then raise exception 'guard failed for 10.8'; end if; total := total + n;
if total <> 8 then raise exception 'expected 8, got %', total; end if;
end
$mig$;
