# AP Precalculus Cheat Sheet v3 drafts: u4a

DRAFTS FOR REVIEW. Generated from `proposed.json` by `cheat-sheet-v3-tools/drafts_md.py`; do not edit by hand.

## 4.1 Parametric Functions

**Know**

```
- Course content; not assessed on the AP Exam.
- A parametric function gives each t one point (x(t), y(t)): both coordinates come from the same t.
- t is the shared input, not automatically x or y; the curve's direction is the way it is traced as t increases.
```

**Know: mechanism**

```
A table of t-values shows the path and its direction (x(t) = t + 1, y(t) = t²):

| t | −1 | 0 | 1 | 2 |
| (x, y) | (0, 1) | (1, 0) | (2, 1) | (3, 4) |
```

**Score: steps**

```
1. Substitute the same t into x(t) and into y(t).
2. Report the point as (x(t), y(t)).
3. For path behavior, compare points as t increases to state the direction.
```

**Score: Weak**

```
Weak: “Use x = 3, so the point is (3, 9).” It skips step 1: it sets x equal to t instead of substituting t = 3 into x(t).
```

**Score: Full credit**

```
Full credit: (1) For x(t) = t + 1, y(t) = t² at t = 3: x(3) = 4 and y(3) = 9. (2) The point is (4, 9). (3) x(t) increases as t increases, so the curve is traced left to right.
```

**Link**

```
4.2 reads the same pair (x(t), y(t)) as an object's position at time t, with units on each coordinate.
```

## 4.2 Parametric Functions Modeling Planar Motion

**Know**

```
- Course content; not assessed on the AP Exam.
- In planar motion t is usually time, and (x(t), y(t)) is the object's position at time t.
- Each coordinate carries its own unit and direction (for example meters east, meters north).
```

**Know: mechanism**

```
| Question asks | Use |
| Where is it at t = a? | (x(a), y(a)), both at the same a |
| When is it at a given x (or y)? | Solve x(t) = that value (or y(t)) for t |
| Average velocity? | Each coordinate's change over a time interval (4.3), not one point |
```

**Score: steps**

```
1. State what t measures (unit and starting moment).
2. Evaluate both coordinates at the same t.
3. Interpret the pair in context, with each coordinate's unit.
```

**Score: Weak**

```
Weak: “It gives the drone speed at 5 seconds.” It skips step 3: one coordinate pair is a location, not a speed.
```

**Score: Full credit**

```
Full credit: (1) t is seconds since the start. (2) Both coordinates use t = 5: (x(5), y(5)). (3) It is the drone's position 5 seconds after the start: x(5) meters east and y(5) meters north of the reference point.
```

**Link**

```
4.3 turns two such positions into an average velocity over a time interval.
```

## 4.3 Parametric Functions and Rates of Change

**Know**

```
- Course content; not assessed on the AP Exam.
- Rates here are average rates over a parameter interval from t = a to t = b, built from x(t) and y(t) at both ends.
```

**Know: mechanism**

```
| Rate asked (velocities when t is time) | Over t = a to t = b, a ≠ b |
| x per unit t (average horizontal velocity) | (x(b) − x(a))/(b − a) |
| y per unit t (average vertical velocity) | (y(b) − y(a))/(b − a) |
| y per unit x (average slope along the path) | (y(b) − y(a))/(x(b) − x(a)), x(b) ≠ x(a) |
```

**Score: steps**

```
1. Fix the interval t = a to t = b and use it for every component.
2. Put the change in the quantity asked about on top and the change in the “per” quantity below.
```

**Score: Weak**

```
Weak: “(y(4) − y(1))/(4 − 1).” It breaks step 2: dividing by the change in t gives y per unit time, not y per unit x.
```

**Score: Full credit**

```
Full credit: (1) Use t = 1 and t = 4 for both x and y. (2) Average change of y with respect to x = (y(4) − y(1))/(x(4) − x(1)), the change in y over the change in x (x(4) ≠ x(1)).
```

**Link**

```
In 4.4, a line x = x₀ + at, y = y₀ + bt (a ≠ 0) gives the same y-per-x rate, b/a, on every interval.
```

## 4.4 Parametrically Defined Circles and Lines

**Know**

```
- Course content; not assessed on the AP Exam.
- x = h + r cos t, y = k + r sin t (r > 0): circle, center (h, k), radius r.
- x = x₀ + at, y = y₀ + bt (a, b not both 0): line through (x₀, y₀) with direction vector ⟨a, b⟩.
```

**Know: mechanism**

```
The same shape can be traced in different ways:

| Feature | How to read it |
| Starting point | Evaluate at the first t; the circle above at t = 0 is (h + r, k) |
| Direction | Circle above: counterclockwise as t increases; line: along ⟨a, b⟩ |
| Portion | 0 ≤ t ≤ 2π: the full circle once; a shorter interval: an arc |
```

**Score: steps**

```
1. Identify the shape from the component formulas.
2. Identify the center and radius, or a point and direction vector.
3. Use parameter values to state the starting point and direction.
```

**Score: Weak**

```
Weak: “A line because x and y both change with t.” It skips step 1: both coordinates changing with t does not make a line; cos t and sin t with the same coefficient signal a circle.
```

**Score: Full credit**

```
Full credit: (1) x = 2 + 3cos t, y = −1 + 3sin t: cosine and sine with the same coefficient 3, so a circle. (2) Center (2, −1), radius 3. (3) At t = 0 the point is (5, −1); as t increases it moves counterclockwise.
```

**Link**

```
4.7 runs this backward: it starts from an equation such as x² + y² = 9 and checks a parametrization of it by substitution.
```

## 4.5 Implicitly Defined Functions

**Know**

```
- Course content; not assessed on the AP Exam.
- An implicit relation is an equation in x and y, such as x² + y² = 25, not solved for y.
- It defines y as a function of x only where each x gives exactly one y; otherwise restrict to a branch.
```

**Know: mechanism**

```
Solving x² + y² = 25 for y splits the circle into two functions:

| Branch | Function | Graph |
| Upper | y = √(25 − x²), −5 ≤ x ≤ 5 | Top semicircle |
| Lower | y = −√(25 − x²), −5 ≤ x ≤ 5 | Bottom semicircle |
```

**Score: steps**

```
1. Test whether some x gives more than one y (solve for y, or check a vertical line).
2. If one does, restrict to a branch or domain on which each x gives one y.
```

**Score: Weak**

```
Weak: “Yes, because y can be solved from the equation.” It skips step 1: solving gives y = ±√(25 − x²), two values for most x.
```

**Score: Full credit**

```
Full credit: (1) No: for −5 < x < 5, y = ±√(25 − x²) gives two values (at x = 3, y = 4 or y = −4), so the whole circle is not one function y = f(x). (2) Each branch, y = √(25 − x²) or y = −√(25 − x²), is a function.
```

**Link**

```
4.7 traces this whole circle with one parametrization, x = 5cos t, y = 5sin t, with no split into branches.
```

## 4.6 Conic Sections

**Know**

```
- Course content; not assessed on the AP Exam.
- Complete the square to reveal the form: x² − 4x = (x − 2)² − 4.
- (x − h)²/a² + (y − k)²/b² = 1 (a, b > 0): ellipse, center (h, k), horizontal half-axis a, vertical half-axis b; a = b gives a circle of radius a.
```

**Know: mechanism**

```
In standard form (= 1 for ellipses and hyperbolas), the squared terms name the conic:

| Squared terms | Conic |
| x² and y² added, equal denominators | Circle |
| x² and y² added, unequal denominators | Ellipse |
| x² and y² subtracted | Hyperbola |
| One variable squared, the other linear: y − k = a(x − h)², a ≠ 0 | Parabola |
```

**Score: steps**

```
1. Rewrite in standard form, completing the square if needed.
2. Name the conic from the full squared-term structure.
3. State features suited to the type, not the name alone (for example center and radius or half-axes; vertex for a parabola).
```

**Score: Weak**

```
Weak: “A circle because both variables are squared.” It skips step 2: ellipses and hyperbolas also have x² and y²; the unequal denominators 9 and 4 rule out a circle.
```

**Score: Full credit**

```
Full credit: (1) x²/9 + y²/4 = 1 is already in standard form. (2) Squared terms added, denominators 9 ≠ 4: an ellipse. (3) Center (0, 0); horizontal half-axis 3 (x-intercepts ±3), vertical half-axis 2 (y-intercepts ±2).
```

**Link**

```
4.7 parametrizes conics like this one: x²/9 + y²/4 = 1 becomes x = 3cos t, y = 2sin t.
```

## 4.7 Parametrization of Implicitly Defined Functions

**Know**

```
- Course content; not assessed on the AP Exam.
- A parametrization works when every (x(t), y(t)) satisfies the equation and the t-interval traces the part wanted.
- Circle x² + y² = r²: x = r cos t, y = r sin t, since cos²t + sin²t = 1.
- Graph y = f(x): x = t, y = f(t).
```

**Know: mechanism**

```
The t-interval decides how much is traced (x = 3cos t, y = 3sin t on x² + y² = 9):

| t-interval | Part traced |
| 0 ≤ t ≤ 2π | Whole circle, once |
| 0 ≤ t ≤ π | Upper half (y ≥ 0) |
| 0 ≤ t ≤ π/2 | Quarter in quadrant I |
```

**Score: steps**

```
1. Substitute x(t) and y(t) into the implicit equation and simplify to a true identity.
2. State which part of the curve the t-interval traces.
```

**Score: Weak**

```
Weak: “It looks circular, so it works.” It skips step 1: with no substitution, it never shows that the points satisfy x² + y² = 9.
```

**Score: Full credit**

```
Full credit: (1) (3cos t)² + (3sin t)² = 9(cos²t + sin²t) = 9, so every generated point lies on x² + y² = 9. (2) Taking 0 ≤ t ≤ 2π traces the whole circle once.
```

**Link**

```
4.9 packages a parametrization like this as one vector-valued function, ⟨3cos t, 3sin t⟩.
```
