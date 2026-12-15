do $mig$
declare n int; total int := 0;
begin
update app.topic_explainers set core_idea = $v3$- In a table of counts, a cell counts the individuals in one row category and one column category; row and column totals are the margins; the corner is the grand total.
- A segmented bar chart of percentages shows each group's split, but hides how big each group is.$v3$, what_students_need_to_understand = $v3$Which number answers the question?

| Asked for | Where it is |
| In one row category and one column category | the cell |
| In one category of one variable | that row or column total |
| Everyone | the grand total |
| A count from a segmented bar | segment % × that group's own total |$v3$, how_this_becomes_points = $v3$1. Write what the rows and columns (or bars and segments) stand for, and what one cell or segment shows.
2. Locate the value asked: a cell, a row or column total, the grand total, or a segment.
3. Read a bar chart as counts or percentages; turn a percentage into a count with that group's own total.$v3$, answer_move = $v3$Full credit: (1) Each bar is one school; its segments are percentages of that school's students. (2) Asked: the walking segment of each school, as a count. (3) School A: 30% of 100 = 30 walkers. School B: 30% of 400 = 120 walkers. School B has four times as many students who walk, though the segments look the same height.$v3$, common_point_loss = $v3$Weak: “Both walking segments are 30%, so the same number of students walk at each school.” It skips step 3: a segment is a percentage of each school's own total, not a count.$v3$, practice_bridge = $v3$2.2 turns these cells and totals into joint, marginal and conditional relative frequencies.$v3$, quick_take = null where subject_key='ap_statistics' and status='published' and topic_code='2.1' and md5(concat_ws('|',core_idea,what_students_need_to_understand,how_this_becomes_points,answer_move,common_point_loss,practice_bridge,quick_take)) = '71da7c7bf9166ee1ece37203a29b1e8a';
get diagnostics n = row_count; if n <> 1 then raise exception 'guard failed for 2.1'; end if; total := total + n;
update app.topic_explainers set core_idea = $v3$- The group named after “of the” (or “given”) is the denominator: divide by that group's own total.
- Conditional relative frequencies within one row (or one column) sum to 100%.
- Compare conditional percentages, not counts, to judge association between groups of different sizes.$v3$, what_students_need_to_understand = $v3$One cell, three questions:

| Question | Denominator | Type |
| What % of all students are seniors in band? | grand total | joint |
| What % of all students are seniors? | grand total (numerator: senior row total) | marginal |
| What % of seniors are in band? | senior row total | conditional |$v3$, how_this_becomes_points = $v3$1. Find the group named after “of the”: its total is the denominator.
2. Divide, and say it as “of the [group], __% are [category]”.
3. To judge association, compare conditional percentages across the groups.$v3$, answer_move = $v3$Full credit: (1) “Of the seniors”, so the denominator is the 90 seniors, not all 150 students. (2) 30/90 ≈ 33.3%: of the seniors, about 33.3% are in band. (3) Of the juniors, 18/60 = 30% are in band, slightly less than the seniors' 33.3%.$v3$, common_point_loss = $v3$Weak: “30/150 = 20% of seniors are in band.” It skips step 1: dividing by the grand total answers a different question, what % of all 150 students are senior band members.$v3$, practice_bridge = $v3$2.6 reads the same “of the” denominator as the condition in P(A | B).$v3$, quick_take = null where subject_key='ap_statistics' and status='published' and topic_code='2.2' and md5(concat_ws('|',core_idea,what_students_need_to_understand,how_this_becomes_points,answer_move,common_point_loss,practice_bridge,quick_take)) = 'c1a1a4cbcaa363830149b2b50cbeb8b7';
get diagnostics n = row_count; if n <> 1 then raise exception 'guard failed for 2.2'; end if; total := total + n;
update app.topic_explainers set core_idea = $v3$- Estimate = successful trials ÷ total trials.
- Law of large numbers: for independent trials, the relative frequency tends to get closer to the true probability as trials increase; a finite run gives an estimate, not the exact probability.$v3$, what_students_need_to_understand = $v3$A design names every piece (example: at least one 6 in 4 rolls of a fair die):

| Piece | Example |
| Random device | random digits |
| Mapping | 1–6 = a die face; ignore 0, 7, 8, 9 |
| One trial, and when it ends | 4 valid digits; stop after the 4th |
| Recorded | whether at least one 6 appeared |$v3$, how_this_becomes_points = $v3$1. Describe the device, the mapping, what one trial is and when it ends, and what is recorded.
2. Count successful trials and divide by the total number of trials.
3. Report the result as an estimate; more trials generally make it more reliable.$v3$, answer_move = $v3$Full credit: (1) Use random digits: 1–6 are die faces (0, 7, 8, 9 ignored); one trial is 4 valid digits; record whether a 6 appears. (2) 3 successes in 5 trials: estimate 3/5 = 0.6. (3) This is only an estimate from 5 trials; by the law of large numbers, many more trials would tend to bring it closer to the true probability.$v3$, common_point_loss = $v3$Weak: “3 of 5 trials had at least one 6, so the probability is exactly 0.6.” It skips step 3: 5 trials give an estimate, not the exact probability.$v3$, practice_bridge = $v3$2.12 uses the same simulation, many repeated random samples, to approximate a sampling distribution.$v3$, quick_take = null where subject_key='ap_statistics' and status='published' and topic_code='2.3' and md5(concat_ws('|',core_idea,what_students_need_to_understand,how_this_becomes_points,answer_move,common_point_loss,practice_bridge,quick_take)) = '66b5eb45b0577d68192a81571167c73c';
get diagnostics n = row_count; if n <> 1 then raise exception 'guard failed for 2.3'; end if; total := total + n;
update app.topic_explainers set core_idea = $v3$- Outcomes in E ÷ total outcomes works only when the outcomes are equally likely; countable is not enough.
- The complement rule holds whether or not outcomes are equally likely.$v3$, what_students_need_to_understand = $v3$Which tool?

| Setting | Tool |
| Equally likely outcomes (fair die, one name drawn at random) | count: outcomes in E ÷ total outcomes |
| Unequal outcomes (sector sizes, weights, percentages) | use the given probabilities |
| “None” or “at least one” | complement: 1 − P(the opposite event) |$v3$, how_this_becomes_points = $v3$1. Decide whether the outcomes are equally likely.
2. Count only if they are; otherwise use the given probabilities, with the complement where it is simpler.$v3$, answer_move = $v3$Full credit: (1) The sectors cover different fractions of the spinner, so they are not equally likely and counting does not apply. (2) P(not red) = 1 − P(red) = 1 − 0.50 = 0.50.$v3$, common_point_loss = $v3$Weak: “4 sectors, 3 of them not red, so P(not red) = 3/4 = 0.75.” It skips step 1: the sectors cover 50%, 30%, 15% and 5%, so they are not equally likely.$v3$, practice_bridge = $v3$2.10 answers “at least one” binomial questions with the complement: P(X ≥ 1) = 1 − P(X = 0).$v3$, quick_take = null where subject_key='ap_statistics' and status='published' and topic_code='2.4' and md5(concat_ws('|',core_idea,what_students_need_to_understand,how_this_becomes_points,answer_move,common_point_loss,practice_bridge,quick_take)) = '844e0635963d9dbc5862ec39f1444c44';
get diagnostics n = row_count; if n <> 1 then raise exception 'guard failed for 2.4'; end if; total := total + n;
update app.topic_explainers set core_idea = $v3$- Mutually exclusive (disjoint): no outcome is in both events, so they cannot happen on the same trial.
- Events that sound unrelated (“even”, “greater than 4”) can still share an outcome.$v3$, what_students_need_to_understand = $v3$| Overlap | P(A or B) |
| None (mutually exclusive) | P(A) + P(B) |
| Shared outcomes | P(A) + P(B) − P(A ∩ B) |$v3$, how_this_becomes_points = $v3$1. List the outcomes in each event.
2. Look for a shared outcome: none means mutually exclusive; any means not, and the overlap must be subtracted in P(A or B).$v3$, answer_move = $v3$Full credit: (1) For one roll of a fair six-sided die, A = {2, 4, 6} and B = {5, 6}. (2) The outcome 6 is in both, so A ∩ B = {6} and P(A ∩ B) = 1/6, not 0: A and B are not mutually exclusive.$v3$, common_point_loss = $v3$Weak: “Even and greater than 4 are unrelated features of the roll, so A and B are mutually exclusive.” It skips step 1: it judges from how the events sound instead of listing their outcomes.$v3$, practice_bridge = $v3$2.7 asks a different question, independence: disjoint events with nonzero probabilities are dependent, since one happening rules the other out.$v3$, quick_take = null where subject_key='ap_statistics' and status='published' and topic_code='2.5' and md5(concat_ws('|',core_idea,what_students_need_to_understand,how_this_becomes_points,answer_move,common_point_loss,practice_bridge,quick_take)) = 'd52d7263b26473bf2a703be8012a4977';
get diagnostics n = row_count; if n <> 1 then raise exception 'guard failed for 2.5'; end if; total := total + n;
update app.topic_explainers set core_idea = $v3$- In P(A | B), B is the condition: B's outcomes become the whole space and the denominator.
- P(A | B) and P(B | A) generally differ; P(A ∩ B) does not depend on the order: P(A ∩ B) = P(B) · P(A | B) = P(A) · P(B | A), for P(A) > 0 and P(B) > 0.$v3$, what_students_need_to_understand = $v3$The condition sets the denominator:

| Asked for | Denominator (count or probability) |
| P(A given B), “of the B's” | B |
| P(B given A), “of the A's” | A |
| P(A and B) | the whole sample space |$v3$, how_this_becomes_points = $v3$1. Name the condition: the event after “given that” or the group after “of the”.
2. Divide the count (or probability) of both events by that of the condition.
3. For a joint probability, multiply P(condition) by the conditional probability.$v3$, answer_move = $v3$Full credit: (1) “Given that it was rainy”: the condition is the 40 rainy days. (2) P(umbrella | rainy) = 35/40 = 0.875. (3) Check: P(rainy and umbrella) = P(rainy) · P(umbrella | rainy) = (40/200)(0.875) = 0.175 = 35/200.$v3$, common_point_loss = $v3$Weak: “35 of the 55 umbrella days were rainy, so 35/55 ≈ 0.636.” It skips step 1: it conditions on umbrella days, so it answers the reversed question, P(rainy | umbrella).$v3$, practice_bridge = $v3$2.7 compares P(A | B) with P(A) to test whether A and B are independent.$v3$, quick_take = null where subject_key='ap_statistics' and status='published' and topic_code='2.6' and md5(concat_ws('|',core_idea,what_students_need_to_understand,how_this_becomes_points,answer_move,common_point_loss,practice_bridge,quick_take)) = 'cea1741f8c3de333e1751a0934c151f6';
get diagnostics n = row_count; if n <> 1 then raise exception 'guard failed for 2.6'; end if; total := total + n;
update app.topic_explainers set core_idea = $v3$- Read independence from the setup: random selections with replacement or from a fully restocked supply, or a stated “independent”, mean an earlier result does not change a later probability.
- Drawing without replacement from one finite group generally does.
- “Or”: P(A ∪ B) = P(A) + P(B) − P(A ∩ B); if A and B are independent, P(A ∩ B) = P(A) · P(B).$v3$, what_students_need_to_understand = $v3$| Evidence | Independent when |
| The setup | an earlier result cannot change a later probability |
| A table or given probabilities | P(A given B) = P(A) (with P(B) > 0), or P(A ∩ B) = P(A) · P(B) |
| Without replacement, one finite group | generally not: each draw changes what is left |$v3$, how_this_becomes_points = $v3$1. Read the setup: can an earlier selection change the probability of a later one?
2. If not, state independence in context and multiply the probabilities; if so, use the conditional probability for each later selection.$v3$, answer_move = $v3$Full credit: (1) The machine is restocked to 10% before each dispense, so the first dispense cannot change the second. (2) The dispenses are independent: P(both are that snack) = 0.10 × 0.10 = 0.01.$v3$, common_point_loss = $v3$Weak: “(100/1,000) × (99/999) ≈ 0.00991.” It skips step 1: the machine is restocked before each dispense, so nothing is depleted and the probability stays 0.10.$v3$, practice_bridge = $v3$2.10's binomial setting needs independent trials like these, plus a fixed n, two outcomes per trial and a constant p.$v3$, quick_take = null where subject_key='ap_statistics' and status='published' and topic_code='2.7' and md5(concat_ws('|',core_idea,what_students_need_to_understand,how_this_becomes_points,answer_move,common_point_loss,practice_bridge,quick_take)) = '6596af2cb1e1fcc0950c8497daa02cf0';
get diagnostics n = row_count; if n <> 1 then raise exception 'guard failed for 2.7'; end if; total := total + n;
update app.topic_explainers set core_idea = $v3$- P(X < k) = P(X ≤ k) − P(X = k): the boundary value is in “at most k” and out of “fewer than k”.
- A missing probability is 1 minus the sum of the others; if a table's probabilities do not sum to 1, it is not a valid distribution.$v3$, what_students_need_to_understand = $v3$| Wording | Inequality | Boundary k |
| fewer than k | X < k | excluded |
| at most k | X ≤ k | included |
| more than k | X > k | excluded |
| at least k | X ≥ k | included |$v3$, how_this_becomes_points = $v3$1. Check that the probabilities sum to 1; find a missing one as 1 minus the rest.
2. Translate the wording into an inequality and list the values it includes.
3. Add the probabilities of those values.$v3$, answer_move = $v3$Full credit: (1) 0.4 + 0.3 + 0.2 + 0.1 = 1, so the distribution is valid. (2) “Fewer than 2 pets” is X < 2: X = 0 or X = 1. (3) P(X < 2) = 0.4 + 0.3 = 0.7.$v3$, common_point_loss = $v3$Weak: “P(X ≤ 2) = 0.4 + 0.3 + 0.2 = 0.9.” It skips step 2: “fewer than 2” is X < 2, which excludes X = 2.$v3$, practice_bridge = $v3$2.10 uses the same boundary reading for binomial “at most” and “at least” questions.$v3$, quick_take = null where subject_key='ap_statistics' and status='published' and topic_code='2.8' and md5(concat_ws('|',core_idea,what_students_need_to_understand,how_this_becomes_points,answer_move,common_point_loss,practice_bridge,quick_take)) = '3933459ff8cb025c8c2fa9f8045510c9';
get diagnostics n = row_count; if n <> 1 then raise exception 'guard failed for 2.8'; end if; total := total + n;
update app.topic_explainers set core_idea = $v3$- E(X) weights each value by its own probability; the plain average of the values is a valid method only when the values are equally likely.
- E(X) need not be a value X can take.$v3$, what_students_need_to_understand = $v3$Interpret each parameter in context:

| Parameter | Means |
| E(X), the mean of X | the average value of X over very many trials |
| SD of X | how far X typically varies from its mean over very many trials |$v3$, how_this_becomes_points = $v3$1. Multiply each value by its own probability, then add.
2. Interpret E(X) in context as a long-run average.$v3$, answer_move = $v3$Full credit: (1) E(X) = 0(0.5) + 1(0.3) + 2(0.15) + 3(0.05) = 0 + 0.3 + 0.3 + 0.15 = 0.75. (2) Over very many purchases, the average number of website visits before a purchase would be about 0.75.$v3$, common_point_loss = $v3$Weak: “E(X) = (0 + 1 + 2 + 3)/4 = 1.5.” It skips step 1: it averages the values as if equally likely, though 0 visits (probability 0.5) is far likelier than 3 (probability 0.05).$v3$, practice_bridge = $v3$2.10's binomial mean, np, is this same weighted sum in shortcut form for a binomial count.$v3$, quick_take = null where subject_key='ap_statistics' and status='published' and topic_code='2.9' and md5(concat_ws('|',core_idea,what_students_need_to_understand,how_this_becomes_points,answer_move,common_point_loss,practice_bridge,quick_take)) = '87f64684b39f7ce54425b1d2fd6783b6';
get diagnostics n = row_count; if n <> 1 then raise exception 'guard failed for 2.9'; end if; total := total + n;
update app.topic_explainers set core_idea = $v3$- Full statement: “X = the number of [successes] in [n trials]; X is binomial with n = __ and p = __”, with n and p in words.
- Calculator syntax such as binomcdf(6, 0.2, 2) earns the parameters component only when n and p are labelled in words.
- Name it binomial, not “random” or “normal”.$v3$, what_students_need_to_understand = $v3$Why each factor of C(n, x)pˣ(1 − p)ⁿ⁻ˣ is there:

| Factor | Accounts for |
| C(n, x) | the ways to place x successes among n trials |
| pˣ | the x successes |
| (1 − p)ⁿ⁻ˣ | the n − x failures |$v3$, how_this_becomes_points = $v3$1. Define X in words as a count over n trials; check fixed n, two outcomes, independent trials, constant p.
2. State that X is binomial, with n and p labelled.
3. Compute with the formula or with labelled calculator work.$v3$, answer_move = $v3$Full credit: (1) X = the number of winning codes among the 6 items purchased; 6 fixed trials, win or not, independent, each with a 0.2 chance. (2) X is binomial with n = 6 items and p = 0.2, the chance an item has a winning code. (3) P(X = 2) = C(6, 2)(0.2)²(0.8)⁴ = 15 × 0.04 × 0.4096 ≈ 0.246.$v3$, common_point_loss = $v3$Weak: “The codes are distributed randomly, so P(2 winners) = (0.2)² = 0.04.” It skips step 2: it never names the binomial distribution, so it drops C(6, 2) and the (0.8)⁴ for the 4 items without a winning code.$v3$, practice_bridge = $v3$3.2 reuses n and p for sample proportions: the large-counts check np ≥ 10 and n(1 − p) ≥ 10 supports an approximately normal sampling distribution of p̂.$v3$, quick_take = null where subject_key='ap_statistics' and status='published' and topic_code='2.10' and md5(concat_ws('|',core_idea,what_students_need_to_understand,how_this_becomes_points,answer_move,common_point_loss,practice_bridge,quick_take)) = 'd5ff566a274db5b6e97a57df7415a84b';
get diagnostics n = row_count; if n <> 1 then raise exception 'guard failed for 2.10'; end if; total := total + n;
update app.topic_explainers set core_idea = $v3$- z = (x − mean)/SD: how many SDs a value lies from the mean.
- The CED's interval notation writes p as a percentage (0 to 100) and divides by 100 for the probability; elsewhere probabilities are 0 to 1.$v3$, what_students_need_to_understand = $v3$The curve is symmetric, so the outside area splits evenly between the tails (approximate):

| Within | Both tails | One tail |
| 1 SD | 32% | 16% |
| 2 SD | 5% | 2.5% |
| 3 SD | 0.3% | 0.15% |$v3$, how_this_becomes_points = $v3$1. Standardize the boundary and shade the side or region asked.
2. Find the area: the empirical rule at 1, 2 or 3 SD, otherwise technology.
3. Report it labelled, as a proportion (0 to 1) or a percent.$v3$, answer_move = $v3$Full credit: (1) z = (220 − 180)/20 = 2.0; shade above 220 g. (2) About 95% lie within 2 SD, leaving 5% in the two tails, so about 2.5% in the upper tail. (3) The proportion of apples heavier than 220 g is about 0.025 (2.5%).$v3$, common_point_loss = $v3$Weak: “2 SD above the mean, 5% in both tails, split evenly: the answer is 2.5.” It skips step 3: a proportion was asked, and an unlabelled 2.5 is 100 times too large.$v3$, practice_bridge = $v3$2.12's central limit theorem lets these normal areas approximate probabilities for sample means from large random samples, not only for individual values.$v3$, quick_take = null where subject_key='ap_statistics' and status='published' and topic_code='2.11' and md5(concat_ws('|',core_idea,what_students_need_to_understand,how_this_becomes_points,answer_move,common_point_loss,practice_bridge,quick_take)) = '12a13a12b3b3b73e2bd497815ec74bd0';
get diagnostics n = row_count; if n <> 1 then raise exception 'guard failed for 2.11'; end if; total := total + n;
update app.topic_explainers set core_idea = $v3$- A sampling distribution is theoretical (every possible sample of one size); simulating many random samples approximates it.
- Larger samples tend to give less variability in the statistic.
- A randomization distribution comes from reallocating responses to treatment groups, not from new samples.$v3$, what_students_need_to_understand = $v3$What does one dot represent?

| Distribution | One dot | Shape if the population is skewed |
| Population | one individual | skewed |
| One sample's data | one individual in that sample | tends to resemble the population |
| Sampling distribution of x̄ | one whole sample's mean | approximately normal for large n (CLT) |$v3$, how_this_becomes_points = $v3$1. Name what one dot represents: one individual, or one whole sample's statistic.
2. Apply the central limit theorem only to the sampling distribution of x̄: approximately normal for a large sample, better as n grows.$v3$, answer_move = $v3$Full credit: (1) Each dot is the mean of the 40 scores in one sample, not one student's score: the dotplot approximates the sampling distribution of x̄. (2) By the central limit theorem, with n = 40 it should be approximately normal (more so as n grows) even though the population of scores is right-skewed; the population itself stays skewed.$v3$, common_point_loss = $v3$Weak: “Each dot represents one student's exam score.” It skips step 1: on this plot a dot is a whole sample's mean, not an individual.$v3$, practice_bridge = $v3$3.2 and 4.1 build the sampling distributions of p̂ and x̄ on this idea.$v3$, quick_take = null where subject_key='ap_statistics' and status='published' and topic_code='2.12' and md5(concat_ws('|',core_idea,what_students_need_to_understand,how_this_becomes_points,answer_move,common_point_loss,practice_bridge,quick_take)) = '5af8a0238a7a08463a771db99cdd87ab';
get diagnostics n = row_count; if n <> 1 then raise exception 'guard failed for 2.12'; end if; total := total + n;
if total <> 12 then raise exception 'expected 12, got %', total; end if;
end
$mig$;
