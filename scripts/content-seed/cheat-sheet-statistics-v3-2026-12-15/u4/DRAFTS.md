# AP Statistics Cheat Sheet v3 drafts: u4

DRAFTS FOR REVIEW. Generated from `proposed.json` by `cheat-sheet-v3-tools/drafts_md.py`; do not edit by hand.

## 4.1 Sampling Distributions for Sample Means

**Know**

```
- x̄ varies from sample to sample; its sampling distribution has mean μ and standard deviation σ/√n.
- Center and spread hold whatever the population's shape (σ/√n assumes independent observations: the 10% condition when sampling without replacement).
- Shape is a separate claim with its own condition (Central Limit Theorem for large n).
```

**Know: mechanism**

```
Shape of the sampling distribution of x̄:

| Population | Sampling distribution of x̄ |
| Normal | normal, for any n |
| Not normal, n ≥ 30 | approximately normal (extreme skew may need a larger n) |
| Not normal, n < 30 | cannot be assumed approximately normal |
```

**Score: steps**

```
1. Center: the mean of x̄ is μ.
2. Spread: the standard deviation of x̄ is σ/√n.
3. Shape, as its own claim: cite a normal population or n ≥ 30, and state it about x̄, not the population.
```

**Score: Weak**

```
Weak: “Yes, n = 25 is a decent-sized sample, so the average should be normal.” It breaks step 3: a strongly skewed population with n = 25 meets neither shape condition, and a large n never makes the population itself normal.
```

**Score: Full credit**

```
Full credit: (1) The mean of x̄ is μ = 8 lb. (2) Its standard deviation is σ/√25 = σ/5. (3) The population is strongly right-skewed and n = 25 < 30, so the sampling distribution of x̄ cannot be assumed approximately normal; a larger sample is needed.
```

**Link**

```
4.2 replaces σ with s to get the standard error s/√n, and this shape rule becomes the normality condition for t procedures.
```

## 4.2 Constructing a Confidence Interval for a Population Mean or Mean Difference

**Know**

```
- One-sample t-interval: x̄ ± t*·s/√n, df = n − 1; SE = s/√n, margin of error = t*·SE.
- t, not z, because σ is unknown and s is used instead.
- t-curves: symmetric, wider tails than normal, closer to normal as df grows.
```

**Know: mechanism**

```
Decide the design before the formula:

| Data | Procedure |
| One sample, one measurement each | one-sample t-interval for μ |
| Two measurements on each subject or matched pair | differences first, then a one-sample t-interval on them |
| Two independent groups | two-sample t-interval (4.7) |
```

**Score: steps**

```
1. Name the procedure from the design; reduce matched pairs to one list of differences.
2. Check conditions: random sample or assignment, 10% if sampling without replacement, normal population or n ≥ 30 or (n < 30) no strong skew or outliers (pairs: on the differences).
3. Compute the interval with t* from df = n − 1.
```

**Score: Weak**

```
Weak: “A two-sample t-interval, since there are two measurements per runner.” It breaks step 1: before and after on the same runner are matched pairs, not two independent samples.
```

**Score: Full credit**

```
Full credit: (1) Each runner is measured before and after, so use a one-sample t-interval on the 10 differences. (2) The runners should be a random sample (under 10% of all such runners), and with n = 10 < 30 a plot of the 10 differences must show no strong skewness or outliers. (3) Mean of the differences ± t*·(SD of the differences)/√10, with df = 9.
```

**Link**

```
4.3 judges a claimed mean against this interval, and 4.7 builds the version for two independent samples.
```

## 4.3 Justifying a Claim Based on a Confidence Interval for a Population Mean or Mean Difference

**Know**

```
- The interval gives the plausible values of μ (or of the true mean difference).
- Interpret it as: we are C% confident the interval captures the true mean.
- Justifying a claim reads the interval already built; no new statistic or test is computed.
```

**Know: mechanism**

```
| Claimed value | What the interval supports |
| Inside the interval | plausible: no convincing evidence against it, but not proof it is true |
| Outside the interval | not plausible: convincing evidence against the claim |
```

**Score: steps**

```
1. Compare the claimed value with both endpoints of the interval.
2. Conclude about the parameter and population, in context and in non-definitive language.
```

**Score: Weak**

```
Weak: “Yes, the claim is proven true because 85 is a reasonable number.” It skips step 1 (85 is never compared with 78 and 94) and breaks step 2 with proof language.
```

**Score: Full credit**

```
Full credit: (1) 85 mg lies between 78 and 94 mg. (2) So 85 mg is a plausible value for the true mean caffeine content of this brand: the interval gives no convincing evidence against the claim, but it does not prove the mean is 85 mg.
```

**Link**

```
4.8 uses the same reading for a difference of two means, checking 0 when the claim is no difference.
```

## 4.4 Setting Up a Test for a Population Mean or Mean Difference

**Know**

```
- H₀: μ = μ₀ (paired data: true mean difference = 0); hypotheses are about μ, never x̄.
- Define μ in words, with its population.
- One-sample t-test, because σ is unknown and s estimates it; for matched pairs, test the differences.
```

**Know: mechanism**

```
Hₐ comes from the question's wording, decided before seeing the data:

| The question asks whether the mean is | Hₐ |
| greater than μ₀ | μ > μ₀ |
| less than μ₀ | μ < μ₀ |
| different from μ₀ | μ ≠ μ₀ |
```

**Score: steps**

```
1. Define μ in words and write H₀ and Hₐ about it.
2. Name the procedure and justify it (one-sample t-test: σ unknown).
3. Check conditions: random sample or assignment, 10% when sampling without replacement, and normal population or n ≥ 30 or (n < 30) no strong skew or outliers in the sample.
```

**Score: Weak**

```
Weak: “H₀: x̄ = 350, Hₐ: x̄ < 350, using a z-test.” It breaks step 1 (hypotheses about the sample mean, which is already known) and step 2 (z, although σ was never given).
```

**Score: Full credit**

```
Full credit: (1) μ = the true mean fill weight of all boxes; H₀: μ = 350 g, Hₐ: μ < 350 g, since the inspector suspects underfilling. (2) One-sample t-test, because the population standard deviation is unknown and must be estimated from the sample. (3) Then check that the boxes are a random sample of under 10% of all boxes, and n ≥ 30 or no strong skewness or outliers in the sample.
```

**Link**

```
4.5 carries this setup through to the t statistic, the p-value and the conclusion.
```

## 4.5 Carrying Out a Test for a Population Mean or Mean Difference

**Know**

```
- t = (x̄ − μ₀)/(s/√n), df = n − 1.
- p-value: if H₀ is true, the probability of a sample result at least as extreme as the one observed.
- p-value ≤ α: reject H₀; p-value > α: fail to reject H₀ (never “accept H₀”).
```

**Know: mechanism**

```
A small p-value makes the data unusual under H₀; it does not prove H₀ false:

| Decision | Conclusion about μ, in context |
| Reject H₀ | convincing evidence for Hₐ |
| Fail to reject H₀ | not convincing evidence for Hₐ; H₀ is not proven |
```

**Score: steps**

```
1. Compute t and df, then find the p-value.
2. Compare the p-value with α and decide: reject or fail to reject H₀.
3. Conclude about the parameter and population, in terms of Hₐ, in non-definitive language.
```

**Score: Weak**

```
Weak: “Since p > 0.05, we accept H₀ and prove the mean is 500 hours.” It breaks steps 2 and 3: the decision is “fail to reject”, and the conclusion claims proof of H₀.
```

**Score: Full credit**

```
Full credit: (1) t = (502 − 500)/(18/√40) ≈ 0.70, df = 39, two-sided p-value ≈ 0.49. (2) 0.49 > α = 0.05, so fail to reject H₀. (3) There is not convincing evidence that the true mean life of all batteries of this type differs from 500 hours.
```

**Link**

```
4.10 ends a two-sample test with the same decision and the same conclusion language.
```

## 4.6 Sampling Distributions for the Difference Between Two Sample Means

**Know**

```
- Mean of x̄₁ − x̄₂ = μ₁ − μ₂.
- Standard deviation = √(σ₁²/n₁ + σ₂²/n₂): a sum under the root even for a difference, because the samples are independent.
- Shape needs the normality condition in both samples.
```

**Know: mechanism**

```
Each sample gets its own shape justification:

| That sample's population | Basis for approximate normality |
| Known normal | any sample size |
| Not normal or unknown | n ≥ 30 (more if extreme skew) |

The difference is approximately normal only when both samples have a basis.
```

**Score: steps**

```
1. Write the mean and standard deviation of x̄₁ − x̄₂.
2. Justify the shape for sample 1.
3. Justify the shape for sample 2, then conclude about x̄₁ − x̄₂.
```

**Score: Weak**

```
Weak: “Yes, because sample B is large enough (n = 45 ≥ 30).” It skips step 2: sample A, with n₁ = 15, is justified only by its population being normal, and the answer never says so.
```

**Score: Full credit**

```
Full credit: (1) Mean μ₁ − μ₂; standard deviation √(σ₁²/15 + σ₂²/45). (2) Sample A's population is known normal, so n₁ = 15 is enough. (3) Sample B has n₂ = 45 ≥ 30. Both are justified, so x̄₁ − x̄₂ is approximately normal.
```

**Link**

```
4.7 replaces σ₁ and σ₂ with s₁ and s₂ in this standard deviation to get the two-sample standard error.
```

## 4.7 Constructing a Confidence Interval for the Difference Between Two Population Means

**Know**

```
- Parameter: μ₁ − μ₂, from two independent samples or groups.
- Interval: (x̄₁ − x̄₂) ± t*·√(s₁²/n₁ + s₂²/n₂).
- Conditions: random samples or random assignment (10% if sampling without replacement); both n ≥ 30, or both populations normal, or (if either n < 30) neither sample shows strong skewness or outliers.
```

**Know: mechanism**

```
| Piece | One sample (4.2) | Two independent samples |
| Statistic | x̄ | x̄₁ − x̄₂ |
| SE | s/√n | √(s₁²/n₁ + s₂²/n₂) |
| df | n − 1 | technology: between the smaller of n₁ − 1, n₂ − 1 and n₁ + n₂ − 2; not the pooled n₁ + n₂ − 2 |
```

**Score: steps**

```
1. Write SE = √(s₁²/n₁ + s₂²/n₂) with the numbers.
2. Take t* from the df technology gives, not n₁ + n₂ − 2.
3. Check both samples' conditions, then compute (x̄₁ − x̄₂) ± t*·SE.
```

**Score: Weak**

```
Weak: “Use df = n₁ + n₂ − 2 = 43 and plug into the pooled two-sample formula.” It breaks step 2: this course does not use the pooled df; df comes from technology.
```

**Score: Full credit**

```
Full credit: (1) SE = √(4²/20 + 5²/25) = √1.8 ≈ 1.34 cm. (2) t* for 95% confidence uses the df from technology, not the pooled 43. (3) Each sample must be random (10% condition if sampled), and with n₁ = 20 and n₂ = 25 below 30, each must show no strong skewness or outliers; then (34 − 31) ± t*·1.34 cm.
```

**Link**

```
4.8 judges a claim about μ₁ − μ₂ against this interval; for a claim of no difference, it checks whether 0 is inside.
```

## 4.8 Justifying a Claim Based on a Confidence Interval for the Difference Between Two Population Means

**Know**

```
- The interval gives plausible values of μ₁ − μ₂; the order of subtraction fixes what its sign means.
- x̄₁ ≠ x̄₂ is expected from random sampling even when μ₁ = μ₂; only the interval says whether the gap is convincing.
- If 0 is excluded, the endpoints give the plausible size of the difference.
```

**Know: mechanism**

```
| Interval for μ₁ − μ₂ | Reading |
| Entirely above 0 | convincing evidence that μ₁ > μ₂ |
| Entirely below 0 | convincing evidence that μ₁ < μ₂ |
| Contains 0 | no convincing evidence that the means differ |
```

**Score: steps**

```
1. State whether 0 is inside or outside the interval.
2. If outside, use the sign to name which population mean is larger.
3. Conclude in context, naming both populations, in non-definitive language.
```

**Score: Weak**

```
Weak: “The methods are different because 2.1 and 8.4 aren't zero.” It breaks step 1: the check is whether 0 lies between the endpoints, not whether the endpoints are nonzero; and it gives no direction (step 2).
```

**Score: Full credit**

```
Full credit: (1) The 90% interval for μ₁ − μ₂ (Method A minus Method B) is (2.1, 8.4) minutes, which does not contain 0. (2) Both endpoints are positive, so the interval points to μ₁ > μ₂. (3) There is convincing evidence that the true mean time for Method A is greater than for Method B, plausibly by 2.1 to 8.4 minutes.
```

**Link**

```
4.10 reaches a decision about μ₁ − μ₂ with a test and a p-value instead of an interval.
```

## 4.9 Setting Up a Test for the Difference Between Two Population Means

**Know**

```
- H₀: μ₁ − μ₂ = 0 (μ₁ = μ₂); Hₐ: μ₁ − μ₂ > 0, < 0 or ≠ 0, from the research question.
- Define μ₁ and μ₂ in words, each with its population.
- Two-sample t-test: independent samples or groups, population standard deviations unknown.
```

**Know: mechanism**

```
Match the test to the design:

| Situation | Test and H₀ |
| One group against a fixed value | one-sample t-test, H₀: μ = μ₀ |
| Two measurements on each subject or matched pair | t-test on the differences, H₀: true mean difference = 0 |
| Two independent groups | two-sample t-test, H₀: μ₁ − μ₂ = 0 |
```

**Score: steps**

```
1. Define μ₁ and μ₂ in words; write H₀ and Hₐ about μ₁ − μ₂.
2. Name the two-sample t-test and justify it.
3. Check the conditions for each sample: one sample's shape or 10% check says nothing about the other.
```

**Score: Weak**

```
Weak: “H₀: x̄₁ = x̄₂, Hₐ: x̄₁ > x̄₂, two-sample t-test.” It breaks step 1: the hypotheses are about sample means, not μ₁ and μ₂, and neither parameter is defined.
```

**Score: Full credit**

```
Full credit: (1) μ₁ and μ₂ = the true mean study hours of tutored and of non-tutored students; H₀: μ₁ − μ₂ = 0, Hₐ: μ₁ − μ₂ > 0, since the question is whether tutoring increases study time. (2) Two-sample t-test: the groups are independent and both population standard deviations are unknown. (3) Check random sampling or assignment, and 10% for each group if sampled; then both n ≥ 30, or both populations normal, or (if either n < 30) neither group's data strongly skewed or with outliers. The question gives no data to check these yet.
```

**Link**

```
4.10 computes the t statistic, df and p-value for these hypotheses and writes the conclusion.
```

## 4.10 Carrying Out a Test for the Difference Between Two Population Means

**Know**

```
- t = ((x̄₁ − x̄₂) − 0)/√(s₁²/n₁ + s₂²/n₂); df from technology, not n₁ + n₂ − 2.
- p-value ≤ α: reject H₀; p-value > α: fail to reject H₀.
- The conclusion is about μ₁ and μ₂, in terms of Hₐ, never a flat claim that one group is better.
```

**Know: mechanism**

```
The p-value is conditional:

- If μ₁ = μ₂ (and the conditions hold), a t statistic at least as extreme as the observed one, in the direction of Hₐ, occurs with probability equal to the p-value.
- A small p-value makes H₀ hard to believe; it does not prove Hₐ.
```

**Score: steps**

```
1. Compute t from both samples, take df from technology, and find the p-value.
2. Compare the p-value with α: reject or fail to reject H₀.
3. Conclude about μ₁ − μ₂ in terms of Hₐ, naming both populations, with convincing-evidence language.
```

**Score: Weak**

```
Weak: “Since p < 0.05, Group 1's commute time is definitely longer than Group 2's.” It breaks step 3: “definitely” is proof language, and it does not conclude in terms of Hₐ about the true mean commute times.
```

**Score: Full credit**

```
Full credit: (1) t = 2.41, df from technology, p-value = 0.018. (2) 0.018 < α = 0.05, so reject H₀. (3) There is convincing evidence that the true mean commute time differs between the two groups, and Group 1's larger sample mean suggests its true mean commute time is the longer one.
```

**Link**

```
On a mixed inference question, decide first: proportions (Unit 3), counts in a two-way table (chi-square, 3.14), or means (Unit 4); then, for means, one sample, paired or two independent samples.
```
