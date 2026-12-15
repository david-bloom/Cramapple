# AP Calculus BC Cheat Sheet v3 drafts: u4

DRAFTS FOR REVIEW. Generated from `proposed.json` by `cheat-sheet-v3-tools/drafts_md.py`; do not edit by hand.

## 4.1 Interpreting the Meaning of the Derivative in Context

**Know**

```
- f′(a) is the rate of change of f with respect to its input at the input value a.
- Its units are (units of f) per (units of the input).
- Its sign says increasing (+) or decreasing (−).
```

**Know: mechanism**

```
Every piece of the symbol becomes a piece of the sentence:

| In f′(a) | In the sentence |
| f | the quantity, named in context |
| a | the input value, with its units |
| sign of f′(a) | increasing or decreasing |
| size of f′(a) | the rate, in output units per input unit |
```

**Score: steps**

```
1. Name the quantity f measures and the input value a, with units.
2. Read the sign as increasing or decreasing.
3. State the size of the rate with output units per input unit, all in one sentence.
```

**Score: Weak**

```
Weak: “C′(4) = −3.2.” It skips step 1: a bare number names no quantity, no time and no units, so it is not an interpretation.
```

**Score: Full credit**

```
Full credit: (1) At t = 4 minutes after brewing, the coffee's temperature (2) is decreasing (3) at a rate of 3.2 degrees Celsius per minute.
```

**Link**

```
4.2 reads the same kind of sentence for a moving object, where the derivatives are velocity and acceleration.
```

## 4.2 Straight-Line Motion: Connecting Position, Velocity, and Acceleration

**Know**

```
- v(t) = x′(t) and a(t) = v′(t) = x″(t).
- Speed = |v(t)|: a negative velocity means motion in the negative direction, not a smaller speed.
- Speeding up or slowing down depends on the signs of v and a together, never on one alone.
```

**Know: mechanism**

```
| Sign of v(t) | Sign of a(t) | Speed is |
| + | + | increasing (speeding up) |
| − | − | increasing (speeding up) |
| + | − | decreasing (slowing down) |
| − | + | decreasing (slowing down) |
```

**Score: steps**

```
1. Evaluate v(t) and a(t) at the given time.
2. Compare their signs: same sign means speeding up, opposite signs mean slowing down.
3. State the conclusion and cite both signs as the reason.
```

**Score: Weak**

```
Weak: “Speeding up, because velocity is positive.” It skips step 2: it uses the sign of v(5) alone and never compares it with the sign of a(5).
```

**Score: Full credit**

```
Full credit: (1) v(5) = 3 ft/sec and a(5) = −2 ft/sec². (2) v(5) > 0 and a(5) < 0 have opposite signs. (3) The elevator is slowing down at t = 5, because v(5) and a(5) have opposite signs, even though its velocity is still positive.
```

**Link**

```
8.2 runs this chain backward: it integrates velocity to get displacement and acceleration to get velocity.
```

## 4.3 Rates of Change in Applied Contexts Other Than Motion

**Know**

```
- Outside motion, dy/dx is still a rate: the change in y per unit change in x.
- The same symbol changes meaning with the scenario: dV/dt for a filling tank is not dV/dt for a shrinking ice cube.
```

**Know: mechanism**

```
Read the two variables from the problem's own sentence:

| In the problem | In dy/dx |
| The quantity described as changing | y, the dependent variable; its units go on top |
| What change is measured against (usually time) | x, the independent variable; its units go below |
```

**Score: steps**

```
1. Identify the dependent and independent quantities from the scenario before writing notation.
2. State the rate with the problem's own vocabulary, full units (dependent per independent) and the input value.
```

**Score: Weak**

```
Weak: “V′(8) = −15 gallons.” It skips step 2: the units are partial (no “per minute”), and it never says what is changing, in which direction, or at what time.
```

**Score: Full credit**

```
Full credit: (1) V is the tank's volume in gallons; t is time in minutes. (2) At t = 8 minutes, the volume of the tank is decreasing at 15 gallons per minute.
```

**Link**

```
4.4 links two such rates through one equation, so a known rate gives an unknown one (related rates).
```

## 4.4 Introduction to Related Rates

**Know**

```
- Related rates: the changing quantities in the relationship are all functions of t; differentiate the whole equation with respect to t.
- Each variable keeps its own rate: d/dt(x²) = 2x(dx/dt).
- The relationship may be a geometric formula or a given curve equation.
```

**Know: mechanism**

```
In released AP scoring (2025), two paths earned credit; citing the identity alone earned none:

| Path | Credit |
| Differentiate with respect to t, substitute, solve for the unknown rate | yes |
| Find dy/dx at the point, then multiply by dx/dt | yes, if the product is computed |
| Write dy/dt = (dy/dx)(dx/dt) and stop | none |
```

**Score: steps**

```
1. Differentiate the relationship with respect to t, keeping d/dt on every variable.
2. Substitute the given point and the given rate.
3. Solve for the unknown rate as a number.
```

**Score: Weak**

```
Weak: “dx/dt = (dx/dy)(dy/dt)”, then stop, as if stating the relationship were enough. It stops before step 1: nothing is differentiated and nothing is evaluated, so dx/dt never becomes a number, and a cited identity alone earns no credit.
```

**Score: Full credit**

```
Full credit: For x³ + 2xy = 12 with dy/dt = −3 at (2, 1), the curve's point with x = 2: (1) 3x²(dx/dt) + 2y(dx/dt) + 2x(dy/dt) = 0. (2) 12(dx/dt) + 2(dx/dt) + 4(−3) = 0. (3) 14(dx/dt) = 12, so dx/dt = 6/7.
```

**Link**

```
4.5 carries the same setup through product and composite terms such as 3xy² and eʸ, where every product-rule and chain-rule term must appear.
```

## 4.5 Solving Related Rates Problems

**Know**

```
- At the snapshot, one rate is unknown; any variable value not given is found from the original equation first.
- In released AP scoring (2025), the setup point allowed at most one error in the d/dt step; the execution point needed every product-rule and chain-rule term.
```

**Know: mechanism**

```
| Term | d/dt |
| 2xy | 2x(dy/dt) + 2y(dx/dt) |
| ln y | (1/y)(dy/dt) |
| ln y, with y = 1 substituted first | ln 1 is a constant: d/dt gives 0, so the dy/dt term is lost |
```

**Score: steps**

```
1. Differentiate the full equation with respect to t: two terms per product, a chain-rule factor per composition.
2. Substitute the snapshot values into the completed equation.
3. Solve for the unknown rate.
```

**Score: Weak**

```
Weak: “3(dy/dt) + eʸ(dy/dt) = 0.” It breaks step 1: 3xy² yields one term instead of its two product-rule terms, 3y²(dx/dt) + 6xy(dy/dt).
```

**Score: Full credit**

```
Full credit: (Constant corrected to 12 + e², so that the point (1, 2) is on the curve.) For 3xy² + eʸ = 12 + e² with x = 1, y = 2, dx/dt = 5: (1) 3y²(dx/dt) + 6xy(dy/dt) + eʸ(dy/dt) = 0. (2) 60 + 12(dy/dt) + e²(dy/dt) = 0. (3) dy/dt = −60/(12 + e²) ≈ −3.095.
```

**Link**

```
This is 3.2's implicit differentiation with t as the variable: every term in x or y gets its rate factor (dx/dt or dy/dt), and constants give 0.
```

## 4.6 Approximating Values of a Function Using Local Linearity and Linearization

**Know**

```
- Tangent line at x = a: L(x) = f(a) + f′(a)(x − a).
- For x near a, f(x) ≈ L(x).
- In released AP scoring (2025), the slope value f′(a) and the build-and-evaluate mechanics earned two separate points.
```

**Know: mechanism**

```
With follow-through, the mechanics point survived a wrong slope used consistently:

| Response | Slope point | Mechanics point |
| Correct f′(a), L evaluated to one number | yes | yes |
| Wrong f′(a) used consistently, evaluated to one number | no | yes |
| Expression left unresolved, no final number | slope only if correct | no |
```

**Score: steps**

```
1. Compute f(a) and f′(a).
2. Build L(x) = f(a) + f′(a)(x − a).
3. Substitute the nearby x-value and simplify to one final number, even if unsure of the slope.
```

**Score: Weak**

```
Weak: “No credit at all, since the slope was computed incorrectly.” It misreads steps 2 and 3: the mechanics point rewards building L and evaluating it to one number, which this response did with its slope used consistently.
```

**Score: Full credit**

```
Full credit: (Illustrative value, chosen for this model answer: g(5) = 1.) (1) The slope −2 is wrong (g′(5) = −4), so the slope point is lost. (2) L(4.8) = 1 + (−2)(4.8 − 5) is built at a = 5 (3) and evaluated to one number, 1.4, so the mechanics point is earned. The correct estimate is 1 + (−4)(−0.2) = 1.8.
```

**Link**

```
5.6's concavity, where it holds on the whole interval between a and x, tells whether this tangent-line estimate lies above or below the true value of f.
```

## 4.7 Using L'Hospital's Rule for Determining Limits of Indeterminate Forms

**Know**

```
- If lim x→a f(x)/g(x) has the form 0/0 or ∞/∞ (a may be ±∞), f and g are differentiable near a, and g′(x) ≠ 0 near a (except possibly at a), then it equals lim x→a f′(x)/g′(x) when that limit exists or is ±∞.
- Never write lim f(x)/g(x) = 0/0: the form is a label.
- Not assessed: other indeterminate forms, such as ∞ − ∞.
```

**Know: mechanism**

```
Substitute first; the result decides the move:

| Substitution gives | Move |
| f(a)/g(a), f and g continuous at a, g(a) ≠ 0 | that value is the limit; the rule does not apply |
| 0/0 or ∞/∞ | state the form in words, then apply the rule |
| 0/0 or ∞/∞ again after one use | check the conditions, apply again |
```

**Score: steps**

```
1. Substitute and state in words that the form is 0/0 or ∞/∞.
2. Differentiate the numerator and the denominator separately, not with the quotient rule.
3. Evaluate the new limit; if it is still 0/0 or ∞/∞, repeat.
```

**Score: Weak**

```
Weak: “ln(1)/(1 − 1) = 0/0, so apply the quotient rule to ln x and x − 1.” It breaks step 2: the rule takes f′/g′, not the quotient rule; and step 1 writes the form with an equals sign as if it were a value.
```

**Score: Full credit**

```
Full credit: (1) As x → 1, ln x → 0 and x − 1 → 0, so the limit has the form 0/0 and L'Hospital's Rule applies. (2) Differentiating separately gives (1/x)/1. (3) As x → 1, (1/x)/1 → 1, so lim x→1 ln x/(x − 1) = 1.
```

**Link**

```
It gives a second route to limits like those in 1.6 and 1.15 when substitution gives 0/0 or ∞/∞.
```
