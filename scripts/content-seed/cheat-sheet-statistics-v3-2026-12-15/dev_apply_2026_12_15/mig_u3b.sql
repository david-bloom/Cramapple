do $mig$
declare n int; total int := 0;
begin
update app.topic_explainers set core_idea = $v3$- p̂₁ − p̂₂ is centered on p₁ − p₂.
- Independent samples: its variance is the sum of the two samples' variances, never their difference.
- Approximately normal only when both samples pass large counts, each checked on its own.$v3$, what_students_need_to_understand = $v3$Every condition is checked once per sample:

| Condition | Sample 1 | Sample 2 |
| Random | random sample or random assignment | the same, independent of sample 1 |
| 10% (without replacement) | n₁ ≤ 10% of N₁ | n₂ ≤ 10% of N₂ |
| Large counts | n₁p₁ ≥ 10 and n₁(1 − p₁) ≥ 10 | n₂p₂ ≥ 10 and n₂(1 − p₂) ≥ 10 |$v3$, how_this_becomes_points = $v3$1. State the center p₁ − p₂ and the SD √(p₁(1 − p₁)/n₁ + p₂(1 − p₂)/n₂).
2. Check random, and 10% when sampling without replacement, for each sample.
3. Compute all four large-counts values; call the shape approximately normal only if every one is at least 10.$v3$, answer_move = $v3$Full credit: (1) Center 0.40 − 0.15 = 0.25; SD = √(0.40(0.60)/50 + 0.15(0.85)/40) ≈ 0.089. (2) The question gives no design or population sizes, so random sampling and the 10% condition must be stated as assumptions for each sample. (3) n₁p₁ = 50(0.40) = 20, n₁(1 − p₁) = 30, n₂p₂ = 40(0.15) = 6, n₂(1 − p₂) = 34. Since 6 < 10, the condition fails: the sampling distribution of p̂₁ − p̂₂ cannot be treated as approximately normal.$v3$, common_point_loss = $v3$Weak: “n₁p₁ = 20 and n₁(1 − p₁) = 30 are both at least 10, so the large-counts condition is satisfied.” It breaks step 3: sample 2's two values were never computed.$v3$, practice_bridge = $v3$3.10 turns this SD into the interval's SE by putting each sample's own p̂ in place of p; 3.13's test uses the pooled p̂c instead.$v3$, quick_take = null where subject_key='ap_statistics' and status='published' and topic_code='3.9' and md5(concat_ws('|',core_idea,what_students_need_to_understand,how_this_becomes_points,answer_move,common_point_loss,practice_bridge,quick_take)) = '13d5f118beff7e8d6e81d8bb27c38239';
get diagnostics n = row_count; if n <> 1 then raise exception 'guard failed for 3.9'; end if; total := total + n;
update app.topic_explainers set core_idea = $v3$- The interval's SE and its large-counts check both use each sample's own p̂, never a pooled proportion.
- Pooling assumes p₁ = p₂, the claim a significance test evaluates; a confidence interval makes no such assumption.$v3$, what_students_need_to_understand = $v3$Which proportion goes where:

| Piece | Interval (3.10) | Test (3.12 to 3.13) |
| Assumes p₁ = p₂? | No | Yes, under H₀ |
| SE built from | p̂₁ and p̂₂ separately | the pooled p̂c |
| Large counts uses | n₁p̂₁, n₁(1 − p̂₁), n₂p̂₂, n₂(1 − p̂₂) | n₁p̂c, n₁(1 − p̂c), n₂p̂c, n₂(1 − p̂c) |$v3$, how_this_becomes_points = $v3$1. Check random and 10% (if sampling without replacement) for both samples, then check large counts and compute SE = √(p̂₁(1 − p̂₁)/n₁ + p̂₂(1 − p̂₂)/n₂), each with its own p̂.
2. Compute (p̂₁ − p̂₂) ± z*·SE.
3. Interpret: C% confident the interval captures p₁ − p₂, naming both populations in context.$v3$, answer_move = $v3$Full credit: (1) Assuming independent random samples, each under 10% of its population: counts 80(0.45) = 36, 80(0.55) = 44, 100(0.30) = 30, 100(0.70) = 70, all ≥ 10; SE = √(0.45(0.55)/80 + 0.30(0.70)/100) ≈ 0.072. (2) (0.45 − 0.30) ± 1.96(0.072) ≈ 0.15 ± 0.141, or (0.009, 0.291). (3) We are 95% confident the interval from 0.009 to 0.291 captures p₁ − p₂ (the question gives no context; a real answer names both populations and the response here).$v3$, common_point_loss = $v3$Weak: “Pool first: p̂c = (36 + 30)/180 ≈ 0.367, then use p̂c in the SE.” It breaks step 1: the pooled SE belongs to the test; the interval uses each sample's own p̂.$v3$, practice_bridge = $v3$3.11 decides a claim of difference from whether this interval contains 0.$v3$, quick_take = null where subject_key='ap_statistics' and status='published' and topic_code='3.10' and md5(concat_ws('|',core_idea,what_students_need_to_understand,how_this_becomes_points,answer_move,common_point_loss,practice_bridge,quick_take)) = 'c0de933101fcc29e6e3f2eb70ed226bf';
get diagnostics n = row_count; if n <> 1 then raise exception 'guard failed for 3.10'; end if; total := total + n;
update app.topic_explainers set core_idea = $v3$- The claim rests on one check: is 0 (p₁ = p₂) inside the interval for p₁ − p₂?
- How much of the interval lies on one side of 0 does not matter: a plausible 0 blocks a claim of difference.$v3$, what_students_need_to_understand = $v3$What each outcome lets you write:

| 0 is | You may write | You may not write |
| Outside the interval | convincing evidence of a difference between the population proportions | the difference is proven |
| Inside the interval | not convincing evidence of a difference | there is no difference; or one group is higher |$v3$, how_this_becomes_points = $v3$1. Check whether 0 lies inside the interval.
2. State whether there is convincing evidence of a difference, tied to that check, with both populations in context.
3. Make no directional claim while 0 is inside.$v3$, answer_move = $v3$Full credit: (1) 0 lies inside (−0.05, 0.18), the interval for treatment minus control. (2) This is not convincing evidence of a difference between the treatment and control success rates: 0 remains a plausible value for p₁ − p₂. (3) So no claim that the treatment works better, even though most of the interval is positive.$v3$, common_point_loss = $v3$Weak: “The interval (−0.05, 0.18) is mostly positive, so the new treatment has a higher success rate.” It breaks steps 1 and 3: 0 is inside, so no directional claim is supported.$v3$, practice_bridge = $v3$4.8 applies the same 0-inside check to an interval for μ₁ − μ₂.$v3$, quick_take = null where subject_key='ap_statistics' and status='published' and topic_code='3.11' and md5(concat_ws('|',core_idea,what_students_need_to_understand,how_this_becomes_points,answer_move,common_point_loss,practice_bridge,quick_take)) = '4737b9a16e97744e4f38477aaa84c6b7';
get diagnostics n = row_count; if n <> 1 then raise exception 'guard failed for 3.11'; end if; total := total + n;
update app.topic_explainers set core_idea = $v3$- Define p₁ and p₂ in words, each with its population, before writing any symbols.
- H₀: p₁ = p₂ (p₁ − p₂ = 0); Hₐ's direction matches the research question.
- Under H₀ there is one common p, so the test's SE uses a pooled p̂c from both samples combined.$v3$, what_students_need_to_understand = $v3$Hₐ follows from the question and the definitions:

| Research question | Hₐ |
| Is population 1's proportion higher? | p₁ > p₂ (p₁ − p₂ > 0) |
| Is population 1's proportion lower? | p₁ < p₂ (p₁ − p₂ < 0) |
| Do they differ (no direction)? | p₁ ≠ p₂ |

Swap which population is p₁ and the same question flips Hₐ's sign.$v3$, how_this_becomes_points = $v3$1. Define p₁ and p₂ in words, each with its population.
2. Write H₀: p₁ = p₂ and an Hₐ whose direction matches the research question.
3. Identify the null model's pooled p̂c = (n₁p̂₁ + n₂p̂₂)/(n₁ + n₂).$v3$, answer_move = $v3$Full credit: (1) p₁ = the true proportion of all grade 9 students at this school who use the study app; p₂ = the true proportion of all grade 12 students at this school who use it. (2) H₀: p₁ = p₂; Hₐ: p₁ ≠ p₂, two-sided since no direction was specified. (3) H₀ assumes one common proportion, so the test's SE uses the pooled p̂c from both samples.$v3$, common_point_loss = $v3$Weak: “H₀: p₁ = p₂, Hₐ: p₁ ≠ p₂.” It skips step 1: p₁ and p₂ are never defined, so the hypotheses name no populations.$v3$, practice_bridge = $v3$3.13 carries out this test: p̂c in the large-counts check and the SE, then z, a p-value and a conclusion in terms of this Hₐ.$v3$, quick_take = null where subject_key='ap_statistics' and status='published' and topic_code='3.12' and md5(concat_ws('|',core_idea,what_students_need_to_understand,how_this_becomes_points,answer_move,common_point_loss,practice_bridge,quick_take)) = '4b1102a02ca1120a6c54e15d8f10bc50';
get diagnostics n = row_count; if n <> 1 then raise exception 'guard failed for 3.12'; end if; total := total + n;
update app.topic_explainers set core_idea = $v3$- p̂c goes in two places: the large-counts check (n₁p̂c, n₁(1 − p̂c), n₂p̂c, n₂(1 − p̂c), each ≥ 10) and the SE under the radical.
- With success counts given, p̂c = (total successes)/(n₁ + n₂).
- The interval's unpooled SE gives a different, generally incorrect z.$v3$, what_students_need_to_understand = $v3$The p-value follows Hₐ's direction (Z standard normal):

| Hₐ | p-value |
| p₁ > p₂ | P(Z ≥ z) |
| p₁ < p₂ | P(Z ≤ z) |
| p₁ ≠ p₂ | 2·P(Z ≥ z) if z ≥ 0; 2·P(Z ≤ z) if z < 0 |$v3$, how_this_becomes_points = $v3$1. Compute the pooled p̂c.
2. Check random, 10% (if sampling without replacement) and large counts with p̂c; SE = √(p̂c(1 − p̂c)(1/n₁ + 1/n₂)), z = (p̂₁ − p̂₂ − 0)/SE.
3. Compare the p-value with α; conclude in context about p₁ and p₂, in terms of Hₐ, non-definitively.$v3$, answer_move = $v3$Full credit: (Illustrative α = 0.05, chosen for this model answer.) (1) p̂c = (30 + 15)/110 ≈ 0.409. (2) Assuming independent random samples, each under 10% of its population: pooled counts ≈ 24.5, 35.5, 20.5, 29.5, all ≥ 10; SE = √(0.409(0.591)(1/60 + 1/50)) ≈ 0.0941; z = (0.50 − 0.30)/SE ≈ 2.12 (unrounded SE). (3) p-value = 2·P(Z ≥ 2.12) ≈ 0.034 ≤ 0.05: reject H₀. There is convincing evidence that the two population proportions differ (with context, name both populations and the response).$v3$, common_point_loss = $v3$Weak: “SE = √(0.50(0.50)/60 + 0.30(0.70)/50) ≈ 0.0915, so z ≈ 2.19.” It breaks step 2: that is the interval's unpooled SE; the test's SE uses p̂c.$v3$, practice_bridge = $v3$4.10 carries out the same kind of test for μ₁ − μ₂, with a t statistic and df from technology.$v3$, quick_take = null where subject_key='ap_statistics' and status='published' and topic_code='3.13' and md5(concat_ws('|',core_idea,what_students_need_to_understand,how_this_becomes_points,answer_move,common_point_loss,practice_bridge,quick_take)) = '9c3c63d856d78667e2e89cd61aac2985';
get diagnostics n = row_count; if n <> 1 then raise exception 'guard failed for 3.13'; end if; total := total + n;
update app.topic_explainers set core_idea = $v3$- Name the test from the study design, not the table's shape: separate samples or randomized treatment groups point to homogeneity; one sample classified on two variables points to independence.
- Both use the same statistic, expected-count formula and df.
- Not tested: chi-square goodness-of-fit (removed from the course).$v3$, what_students_need_to_understand = $v3$| Feature | Homogeneity | Independence |
| Design | 2 or more independent random samples, or a randomized experiment | one random sample, classified on two variables |
| H₀ | no difference in the variable's distribution across the populations or treatments | no association between the two variables in the population |
| Hₐ | a difference | an association |$v3$, how_this_becomes_points = $v3$1. Name the test from the design: separate samples or treatment groups, or one sample?
2. Write H₀ and Hₐ in that test's wording, in context.
3. Compute each expected count as (row total)(column total)/(table total) and set df = (rows − 1)(columns − 1).$v3$, answer_move = $v3$Full credit: (1) Three independent samples (one per school), one categorical variable (favorite genre): chi-square test for homogeneity. (2) H₀: the distribution of favorite genre is the same for students at all three schools; Hₐ: the distributions are not all the same. (3) Expected count per cell = (row total)(column total)/(table total); df = (rows − 1)(columns − 1).$v3$, common_point_loss = $v3$Weak: “Set up a chi-square goodness-of-fit test to check whether genre preference differs across the three schools.” It breaks step 1: three separate samples compared on one variable is homogeneity, and goodness-of-fit is not in the course.$v3$, practice_bridge = $v3$3.15 checks these expected counts against 5, computes χ² and its p-value, and concludes in terms of this Hₐ.$v3$, quick_take = null where subject_key='ap_statistics' and status='published' and topic_code='3.14' and md5(concat_ws('|',core_idea,what_students_need_to_understand,how_this_becomes_points,answer_move,common_point_loss,practice_bridge,quick_take)) = '295e9da069ac2f799f243147ead5208b';
get diagnostics n = row_count; if n <> 1 then raise exception 'guard failed for 3.14'; end if; total := total + n;
update app.topic_explainers set core_idea = $v3$- Expected-counts condition: every expected count greater than 5; the check is on expected counts, not observed ones.
- Each cell adds (observed − expected)²/expected ≥ 0 to χ²; for a given df, a larger χ² gives a smaller p-value.
- Conclude in context about the population(s), in terms of Hₐ, in non-definitive language.$v3$, what_students_need_to_understand = $v3$The count threshold depends on the procedure:

| Procedure | Check | Passes when |
| One- or two-proportion z | large counts (with p̂, p₀ or pooled p̂c) | each success and failure count is at least 10 |
| Chi-square (homogeneity or independence) | expected counts | each expected count is greater than 5 |$v3$, how_this_becomes_points = $v3$1. Check random, 10% (if sampling without replacement), and that every expected count is greater than 5.
2. Sum (observed − expected)²/expected over all cells; df = (rows − 1)(columns − 1); find the p-value.
3. Compare the p-value with α and conclude in context, in terms of Hₐ, about the population(s).$v3$, answer_move = $v3$Full credit: (Illustrative: α = 0.05, and the table treated as one random sample, under 10% of its population, classified on two variables; chosen for this model answer.) (1) Expected counts 6, 24, 14, 56 are all greater than 5. (2) χ² = (8 − 6)²/6 + (22 − 24)²/24 + (12 − 14)²/14 + (58 − 56)²/56 ≈ 0.667 + 0.167 + 0.286 + 0.071 ≈ 1.19, df = (2 − 1)(2 − 1) = 1, p-value ≈ 0.28. (3) 0.28 > 0.05: fail to reject H₀. There is not convincing evidence of an association between the two variables in the population.$v3$, common_point_loss = $v3$Weak: “The smallest expected count is 6, less than 10, so the condition fails and no chi-square test should be run.” It breaks step 1: the chi-square threshold is 5, and 6 > 5.$v3$, practice_bridge = $v3$Unit 4's mean procedures check no success or failure counts: their shape condition is a normal population, n ≥ 30, or no strong skewness or outliers in the sample.$v3$, quick_take = null where subject_key='ap_statistics' and status='published' and topic_code='3.15' and md5(concat_ws('|',core_idea,what_students_need_to_understand,how_this_becomes_points,answer_move,common_point_loss,practice_bridge,quick_take)) = 'd80016328a49430bc5c9c12ba1aeea80';
get diagnostics n = row_count; if n <> 1 then raise exception 'guard failed for 3.15'; end if; total := total + n;
if total <> 7 then raise exception 'expected 7, got %', total; end if;
end
$mig$;
