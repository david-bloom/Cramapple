# AP Precalculus Cheat Sheet v3 drafts: u1b

DRAFTS FOR REVIEW. Generated from `proposed.json` by `cheat-sheet-v3-tools/drafts_md.py`; do not edit by hand.

## 1.8 Rational Functions and Zeros

**Know**

```
- A real zero of r is an input where the numerator is 0 and the denominator is not: a real zero of the numerator that lies in r's domain.
- A numerator zero that also makes the denominator 0 is outside the domain, so it is never a zero of r (it gives a hole or a vertical asymptote).
```

**Know: mechanism**

```
Solving r(x) ≥ 0 or r(x) ≤ 0: the real zeros of the numerator and the denominator split the number line.

| Input a | In the solution set? |
| Zero of r (numerator 0, denominator not) | Yes: r(a) = 0 satisfies ≥ 0 and ≤ 0 |
| Zero of the denominator | No: r(a) is undefined |
```

**Score: steps**

```
1. Factor the numerator and denominator; list the numerator's real zeros.
2. Test each one in the denominator: it is a zero of r only if the denominator is not 0 there.
```

**Score: Weak**

```
Weak: “x = 2 and x = −3 are both zeros, since both make the numerator 0.” It skips step 2: x = 2 also makes the denominator 0, so it is not in the domain and cannot be a zero.
```

**Score: Full credit**

```
Full credit: (1) f(x) = (x − 2)(x + 3)/(x − 2): numerator zeros x = 2 and x = −3. (2) At x = 2 the denominator is 0, so 2 is excluded: (x − 2) cancels and leaves a hole. At x = −3 the denominator is −5 ≠ 0, so the only zero is x = −3.
```

**Link**

```
1.10 finds the point an excluded numerator zero leaves behind: for this f, the hole at (2, 5).
```

## 1.9 Rational Functions and Vertical Asymptotes

**Know**

```
- Every vertical asymptote of r is at a real zero of its denominator, but not every denominator zero gives one.
- Near an asymptote x = a the outputs are unbounded: each one-sided limit, x → a⁻ and x → a⁺, is ∞ or −∞.
```

**Know: mechanism**

```
Compare the multiplicity of the zero a in the numerator (m) and the denominator (n):

| Multiplicities at a | Graph at x = a |
| m = 0, n ≥ 1 | Vertical asymptote |
| 0 < m < n | Vertical asymptote: the factor cancels only in part |
| m ≥ n ≥ 1 | Hole |
```

**Score: steps**

```
1. Factor fully; list the real zeros of the denominator.
2. For each zero, compare its multiplicity in the numerator and in the denominator.
3. Name x = a a vertical asymptote only where the denominator's multiplicity is greater; otherwise it is a hole.
```

**Score: Weak**

```
Weak: “Vertical asymptotes at x = −1 and x = 5, since both make the denominator 0.” It skips step 2: (x + 1) appears in the numerator with the same multiplicity, so x = −1 is a hole.
```

**Score: Full credit**

```
Full credit: (1) f(x) = (x + 1)/[(x + 1)(x − 5)]: denominator zeros x = −1 and x = 5. (2) x = −1 has multiplicity 1 in the numerator and 1 in the denominator; x = 5 has 0 and 1. (3) The only vertical asymptote is x = 5; x = −1 is a hole.
```

**Link**

```
3.8 finds the vertical asymptotes of tan θ = sin θ/cos θ the same way: where cos θ = 0 and sin θ ≠ 0.
```

## 1.10 Rational Functions and Holes

**Know**

```
- A hole at x = c is the point (c, L), where L is the value the outputs approach as x → c from both sides.
- r(c) itself stays undefined: c is not in r's domain, so the hole is drawn as an open circle at (c, L).
```

**Know: mechanism**

```
- Cancel every copy of (x − c) in the denominator: the simplified expression then equals r(x) at every other input in r's domain and is defined at c, so outputs near c approach its value there: that value is L.
- The domain still comes from the original r, which is why c stays excluded.
```

**Score: steps**

```
1. Find c from the shared factor (x − c), with multiplicity in the numerator ≥ multiplicity in the denominator.
2. Cancel every denominator copy of (x − c) and evaluate the simplified expression at x = c to get L.
3. State the hole as the point (c, L).
```

**Score: Weak**

```
Weak: “The hole's y-value is undefined, since f(3) = 0/0.” It skips step 2: 0/0 only shows that x = 3 is excluded; the height comes from the simplified expression.
```

**Score: Full credit**

```
Full credit: (1) f(x) = (x − 3)(x + 2)/(x − 3): (x − 3) appears once in each, so there is a hole at x = 3. (2) Simplified: x + 2 for x ≠ 3; at x = 3, 3 + 2 = 5. (3) The hole is at (3, 5); f(3) itself is undefined.
```

**Link**

```
1.12 moves the hole with the graph: for g(x) = f(x − 1) + 2, the hole (3, 5) moves to (4, 7).
```

## 1.11 Equivalent Representations

**Know**

```
- A rewrite changes the form, not the function; each form shows different features: factored (zeros, holes, asymptotes, domain), standard (end behavior), quotient f/g = q + r/g (behavior for large |x|).
- Division is finished only when deg r < deg g.
- For a positive integer n, (x + c)ⁿ expands with one row of Pascal's Triangle.
```

**Know: mechanism**

```
- Because deg r < deg g, r(x)/g(x) → 0 as x → ±∞, so the graph approaches y = q(x) at both ends; a linear q gives a slant asymptote.
- A remainder with deg r ≥ deg g does not shrink to 0, so the quotient so far is not yet the end behavior.
```

**Score: steps**

```
1. Divide to get the quotient q and remainder r with f = g·q + r.
2. Check deg r < deg g; if not, keep dividing.
3. Write f/g = q + r/g and read y = q(x) as the large-|x| behavior.
```

**Score: Weak**

```
Weak: “x² + 3 = (x − 1)·x + (x + 3) is a valid final result.” It skips step 2: the remainder x + 3 has degree 1, not less than the divisor's degree 1, so the division is not finished.
```

**Score: Full credit**

```
Full credit: (1) x² + 3 = (x − 1)(x + 1) + 4. (2) The remainder 4 has degree 0 < 1, so the division is complete. (3) (x² + 3)/(x − 1) = x + 1 + 4/(x − 1); as x → ±∞, 4/(x − 1) → 0, so y = x + 1 is a slant asymptote.
```

**Link**

```
2.4 rewrites exponentials the same way: b^(x+k) = bᵏ·bˣ is the same function, now showing the initial value bᵏ.
```

## 1.12 Transformations of Functions

**Know**

```
- A point (x, y) on the graph of f maps to: (x, y + k) for f(x) + k; (x − h, y) for f(x + h); (x, a·y) for a·f(x); (x/b, y) for f(bx), b ≠ 0.
- Outside changes act on outputs as written; inside changes act on inputs in reverse (subtract h, divide by b).
```

**Know: mechanism**

```
Why inside changes reverse: g must feed f the same input c to get the output f(c).

| g(x) | g(x) = f(c) when | So the graph |
| f(x + h) | x = c − h | shifts by −h |
| f(bx), b ≠ 0 | x = c/b | is dilated horizontally by a factor of 1/b; b < 0 adds a reflection over the y-axis |
```

**Score: steps**

```
1. Mark each change as inside (acts on x) or outside (acts on y).
2. Apply outside changes as written; apply inside changes in reverse: shift by −h, dilate by 1/b (reflecting over the y-axis if b < 0).
3. Check one image point: it must satisfy y = g(x).
```

**Score: Weak**

```
Weak: “f(x + 3) is f shifted 3 units right, since +3 means the positive direction.” It breaks step 2: +3 is inside the function, so the shift is by −3, which is left.
```

**Score: Full credit**

```
Full credit: (1) In g(x) = f(x + 3), the +3 is inside, so it acts on x. (2) Reverse it: the graph of f shifts 3 units left, not right (a right shift would be f(x − 3)). (3) Check: (c, f(c)) moves to (c − 3, f(c)), and g(c − 3) = f(c − 3 + 3) = f(c).
```

**Link**

```
3.6 reads sinusoids the same way: in a·sin(b(θ + c)) + d the inside c gives a phase shift of −c and b gives the period 2π/|b| (with a ≠ 0, b ≠ 0).
```

## 1.13 Function Model Selection and Assumption Articulation

**Know**

```
- For data over equal input steps, back the model type with a computed pattern (roughly constant differences or ratios), not the look of the trend or a regression statistic such as r or r²; context (area, volume, symmetry) can also support a type.
- State the assumption with the computed value, plus any domain or range restrictions the context suggests.
```

**Know: mechanism**

```
A computed ratio of consecutive outputs is the multiplier per equal step; it and its reciprocal describe different models:

| Constant ratio | Each output is |
| 0.5 | half the previous one: decay |
| 2 | double the previous one: growth |
```

**Score: steps**

```
1. Compute the pattern from the data over equal input steps: differences (successive differences if needed) or ratios of consecutive outputs.
2. Name the model type that the constant (or roughly constant) pattern supports.
3. State the assumption with the exact computed value (the ratio itself, not its reciprocal).
```

**Score: Weak**

```
Weak: “Decreasing exponentially at a factor of 2, since the values are halving.” It skips step 1 and breaks step 3: no ratio is computed, and 2 is the reciprocal of the actual ratio 0.5.
```

**Score: Full credit**

```
Full credit: (1) 50/100 = 0.5, 25/50 = 0.5, 12.5/25 = 0.5. (2) The ratio is constant, which supports an exponential (decay) model. (3) Assumption: over each equal input step, the output is multiplied by 0.5.
```

**Link**

```
2.6 tests a chosen model against the data with residuals, a check beyond the pattern computed here.
```

## 1.14 Function Model Construction and Application

**Know**

```
- Choosing the type (say, linear) is not constructing the model: it is constructed only when every parameter has a number taken from the context.
- Define the input and output with units from the context, and restrict the domain to inputs the context allows.
```

**Know: mechanism**

```
Which given detail fixes which parameter:

| Context gives | Fixes |
| Starting value (at x = 0) | b in mx + b |
| Constant change per unit of x | m in mx + b |
| Vertex (h, k) of a quadratic | h and k in a(x − h)² + k; one more point with x ≠ h fixes a |
```

**Score: steps**

```
1. Choose the function type, then list each numeric detail in the context with its unit.
2. Assign each detail to a parameter and write the full equation, with no parameter left unset.
3. Use the equation to answer, with units.
```

**Score: Weak**

```
Weak: “Linear, f(x) = mx + b, is enough to answer the prediction.” It skips step 2: m and b are never set, so no prediction can be computed.
```

**Score: Full credit**

```
Full credit: (Illustrative prediction year x = 5, chosen for this model answer.) (1) Linear: $10,000 at the start, +$2,000 each year. (2) b = 10,000 and m = 2,000: f(x) = 2000x + 10000 dollars, x years after the start. (3) f(5) = 2000(5) + 10000 = 20,000, so $20,000 after 5 years.
```

**Link**

```
2.5 builds exponential models the same way: the context's initial value and growth factor fix a and b in f(x) = a·bˣ.
```
