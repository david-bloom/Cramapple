# AP Statistics Cheat Sheet v3 drafts: u1a

DRAFTS FOR REVIEW. Generated from `proposed.json` by `cheat-sheet-v3-tools/drafts_md.py`; do not edit by hand.

## 1.1 Introducing Statistics: What Can We Learn from Data?

**Know**

```
- Statistics answers an investigative question about a population when data vary from one individual to the next.
- A computed number is evidence toward that question, not the answer to it.
```

**Know: mechanism**

```
- A statistic does not answer the question until it is tied back to the question's variable, units and population.
- A question about a change ("does it increase?") needs a comparison: one sample mean alone, with no baseline, cannot show an increase.
```

**Score: steps**

```
1. Restate the investigative question in your own words before calculating.
2. Compute the statistic the question calls for, with units.
3. Interpret it in context: tie it back to the question, against a baseline when the question is about a change.
```

**Score: Weak**

```
Weak: “The sample mean yield is 14.2 pounds, so that's the answer.” It stops before step 3: the number is never tied back to whether the fertilizer increases yield.
```

**Score: Full credit**

```
Full credit: (1) The question: does the new fertilizer increase average tomato yield? (2) The sample mean yield is 14.2 pounds. (3) That mean is evidence gathered toward the question, but by itself it cannot establish an increase: that needs a comparison with a baseline yield (plants without the new fertilizer).
```

**Link**

```
Every hypothesis-test conclusion in Units 3 and 4 must answer the study's question in context, about the population parameter.
```

## 1.2 Variables

**Know**

```
- Classify a variable before choosing any graph or statistic.
- Digits do not make a variable quantitative: a zip code or ID number is a categorical label.
```

**Know: mechanism**

```
Two yes-or-no tests decide the type:

| Ask | Yes | No |
| Does averaging or subtracting two values give a meaningful result? | Quantitative | Categorical |
| If quantitative: are the possible values countable (e.g., whole numbers)? | Discrete | Continuous |
```

**Score: steps**

```
1. Ask whether arithmetic on the values (averaging, subtracting) means anything.
2. If not, call it categorical however it is written; if so, decide discrete or continuous.
3. Only then choose the graph or statistic that fits the type.
```

**Score: Weak**

```
Weak: “Zip code is quantitative because it's a number.” It breaks step 1: it judges by how the value is written, not by whether arithmetic on it means anything.
```

**Score: Full credit**

```
Full credit: (1) The average of two zip codes is a meaningless number, (2) so zip code is categorical, even though it is written with digits. (3) Summarize it with counts or proportions, not a mean.
```

**Link**

```
The type guides later inference: for example, proportions (Unit 3) for a categorical variable and means (Unit 4) for a quantitative one.
```

## 1.3 Tabular Representation and Summary Statistics for One Categorical Variable

**Know**

```
- Relative frequency = category count ÷ grand total of observational units.
- Each relative frequency lies between 0 and 1 (0% to 100%); together they sum to 1.
- Compare groups of different sizes with relative frequencies, not counts.
```

**Know: mechanism**

```
The denominator decides whether you have a proportion:

| Divide the count by | You get |
| The grand total of observational units | Proportions that sum to 1 |
| The number of categories (rows) | Not the relative frequency in general; it can exceed 1 |
```

**Score: steps**

```
1. Find the grand total: every observational unit in the table.
2. Divide each category's count by that total and label it as a proportion or percent.
3. Check that the relative frequencies sum to 1.
```

**Score: Weak**

```
Weak: “Pepperoni's relative frequency is 40/4 = 10.” It breaks step 2: it divides by the number of categories, and a relative frequency of 10 cannot be a proportion.
```

**Score: Full credit**

```
Full credit: (1) Total = 40 + 30 + 20 + 10 = 100 responses. (2) Pepperoni: 40/100 = 0.40; cheese 0.30, veggie 0.20, other 0.10. (3) 0.40 + 0.30 + 0.20 + 0.10 = 1.
```

**Link**

```
Unit 3's sample proportion p̂ is built the same way: the count of successes divided by the sample size n.
```

## 1.4 Graphical Representations for One Categorical Variable

**Know**

```
- Bar chart bars are separated by gaps: categories are not points on a number line. Touching bars (a histogram) mean a quantitative scale.
- The vertical axis shows counts or relative frequencies: read it before comparing bar heights.
```

**Know: mechanism**

```
When are bar heights on two charts comparable?

| Chart A axis | Chart B axis | Compare heights? |
| Relative frequency, same range | Relative frequency, same range | Yes |
| Counts (0 to 50) | Relative frequency (0 to 1) | No: convert to one scale first |
```

**Score: steps**

```
1. Draw equal-width bars with gaps and a labelled, evenly scaled axis.
2. Before comparing charts, read each vertical axis: counts or relative frequencies, and its range.
3. If the scales differ, put both on one scale: relative frequencies to compare proportions.
```

**Score: Weak**

```
Weak: “Town A has more dog owners since its bar is visually taller than Town B's.” It skips step 2: Town A's axis is counts, Town B's is relative frequencies.
```

**Score: Full credit**

```
Full credit: (2) Town A's axis is counts (0 to 50) and Town B's is relative frequencies (0 to 1), so raw bar heights cannot be compared. (3) Convert Town A's count of dog owners to a relative frequency (÷ Town A's total), then compare the two proportions.
```

**Link**

```
Topic 2.1 compares a categorical variable across groups with side-by-side and segmented bar charts; the same-scale check applies there.
```

## 1.5 Graphical Representations for One Quantitative Variable

**Know**

```
- The same data can show or hide a gap or cluster depending on the graph: choosing the graph is part of the answer.
- To justify the choice, say what each graph displays: each value, bin counts or five numbers.
```

**Know: mechanism**

```
| Graph | Shows each value? | Shows a gap within one bin's range? |
| Dotplot | Yes | Yes |
| Stem-and-leaf plot | Yes (each leaf) | Yes |
| Histogram | No: count per bin | No |
| Boxplot (1.8) | No: five-number summary | No |
```

**Score: steps**

```
1. Name the graph that shows the feature asked about.
2. Say what it displays (each individual value) that the other graph does not.
3. Say what the other graph shows instead (bin counts or five numbers), so the feature is hidden.
```

**Score: Weak**

```
Weak: “Both show the gap equally well, since they display the same data.” It breaks step 2: the same data does not mean the same information is displayed.
```

**Score: Full credit**

```
Full credit: (1) The stem-and-leaf plot better reveals the gap between the scores 71 and 79, (2) because it keeps every score as a leaf. (3) The histogram's 70–79 bin shows only how many scores fall in that bin, not where they lie within it.
```

**Link**

```
In Unit 4, a graph of the sample data (such as a dotplot) is how you check a small sample (n < 30) for strong skewness or outliers before a t procedure.
```

## 1.6 Descriptions for One Quantitative Variable Distributions

**Know**

```
- Modality and normality can never be read from a boxplot.
- A boxplot's only shape evidence is the lengths of its sections and whiskers on each side of the median: a clearly longer side is evidence of skew toward that side.
```

**Know: mechanism**

```
The graph you are given limits the shape claim:

| Graph given | Shape claims it supports |
| Histogram, dotplot or stem-and-leaf plot | Skew or symmetry, modality (unimodal, bimodal, uniform), gaps, clusters |
| Boxplot only | A skew direction, backed by section lengths; no modality or normality |
```

**Score: steps**

```
1. Name the graph given and the shape claims it can support.
2. Compare the two sides (for a boxplot: whisker lengths and the median's place in the box) and, where one side is clearly longer, name the skew toward it.
3. State the shape in context with that evidence.
```

**Score: Weak**

```
Weak: “The distribution looks approximately normal based on the boxplot.” It breaks step 1: it makes a claim a boxplot cannot support, since normality cannot be read from one.
```

**Score: Full credit**

```
Full credit: (1) Only a boxplot is given, so no claim of normality or modality; compare its sides. (2) The right whisker is longer, and the median is closer to Q₁ than to Q₃, (3) so the distribution of delivery times appears skewed right.
```

**Link**

```
Shape picks the summary in 1.7: with strong skew or outliers, the median and IQR describe center and spread better than the mean and standard deviation.
```

**Remember it**

```
SOCS
```

## 1.7 Summary Statistics for One Quantitative Variable

**Know**

```
- The CED gives two outlier rules with no stated preference: 1.5 × IQR beyond Q₁ or Q₃, or more than 2 standard deviations from the mean. Either earns credit with its calculation shown.
- A mean-versus-median claim needs the actual values from the problem, not just words.
```

**Know: mechanism**

```
What two groups' summaries can tell you about the combined data:

| Known for each group | Combined value from them? |
| Mean and size | Mean: yes, (n₁x̄₁ + n₂x̄₂) ÷ (n₁ + n₂) |
| Median | Median: not in general; re-sort all the values |
```

**Score: steps**

```
1. Put all values from both groups into one ordered list.
2. Find the middle position (with an even count, the mean of the two middle values).
3. State the median as a number, in context.
```

**Score: Weak**

```
Weak: “The combined median is 16, the average of the two group medians.” It skips step 1: two group medians alone do not, in general, determine the combined median.
```

**Score: Full credit**

```
Full credit: (Illustrative numbers, chosen for this model answer.) (1) A: 10, 11, 12, 13, 14 (median 12); B: 20, 20, 20, 21, 22 (median 20). Combined: 10, 11, 12, 13, 14, 20, 20, 20, 21, 22. (2) 10 values, so the median is the mean of the 5th and 6th: (14 + 20)/2 = 17. (3) The combined median is 17, not 16.
```

**Link**

```
Unit 4 builds on x̄ and s from here: the standard error of a sample mean is s/√n.
```

**Remember it**

```
SOCS
```
