# AP Calculus AB Cheat Sheet v3 drafts: u4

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
Weak: “h′(6) = −0.4.” It skips step 1: a bare number names no quantity, no time and no units, so it is not an interpretation.
```

**Score: Full credit**

```
Full credit: (1) At t = 6 minutes, the water depth (2) is decreasing (3) at a rate of 0.4 feet per minute.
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
Weak: “Slowing down, because acceleration is negative.” It skips step 2: it uses the sign of a(t) alone and never compares it with the sign of v(t).
```

**Score: Full credit**

```
Full credit: (1) v(3) = −5 and a(3) = −2. (2) Both are negative, the same sign. (3) The particle is speeding up at t = 3, because v(3) and a(3) have the same sign.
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
Weak: “P′(5) = 12 thousand.” It skips step 2: the units are partial (no “per hour”), and it never says what is changing or at what time.
```

**Score: Full credit**

```
Full credit: (1) P is the bacteria population in thousands; t is time in hours. (2) At t = 5 hours, the population is increasing at 12 thousand bacteria per hour.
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
- The relationship may be a geometric formula or, as in recent released exams, a given curve equation.
```

**Know: mechanism**

```
In released scoring (2025), two paths earned credit; citing the identity alone earned none:

| Path | Credit |
| Differentiate with respect to t, substitute, solve for dy/dt | yes |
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
Weak: “dy/dt = (dy/dx)(dx/dt), so the method is shown.” It skips step 1: the relationship is never differentiated, so no number for dy/dt follows, and stating the identity alone earned no points in released scoring.
```

**Score: Full credit**

```
Full credit: For x² + 3xy = 28 with dx/dt = 2: (1) 2x(dx/dt) + 3x(dy/dt) + 3y(dx/dt) = 0. (2) At x = 2, y = 4: 8 + 6(dy/dt) + 24 = 0. (3) dy/dt = −32/6 = −16/3.
```

**Link**

```
4.5 carries the same setup through product and logarithm terms (2xy, ln y), where one dropped term lost the execution point in released scoring.
```

## 4.5 Solving Related Rates Problems

**Know**

```
- At the snapshot, one rate is unknown; any variable value not given is found from the original equation first.
- Released scoring (2025): the setup point allowed at most one error in the d/dt step; the execution point needed every product-rule and chain-rule term.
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
Weak: “2(dy/dt) + ln(dy/dt) = 0.” It breaks step 1: 2xy loses its two product-rule terms, and ln y becomes ln(dy/dt) instead of (1/y)(dy/dt).
```

**Score: Full credit**

```
Full credit: For 2xy + ln y = 8 with x = 4, y = 1, dx/dt = 3: (1) 2x(dy/dt) + 2y(dx/dt) + (1/y)(dy/dt) = 0. (2) 8(dy/dt) + 6 + 1(dy/dt) = 0. (3) 9(dy/dt) = −6, so dy/dt = −2/3.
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
- Released scoring (2025) gave the slope value f′(a) and the build-and-evaluate mechanics two separate points.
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
Weak: (Illustrative numbers: f(2) = 4.) “f′(2) = 5, so L(1.9) = 4 + 5(−0.1) = 3.5.” It breaks step 1: the slope is wrong (f′(2) = 3), so the slope point is lost; steps 2 and 3 are carried through consistently, so the mechanics point is still earned.
```

**Score: Full credit**

```
Full credit: (Illustrative numbers, chosen for this model answer: f(2) = 4.) (1) f(2) = 4 and f′(2) = 3. (2) L(x) = 4 + 3(x − 2). (3) L(1.9) = 4 + 3(−0.1) = 3.7.
```

**Link**

```
5.6's concavity tells whether this tangent-line estimate lies above or below the true value of f.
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
Weak: “lim eˣ/x² = ∞/∞, so apply the quotient rule to eˣ and x².” It breaks step 2: the rule takes f′/g′, not the quotient rule; and step 1 writes the form with an equals sign as if it were a value.
```

**Score: Full credit**

```
Full credit: (1) As x → ∞, eˣ → ∞ and x² → ∞, so the limit has the form ∞/∞ and the rule applies. (2) Differentiating separately gives eˣ/(2x), still ∞/∞. (3) Again: eˣ/2 → ∞, so lim x→∞ eˣ/x² = ∞ (it grows without bound).
```

**Link**

```
It gives a second route to limits like those in 1.6 and 1.15 when substitution gives 0/0 or ∞/∞.
```
