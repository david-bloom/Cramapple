# AP Calculus AB Cheat Sheet v3 drafts: u2

DRAFTS FOR REVIEW. Generated from `proposed.json` by `cheat-sheet-v3-tools/drafts_md.py`; do not edit by hand.

## 2.1 Defining Average and Instantaneous Rates of Change at a Point

**Know**

```
- Average rate over [a, b]: the slope of the secant line through the two endpoint values.
- Instantaneous rate at x = a: the limit of those secant slopes as the second point moves toward a; this limit is f′(a).
- The prompt's wording decides which one is asked.
```

**Know: mechanism**

```
Read the wording before choosing a formula:

| Prompt says | Quantity | Compute |
| over the interval [a, b] | average rate | (f(b) − f(a))/(b − a) |
| at x = a, at that instant | instantaneous rate | f′(a), or a local slope estimate |
```

**Score: steps**

```
1. Mark whether each part asks over an interval or at a point.
2. Interval: use the endpoint values. Point: use the derivative at that point.
3. Label each value with the quantity it answers.
```

**Score: Weak**

```
Weak: “The rate of change is 8, using (f(4) − f(1))/(4 − 1).” It skips step 1: 8 is only the average rate on [1, 4]; the instantaneous rate at x = 1 was also asked and never found.
```

**Score: Full credit**

```
Full credit: (1) For f(x) = x² + 3x, “on [1, 4]” asks an average rate and “at x = 1” an instantaneous rate. (2) Average: f goes from 4 at x = 1 to 28 at x = 4, so (28 − 4)/(4 − 1) = 8. Instantaneous: f′(x) = 2x + 3, so f′(1) = 5. (3) Average rate on [1, 4] = 8; instantaneous rate at x = 1 = 5.
```

**Link**

```
5.1's Mean Value Theorem links the two: if f is continuous on [a, b] and differentiable on (a, b), some c in (a, b) has f′(c) equal to the average rate.
```

## 2.2 Defining the Derivative of a Function and Using Derivative Notation

**Know**

```
- f′(a) is the instantaneous rate of change of f at x = a: the tangent-line slope, in output units per input unit.
- f′(a) and f(a) are different kinds of number.
- A derivative symbol, once defined, keeps its exact name; renaming it without defining the new name is a documented notation error that can cost a point.
```

**Know: mechanism**

```
| Symbol | What it is | On the graph of f |
| f(a) | the output at x = a | the height of the point |
| f′(a) | the rate of change at x = a | the slope of the tangent line there |
| f′(x) | a new function of x | not the graph of f |
```

**Score: steps**

```
1. Define the derivative in the problem's own notation, e.g. x_H′(t).
2. Evaluate it at the point, using that same symbol in every line.
3. Interpret the value as a rate, with units and context.
```

**Score: Weak**

```
Weak: “H′(2) = 10.” It breaks step 2: the function is x_H, so H′ is an undefined new symbol, which can cost the notation point even though 10 is right.
```

**Score: Full credit**

```
Full credit: (1) x_H(t) = t³ − 2t, so x_H′(t) = 3t² − 2. (2) x_H′(2) = 3·2² − 2 = 10. (3) At t = 2 the hiker's height is increasing at 10 feet per unit time.
```

**Link**

```
4.6's tangent line y − f(a) = f′(a)(x − a) needs both numbers: f(a) for the point and f′(a) for the slope.
```

## 2.3 Estimating Derivatives of a Function at a Point

**Know**

```
- From a table, f′(a) is estimated by a difference quotient: the slope between two nearby data points.
- The result is an estimate (≈), in output units per input unit, not the exact derivative.
```

**Know: mechanism**

```
Choosing the two rows for f′(a):

| Table shows | Use |
| a between two listed x-values | the listed values just either side of a |
| a listed, with data on both sides | the nearest point on each side of a (generally better than one side only) |
```

**Score: steps**

```
1. Find the two table rows closest to the target x-value, one on each side when possible.
2. Compute (change in output)/(change in input) between them.
3. Write the result as an estimate (≈), with units when the table has them.
```

**Score: Weak**

```
Weak: “f′(3) = 13, using the value at x = 4.” It skips step 2: 13 is a function value, not a slope.
```

**Score: Full credit**

```
Full credit: (1) The closest rows around x = 3 are x = 2 (f = 5) and x = 4 (f = 13). (2) (13 − 5)/(4 − 2) = 8/2 = 4. (3) f′(3) ≈ 4, an estimate of the local slope.
```

**Link**

```
4.1 asks for this same table estimate in context, where the units and the meaning of the rate are scored.
```

## 2.4 Connecting Differentiability and Continuity

**Know**

```
- f′(a) exists only if the left- and right-hand limits of the difference quotient at a are equal and finite.
- Not continuous at a means not differentiable at a.
- Continuity alone never proves differentiability: corners, cusps and vertical tangents can occur on a continuous graph.
```

**Know: mechanism**

```
| Continuous at a? | One-sided derivatives at a | Conclusion |
| No | not needed | not differentiable |
| Yes | unequal, or not finite | not differentiable |
| Yes | equal and finite | differentiable |
```

**Score: steps**

```
1. Check continuity at the point: lim x→a f(x) = f(a).
2. Compute the left- and right-hand derivatives separately.
3. Conclude differentiable only if f is continuous and the one-sided derivatives are equal and finite.
```

**Score: Weak**

```
Weak: “Yes, it's differentiable at x = 2 because the graph is continuous there with no gaps.” It skips step 2: continuity alone never shows that the one-sided slopes agree.
```

**Score: Full credit**

```
Full credit: (1) g(x) = |x − 2| is continuous at x = 2: lim x→2 g(x) = 0 = g(2). (2) Left of 2, g(x) = 2 − x, so the left-hand derivative is −1; right of 2, g(x) = x − 2, so the right-hand derivative is +1. (3) −1 ≠ +1, so g is not differentiable at x = 2, although it is continuous there.
```

**Link**

```
5.1's Mean Value Theorem requires f differentiable on (a, b); a corner like this one inside the interval breaks that hypothesis.
```

## 2.5 Applying the Power Rule

**Know**

```
- The power rule also covers negative and fractional exponents; writing each term as c·xⁿ first makes it apply reliably.
- Rewrites: 1/x² = x⁻², √x = x^(1/2), 1/√x = x^(−1/2).
- The coefficient stays attached: c·xⁿ becomes c·n·xⁿ⁻¹.
```

**Know: mechanism**

```
Subtract 1 from the exponent after rewriting: −3 − 1 = −4, not −2.

| Written | As a power | Derivative |
| 1/x³ | x⁻³ | −3x⁻⁴ |
| ∛x | x^(1/3) | (1/3)x^(−2/3) |
| 1/√x | x^(−1/2) | −(1/2)x^(−3/2) |
```

**Score: steps**

```
1. Rewrite each root and reciprocal as a power of x, coefficient in front.
2. Apply n·xⁿ⁻¹ to each term, keeping every coefficient and sign.
3. Rewriting back with radicals is optional: answers need not be simplified.
```

**Score: Weak**

```
Weak: “f′(x) = 12x² − 1/x + 1.” It skips step 1: −1/x² and √x were never rewritten as powers, so their derivatives (−1/x and 1) are wrong.
```

**Score: Full credit**

```
Full credit: (1) f(x) = 4x³ − 1/x² + √x = 4x³ − x⁻² + x^(1/2). (2) f′(x) = 12x² + 2x⁻³ + (1/2)x^(−1/2). (3) Optionally, f′(x) = 12x² + 2/x³ + 1/(2√x).
```

**Link**

```
3.1's chain rule extends this rule to powers of an inner function, such as (x² + 1)^(1/2).
```

## 2.6 Derivative Rules: Constant, Sum, Difference, and Constant Multiple

**Know**

```
- Differentiate a sum or difference term by term; each coefficient and sign stays with its term.
- A standalone constant term differentiates to exactly 0; a constant multiplier is kept.
- These rules do not cover products or quotients of functions (2.8, 2.9).
```

**Know: mechanism**

```
Why the rules hold, read from the graph:

| Piece | Effect on the graph | Effect on the slope |
| + c (constant term) | shifts it up or down | none: derivative 0 |
| c·f(x) | scales it vertically by c | multiplies f′ by c |
| f(x) + g(x) | adds the heights | adds the slopes: f′ + g′ |
```

**Score: steps**

```
1. Split the expression into its additive terms, each with its sign and coefficient.
2. Differentiate each term; a standalone constant becomes 0.
3. Add the results, keeping each sign.
```

**Score: Weak**

```
Weak: “g′(x) = 20x³ − 7x + 9.” It breaks step 2: the constant 9 should become 0 (and −7x should become −7).
```

**Score: Full credit**

```
Full credit: (1) g(x) = 5x⁴ − 7x + 9 has terms 5x⁴, −7x and 9. (2) 5x⁴ → 20x³; −7x → −7; 9 → 0. (3) g′(x) = 20x³ − 7.
```

**Link**

```
2.7 uses the same term-by-term split on sine, exponential and logarithm terms, such as 3 sin x − 2eˣ + 5 ln x.
```

## 2.7 Derivatives of cos x, sin x, e^x, and ln x

**Know**

```
- d/dx sin x = cos x; d/dx cos x = −sin x.
- d/dx eˣ = eˣ; d/dx ln x = 1/x (x > 0).
- Of these four, only cosine's derivative carries a minus sign.
```

**Know: mechanism**

```
The graphs confirm each fact:

| Graph fact | Derivative fact |
| sin x is flat at its peak, x = π/2 | cos(π/2) = 0 |
| cos x falls through 0 at x = π/2 | −sin(π/2) = −1 |
| eˣ rises ever faster | eˣ > 0 and grows |
| ln x rises ever more slowly | 1/x > 0 and shrinks |
```

**Score: steps**

```
1. Name each term's family: sine, cosine, exponential or logarithm.
2. Write that family's exact derivative, sign included, keeping the coefficient.
3. Combine the terms with the sum and constant-multiple rules.
```

**Score: Weak**

```
Weak: “h′(x) = 3 cos x − 2eˣ + 5x.” It breaks step 2: d/dx ln x = 1/x, so 5 ln x gives 5/x, not 5x.
```

**Score: Full credit**

```
Full credit: (1) 3 sin x is sine, −2eˣ exponential, 5 ln x logarithm. (2) They give 3 cos x, −2eˣ and 5/x. (3) h′(x) = 3 cos x − 2eˣ + 5/x.
```

**Link**

```
2.8 and 2.9 combine these facts with the product and quotient rules, as in f(x) = x²eˣ.
```

## 2.8 The Product Rule

**Know**

```
- Product rule at x = a: f′(a) = u(a)v′(a) + v(a)u′(a), written as its own line before any number.
- AP scoring guidelines score the structure and the value as separate points: a correct number with no structure shown can lose the structure point.
```

**Know: mechanism**

```
Why it is not u′·v′: test u = v = x.

| Method | Result |
| d/dx (x·x) = d/dx x² | 2x |
| u′v + uv′ = 1·x + x·1 | 2x (matches) |
| u′·v′ = 1·1 | 1 (wrong) |
```

**Score: steps**

```
1. Name u and v, and find u′ and v′.
2. Write the structure line f′(a) = u(a)v′(a) + v(a)u′(a) before any number.
3. Substitute and evaluate; if a calculator value is required, give three places after the decimal point.
```

**Score: Weak**

```
Weak: “f′(2) = 59.112.” It skips step 2: no structure line is shown, so the structure point is lost even though the value is right.
```

**Score: Full credit**

```
Full credit: (1) For f(x) = x²eˣ: u = x², v = eˣ, u′ = 2x, v′ = eˣ. (2) f′(2) = u(2)v′(2) + v(2)u′(2). (3) = 4·e² + e²·4 = 8e² ≈ 59.112.
```

**Link**

```
3.2's implicit differentiation applies this rule to products of x and y, such as d/dx (xy) = y + x·dy/dx.
```

## 2.9 The Quotient Rule

**Know**

```
- Quotient rule numerator order is fixed: u′v − uv′; swapping it flips the sign of the whole derivative.
- The denominator is v², not v.
- It applies where v(x) ≠ 0.
```

**Know: mechanism**

```
Compared with the product rule:

| Rule | Numerator | Order | Denominator |
| Product u·v | u′v + uv′ | either order | none |
| Quotient u/v | u′v − uv′ | fixed (subtraction) | v² |
```

**Score: steps**

```
1. Name u (top) and v (bottom), and find u′, v′ and their values at the point.
2. Write (u′v − uv′)/v² in that order before substituting.
3. Substitute and evaluate, with the denominator squared.
```

**Score: Weak**

```
Weak: “f′(1) = (uv′ − u′v)/v² = (2·1 − 6·3)/9 = −16/9.” It breaks step 2: the numerator order is reversed, so the sign of the answer flips.
```

**Score: Full credit**

```
Full credit: (1) For f(x) = (3x² − 1)/(x + 2): u = 3x² − 1, v = x + 2, u′ = 6x, v′ = 1; at x = 1, u = 2, v = 3, u′ = 6, v′ = 1. (2) f′(1) = (u′v − uv′)/v². (3) = (6·3 − 2·1)/3² = 16/9.
```

**Link**

```
2.10 gets the derivatives of tan x = sin x/cos x and sec x = 1/cos x from this rule.
```

## 2.10 Derivatives of tan x, cot x, sec x, and csc x

**Know**

```
- d/dx tan x = sec²x; d/dx cot x = −csc²x (squared forms).
- d/dx sec x = sec x tan x; d/dx csc x = −csc x cot x (two-factor forms).
- The co-functions, cot and csc, carry the minus sign.
```

**Know: mechanism**

```
Each fact comes from the quotient rule:

| Function | Rewrite | Quotient rule gives |
| tan x | sin x/cos x | (cos²x + sin²x)/cos²x = sec²x |
| sec x | 1/cos x | (0 − (−sin x))/cos²x = sec x tan x |
```

**Score: steps**

```
1. Name each trig function's form: tan and cot give a squared derivative, sec and csc a two-factor product.
2. Write each exact derivative, with the minus sign for cot and csc, keeping coefficients.
3. Combine the terms.
```

**Score: Weak**

```
Weak: “h′(x) = 4 sec²x − 3 sec²x.” It breaks step 1: sec x has the two-factor derivative sec x tan x, not the squared form.
```

**Score: Full credit**

```
Full credit: (1) For h(x) = 4 tan x − 3 sec x: tan x has the squared form, sec x the two-factor form. (2) d/dx (4 tan x) = 4 sec²x; d/dx (−3 sec x) = −3 sec x tan x. (3) h′(x) = 4 sec²x − 3 sec x tan x.
```

**Link**

```
6.8 reverses these facts: ∫ sec²x dx = tan x + C and ∫ sec x tan x dx = sec x + C.
```
