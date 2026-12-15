# AP Statistics Cheat Sheet v3 drafts: u1b

DRAFTS FOR REVIEW. Generated from `proposed.json` by `cheat-sheet-v3-tools/drafts_md.py`; do not edit by hand.

## 1.8 Graphical Representations of Summary Statistics for One Quantitative Variable

**Know**

```
- A boxplot shows the quartiles, the median, whisker ends at the most extreme non-outliers and each outlier as a point: modality, gaps and clusters cannot be read from it.
- Each quarter of the plot (an outer quarter counts its outliers) holds about 25% of the values; a longer quarter means more spread, not more values.
```

**Know: mechanism**

```
Read skew from the box, whiskers and outlier points together, then place the mean:

| Longer side | Suggests | Mean vs median |
| Neither: about mirrored | Rough symmetry | Close |
| Right | Skew to the right | Mean usually larger |
| Left | Skew to the left | Mean usually smaller |
```

**Score: steps**

```
1. Find the cutoffs of the outlier rule in use; for 1.5 × IQR: Q₁ − 1.5·IQR and Q₃ + 1.5·IQR.
2. Flag every value beyond a cutoff as an outlier.
3. End each whisker at the most extreme non-outlier and plot each outlier as its own point.
```

**Score: Weak**

```
Weak: “The right whisker should extend to the maximum value, 52.” It breaks step 3: 52 is flagged as an outlier, so the whisker must stop at the largest non-outlier and 52 be plotted as its own point.
```

**Score: Full credit**

```
Full credit: (1) IQR = 20 − 10 = 10, so the cutoffs are 10 − 15 = −5 and 20 + 15 = 35. (2) 52 > 35, so 52 is an outlier; the minimum, 2, is above −5, so there are no low outliers. (3) The right whisker stops at the largest value at or below 35 and 52 is plotted as a separate point; the left whisker runs to 2.
```

**Link**

```
Unit 4's inference for a mean with a small sample (n < 30) checks the sample for strong skewness or outliers, and a boxplot drawn this way shows both.
```

## 1.9 Comparisons of the Distributions for One Quantitative Variable

**Know**

```
- With μ and σ unknown, use x̄ and s in the same z formula, read the same way; the CED gives no separate sample notation.
- z has no units, so it compares positions across different scales.
- Comparing distributions: cover center, variability, shape and unusual features, with explicit comparison words ("greater than", "similar to").
```

**Know: mechanism**

```
- z divides a gap by its own group's SD: with the example's SDs, a 10-point gap is 2 SDs on Test A (SD 5) but only 0.1 SD on Test B (SD 100).
- The sign gives the side of the mean; a larger |z| means farther from its own group's mean, in SDs.
```

**Score: steps**

```
1. Compute each individual's z with that individual's own group's mean and SD.
2. Interpret each z in context: how many SDs above or below its own group's mean.
3. Compare the z-scores, not the raw values or raw gaps, and state who stands higher relative to their group.
```

**Score: Weak**

```
Weak: “Josh did better because his score is 80 points above his test's mean, compared to Maria's 10 points above hers.” It skips step 1: raw gaps on tests with SDs of 5 and 100 are not on one scale.
```

**Score: Full credit**

```
Full credit: (1) Maria: z = (80 − 70) ÷ 5 = 2.0; Josh: z = (580 − 500) ÷ 100 = 0.8. (2) Maria scored 2.0 SDs above Test A's mean; Josh scored 0.8 SD above Test B's mean. (3) 2.0 > 0.8, so Maria performed better relative to her own test's distribution.
```

**Link**

```
Every standardized test statistic in Units 3 and 4 has this same shape: (statistic − parameter) ÷ standard error.
```

**Remember it**

```
z = (value − mean) ÷ standard deviation
```

## 1.10 The Investigative Question Revisited and Data Collection

**Know**

```
- Tracking or measuring subjects over time, even repeatedly, is still observational unless the researcher assigned a treatment.
- An observational study shows association only: a confounding variable, associated with both the explanatory and response variables, may explain the link.
```

**Know: mechanism**

```
Classify by what the researcher did:

| Researcher | Study type |
| Assigns treatments to units | Experiment |
| Records only; units selected now, data gathered into the future | Prospective observational |
| Records only; data from the past gathered | Retrospective observational |
| Asks people a standard set of questions | Survey (observational) |
```

**Score: steps**

```
1. Ask whether the researcher imposed a treatment: yes is an experiment, no is an observational study.
2. Only if observational, name the direction in time: data gathered forward from now is prospective; data from the past is retrospective.
```

**Score: Weak**

```
Weak: “This is an experiment because the researchers followed the runners' knee health over five years.” It skips step 1: following subjects over time is not imposing a treatment.
```

**Score: Full credit**

```
Full credit: (1) The runners trained however they chose and the researchers only recorded outcomes, so no treatment was imposed: this is an observational study. (2) Data are gathered forward from now over five years, so it is a prospective observational study.
```

**Link**

```
1.13 sets out what an experiment needs (comparison, random assignment, replication, direct control) before its cause-and-effect conclusion holds.
```

## 1.11 Random Sampling

**Know**

```
- Name the method from how units were selected; "randomness was used" fits SRS, stratified, cluster and systematic sampling alike.
- "Every unit in the chosen groups" signals cluster; "a random sample from within each group" signals stratified.
```

**Know: mechanism**

```
Stratified and cluster sampling are near-opposites:

| Feature | Stratified | Cluster |
| Groups are ideally | Alike inside (homogeneous strata) | Each like the whole population |
| Random step picks | Units within every stratum | An SRS of whole clusters |
| Groups left unsampled | None | All clusters not chosen |
```

**Score: steps**

```
1. Say what the random step picks (individual units or whole groups) and which groups end up in the sample.
2. Name the matching method and contrast it with the one it is confused with.
```

**Score: Weak**

```
Weak: “This is a stratified random sample because buildings were randomly chosen and then surveyed.” It skips step 1: it notices randomness but not that whole buildings were picked and most were never sampled.
```

**Score: Full credit**

```
Full credit: (1) The random step picks 8 whole buildings of the 200, and every household in only those 8 is surveyed; the other 192 buildings contribute no households. (2) This is a cluster sample with buildings as clusters; a stratified sample would take a random sample of households from within every one of the 200 buildings.
```

**Link**

```
Every inference procedure in Units 3 and 4 starts by checking that the data come from a random sample or random assignment.
```

## 1.12 Potential Problems with Sampling

**Know**

```
- Bias: a systematic error that makes a statistic consistently larger or consistently smaller than the parameter; a larger sample does not remove it.
- Name the bias type that fits each flaw described; confounding and small sample size are not sampling-bias types.
```

**Know: mechanism**

```
| Flaw | Potential bias | Random selection fixes it? |
| All volunteers | Voluntary response | Yes, if it replaces volunteering |
| Part of population omitted or less likely chosen | Undercoverage | Not if the list omits them |
| Chosen people do not respond | Nonresponse | No |
| Wording or self-report shifts answers | Response | No |
```

**Score: steps**

```
1. Give every individual a unique label (all the same length if reading random digits).
2. State the range of random numbers and what happens to repeats and numbers outside the range.
3. State how a number selects an individual, and when to stop.
```

**Score: Weak**

```
Weak: “Use a random number generator to pick 10 students from the class.” It skips steps 2 and 3: no number range, no rule for repeats and no mapping from a number to a student.
```

**Score: Full credit**

```
Full credit: (1) Label the 30 students 01 to 30. (2) Generate random two-digit numbers; skip 00, 31 to 99 and any repeat. (3) Each kept number selects the student with that label; stop when 10 different students are selected.
```

**Link**

```
1.13's random assignment uses the same label, range, repeat and mapping steps to assign units to treatments.
```

## 1.13 Experimental Design

**Know**

```
- Random assignment tends to balance extraneous variables across treatment groups; that is what lets a well-designed experiment support cause and effect.
- The placebo effect is not the placebo or a belief: it is a measured difference, so it needs a placebo group and a no-treatment group.
```

**Know: mechanism**

```
Two separate random steps decide two separate conclusions:

| Units were | Random assignment | No random assignment |
| Randomly selected | Cause and effect, for the population | Association, for the population |
| Volunteers | Cause and effect, only for units like these | Association, only for units like these |
```

**Score: steps**

```
1. Identify the two groups needed: one given a placebo and one given no treatment.
2. Define the placebo effect as the difference between their average responses, naming the response in context.
```

**Score: Weak**

```
Weak: “The placebo effect is when the pill group imagines feeling better because they believe they received real medicine.” It skips both steps: it describes a belief, never uses the no-treatment group and never compares averages.
```

**Score: Full credit**

```
Full credit: (1) Groups: the sugar-pill group and the group given nothing. (2) The placebo effect is the difference between the sugar-pill group's average reported pain relief and the no-treatment group's average reported pain relief.
```

**Link**

```
Unit 4's inference for means analyzes these designs: two-sample procedures for completely randomized designs with two treatments, paired procedures on the differences for matched pairs.
```
