# AP Calculus BC Cheat Sheet v3 drafts: u7bc

DRAFTS FOR REVIEW. Generated from `proposed.json` by `cheat-sheet-v3-tools/drafts_md.py`; do not edit by hand.

## 7.5 Approximating Solutions Using Euler's Method

**Know**

```
- Repeated tangent-line approximation: from (x, y), new x = x + Δx and new y = y + (dy/dx at (x, y))·Δx.
- The CED sets no formula or notation; credit comes from using the current point's own slope at every step.
- n steps of size Δx from x₀ reach x₀ + nΔx.
```

**Know: mechanism**

```
- Each step follows the tangent line at the current point, holding the slope fixed while the true slope may change; so the slope is recomputed every step.
- A step that starts on a solution curve is a 4.6 tangent-line approximation of it: concave up over the step, it lands below the curve (underestimate); concave down, above it.
```

**Score: steps**

```
1. At the current point, evaluate dy/dx using its x and y.
2. Δy = that slope × Δx; add Δy to y and Δx to x for the new point.
3. Repeat from the new point, skipping no step, until the target x.
```

**Score: Weak**

```
Weak: for dy/dx = x + y, the second step reuses the starting slope 1, "since the slope barely changes", giving y ≈ 1.5 + 0.5 = 2 at x = 1. It breaks step 3: the repeat must restart at step 1 at the new point (0.5, 1.5).
```

**Score: Full credit**

```
Full credit: dy/dx = x + y, Δx = 0.5, from (0, 1). (1) Slope at (0, 1): 0 + 1 = 1. (2) Δy = 1(0.5) = 0.5, new point (0.5, 1.5). (3) Slope at (0.5, 1.5): 0.5 + 1.5 = 2; Δy = 2(0.5) = 1, so y(1) ≈ 2.5.
```

**Link**

```
10.11 estimates the same kind of solution value with a Taylor polynomial built from y′ and y″ at the initial point.
```

## 7.9 Logistic Models with Differential Equations

**Know**

```
- dP/dt = kP(1 − P/K), k > 0, K > 0: equilibria P = 0 and P = K, the carrying capacity.
- For P₀ > 0, lim t→∞ P(t) = K.
- Growth is fastest at P = K/2, halfway between the equilibria.
```

**Know: mechanism**

```
dP/dt = kP − (k/K)P² is a downward parabola in P with zeros 0 and K, so it peaks at K/2:

| P | dP/dt | Graph of P(t) |
| 0 to K/2 | positive, rising | increasing, concave up |
| K/2 | largest | inflection point |
| K/2 to K | positive, falling | increasing, concave down |
| above K | negative | decreasing toward K |
```

**Score: steps**

```
1. Set the rate expression to 0 to find both equilibria.
2. Name the nonzero equilibrium as the carrying capacity K.
3. Place fastest growth at P = K/2, not at either equilibrium.
```

**Score: Weak**

```
Weak: for dP/dt = 0.4P(1 − P/800), "fastest at P = 800, since the model is heading there." It breaks step 3: at P = 800, dP/dt = 0, so growth has stopped, not peaked.
```

**Score: Full credit**

```
Full credit: (1) 0.4P(1 − P/800) = 0 gives P = 0 and P = 800. (2) The carrying capacity is K = 800. (3) Fastest growth at P = 800/2 = 400, where dP/dt = 0.4(400)(1 − 1/2) = 80.
```

**Link**

```
Near P = 0, kP(1 − P/K) ≈ kP, so early growth looks like 7.8's exponential model; unlike it, P levels off at K.
```
