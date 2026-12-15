# AP Calculus BC Cheat Sheet v3 drafts: u8bc

DRAFTS FOR REVIEW. Generated from `proposed.json` by `cheat-sheet-v3-tools/drafts_md.py`; do not edit by hand.

## 8.13 Arc Length of a Smooth Planar Curve

**Know**

```
- y = f(x) with f′ continuous on [a, b]: L = ∫ from a to b √(1 + (f′(x))²) dx.
- x = g(y) with g′ continuous on [c, d]: L = ∫ from c to d √(1 + (g′(y))²) dy.
- Only the derivative enters the integrand, never the function's own values.
```

**Know: mechanism**

```
A short piece of curve is close to its chord, a hypotenuse with legs Δx and Δy: √(Δx² + Δy²) = √(1 + (Δy/Δx)²)·Δx. Summing chords as Δx → 0 gives L.

| Quantity | Integrand for y = f(x) | Built from |
| Area under the curve (f ≥ 0) | f(x) | the height |
| Arc length | √(1 + (f′(x))²) | the slope |
```

**Score: steps**

```
1. Find the derivative explicitly.
2. Square it inside √(1 + (dy/dx)²) and integrate over the given interval.
3. Evaluate, with a calculator if there is no simple antiderivative.
```

**Score: Weak**

```
Weak: for y = x² on [0, 2], "L = ∫ from 0 to 2 √(1 + (x²)²) dx." It skips step 1: it squares the function x², not its derivative.
```

**Score: Full credit**

```
Full credit: y = x² on [0, 2]. (1) dy/dx = 2x. (2) L = ∫ from 0 to 2 √(1 + (2x)²) dx = ∫ from 0 to 2 √(1 + 4x²) dx. (3) By calculator, L ≈ 4.647.
```

**Link**

```
9.3 measures a parametric curve the same way: L = ∫ √((dx/dt)² + (dy/dt)²) dt over the t-interval.
```
