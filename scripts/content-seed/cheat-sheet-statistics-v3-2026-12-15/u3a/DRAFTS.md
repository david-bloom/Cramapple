# AP Statistics Cheat Sheet v3 drafts: u3a

DRAFTS FOR REVIEW. Generated from `proposed.json` by `cheat-sheet-v3-tools/drafts_md.py`; do not edit by hand.

## 3.1 Estimators

**Know**

```
- p̂ is the point estimator of p.
- Unbiased is a property of the sampling distribution of p̂ across every possible sample of size n (its mean is p, 3.2), not of one sample's result: almost every single p̂ lands above or below p by chance.
```

**Know: mechanism**

```
Variability or bias?

| What you see | What it is |
| One p̂ differs from p | sampling variability: expected, not bias |
| The method systematically pulls results one direction (e.g., a convenience sample over-representing one group) | bias |
| p̂ averages to p over repeated random samples | an unbiased estimator |
```

**Score: steps**

```
1. Name p̂ as the estimator of the population proportion p, in context.
2. Judge bias by the method's long-run average over repeated samples, not by one result.
3. Call a single miss sampling variability unless the method favors one direction.
```

**Score: Weak**

```
Weak: “0.58 doesn't match the true 0.52, so p̂ must be biased.” It breaks step 2: it judges bias from one sample's result instead of the long-run average over all samples.
```

**Score: Full credit**

```
Full credit: (1) p̂ estimates p, the true proportion of all the city's voters who support the measure. (2) Over all random samples of 50 voters, the mean of p̂ equals p = 0.52, so p̂ is unbiased. (3) This p̂ = 0.58 misses p by 0.06: ordinary sampling variability, not bias.
```

**Link**

```
3.2 puts numbers on this picture: the sampling distribution of p̂ is centered at p, with a spread that depends on n.
```

## 3.2 Sampling Distributions for Sample Proportions

**Know**

```
- The large-counts check for this sampling distribution uses the true or claimed p (np ≥ 10 and n(1 − p) ≥ 10), not an observed p̂.
- Later procedures replace the unknown p: intervals with p̂ (the estimate), tests with p₀ (because H₀ is assumed true).
```

**Know: mechanism**

```
Which value goes in the large-counts check:

| Situation | Value used |
| Sampling distribution of p̂, p given or claimed (3.2) | p |
| Confidence interval for p (3.3) | p̂ |
| Significance test of H₀: p = p₀ (3.7) | p₀ |
```

**Score: steps**

```
1. State the mean p and standard deviation √(p(1 − p)/n) of p̂, in context.
2. Check randomization and the 10% condition (when sampling without replacement).
3. Check large counts with the true or claimed p; call the shape approximately normal only if both counts are at least 10.
```

**Score: Weak**

```
Weak: “150(0.10) = 15 and 150(0.90) = 135, both at least 10, so p̂ is approximately normal.” It breaks step 3: it checks large counts with the observed p̂ = 0.10, not the claimed p = 0.05.
```

**Score: Full credit**

```
Full credit: (1) If the claimed defect rate p = 0.05 is true, p̂ has mean 0.05 and standard deviation √(0.05 × 0.95/150) ≈ 0.0178. (2) Assuming the 150 items are a random sample from more than 10(150) = 1,500 items, randomization and 10% hold. (3) np = 150(0.05) = 7.5, less than 10, so large counts fails: the sampling distribution of p̂ cannot be treated as approximately normal.
```

**Link**

```
4.1 repeats this check for x̄, where the shape condition becomes a normal population or a large enough sample (the course uses n ≥ 30), not counts of at least 10.
```

## 3.3 Constructing a Confidence Interval for a Population Proportion

**Know**

```
- In the SE and the large-counts check, p̂ stands in for 3.2's unknown p; a test's p₀ never appears in an interval.
- To plan n for a target margin of error with no prior estimate, use p̂ = 0.5: p̂(1 − p̂) is largest there, so it gives the largest (safest) n.
```

**Know: mechanism**

```
Which critical value:

| Parameter | Critical value | Why |
| Proportion p | z* | proportions have no t procedure in this course |
| Mean μ (Unit 4) | t* | σ is unknown, so s is used |
```

**Score: steps**

```
1. Compute p̂ = x/n; check randomization, 10% and large counts with p̂.
2. Compute SE = √(p̂(1 − p̂)/n) and p̂ ± z*·SE with z* for the stated confidence level.
3. Interpret: “We are C% confident the interval from a to b captures the true proportion of ...”, in context.
```

**Score: Weak**

```
Weak: “With 199 degrees of freedom, t* ≈ 1.972, so 0.62 ± 1.972(0.0343) ≈ (0.552, 0.688).” It breaks step 2: an interval for a proportion uses z*, never t*.
```

**Score: Full credit**

```
Full credit: (1) p̂ = 124/200 = 0.62; random sample; reasonable to assume over 10(200) = 2,000 customers; 124 and 76 are both at least 10. (2) z* = 1.96, SE = √(0.62 × 0.38/200) ≈ 0.0343, so 0.62 ± 1.96(0.0343) ≈ (0.553, 0.687). (3) We are 95% confident the interval from 0.553 to 0.687 captures the true proportion of all customers who would recommend the product.
```

**Link**

```
4.2 builds the same statistic ± critical value × SE interval for a mean, with t* in place of z*.
```

## 3.4 Justifying a Claim Based on a Confidence Interval for a Population Proportion

**Know**

```
- The confidence level is the method's long-run capture rate (EK 3.4.A.2): in repeated random samples of the same size, about C% of the intervals capture p.
- It is not a probability about one computed interval: p is fixed, so (a, b) either contains it or does not.
```

**Know: mechanism**

```
Judge a claimed value from the interval already built (no new calculation):

| Claimed value | Conclusion |
| Inside (a, b) | plausible: the interval gives no convincing evidence against it (it is not proved true) |
| Outside (a, b) | not plausible: convincing evidence against the claim |
```

**Score: steps**

```
1. Check whether the claimed value lies inside the interval.
2. State a plausibility conclusion in context from that check, with no probability about p.
3. If asked, interpret the confidence level as a repeated-sampling capture rate.
```

**Score: Weak**

```
Weak: “There is a 90% probability p is between 0.41 and 0.53, so 0.60 is essentially impossible.” It breaks step 2: it puts a probability on the fixed p and overstates the conclusion.
```

**Score: Full credit**

```
Full credit: (1) 0.60 lies outside the interval (0.41, 0.53). (2) 0.60 is not a plausible value for the true proportion of defective items, so the interval gives convincing evidence against the company's claim. (3) If many random samples of the same size were taken, about 90% of the resulting intervals would capture the true proportion of defective items.
```

**Link**

```
4.3 makes the same inside-or-outside judgment with a confidence interval for a population mean.
```

## 3.5 Setting Up a Test for a Population Proportion

**Know**

```
- Hypotheses are about the population proportion: H₀: p = p₀, never x (a sample count) or p̂, which vary from sample to sample.
- Define p in words with the population: “p = the true proportion of all ... who ...”.
```

**Know: mechanism**

```
Match Hₐ to the wording of the question:

| Wording | Hₐ |
| more than, greater than, increased | p > p₀ |
| less than, decreased | p < p₀ |
| different from, changed, or no direction | p ≠ p₀ |
```

**Score: steps**

```
1. Define p in words with the full population context.
2. Write H₀: p = p₀ in terms of p (never x or p̂).
3. Choose a one- or two-sided Hₐ from the question's wording.
```

**Score: Weak**

```
Weak: “H₀: x = 0.30, Hₐ: x > 0.30, since the sample count should be compared to 30%.” It breaks step 2: the hypotheses are about a sample count x, not the population proportion p.
```

**Score: Full credit**

```
Full credit: (1) Let p = the true proportion of all the company's customers who prefer the redesigned product. (2) H₀: p = 0.30. (3) “More than 30%” is one-sided: Hₐ: p > 0.30.
```

**Link**

```
4.4 sets up hypotheses the same way, about a population mean μ instead of p.
```

## 3.6 p-Values

**Know**

```
- p-value: the probability, computed assuming H₀ is true, of a result at least as extreme as the one observed, in the direction of Hₐ.
- It is not the probability that H₀ is true: H₀ is a fixed claim about the population, not a random event.
```

**Know: mechanism**

```
| p-value | What it says | Decision |
| Small (≤ α) | the result would be unusual if H₀ were true: evidence for Hₐ | reject H₀ |
| Not small (> α) | no convincing evidence for Hₐ, and not evidence that H₀ is true | fail to reject H₀ |
```

**Score: steps**

```
1. Find the p-value from the test statistic, in the tail or tails Hₐ points to, or read the one given.
2. Interpret it conditionally: “Assuming H₀ is true, the probability of a result at least this extreme is ...”, in context.
3. Compare it with α and decide about H₀, without saying H₀ is proved false.
```

**Score: Weak**

```
Weak: “A p-value of 0.03 means a 3% chance the null hypothesis is true.” It breaks step 2: it drops “assuming H₀ is true” and turns the p-value into a probability about H₀.
```

**Score: Full credit**

```
Full credit: (Illustrative context, chosen for this model answer: p = the true proportion of all a school's students who favor a later start time; Hₐ: p ≠ 0.5.) (1) The test gives a p-value of 0.03. (2) Assuming H₀ is true (p = 0.5), there is a 0.03 probability of getting a sample proportion at least as far from 0.5 as the one observed, from sampling variability alone. (3) 0.03 < α = 0.05, so reject H₀: convincing evidence that the true proportion of all the school's students who favor a later start time differs from 0.5.
```

**Link**

```
3.8 names the error each decision here risks: rejecting H₀ risks a Type I error, failing to reject risks a Type II error.
```

## 3.7 Carrying Out a Test for a Population Proportion

**Know**

```
- Under the radical and in the large-counts check, the test uses p₀, not p̂: the test assumes H₀: p = p₀ is true.
- Conclude in context about p and the population, in terms of Hₐ, in non-definitive language (“convincing evidence that ...”), never “proves”.
```

**Know: mechanism**

```
Where each value goes in z = (p̂ − p₀)/√(p₀(1 − p₀)/n):

| Piece | Uses | Because |
| Numerator p̂ − p₀ | p̂ and p₀ | the observed distance from the null value |
| SE under the radical | p₀ | z counts SEs of the sampling distribution if H₀ is true |
| Large counts np₀, n(1 − p₀) | p₀ | the shape is judged under H₀ |
```

**Score: steps**

```
1. Check randomization, 10% and large counts using p₀.
2. Compute z with p₀ under the radical, then its p-value.
3. Conclude in context, in terms of Hₐ, with non-definitive language.
```

**Score: Weak**

```
Weak: “z = 0.08/√(0.58 × 0.42/100) ≈ 0.08/0.0494 ≈ 1.62.” It breaks step 2: p̂ is under the radical, so the SE is not the one the sampling distribution would have if H₀ were true.
```

**Score: Full credit**

```
Full credit: (1) Random sample; assume the population has at least 10(100) = 1,000 members; np₀ = 100(0.5) = 50 and n(1 − p₀) = 50, both at least 10. (2) SE = √(0.5 × 0.5/100) = 0.05, so z = (0.58 − 0.5)/0.05 = 1.6; two-sided p-value ≈ 0.11. (3) The p-value is not small at typical significance levels, so we fail to reject H₀: no convincing evidence that the true proportion of successes in the population differs from 0.5.
```

**Link**

```
4.5 carries out the same check, compute and conclude sequence for a population mean, with a t statistic.
```

## 3.8 Potential Errors When Performing Tests

**Know**

```
- Each error has two halves: the true state of H₀ and the test's wrong decision. State both, in context.
- Power rises (others fixed) with larger n, smaller SE, a true value farther from p₀ in the direction of Hₐ, or larger α; a larger α also raises P(Type I).
```

**Know: mechanism**

```
| Truth | Reject H₀ | Fail to reject H₀ |
| H₀ true | Type I error, probability α | correct |
| H₀ false | correct, probability = power | Type II error, probability 1 − power |
```

**Score: steps**

```
1. Name the possible error from the decision: rejecting H₀ risks Type I, failing to reject risks Type II.
2. Define it in context with both halves: the truth about H₀ and the test's wrong conclusion.
3. Give its probability (α, or 1 − power) and how power changes with n, the true-versus-null gap or α.
```

**Score: Weak**

```
Weak: “A Type I error here would be if the drug actually doesn't work.” It breaks step 2: it states the truth about H₀ but not the test's wrong conclusion (rejecting H₀).
```

**Score: Full credit**

```
Full credit: (1) The test rejected H₀, so the possible error is Type I. (2) Type I: the drug really has no effect beyond placebo, but the test concludes that it works. (3) Its probability is α, the significance level chosen before the test; a larger sample would raise power, lowering the Type II probability 1 − power.
```

**Link**

```
4.5 uses the same Type I and Type II framing when a t-test about a mean rejects or fails to reject H₀.
```
