# AP Calculus BC Cheat Sheet v3 drafts: u3

DRAFTS FOR REVIEW. Generated from `proposed.json` by `cheat-sheet-v3-tools/drafts_md.py`; do not edit by hand.

## 3.1 The Chain Rule

**Know**

```
- A composite needs two separate factors: the outer function's derivative, evaluated at the untouched inner expression, times the inner expression's derivative.
- Every layer of nesting adds its own factor: sin²x, tan(2x − 1) and e^(x²) all need the chain rule.
```

**Know: mechanism**

```
Split each composite into its two factors:

| Expression | Outer derivative at the inner | × inner derivative |
| e^(x²) | e^(x²) | 2x |
| sin²x = (sin x)² | 2 sin x | cos x |
| tan(2x − 1) | sec²(2x − 1) | 2 |
```

**Score: steps**

```
1. Name the inner expression u and the outer function.
2. Differentiate the outer function, leaving u untouched inside it.
3. Multiply by u′ as a separate, visible factor.
```

**Score: Weak**

```
Weak: “f′(x) = 2 sin x.” It skips step 3: the outer derivative is right, but the inner derivative cos x is never multiplied in.
```

**Score: Full credit**

```
Full credit: (1) For f(x) = sin²x = (sin x)²: inner u = sin x, outer function squaring. (2) The outer derivative is 2u, kept as 2 sin x. (3) f′(x) = 2 sin x·cos x.
```

**Link**

```
3.2 applies the same rule to y itself: y depends on x, so differentiating any expression in y, such as y³, gives a dy/dx factor.
```

## 3.2 Implicit Differentiation

**Know**

```
- Apply d/dx to both sides; y depends on x, so each derivative of y gives a dy/dx factor (product rule for x·y).
- A constant side differentiates to 0: keep the “= 0”.
- dy/dx is the derivative, d/dx the operator; dy alone is not dy/dx.
- Horizontal tangent: numerator of dy/dx = 0; vertical tangent: denominator = 0 (in each case with the other part nonzero).
```

**Know: mechanism**

```
Which terms pick up dy/dx:

| Term | d/dx of it |
| x·y | y + x·dy/dx (product rule) |
| y³ | 3y²·dy/dx |
| sin y | cos y·dy/dx |
| A constant | 0 |
```

**Score: steps**

```
1. Differentiate both sides term by term; each derivative of y gives a dy/dx factor.
2. Solve for dy/dx as one fraction, factoring dy/dx out with its whole coefficient in parentheses.
3. Set the part the tangent needs to 0, solve with the curve's equation, and state which points meet any stated restriction.
```

**Score: Weak**

```
Weak: “Set the numerator of dy/dx equal to zero and solve.” It breaks step 3: the numerator 2 − x = 0 locates horizontal tangents; a vertical tangent needs the denominator = 0.
```

**Score: Full credit**

```
Full credit: (1) For x² + y² − 4x = 0: 2x + 2y·dy/dx − 4 = 0. (2) 2y·dy/dx = 4 − 2x, so dy/dx = (2 − x)/y. (3) Vertical tangent: denominator y = 0, so x² − 4x = 0 and x = 0 or x = 4; the numerator 2 − x is nonzero there, giving (0, 0) and (4, 0).
```

**Link**

```
4.4 and 4.5 (related rates) differentiate the same way with respect to t, so each variable picks up its own rate, such as dx/dt or dy/dt.
```

## 3.3 Differentiating Inverse Functions

**Know**

```
- To find (f⁻¹)′(a), work at b = f⁻¹(a), the x-value of f with f(b) = a; evaluate f′ at b, not automatically at a (the inputs b and a coincide only when f(a) = a).
- f⁻¹ means the inverse function, not 1/f.
```

**Know: mechanism**

```
The graphs of f and f⁻¹ swap coordinates, so their slopes are reciprocals:

| Graph | Point | Slope there |
| f | (b, a) | f′(b) |
| f⁻¹ | (a, b) | 1/f′(b), when f′(b) ≠ 0 |
```

**Score: steps**

```
1. Find b with f(b) = a (solve, or read it from a given value or table).
2. Find f′(b), from a given value or by differentiating f.
3. Take the reciprocal: (f⁻¹)′(a) = 1/f′(b).
```

**Score: Weak**

```
Weak: “g′(7) = 1/f′(7).” It skips step 1: it evaluates f′ at the inverse's input 7 instead of at b = 3, where f(3) = 7.
```

**Score: Full credit**

```
Full credit: (1) g = f⁻¹ and f(3) = 7, so b = 3 and g(7) = 3. (2) f′(3) = 5 is given. (3) g′(7) = 1/f′(3) = 1/5.
```

**Link**

```
3.4 uses the same inverse-function idea: each inverse trig derivative is a fixed template that comes from it.
```

## 3.4 Differentiating Inverse Trigonometric Functions

**Know**

```
- Derivative of an inverse trig function of u = its template, with u in place of x, × u′.
- arcsec u has its own form: u′/(|u|√(u² − 1)).
```

**Know: mechanism**

```
Tell the templates apart by denominator and sign:

| Function | Denominator | Sign |
| arcsin u | √(1 − u²) | + |
| arccos u | √(1 − u²) | − |
| arctan u | 1 + u², no root | + |
```

**Score: steps**

```
1. Name the inverse trig function and write its template with u in place of x.
2. Multiply by u′ when the argument u is not simply x.
```

**Score: Weak**

```
Weak: “f′(x) = sec²(3x)·3.” It breaks step 1: sec² is the derivative of tan, not the arctan template; only the chain factor 3 from step 2 is right.
```

**Score: Full credit**

```
Full credit: (1) f(x) = arctan(3x): template 1/(1 + u²) with u = 3x. (2) u′ = 3, so f′(x) = 3/(1 + (3x)²) = 3/(1 + 9x²).
```

**Link**

```
6.8 runs these templates backward: 1/(1 + x²) has antiderivative arctan x + C.
```

## 3.5 Selecting Procedures for Calculating Derivatives

**Know**

```
- Rules nest: a product can contain a composite factor, a quotient can contain a product, and so on; the outer rule alone does not finish the derivative.
- Answers need not be simplified: an unsimplified but correct derivative is acceptable unless the prompt asks for a simplified form.
```

**Know: mechanism**

```
The outer structure picks the first rule:

| Outer structure | Rule to start with |
| Sum or difference | Term by term |
| Product f·g of separate factors | Product rule |
| Quotient f/g | Quotient rule |
| Composition f(g(x)), incl. a power of an expression | Chain rule |
| Implicit relation in x and y (y not isolated) | Implicit differentiation |
```

**Score: steps**

```
1. Name the outer structure and apply its rule.
2. Check each factor or term for its own nested structure and apply that rule too (for example, a chain factor).
```

**Score: Weak**

```
Weak: “Use the product rule, treating (3x + 1) and its 4th power as two factors.” It misses step 1: the outer structure of (3x + 1)⁵ is a power of one expression, so its rule is the chain rule. A product split can work, but only if (3x + 1)⁴ is then differentiated by the chain rule; this answer stops with no derivative.
```

**Score: Full credit**

```
Full credit: (1) h(x) = (3x + 1)⁵ is a composite: outer u⁵, inner u = 3x + 1, so h′(x) = 5(3x + 1)⁴·u′. (2) The inner 3x + 1 is a sum: u′ = 3, so h′(x) = 5(3x + 1)⁴·3 = 15(3x + 1)⁴.
```

**Link**

```
3.6 differentiates results like this again, so the product and chain rules often reappear one order higher.
```

## 3.6 Calculating Higher-Order Derivatives

**Know**

```
- Each order differentiates the previous result: f″ = (f′)′, then f‴ = (f″)′.
- Quick check: each order lowers a nonconstant polynomial's degree by one, so f″ of a degree-4 polynomial has degree 2.
```

**Know: mechanism**

```
Why the order of work matters for a value such as f″(c):

| Order of work | Result |
| Differentiate to f″, then substitute c | f″(c), correct |
| Substitute c into f′, then differentiate | 0, the derivative of a constant: wrong |
```

**Score: steps**

```
1. Match the quantity asked for to its order: for position s, velocity is s′ and acceleration s″.
2. Differentiate one order at a time, labelling each result.
3. Substitute the value only at that order, and say what the number means.
```

**Score: Weak**

```
Weak: “s′(2) = 3·2² − 12·2 + 9 = −3, so the acceleration is −3.” It breaks step 1: s′ is velocity, so it stops one derivative short of acceleration.
```

**Score: Full credit**

```
Full credit: (1) For s(t) = t³ − 6t² + 9t, acceleration is s″(t). (2) s′(t) = 3t² − 12t + 9, then s″(t) = 6t − 12. (3) s″(2) = 6·2 − 12 = 0: the acceleration at t = 2 is 0 (s′(2) = −3 is the velocity).
```

**Link**

```
5.6 reads the sign of f″ as concavity; for parametric curves (9.2), d²y/dx² is the t-derivative of dy/dx divided by dx/dt (where dx/dt ≠ 0).
```
