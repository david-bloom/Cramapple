# AP Calculus AB Cheat Sheet v3 drafts: u3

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
Weak: “f′(x) = x²·e^(x²).” It breaks step 3: it multiplies by the inner expression x² itself, not by its derivative 2x (the u·eᵘ pattern in place of eᵘ·u′).
```

**Score: Full credit**

```
Full credit: (1) For f(x) = e^(x²): u = x², outer function eᵘ. (2) The outer derivative is eᵘ, kept as e^(x²). (3) f′(x) = e^(x²)·2x = 2x·e^(x²).
```

**Link**

```
3.2 applies the same rule to y itself: y depends on x, so every differentiated y-term picks up a dy/dx factor.
```

**Remember it**

```
Times the derivative of what's inside
```

## 3.2 Implicit Differentiation

**Know**

```
- Apply d/dx to both sides; y depends on x, so each differentiated y-term carries dy/dx.
- A constant side differentiates to 0: keep the “= 0”.
- dy/dx is the derivative and d/dx is the operator; dy alone is not dy/dx.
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
1. Differentiate every term of both sides, attaching dy/dx to each differentiated y-term.
2. Collect the dy/dx terms and factor dy/dx out, with its whole coefficient in parentheses.
3. Divide by that parenthesized coefficient.
```

**Score: Weak**

```
Weak: “2x + y + x·dy/dx + 3y²·dy/dx = 0, so dy/dx = −(2x + y)/x + 3y².” It breaks step 2: the coefficient x + 3y² is never parenthesized, so only x ends up dividing.
```

**Score: Full credit**

```
Full credit: (1) For x² + xy + y³ = 7: 2x + (y + x·dy/dx) + 3y²·dy/dx = 0. (2) (x + 3y²)·dy/dx = −(2x + y). (3) dy/dx = −(2x + y)/(x + 3y²).
```

**Link**

```
4.4 and 4.5 (related rates) differentiate the same way with respect to t, so each variable picks up its own rate, such as dx/dt or dy/dt.
```

**Remember it**

```
Times the derivative of what's inside
```

## 3.3 Differentiating Inverse Functions

**Know**

```
- To find (f⁻¹)′(a), work at b = f⁻¹(a), the x-value of f with f(b) = a; evaluate f′ at b, not automatically at a (they coincide only when f(a) = a).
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
2. Differentiate f and evaluate f′(b).
3. Take the reciprocal: (f⁻¹)′(a) = 1/f′(b).
```

**Score: Weak**

```
Weak: “g′(3) = 1/f′(3) = 1/28.” It breaks step 1: it evaluates f′ at the inverse's input 3 instead of at b = 1.
```

**Score: Full credit**

```
Full credit: (1) g = f⁻¹ with f(x) = x³ + x + 1, and f(1) = 3, so g(3) = 1. (2) f′(x) = 3x² + 1, so f′(1) = 4. (3) g′(3) = 1/f′(1) = 1/4.
```

**Link**

```
3.4 uses the same inverse-function idea: each inverse trig derivative is a fixed template that comes from it.
```

**Remember it**

```
Times the derivative of what's inside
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
Weak: “f′(x) = 3/√(1 − 9x²).” It breaks step 1: it uses the arcsine denominator for an arctangent, even though the factor 3 from step 2 is right.
```

**Score: Full credit**

```
Full credit: (1) f(x) = arctan(3x): template 1/(1 + u²) with u = 3x. (2) u′ = 3, so f′(x) = 3/(1 + (3x)²) = 3/(1 + 9x²).
```

**Link**

```
6.8 runs these templates backward: 1/(1 + x²) has antiderivative arctan x + C.
```

**Remember it**

```
Times the derivative of what's inside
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
| Product f·g | Product rule |
| Quotient f/g | Quotient rule |
| Composition f(g(x)) | Chain rule |
| Implicit relation in x and y (y not isolated) | Implicit differentiation |
```

**Score: steps**

```
1. Name the outer structure and apply its rule.
2. Check each factor or term for its own nested structure and apply that rule too (for example, a chain factor).
```

**Score: Weak**

```
Weak: “f′(x) = 2x·sin(3x) + x²·cos(3x).” It breaks step 2: the product rule is right, but cos(3x) is missing its chain factor 3.
```

**Score: Full credit**

```
Full credit: (1) f(x) = x²·sin(3x) is a product: f′(x) = 2x·sin(3x) + x²·[sin(3x)]′. (2) sin(3x) is a composite, so [sin(3x)]′ = 3cos(3x), giving f′(x) = 2x·sin(3x) + 3x²·cos(3x).
```

**Link**

```
3.6 differentiates results like this again, so the product and chain rules often reappear one order higher.
```

**Remember it**

```
Times the derivative of what's inside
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
1. Differentiate one order at a time, labelling each result (f′, then f″).
2. Stop at the order asked for, and only then substitute any value.
```

**Score: Weak**

```
Weak: “f″(x) = 4x³ − 9x² + 2.” It breaks step 2: that is f′; it stops one order early and reports it as f″.
```

**Score: Full credit**

```
Full credit: (1) For f(x) = x⁴ − 3x³ + 2x: f′(x) = 4x³ − 9x² + 2, then f″(x) = 12x² − 18x. (2) f″ was asked for, so report f″(x) = 12x² − 18x.
```

**Link**

```
When f is position as a function of time, f″ is acceleration (4.2); f″ also gives concavity (5.6).
```
