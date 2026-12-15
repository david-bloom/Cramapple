# AP Precalculus Cheat Sheet v3 drafts: u1a

DRAFTS FOR REVIEW. Generated from `proposed.json` by `cheat-sheet-v3-tools/drafts_md.py`; do not edit by hand.

## 1.1 Change in Tandem

**Know**

```
- As a function, each input has exactly one output; one output may come from several inputs.
- Not tested: "Discriminating between open intervals and closed intervals as it relates to intervals on which a function is increasing or intervals on which a function is decreasing."
```

**Know: mechanism**

```
Read a table, graph or verbal description like this:

| You see | Conclusion |
| One input paired with two outputs | Not a function of that input |
| Outputs rise as inputs increase on an interval | Increasing there |
| Outputs fall as inputs increase on an interval | Decreasing there |
```

**Score: steps**

```
1. Name the input (independent) and output (dependent) quantities.
2. Confirm each input gives exactly one output.
3. Describe, interval by interval, whether the output increases or decreases as the input increases; open or closed endpoints are both acceptable.
```

**Score: Weak**

```
Weak: "The classmate is right: it must be the open interval (2, 5) for full credit." It adds a requirement to step 3 that the course excludes.
```

**Score: Full credit**

```
Full credit: (3) Neither form is required. "Increasing on [2, 5]" and "increasing on (2, 5)" are both acceptable, because discriminating between open and closed intervals for increasing or decreasing behavior is outside the scope of the AP Precalculus course and exam.
```

**Link**

```
1.4 uses these intervals: where a polynomial switches between increasing and decreasing, it has a local maximum or minimum.
```

## 1.2 Rates of Change

**Know**

```
- An average rate of change needs two inputs: it describes an interval, not a point.
- The rate of change at a point can be approximated by average rates of change over small intervals containing it, if such values exist.
```

**Know: mechanism**

```
The average rate uses only the endpoint outputs:

| Average rate on [a, b] | What it says |
| Positive | f(b) > f(a): the output rose overall |
| Negative | f(b) < f(a): the output fell overall |
| Zero | f(b) = f(a); the output may still vary between a and b |
```

**Score: steps**

```
1. Name the two distinct inputs a and b.
2. Evaluate f(a) and f(b) from the rule, table or graph.
3. Compute [f(b) − f(a)]/(b − a) and state it as the rate over [a, b].
```

**Score: Weak**

```
Weak: "Judging by how steep the curve looks halfway between x = 1 and x = 4, the rate is about ..." It skips step 2: no output is evaluated, and the steepness near one point is not a rate over [1, 4].
```

**Score: Full credit**

```
Full credit: (1) a = 1, b = 4. (2) f(1) = 1² = 1, f(4) = 4² = 16. (3) (16 − 1)/(4 − 1) = 15/3 = 5, the average rate of change of f(x) = x² on [1, 4].
```

**Link**

```
1.3 puts several of these rates side by side, over consecutive equal-length intervals, to describe increasing behavior and concavity.
```

## 1.3 Rates of Change and Behavior of Graphs

**Know**

```
- Use this course's words: increasing, decreasing, concave up, concave down, or "the average rates of change increase over consecutive equal-length intervals".
- Not credited: describing a rate of change of a rate of change ("increasing at an increasing rate"); that language requires calculus.
```

**Know: mechanism**

```
What average rates over consecutive equal-length intervals support (a firm concavity claim needs the pattern on all small-length intervals):

| Average rates | Supports |
| All positive | Increasing |
| All negative | Decreasing |
| Getting larger | Concave up |
| Getting smaller | Concave down |
```

**Score: steps**

```
1. Compute average rates of change over consecutive equal-length intervals.
2. Use their sign for increasing or decreasing, and their trend for concavity.
3. State the result in that vocabulary, never as a rate of a rate.
```

**Score: Weak**

```
Weak: "The rate of change of the function is increasing at an increasing rate." It breaks step 3: a rate of a rate is calculus language and does not earn the point.
```

**Score: Full credit**

```
Full credit: (Illustrative numbers, chosen for this model answer.) (1) For f(x) = x² on [0, 1], [1, 2], [2, 3]: average rates 1, 3, 5. (2) All positive, and getting larger. (3) On [0, 3], f(x) = x² is increasing and concave up: its average rates of change increase over consecutive equal-length intervals.
```

**Link**

```
1.4 reads the switches: where a polynomial's graph switches between concave up and concave down, it has a point of inflection.
```

## 1.4 Polynomial Functions and Rates of Change

**Know**

```
- For outputs over equally spaced inputs, the least degree that fits is the least n for which the nth differences are constant (constant outputs: degree 0).
- Non-constant first differences rule out degree 1, not a polynomial.
```

**Know: mechanism**

```
Each round of differences lowers the degree by one, so, for nonconstant outputs:

| First constant round | Degree |
| 1st differences | 1 (linear) |
| 2nd differences | 2 (quadratic) |
| 3rd differences | 3 (cubic) |
| nth differences | n |
```

**Score: steps**

```
1. Subtract consecutive outputs to get first differences.
2. If a round is not constant, take differences of that round; repeat.
3. The first constant round gives the degree: the least degree that fits the data.
```

**Score: Weak**

```
Weak: "First differences 2, 6, 12, 20 are not constant, so the data are not polynomial." It stops before step 2: non-constant first differences only rule out degree 1.
```

**Score: Full credit**

```
Full credit: (1) First differences: 2, 6, 12, 20. (2) Second differences: 4, 6, 8, not constant; third differences: 2, 2. (3) The third round is the first constant one, so the data fit a degree-3 (cubic) polynomial.
```

**Link**

```
2.2 runs the same table test with ratios: over equally spaced inputs, outputs that change by a constant positive factor other than 1 support an exponential model.
```

## 1.5 Polynomial Functions and Complex Zeros

**Know**

```
- Count zeros with multiplicity: a degree-n polynomial has exactly n complex zeros.
- The conjugate pairing (a + bi and a − bi) needs real coefficients.
- So with real coefficients, nonreal zeros come in pairs, and an odd-degree polynomial has at least one real zero.
```

**Know: mechanism**

```
Which zeros show on the graph:

| Zero | Graph near it |
| Real, odd multiplicity | Output changes sign; crosses the x-axis |
| Real, even multiplicity | Output keeps its sign; tangent to the x-axis |
| Nonreal | No x-intercept |
```

**Score: steps**

```
1. Use the degree: that many zeros, counting multiplicity.
2. With real coefficients, add the conjugate of every nonreal zero.
3. Check that the list matches the degree.
```

**Score: Weak**

```
Weak: "2, −1 and 3 + 2i are the complete set of zeros." It skips step 2: 3 − 2i must also be a zero, and three zeros cannot complete a degree-4 polynomial.
```

**Score: Full credit**

```
Full credit: (1) Degree 4, so exactly 4 zeros counting multiplicity. (2) The coefficients are real, so 3 − 2i is a zero too. (3) Zeros: 2, −1, 3 + 2i, 3 − 2i, four in all, matching the degree.
```

**Link**

```
1.6 adds the ends: with the real zeros and their multiplicities fixed, the leading term decides where the graph comes from and where it goes.
```

## 1.6 Polynomial Functions and End Behavior

**Know**

```
- End behavior (x → ±∞) comes from the leading term aₙxⁿ: the highest degree, not the largest coefficient.
- Lower-degree terms shape the middle of the graph, not the ends.
```

**Know: mechanism**

```
Degree parity and the sign of aₙ give four patterns:

| Leading term | As x → −∞ | As x → ∞ |
| Even degree, aₙ > 0 | p(x) → ∞ | p(x) → ∞ |
| Even degree, aₙ < 0 | p(x) → −∞ | p(x) → −∞ |
| Odd degree, aₙ > 0 | p(x) → −∞ | p(x) → ∞ |
| Odd degree, aₙ < 0 | p(x) → ∞ | p(x) → −∞ |
```

**Score: steps**

```
1. Identify the leading term: the highest power of x, with its coefficient.
2. Note whether the degree is even or odd, and the sign of the coefficient.
3. State both ends, in limit notation.
```

**Score: Weak**

```
Weak: "Focus on 100x², since it has the biggest coefficient." It breaks step 1: the highest-degree term is −2x³.
```

**Score: Full credit**

```
Full credit: (1) For f(x) = −2x³ + 100x² + 5, the leading term is −2x³. (2) Odd degree, negative coefficient. (3) lim x→−∞ f(x) = ∞ and lim x→∞ f(x) = −∞; the 100x² term does not change the ends.
```

**Link**

```
1.7 applies the same leading-term idea to a quotient: a rational function's end behavior comes from the ratio of its numerator's and denominator's leading terms.
```

## 1.7 Rational Functions and End Behavior

**Know**

```
- End behavior of r(x) = p(x)/q(x) comes from the quotient of the leading terms of p and q.
- A horizontal asymptote describes the ends only: the graph may cross it at moderate x-values.
```

**Know: mechanism**

```
Compare the degrees first:

| Degrees | End behavior |
| Numerator < denominator | Horizontal asymptote y = 0 |
| Numerator = denominator | Horizontal asymptote y = ratio of leading coefficients |
| Numerator > denominator | No horizontal asymptote; ends follow the quotient of leading terms |
```

**Score: steps**

```
1. Find the degrees of the numerator and the denominator.
2. Match the comparison to its case.
3. State the end behavior, with the asymptote's value where there is one.
```

**Score: Weak**

```
Weak: "The denominator grows without bound, so f(x) → 0." It skips step 1: that holds only when the denominator's degree is larger, and here both are 2.
```

**Score: Full credit**

```
Full credit: (1) 3x² + 1 and 5x² − 4 both have degree 2. (2) Equal degrees: the ratio of leading coefficients. (3) lim x→±∞ f(x) = 3/5, so the horizontal asymptote is y = 3/5.
```

**Link**

```
In a rational model (1.14), the horizontal asymptote is the long-run value the modeled quantity approaches.
```
