# AP Calculus BC Cheat Sheet v3 drafts: u6

DRAFTS FOR REVIEW. Generated from `proposed.json` by `cheat-sheet-v3-tools/drafts_md.py`; do not edit by hand.

## 6.1 Exploring Accumulations of Change

**Know**

```
- The area between a rate graph and the t-axis over [a, b] is the accumulated change in the amount over [a, b].
- Area below the axis counts as negative change.
- Units: rate units × time units, e.g. (L/min) × min = L.
```

**Know: mechanism**

```
| Given | What it tells you |
| Rate r(t) at one instant | How fast the amount changes then, not how much it changed |
| Signed area between r and the t-axis over [a, b] | How much the amount changed over [a, b] |
| r(t) > 0 or r(t) < 0 | The amount is rising or falling |
```

**Score: steps**

```
1. Name the rate, its units, and the interval.
2. Find the area between the rate graph and the axis over that interval, counting area below the axis as negative.
3. State the result as the change in the amount over the interval, with units.
```

**Score: Weak**

```
Weak: “The tank gained about 40 gallons,” with no work shown. It skips steps 1 and 2: it never names r(t) or the interval [0, 5], and never shows the accumulation, so the 40 has no visible source.
```

**Score: Full credit**

```
Full credit: Water flows in at r(t) = 3 + 2t gallons per minute. (1) The rate r(t) is accumulated over [0, 5] minutes. (2) ∫ from 0 to 5 of (3 + 2t) dt is a trapezoid under the line: 5 × (3 + 13)/2 = 40. (3) 40 gallons of water flowed into the tank from t = 0 to t = 5 minutes.
```

**Link**

```
6.2 approximates this area with rectangles when the rate is given only as a table.
```

## 6.2 Approximating Areas with Riemann Sums

**Know**

```
- Left, right or midpoint sum: each rectangle's height is f at the left end, right end or midpoint of its subinterval.
- Trapezoidal sum: each piece is width × (left value + right value)/2.
- Each width is that subinterval's own length; table data may have unequal widths.
```

**Know: mechanism**

```
If f is increasing or decreasing on the whole interval:

| f on the interval | Left sum | Right sum |
| Increasing | Underestimate | Overestimate |
| Decreasing | Overestimate | Underestimate |
```

**Score: steps**

```
1. Read each subinterval's width from the given endpoints; do not assume equal widths.
2. Take each height from the method asked for (left, right, midpoint, or trapezoid average).
3. Write each width × height product, add them, and attach units.
```

**Score: Weak**

```
Weak: A right sum for v(t) at t = 0, 2, 5, 9 reported as one final number, with no breakdown. It skips steps 1 and 3: the unequal widths 2, 3, 4 and the width × height products are never shown.
```

**Score: Full credit**

```
Full credit: v(t) is given at t = 0, 2, 5, 9. (1) Widths: 2 − 0 = 2, 5 − 2 = 3, 9 − 5 = 4. (2) Right-endpoint heights: v(2), v(5), v(9). (3) Right sum = 2·v(2) + 3·v(5) + 4·v(9), with each product shown before adding, in v's units × time units.
```

**Link**

```
Rate-in-context FRQs in Unit 8 (8.3) can ask for this kind of sum when the rate is given only as a table.
```

## 6.3 Riemann Sums, Summation Notation, and Definite Integral Notation

**Know**

```
- ∫ from a to b of f(x) dx = lim (max Δxᵢ → 0) Σ f(xᵢ*)Δxᵢ; either form can be rewritten as the other.
- With n equal widths: Δx = (b − a)/n and right endpoints xᵢ = a + iΔx.
- A definite integral is a number (an accumulation), not a family of antiderivatives.
```

**Know: mechanism**

```
Match each piece of a right-endpoint sum to the integral:

| In the sum | In the integral |
| Δx = (b − a)/n | dx, and the interval length b − a |
| xᵢ = a + iΔx | x, starting at the lower limit a |
| f(xᵢ) | The integrand f(x) |
| lim n → ∞ of Σ | ∫ from a to b |
```

**Score: steps**

```
1. Match the pieces: integrand f(x) to f(xᵢ), variable x, limits a and b to the start a and Δx = (b − a)/n.
2. Write the other form: ∫ from a to b of f(x) dx = lim (max Δxᵢ → 0) Σ f(xᵢ*)Δxᵢ, a single number.
3. Evaluate only by a justified route: areas, the limit, or F(b) − F(a) with F′ = f.
```

**Score: Weak**

```
Weak: “∫ from 2 to 7 of g(x) dx asks for g(7) − g(2).” It skips step 2 and breaks step 3: g(7) − g(2) uses g itself, not an antiderivative of g, and the notation's claim (a limit of sums of g over [2, 7]) is never stated.
```

**Score: Full credit**

```
Full credit: ∫ from 2 to 7 of g(x) dx. (1) Integrand g(x), variable x, limits a = 2 and b = 7. (2) It equals lim (max Δxᵢ → 0) Σ g(xᵢ*)Δxᵢ over [2, 7]: the accumulation of g, a number. (3) g(7) − g(2) is not generally that number; the justified route is G(7) − G(2) with G′ = g.
```

**Link**

```
6.7 evaluates the integral written here exactly, turning a limit of sums into F(b) − F(a).
```

## 6.4 The Fundamental Theorem of Calculus and Accumulation Functions

**Know**

```
- If f is continuous and F(x) = ∫ from a to x of f(t) dt, then F′(x) = f(x).
- Variable upper limit g(x): d/dx ∫ from a to g(x) of f(t) dt = f(g(x))·g′(x) (chain rule).
- F(a) = 0.
```

**Know: mechanism**

```
The limits decide the derivative (f continuous):

| Function of x | Its derivative |
| ∫ from a to x of f(t) dt | f(x) |
| ∫ from a to x² of f(t) dt | f(x²)·2x |
| ∫ from x to a of f(t) dt | −f(x) |
```

**Score: steps**

```
1. Write the general statement g′(x) = f(x) for the accumulation function, times the chain-rule factor if the upper limit is a function of x rather than x.
2. Substitute the requested x-value as a separate step after that statement.
```

**Score: Weak**

```
Weak: “g′(8) = f(8) − f(6) = 5.” It skips step 1: g′(x) = f(x) is never stated, and f(8) − f(6) is a difference of f-values, not g′(8). The value can match, yet the FTC statement is missing.
```

**Score: Full credit**

```
Full credit: g(x) = ∫ from 3 to x of f(t) dt; find g′(8). (1) By the Fundamental Theorem of Calculus, g′(x) = f(x). (2) g′(8) = f(8) = 5.
```

**Link**

```
6.5 uses F′ = f to read where F increases, has extrema and changes concavity straight from a graph of f.
```

## 6.5 Interpreting the Behavior of Accumulation Functions

**Know**

```
- For F(x) = ∫ from a to x of f(t) dt with f continuous: F′ = f, and F″ = f′ where f is differentiable.
- So the given graph of f is the graph of F′: F's behavior comes from f's sign and f's slope.
```

**Know: mechanism**

```
| On the graph of f | Conclusion about F |
| f > 0 (or f < 0) | F increasing (or decreasing) |
| f changes + to − at c | F has a relative max at c |
| f changes − to + at c | F has a relative min at c |
| f increasing (or decreasing) | F concave up (or down) |
| f changes from increasing to decreasing, or the reverse | F has an inflection point |
```

**Score: steps**

```
1. State the link F′(x) = f(x).
2. Read the sign of f, or its slope for concavity, on the interval or at the x-value asked.
3. Conclude about F, naming f as the reason.
```

**Score: Weak**

```
Weak: “F is decreasing on (2, 5) because f is decreasing there.” It breaks step 2: F rises or falls with the sign of f, not its slope; f > 0 on (2, 5).
```

**Score: Full credit**

```
Full credit: F(x) = ∫ from 0 to x of f(t) dt; f(x) > 0 and f is decreasing on (2, 5). (1) F′(x) = f(x). (2) On (2, 5), f(x) > 0 while f is decreasing. (3) F is increasing on (2, 5) because F′ = f > 0 there, and concave down there because F′ = f is decreasing.
```

**Link**

```
8.3 applies the same F′ = f reading to amounts in context, such as when a tank holds the most water.
```

## 6.6 Applying Properties of Definite Integrals

**Know**

```
- ∫ from a to b of f + ∫ from b to c of f = ∫ from a to c of f.
- ∫ from b to a of f = −∫ from a to b of f, and ∫ from a to a of f = 0.
- ∫(kf + g) = k∫f + ∫g over the same limits.
- If f ≤ 0 on [a, b], ∫ from a to b of f = −(area between f and the axis).
```

**Know: mechanism**

```
From a graph made of known shapes, with a < b:

| You need | Rewrite it as |
| ∫ from b to a of f, from areas on [a, b] | −(area above − area below) |
| ∫ across a sign change of f | Area above − area below |
| ∫ from a to b of (3f(x) + 2) dx | 3∫ from a to b of f + 2(b − a) |
```

**Score: steps**

```
1. Write the requested integral in terms of the given integrals or areas, naming the property used (additivity, reversal, constant multiple).
2. Give each piece its sign: for a < b, area below the axis counts as negative; reversing the limits flips the sign.
3. Combine the pieces into one value.
```

**Score: Weak**

```
Weak: “∫ from 4 to 1 of f(x) dx = 8 − 3 = 5.” It breaks step 1: 8 − 3 is ∫ from 4 to 6 of f by additivity, not the integral asked for; the reversal property is never used.
```

**Score: Full credit**

```
Full credit: ∫ from 1 to 6 of f(x) dx = 8 and ∫ from 1 to 4 of f(x) dx = 3; find ∫ from 4 to 1 of f(x) dx. (1) By reversal, ∫ from 4 to 1 of f = −∫ from 1 to 4 of f. (2) Reversing the limits flips the sign of the given value 3. (3) ∫ from 4 to 1 of f(x) dx = −3.
```

**Link**

```
An accumulation function F(x) = ∫ from a to x of f(t) dt from a graph (6.4, 6.5) is evaluated this way, including at x < a.
```

## 6.7 The Fundamental Theorem of Calculus and Definite Integrals

**Know**

```
- If f is continuous on [a, b] and F′ = f, then ∫ from a to b of f(x) dx = F(b) − F(a).
- Any antiderivative works: the + C cancels.
- The result is a net (signed) change, so it can be negative.
```

**Know: mechanism**

```
When the integrand is a rate r(t) of an amount A(t):

| Expression | Meaning |
| ∫ from a to b of r(t) dt | Net change in A from t = a to t = b, in A's units |
| A(a) + ∫ from a to b of r(t) dt | The amount A(b) |
| A negative integral | A net decrease |
```

**Score: steps**

```
1. Find an antiderivative F of the integrand (check that F′ is the integrand).
2. Compute F(b) − F(a): upper limit minus lower limit.
3. If the integrand is a rate, state the result as a change with units.
```

**Score: Weak**

```
Weak: “F(0) − F(6) = 0 − (−6) = 6, a positive distance.” It breaks step 2: it subtracts lower minus upper, so the sign is wrong.
```

**Score: Full credit**

```
Full credit: A particle has velocity v(t) = t − 4 on [0, 6]; find its displacement. (1) F(t) = t²/2 − 4t, since F′(t) = t − 4. (2) F(6) − F(0) = (18 − 24) − 0 = −6. (3) The displacement is −6: the particle ends 6 units to the left of where it started.
```

**Link**

```
8.1 divides this result by b − a for average value, and 8.2 uses it to get displacement from velocity.
```

## 6.8 Finding Antiderivatives and Indefinite Integrals

**Know**

```
- ∫ xⁿ dx = xⁿ⁺¹/(n + 1) + C for n ≠ −1; ∫ x⁻¹ dx = ln|x| + C.
- ∫ eˣ dx = eˣ + C; ∫ cos x dx = sin x + C; ∫ sin x dx = −cos x + C; ∫ sec²x dx = tan x + C.
- An indefinite integral is a family of functions that differ by a constant.
```

**Know: mechanism**

```
Rewrite as powers before using the power rule:

| Integrand | Rewrite | Antiderivative |
| √x | x^(1/2) | (2/3)x^(3/2) + C |
| 1/x³ | x⁻³ | −1/(2x²) + C |
| (x³ + 1)/x² | x + x⁻² | x²/2 − x⁻¹ + C |
```

**Score: steps**

```
1. Rewrite the integrand as basic forms if needed (powers, eˣ, sin, cos, sec²) and reverse each derivative rule term by term.
2. Check by differentiating: the result must give back the integrand.
3. With no limits given, add + C for the whole family.
```

**Score: Weak**

```
Weak: “∫ 6x² dx = 2x³, since d/dx(2x³) = 6x².” It breaks step 3: with no + C it names one antiderivative, not the family.
```

**Score: Full credit**

```
Full credit: ∫ 6x² dx. (1) Power rule reversed: 6 · x³/3 = 2x³. (2) Check: d/dx(2x³) = 6x². (3) No limits are given, so ∫ 6x² dx = 2x³ + C.
```

**Link**

```
7.6 integrates both sides of a separable differential equation with these rules; 7.7 then uses an initial condition to find C.
```

## 6.9 Integrating Using Substitution

**Know**

```
- ∫ f(g(x))·g′(x) dx = ∫ f(u) du, with u = g(x) and du = g′(x) dx.
- A constant factor missing from du is fixed by dividing, e.g. x dx = (1/2) du when u = x² + 1.
- Definite integral: change the limits to g(a) and g(b), or return to x before evaluating.
```

**Know: mechanism**

```
Choose u as the inside function whose derivative is a factor, up to a constant:

| Integrand | u | du |
| x(x² + 1)⁵ | x² + 1 | 2x dx |
| cos x · e^(sin x) | sin x | cos x dx |
| sin(3x) | 3x | 3 dx |
```

**Score: steps**

```
1. Choose u and compute du.
2. Rewrite every x and dx in terms of u; for a definite integral, change the limits to u-values.
3. Integrate in u, then write the answer in x or evaluate at the u-limits.
```

**Score: Weak**

```
Weak: “u = x² + 1, du = 2x dx,” then the u-integral is evaluated from 0 to 2. It breaks step 2: the limits were not changed; x = 0 and x = 2 give u = 1 and u = 5.
```

**Score: Full credit**

```
Full credit: ∫ from 0 to 2 of x√(x² + 1) dx. (1) u = x² + 1, du = 2x dx, so x dx = (1/2) du. (2) x = 0 gives u = 1 and x = 2 gives u = 5: ∫ from 1 to 5 of (1/2)√u du. (3) (1/3)u^(3/2) from 1 to 5 = (5√5 − 1)/3 ≈ 3.393.
```

**Link**

```
Separable differential equations in 7.6 often need a substitution to integrate one side.
```

## 6.10 Integrating Functions Using Long Division and Completing the Square

**Know**

```
- Rational integrand with numerator degree ≥ denominator degree: divide first.
- Constant numerator over a quadratic with no real roots: complete the square to reach ∫ du/(u² + a²) = (1/a) arctan(u/a) + C.
- Proper fraction whose denominator factors into distinct linear factors: linear partial fractions (6.12).
```

**Know: mechanism**

```
Pick the rewrite from the shape of the fraction:

| Fraction | Rewrite first |
| Numerator degree ≥ denominator degree | Long division |
| Constant over x² + bx + c with no real roots | Complete the square |
| Numerator is a constant multiple of the denominator's derivative | None: substitute (6.9) |
```

**Score: steps**

```
1. Compare degrees and the denominator's form to choose the rewrite.
2. Rewrite: divide, or complete the square.
3. Integrate each piece with a basic rule or substitution.
```

**Score: Weak**

```
Weak: For ∫ (x² + 1)/(x² + 4) dx, “u = x² + 4,” then the work stalls because du = 2x dx does not match the numerator. It skips step 1: equal degrees call for long division first.
```

**Score: Full credit**

```
Full credit: ∫ (x² + 1)/(x² + 4) dx. (1) Degree 2 ≥ degree 2, so divide. (2) (x² + 1)/(x² + 4) = 1 − 3/(x² + 4). (3) ∫ 1 dx − 3∫ dx/(x² + 2²) = x − (3/2) arctan(x/2) + C.
```

**Link**

```
6.14 decides when this rewrite is the right move among all the BC techniques, including parts (6.11) and partial fractions (6.12).
```

## 6.14 Selecting Techniques for Antidifferentiation

**Know**

```
- Techniques: basic reverse rules (6.8), substitution (6.9), long division or completing the square (6.10), integration by parts (6.11), linear partial fractions (6.12).
- Partial fractions are tested only for linear, nonrepeating factors: not repeated linear factors or irreducible quadratic factors.
```

**Know: mechanism**

```
| Integrand | Technique |
| Powers, eˣ, sin, cos, sec² | Basic rules |
| f(g(x)) × a constant times g′(x) | Substitution |
| Numerator degree ≥ denominator’s | Divide first |
| Constant over quadratic, no real roots | Complete the square |
| Proper fraction, distinct linear factors | Partial fractions |
| Polynomial × eˣ, sin or cos | Parts, u = polynomial |
```

**Score: steps**

```
1. Classify the integrand by its structure.
2. Apply that technique; if the result is still not a basic form, classify again.
3. Check the antiderivative by differentiating it.
```

**Score: Weak**

```
Weak: For ∫ x cos x dx, “u = cos x, du = −sin x dx,” which does not match, so the attempt stalls and another technique is tried. It skips step 1: x cos x is a product of unrelated factors, not a composite, so it calls for parts from the start.
```

**Score: Full credit**

```
Full credit: ∫ x cos x dx. (1) A polynomial times a trig function: integration by parts, u = x, dv = cos x dx. (2) du = dx, v = sin x: x sin x − ∫ sin x dx = x sin x + cos x + C. (3) Check: d/dx gives sin x + x cos x − sin x = x cos x.
```

**Link**

```
When a later integral needs an antiderivative, from separable equations (7.6) and improper integrals (6.13) to area, volume and arc length (8.4 to 8.13), start with this classification.
```
