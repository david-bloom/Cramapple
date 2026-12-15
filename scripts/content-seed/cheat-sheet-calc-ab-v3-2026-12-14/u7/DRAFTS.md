# AP Calculus AB Cheat Sheet v3 drafts: u7

DRAFTS FOR REVIEW. Generated from `proposed.json` by `cheat-sheet-v3-tools/drafts_md.py`; do not edit by hand.

## 7.1 Modeling Situations with Differential Equations

**Know**

```
- A differential equation states a rate: dy/dt = an expression in t, y or both.
- The model is the rate equation, not a formula for y.
- "Proportional to" means a constant k multiplies the named quantity.
```

**Know: mechanism**

```
Translate the verbal rate into the right-hand side:

| The rate of change of y is | Equation |
| proportional to y | dy/dt = ky |
| proportional to the square of y | dy/dt = ky² |
| proportional to the difference between y and 20 | dy/dt = k(y − 20) |
| inversely proportional to √y | dy/dt = k/√y |
```

**Score: steps**

```
1. Name the quantity (y) and the variable it changes with (often t).
2. Identify what the rate depends on (y, t or both) and the constant k.
3. Write dy/dt = that expression.
```

**Score: Weak**

```
Weak: "The population grows at a rate proportional to P, so P = kt." It breaks step 3: it writes a formula for P, not an equation for the rate dP/dt.
```

**Score: Full credit**

```
Full credit: (Illustrative example, chosen for this model answer.) "A population P grows at a rate proportional to P." (1) Quantity P, changing with time t. (2) The rate depends on P, with constant k. (3) dP/dt = kP.
```

**Link**

```
7.8 solves the proportional model dP/dt = kP written here; 7.6 solves other separable rate equations.
```

## 7.2 Verifying Solutions for Differential Equations

**Know**

```
- y = f(x) solves a differential equation if substituting y and dy/dx makes both sides equal for every x in the interval.
- An initial condition is a separate check: y(x₀) = y₀.
```

**Know: mechanism**

```
Two checks answer two different questions:

| Check | What it shows |
| dy/dx of the proposed y equals the right-hand side with y substituted | y satisfies the differential equation |
| The proposed y at x₀ equals y₀ | it passes through (x₀, y₀); with the first check, it solves the initial-value problem |
```

**Score: steps**

```
1. Differentiate the proposed solution.
2. Substitute y (and x) into the right-hand side and simplify.
3. Show the two sides match; if an initial condition is given, check it too.
```

**Score: Weak**

```
Weak: "y = 3e²ˣ gives y(0) = 3, so it solves dy/dx = 2y with y(0) = 3." It skips steps 1 and 2: it checks only the initial condition, never the equation.
```

**Score: Full credit**

```
Full credit: (Illustrative example, chosen for this model answer.) Verify y = 3e²ˣ solves dy/dx = 2y with y = 3 at x = 0. (1) dy/dx = 6e²ˣ. (2) 2y = 2 · 3e²ˣ = 6e²ˣ. (3) Both sides equal 6e²ˣ for every x, and at x = 0, y = 3e⁰ = 3.
```

**Link**

```
A particular solution found in 7.7 can be checked this way: substitute it into the equation, then confirm it passes through the given point.
```

## 7.3 Sketching Slope Fields

**Know**

```
- At each given point (x, y), draw a short segment whose slope is dy/dx evaluated there.
- dy/dx = 0 gives a horizontal segment.
- Draw segments only when segments are asked, not solution curves.
```

**Know: mechanism**

```
Patterns that speed up sketching:

| dy/dx depends on | Segments are identical along |
| x only | each vertical line (fixed x) |
| y only | each horizontal line (fixed y) |
| x and y | each curve where the expression is constant |
```

**Score: steps**

```
1. Evaluate dy/dx at each given point.
2. Draw a short segment at that point with that sign and relative steepness (0 means horizontal).
```

**Score: Weak**

```
Weak: for dy/dx = xy, a segment rising to the right at (1, −1). It breaks step 2: dy/dx = (1)(−1) = −1 there, so the segment must fall to the right.
```

**Score: Full credit**

```
Full credit: (Illustrative example, chosen for this model answer.) dy/dx = xy. (1) At (0, 1): 0; at (1, 1): 1; at (1, −1): −1; at (2, 1): 2. (2) Horizontal at (0, 1); rising with slope 1 at (1, 1); falling with slope −1 at (1, −1); rising and steeper at (2, 1).
```

**Link**

```
7.4 reads a finished field to describe where solution curves rise, fall or level off.
```

## 7.4 Reasoning Using Slope Fields

**Know**

```
- A slope field shows the direction of solution curves, not y-values.
- A solution curve through a point follows the segments, tangent to each one it passes.
```

**Know: mechanism**

```
Read the segments along the curve, conclude about the solution:

| Segments along the curve | The solution there |
| positive slope | increasing |
| negative slope | decreasing |
| zero slope all along y = c | constant: y = c |
| slope sign changes | turns (relative max or min) |
```

**Score: steps**

```
1. Start at the given point and read the slopes of the segments along the path.
2. State the behaviour (increasing, decreasing, constant, turning) and give the sign of dy/dx as the reason.
```

**Score: Weak**

```
Weak: "The solution increases at x = 2 because the segments there are above the x-axis." It breaks step 1: it reads where the segments sit, as if they were y-values, not their slopes, so the sign of dy/dx is never used.
```

**Score: Full credit**

```
Full credit: (Illustrative example, chosen for this model answer.) dy/dx = 2 − y, solution through (0, 0). (1) At (0, 0), dy/dx = 2 > 0; along y = 2, every segment is horizontal. (2) The solution increases because dy/dx = 2 − y > 0 while y < 2, rising more slowly as y nears 2, where the slopes shrink toward 0.
```

**Link**

```
7.7 finds the exact solution through a point; the field's shape is a check on that answer.
```

## 7.6 Finding General Solutions Using Separation of Variables

**Know**

```
- Separable: dy/dx = g(x)h(y) becomes (1/h(y)) dy = g(x) dx where h(y) ≠ 0; any y = c with h(c) = 0 is a separate constant solution.
- Integrate both sides; one +C covers both.
- Not separating, or omitting +C, severely limits the points a student can earn (CED).
```

**Know: mechanism**

```
Not every fraction integrates to a logarithm (a CED-flagged error):

| Separated y side | Antiderivative |
| (1/y) dy | ln|y| |
| (1/y²) dy | −1/y |
| y dy | y²/2 |
| eʸ dy | eʸ |
```

**Score: steps**

```
1. Separate: every y term with dy, every x term with dx.
2. Antidifferentiate both sides, adding +C now.
3. Solve for y if asked.
```

**Score: Weak**

```
Weak: "eʸ = x²/2, so y = ln(x²/2)." It breaks step 2: with no +C it gives one curve, not the general solution.
```

**Score: Full credit**

```
Full credit: (Illustrative example, chosen for this model answer.) dy/dx = xe⁻ʸ. (1) eʸ dy = x dx. (2) ∫ eʸ dy = ∫ x dx gives eʸ = x²/2 + C. (3) y = ln(x²/2 + C).
```

**Link**

```
7.7 uses an initial condition to fix the C found here.
```

## 7.7 Finding Particular Solutions Using Initial Conditions and Separation of Variables

**Know**

```
- An initial condition y(x₀) = y₀ determines the constant C in the general solution.
- Substitute the point into the solution containing C, never into dy/dx.
- Solutions may be subject to domain restrictions (CED).
```

**Know: mechanism**

```
Where the initial point goes, and what it gives:

| Substitute (x₀, y₀) into | Result |
| the equation right after integrating (with C) | C, often with the simplest algebra |
| the form already solved for y | C, often with harder algebra |
| dy/dx | the slope at the point, not C |
```

**Score: steps**

```
1. Separate, integrate both sides and include +C.
2. Substitute the initial condition into that equation and solve for C.
3. Solve for y and state the particular solution, with its domain if it is restricted.
```

**Score: Weak**

```
Weak: "For dy/dx = xy² with y(0) = 1: dy/dx = 0 at (0, 1), so C = 0." It breaks step 2: the point goes into the integrated equation, not into dy/dx.
```

**Score: Full credit**

```
Full credit: (Illustrative example, chosen for this model answer.) dy/dx = xy², with y = 1 at x = 0. (1) (1/y²) dy = x dx, so −1/y = x²/2 + C. (2) At (0, 1): −1 = 0 + C, so C = −1. (3) −1/y = x²/2 − 1 gives y = 2/(2 − x²), for −√2 < x < √2 (the interval containing x = 0).
```

**Link**

```
7.8 applies the same steps to dy/dt = ky; once the solution is written as y = Aeᵏᵗ, A = y(0), the amount at t = 0.
```

## 7.8 Exponential Models with Differential Equations

**Know**

```
- dy/dt = ky (rate proportional to the amount) has solution y = y₀eᵏᵗ, where y₀ = y(0).
- The solution may be used or interpreted without deriving it (CED).
```

**Know: mechanism**

```
k = (dy/dt)/y (y ≠ 0), the rate per unit of the current amount:

| k | Behaviour (y₀ > 0) |
| k > 0 | exponential growth |
| k < 0 | exponential decay toward 0 |
```

**Score: steps**

```
1. Recognize dy/dt = ky (rate proportional to the amount) and write y = y₀eᵏᵗ.
2. Use the given data to find k, interpret its sign and meaning in context, then evaluate as asked.
```

**Score: Weak**

```
Weak: "It lost 20 g in the first year, so y = 100 − 20t, which gives 40 g at t = 3." It breaks step 1: a rate proportional to the amount is exponential, not a constant loss.
```

**Score: Full credit**

```
Full credit: (Illustrative numbers, chosen for this model answer.) dy/dt = ky; y = 100 g at t = 0 and 80 g at t = 1 year. (1) y = 100eᵏᵗ. (2) 80 = 100eᵏ, so k = ln 0.8 ≈ −0.223 per year; k < 0, so the amount decays. At t = 3: y = 100e³ᵏ = 100(0.8)³ = 51.2 g.
```

**Link**

```
7.6's separation derives y = y₀eᵏᵗ from dy/dt = ky when a question asks you to show it: ∫ (1/y) dy = ∫ k dt, for y ≠ 0.
```
