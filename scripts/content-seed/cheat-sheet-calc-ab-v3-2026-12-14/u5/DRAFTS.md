# AP Calculus AB Cheat Sheet v3 drafts: u5

DRAFTS FOR REVIEW. Generated from `proposed.json` by `cheat-sheet-v3-tools/drafts_md.py`; do not edit by hand.

## 5.1 Using the Mean Value Theorem

**Know**

```
- MVT: if f is continuous on [a, b] and differentiable on (a, b), then at least one c in (a, b) has f′(c) = (f(b) − f(a))/(b − a).
- Meaning: the instantaneous rate at c equals the average rate of change over [a, b].
```

**Know: mechanism**

```
When the theorem guarantees c:

| Situation | Conclusion |
| Both hypotheses hold | at least one c in (a, b) exists |
| f not differentiable at even one interior point | no guarantee: such a c may not exist |
| f a polynomial, or a sum or product of familiar differentiable functions | one sentence justifies both hypotheses |
```

**Score: steps**

```
1. State that f is continuous on [a, b] and differentiable on (a, b), with the reason.
2. Compute the average rate of change (f(b) − f(a))/(b − a).
3. Solve f′(c) = that value and keep only c in (a, b).
```

**Score: Weak**

```
Weak: “Average rate (18 − 0)/3 = 6; 3c² − 3 = 6, so c = √3.” It skips step 1: no continuity or differentiability sentence, so the justification is missing even though c is right.
```

**Score: Full credit**

```
Full credit: For f(x) = x³ − 3x on [0, 3]: (1) f is a polynomial, so it is continuous on [0, 3] and differentiable on (0, 3). (2) f is 0 at x = 0 and 18 at x = 3, so the average rate is (18 − 0)/3 = 6. (3) f′(c) = 3c² − 3 = 6 gives c² = 3; c = √3 lies in (0, 3), and −√3 does not.
```

**Link**

```
5.2's Extreme Value Theorem also needs continuity on a closed interval: state that hypothesis the same way there.
```

## 5.2 Extreme Value Theorem, Global Versus Local Extrema, and Critical Points

**Know**

```
- EVT: if f is continuous on a closed interval [a, b], f has a global max and a global min on [a, b].
- EVT says the extrema exist; it does not locate them.
- Critical point: an x in the domain of f where f′(x) = 0 or f′(x) is undefined.
```

**Know: mechanism**

```
Where a global extremum of a continuous f on [a, b] can occur:

| Candidate | Global extremum? |
| Critical point in (a, b) | possibly: a value comparison or an interval-wide f′ sign argument confirms it |
| Endpoint a or b | possibly: it must be on the list |
| Any other x | no |
```

**Score: steps**

```
1. Confirm f is continuous on the closed interval, so EVT applies.
2. Set f′(x) = 0 and find where f′ is undefined, showing the work for each critical x.
3. Evaluate f at the critical points in the interval and at both endpoints; compare.
```

**Score: Weak**

```
Weak: “f′(x) = 3x² − 12x = 0 gives x = 0 and x = 4, so the max is at x = 0 and the min at x = 4.” It breaks step 3: the endpoints x = −1 and x = 5 are never evaluated.
```

**Score: Full credit**

```
Full credit: For f(x) = x³ − 6x² + 5 on [−1, 5]: (1) f is a polynomial, continuous on [−1, 5]. (2) f′(x) = 3x² − 12x = 3x(x − 4) = 0 gives x = 0 and x = 4. (3) At x = −1, 0, 4, 5, f = −2, 5, −27, −20: absolute max 5 at x = 0, absolute min −27 at x = 4.
```

**Link**

```
5.4 takes the same critical points and classifies each one as a local max, a local min or neither.
```

## 5.3 Determining Intervals on Which a Function Is Increasing or Decreasing

**Know**

```
- f′ > 0 on an interval ⇒ f is increasing there; f′ < 0 ⇒ f is decreasing.
- The sign chart for f′ breaks at every x where f′ = 0 or f′ is undefined.
- Answer in x-intervals and name f′: “f is increasing on (2, ∞) because f′ > 0 there.”
```

**Know: mechanism**

```
Why two values of f cannot prove it:

| Evidence | What it shows |
| f(3) > f(1) | only that f ends higher; f may dip in between |
| sign of f′ at a test point in each sign-chart interval | the sign of f′ on that whole interval |
```

**Score: steps**

```
1. Solve f′(x) = 0 and find where f′ is undefined, to get the break points.
2. Test the sign of f′ at one point in each interval.
3. Report increasing where f′ > 0 and decreasing where f′ < 0, as x-intervals.
```

**Score: Weak**

```
Weak: “f(3) = 0 > f(1) = −2, so f is increasing on [1, 3].” It skips step 2: with no f′ sign test, it misses that f decreases on (1, 2).
```

**Score: Full credit**

```
Full credit: For f(x) = x³ − 3x²: (1) f′(x) = 3x² − 6x = 3x(x − 2) = 0 gives x = 0 and x = 2. (2) f′(−1) = 9 > 0, f′(1) = −3 < 0, f′(3) = 9 > 0. (3) f is increasing on (−∞, 0) and (2, ∞) because f′ > 0 there, and decreasing on (0, 2) because f′ < 0 there.
```

**Link**

```
5.4 reads this same f′ sign chart at each critical point to name local maxima and minima.
```

## 5.4 Using the First Derivative Test

**Know**

```
- f′(c) = 0 or f′(c) undefined makes c (in the domain of f) a critical point; it does not make c an extremum.
- Justify by naming f′ and its sign change: “f′ changes from positive to negative at x = −1, so f has a relative maximum there.”
- This is a local test: on its own it does not justify an absolute extremum (5.5).
```

**Know: mechanism**

```
For f continuous at the critical point c, read f′ from left to right through c:

| f′ left of c | f′ right of c | f at c |
| positive | negative | local max |
| negative | positive | local min |
| positive | positive | neither |
| negative | negative | neither |
```

**Score: steps**

```
1. Find each critical point from f′(x) = 0 or where f′ is undefined.
2. Test the sign of f′ on both sides of each one.
3. Name a local max, a local min or neither from the sign change, citing f′.
```

**Score: Weak**

```
Weak: “f′(−1) = 0 and f′(3) = 0, so x = −1 is a local max and x = 3 is a local min.” It skips step 2: f′ is never tested on either side, so nothing justifies the labels.
```

**Score: Full credit**

```
Full credit: For f(x) = x³ − 3x² − 9x + 5: (1) f′(x) = 3x² − 6x − 9 = 3(x − 3)(x + 1) = 0 gives x = −1 and x = 3. (2) Test points x = −2, 0, 4 give f′ = 15 > 0, −9 < 0, 15 > 0. (3) f′ changes from positive to negative at x = −1: local max, f(−1) = 10. f′ changes from negative to positive at x = 3: local min, f(3) = −22.
```

**Link**

```
5.7 gives a second local test, the sign of f″(c), and falls back to this one when f″(c) = 0.
```

## 5.5 Using the Candidates Test to Determine Absolute Extrema

**Know**

```
- Candidates Test (f continuous on [a, b]): evaluate f, not f′, at every critical point in (a, b) and at both endpoints; the largest value is the absolute max, the smallest the absolute min.
- A local argument alone (First or Second Derivative Test) does not earn the justification point for an absolute extremum; it can still earn the answer point.
```

**Know: mechanism**

```
CED global justifications, f continuous on [a, b]:

| Argument | Justifies an absolute extremum? |
| Table of f at all critical points and both endpoints | yes |
| f′ > 0 for a < x < c and f′ < 0 for c < x < b | yes (max at c) |
| Local max at c, the only critical point on the interval | yes |
| only a local f′ sign change at c | no |
```

**Score: steps**

```
1. List the candidates: critical points in (a, b) and both endpoints.
2. Evaluate f at each candidate.
3. Name the absolute max and min from that comparison, with each value and the x where it occurs.
```

**Score: Weak**

```
Weak: “g′ changes from negative to positive at x = 2, so x = 2 gives the absolute minimum.” It skips step 1: the endpoints never enter, so a local sign change cannot justify an absolute minimum.
```

**Score: Full credit**

```
Full credit: For g(x) = x⁴ − 8x² on [−1, 3]: (1) g′(x) = 4x(x − 2)(x + 2) = 0 gives x = 0 and x = 2 in the interval (x = −2 is outside); candidates −1, 0, 2, 3. (2) At x = −1, 0, 2, 3, g = −7, 0, −16, 9. (3) Absolute max 9 at x = 3; absolute min −16 at x = 2.
```

**Link**

```
5.11 uses this global justification to show an optimization candidate really is the maximum or minimum.
```

## 5.6 Determining Concavity

**Know**

```
- f″ > 0 on an interval ⇒ f is concave up there (f′ increasing); f″ < 0 ⇒ concave down (f′ decreasing).
- Concavity comes from the sign of f″, never from the sign of f′.
```

**Know: mechanism**

```
Same chart method, different derivative:

| Question | Chart the sign of | Break points |
| Increasing or decreasing (5.3) | f′ | f′ = 0 or undefined |
| Concave up or down | f″ | f″ = 0 or undefined |
```

**Score: steps**

```
1. Find f″ and where f″ = 0 or is undefined.
2. Test the sign of f″ in each interval.
3. Report concave up where f″ > 0 and concave down where f″ < 0, as x-intervals.
```

**Score: Weak**

```
Weak: “h′(x) = 4x³ − 12x; testing h′ at x = −2, 0 and 2 gives the concavity intervals.” It breaks step 1: h″ is never found, so the chart shows slope direction, not concavity.
```

**Score: Full credit**

```
Full credit: For h(x) = x⁴ − 6x²: (1) h″(x) = 12x² − 12 = 12(x − 1)(x + 1) = 0 at x = −1 and x = 1. (2) Test points x = −2, 0, 2 give h″ = 36 > 0, −12 < 0, 36 > 0. (3) h is concave up on (−∞, −1) and (1, ∞) and concave down on (−1, 1).
```

**Link**

```
5.7 uses the sign of f″ at a single critical point to classify a local extremum.
```

## 5.7 Using the Second Derivative Test

**Know**

```
- Second Derivative Test, at c with f′(c) = 0: f″(c) > 0 ⇒ local min; f″(c) < 0 ⇒ local max.
- f″(c) = 0: the test is inconclusive; switch to the First Derivative Test (5.4).
```

**Know: mechanism**

```
- Why it works: f′(c) = 0 with f concave up (f″(c) > 0) puts c at a bottom of the curve; concave down puts c at a top.
- f″(c) = 0 fits any outcome: x⁴ has a local min at 0, while x³ has neither, so f″(c) = 0 alone decides nothing.
```

**Score: steps**

```
1. Confirm f′(c) = 0.
2. Evaluate f″(c) and check that it is nonzero.
3. Classify from the sign of f″(c); if f″(c) = 0, classify from the sign change of f′ instead.
```

**Score: Weak**

```
Weak: “k″(0) = 0, which is not negative, so x = 0 is a local minimum.” It breaks step 2: k″(0) = 0 makes the test inconclusive, so no classification follows from it.
```

**Score: Full credit**

```
Full credit: For k(x) = x⁴: (1) k′(x) = 4x³ = 0 gives x = 0. (2) k″(x) = 12x² is 0 at x = 0: the Second Derivative Test is inconclusive. (3) First Derivative Test: k′ < 0 for x < 0 and k′ > 0 for x > 0, so k has a local minimum at x = 0.
```

**Link**

```
5.11 can use the sign of the objective's second derivative to show a candidate is a local max or min, then a global argument finishes it.
```

## 5.8 Sketching Graphs of Functions and Their Derivatives

**Know**

```
- Every feature drawn traces back to a sign chart: f′ for increasing, decreasing and local extrema; f″ for concavity and inflection points.
- Inflection point: a point where f is continuous and its concavity changes, shown by a sign change of f″.
```

**Know: mechanism**

```
The two charts together fix the shape of f:

| f′ | f″ | f is |
| + | + | increasing, concave up |
| + | − | increasing, concave down |
| − | + | decreasing, concave up |
| − | − | decreasing, concave down |
```

**Score: steps**

```
1. Build the f′ sign chart: increasing, decreasing, local max and min.
2. Build the f″ sign chart: concave up, concave down, inflection points.
3. Sketch through the labelled points so every feature matches both charts.
```

**Score: Weak**

```
Weak: An S-shaped curve through a few plotted points, with a high point and a low point labelled by eye. It skips steps 1 and 2: no m′ or m″ is found, so no feature is justified.
```

**Score: Full credit**

```
Full credit: For m(x) = −x³ + 3x: (1) m′(x) = −3x² + 3 = −3(x − 1)(x + 1); test points x = −2, 0, 2 give m′ = −9, 3, −9, so local min (−1, −2) and local max (1, 2). (2) m″(x) = −6x is positive for x < 0 and negative for x > 0: inflection point (0, 0). (3) The sketch falls, rises, then falls, concave up left of 0 and concave down right of 0, through those three points.
```

**Link**

```
5.9 runs this in reverse: given only the graph of f′, read where f has its extrema and inflection points.
```

## 5.9 Connecting a Function, Its First Derivative, and Its Second Derivative

**Know**

```
- Name the function you mean (f, f′ or f″) in every justification, never “it” or “the function” (CED).
- Not “f is increasing because it's going up”: cite the sign of f′.
```

**Know: mechanism**

```
Reading a graph of f′ as statements about f:

| Graph of f′ | f |
| above / below the x-axis | increasing / decreasing |
| crosses from − to + | local min |
| crosses from + to − | local max |
| rising / falling | concave up / concave down |
| peak or valley (rising to falling, or the reverse) | inflection point |
```

**Score: steps**

```
1. State which function's graph is shown.
2. Translate its features into features of f (sign changes of f′ give extrema; peaks or valleys of f′, where it switches between rising and falling, give inflection points).
3. Write each conclusion about f, naming the derivative used.
```

**Score: Weak**

```
Weak: “The graph of f′ = 4 − x² has a maximum at x = 0, so f has a local maximum at x = 0.” It breaks step 2: a peak of f′ is an inflection point of f, and f′ does not change sign at x = 0.
```

**Score: Full credit**

```
Full credit: (1) The graph shown is f′(x) = 4 − x². (2) f′ changes from negative to positive at x = −2 and from positive to negative at x = 2; f″(x) = −2x changes from positive to negative at x = 0. (3) So f has a local min at x = −2, a local max at x = 2 and an inflection point at x = 0.
```

**Link**

```
6.5 reads a given graph of a continuous f as the derivative of g(x) = ∫ from a to x of f(t) dt, so this same translation applies to g.
```

## 5.10 Introduction to Optimization Problems

**Know**

```
- The setup is complete only when the objective is a function of one variable, with the constraint substituted in and the domain stated.
- Differentiating a two-variable formula such as A = xy first does not earn the setup point.
```

**Know: mechanism**

```
- The constraint links the variables: solve it for one variable and substitute, so the objective depends on one variable only.
- The domain comes from the constraint too. In the garden, each length must be positive, so x > 0 and y = 40 − 2x > 0 give 0 < x < 20.
```

**Score: steps**

```
1. Define each variable and what it measures.
2. Write the objective, then use the constraint to reduce it to one variable.
3. State the domain the constraint implies.
```

**Score: Weak**

```
Weak: “A = xy, so dA/dx = y + x(dy/dx) = 0.” It skips step 2: the fencing constraint is never used to eliminate y.
```

**Score: Full credit**

```
Full credit: Garden against a wall, 40 ft of fencing for three sides: (1) x = each fenced side perpendicular to the wall, y = the fenced side parallel to it, in feet. (2) 2x + y = 40, so y = 40 − 2x and A(x) = x(40 − 2x) = 40x − 2x². (3) Domain 0 < x < 20; only now differentiate.
```

**Link**

```
5.11 finishes this same garden: differentiate A(x), justify the maximum and answer in square feet.
```

## 5.11 Solving Optimization Problems

**Know**

```
- Setting the objective's derivative equal to 0 gives candidates, not a justified answer.
- Keep only candidates inside the domain set up in 5.10.
```

**Know: mechanism**

```
Choosing the justification:

| Situation | Justify with |
| Objective continuous on a closed interval | compare the objective at critical points and endpoints (5.5) |
| Objective continuous on an interval with only one critical point | its local max or min (by the first or second derivative) is the absolute one |
```

**Score: steps**

```
1. Differentiate the objective and solve for its critical points.
2. Justify that the candidate gives the requested max or min.
3. Compute the quantity asked for and state it in context with units.
```

**Score: Weak**

```
Weak: “A′(x) = 40 − 4x = 0, so x = 10.” It stops after step 1: nothing shows x = 10 gives a maximum, and no area in square feet is given.
```

**Score: Full credit**

```
Full credit: For A(x) = 40x − 2x² on 0 < x < 20: (1) A′(x) = 40 − 4x = 0 gives x = 10. (2) A″(x) = −4 < 0, so x = 10, the only critical point on the domain, gives a local and therefore absolute maximum. (3) y = 40 − 2(10) = 20; the maximum area is A(10) = 200 square feet, with sides 10 ft by 20 ft.
```

**Link**

```
Accumulation-function questions in Units 6 and 8 score the same justified extremum and answer in context.
```

## 5.12 Exploring Behaviors of Implicit Relations

**Know**

```
- Chain rule on y-terms: d/dx(y²) = 2y·dy/dx, because y depends on x.
- No need to solve for y first: dy/dx may contain both x and y.
```

**Know: mechanism**

```
What each kind of term becomes under d/dx:

| Term | d/dx |
| x² | 2x |
| y³ | 3y²·dy/dx |
| xy | y + x·dy/dx |
| constant | 0 |
```

**Score: steps**

```
1. Differentiate each term with respect to x, attaching dy/dx wherever y is differentiated.
2. Solve algebraically for dy/dx.
3. For a horizontal tangent, set dy/dx = 0 and find the points on the relation where dy/dx is defined.
```

**Score: Weak**

```
Weak: “d/dx(y²) = 0, so 2x + 0 = 0.” It breaks step 1: y is treated as a constant, so no dy/dx factor appears.
```

**Score: Full credit**

```
Full credit: For x² + y² = 25: (1) 2x + 2y·dy/dx = 0. (2) dy/dx = −x/y. (3) dy/dx = 0 when x = 0 (with y ≠ 0), giving the points (0, 5) and (0, −5).
```

**Link**

```
7.3's slope fields plot dy/dx expressions in both x and y, like −x/y here, at points of the plane.
```
