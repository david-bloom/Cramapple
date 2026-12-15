# AP Calculus BC Cheat Sheet v3 drafts: u6bc

DRAFTS FOR REVIEW. Generated from `proposed.json` by `cheat-sheet-v3-tools/drafts_md.py`; do not edit by hand.

## 6.11 Integrating Using Integration by Parts

**Know**

```
- ∫ u dv = uv − ∫ v du.
- The answer is finished only when ∫ v du is evaluated and combined with uv, + C.
- Definite form: ∫ from a to b u dv = [uv] from a to b − ∫ from a to b v du.
```

**Know: mechanism**

```
Pick u so that ∫ v du is simpler than the original integral:

| Integral | Choice | Remaining ∫ v du |
| ∫ x eˣ dx | u = x, dv = eˣ dx | ∫ eˣ dx: basic |
| ∫ x eˣ dx | u = eˣ, dv = x dx | ∫ (x²/2)eˣ dx: harder |
| ∫ ln x dx | u = ln x, dv = dx | ∫ x · (1/x) dx = ∫ 1 dx |
```

**Score: steps**

```
1. Name u and dv, then find du and v.
2. Write uv − ∫ v du.
3. Evaluate ∫ v du and combine it with uv into one antiderivative, + C (or apply the limits).
```

**Score: Weak**

```
Weak: for ∫ x eˣ dx, "x eˣ − ∫ eˣ dx, complete because the formula is applied." It skips step 3: the remaining integral is never evaluated.
```

**Score: Full credit**

```
Full credit: ∫ x eˣ dx. (1) u = x, dv = eˣ dx, so du = dx and v = eˣ. (2) x eˣ − ∫ eˣ dx. (3) = x eˣ − eˣ + C.
```

**Link**

```
In 6.13, ∫ from 0 to ∞ x e⁻ˣ dx needs parts inside the limit: lim b→∞ of [−x e⁻ˣ − e⁻ˣ] from 0 to b = 1.
```

## 6.12 Integrating Using Linear Partial Fractions

**Know**

```
- For distinct a ≠ b: (px + q)/((x − a)(x − b)) = A/(x − a) + B/(x − b).
- Clearing denominators gives an identity in x; substituting x = a, then x = b, isolates one constant each time.
- ∫ A/(x − a) dx = A ln|x − a| + C.
```

**Know: mechanism**

```
Check the integrand before splitting:

| Integrand | Move |
| distinct linear factors, lower-degree numerator | A/(x − a) + B/(x − b) |
| numerator degree ≥ denominator degree | long division first, then split |
| repeated linear factor, e.g. (x + 2)² | out of scope (CED: linear, nonrepeating factors only) |
| irreducible quadratic factor | out of scope |
```

**Score: steps**

```
1. Check the denominator has distinct linear factors and the numerator a lower degree (divide first if not).
2. Write A/(x − a) + B/(x − b), clear denominators and solve for A and B.
3. Integrate any polynomial quotient, and each fraction term to a logarithm, + C.
```

**Score: Weak**

```
Weak: "1/((x − 1)(x + 2)²) = A/(x − 1) + B/(x + 2), since both factors are linear." It breaks step 1: (x + 2)² is a repeated linear factor, outside this technique's scope.
```

**Score: Full credit**

```
Full credit: (1) (x + 2)² repeats, so the exam-scoped technique does not apply; the in-scope version is ∫ 1/((x − 1)(x + 2)) dx, with distinct factors and a constant numerator. (2) 1 = A(x + 2) + B(x − 1); x = 1 gives A = 1/3, x = −2 gives B = −1/3. (3) (1/3) ln|x − 1| − (1/3) ln|x + 2| + C.
```

**Link**

```
Separating a logistic equation (7.9), dP/dt = kP(1 − P/K), leads to ∫ K/(P(K − P)) dP, which splits into 1/P + 1/(K − P).
```

## 6.13 Evaluating Improper Integrals

**Know**

```
- Infinite bound: ∫ from a to ∞ f(x) dx = lim b→∞ ∫ from a to b f(x) dx.
- Unbounded at an endpoint c: replace c with a variable and take the one-sided limit.
- Unbounded inside [a, b]: split there into two improper integrals; it converges only if both do.
- Converges: the limit is a finite number. Otherwise it diverges.
```

**Know: mechanism**

```
The limit decides, not the look of the antiderivative:

| Integral | Proper version | Limit | Result |
| ∫ from 1 to ∞ 1/x² dx | 1 − 1/b | 1 | converges to 1 |
| ∫ from 1 to ∞ 1/x dx | ln b | ∞ | diverges |
| ∫ from −1 to 1 1/x² dx | left half: −1/t − 1 | ∞ as t→0⁻ | diverges (not −2) |
```

**Score: steps**

```
1. Rewrite the integral as a limit of a proper integral, splitting at any interior discontinuity.
2. Evaluate the proper integral, then the limit.
3. Conclude: converges to the finite value, or diverges.
```

**Score: Weak**

```
Weak: "∫ from 1 to ∞ 1/x² dx = [−1/x] from 1 to ∞ = 0 − (−1) = 1," plugging in ∞ directly. It skips step 1: no limit is written, so ∞ is treated as a number.
```

**Score: Full credit**

```
Full credit: (1) ∫ from 1 to ∞ 1/x² dx = lim b→∞ ∫ from 1 to b 1/x² dx. (2) = lim b→∞ (−1/b + 1) = 0 + 1 = 1. (3) The limit is finite, so the integral converges to 1.
```

**Link**

```
The integral test (10.4) decides whether Σ 1/n² converges from whether ∫ from 1 to ∞ 1/x² dx does.
```
