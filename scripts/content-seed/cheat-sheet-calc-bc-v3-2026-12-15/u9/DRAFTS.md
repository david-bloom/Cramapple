# AP Calculus BC Cheat Sheet v3 drafts: u9

DRAFTS FOR REVIEW. Generated from `proposed.json` by `cheat-sheet-v3-tools/drafts_md.py`; do not edit by hand.

## 9.1 Defining and Differentiating Parametric Equations

**Know**

```
- For x = x(t), y = y(t): dy/dx = (dy/dt)/(dx/dt), provided dx/dt ≠ 0.
- The slope comes out as a function of t: evaluate it at the t-value of the point.
```

**Know: mechanism**

```
Each rate answers a different question:

| Expression | What it measures |
| dx/dt | horizontal change per unit t |
| dy/dt | vertical change per unit t, not the slope |
| (dy/dt)/(dx/dt) | slope: y-change per unit x |
```

**Score: steps**

```
1. Differentiate each component: dx/dt and dy/dt, on separate lines.
2. Divide with dy/dt on top and dx/dt below.
3. Simplify and state that the result holds only where dx/dt ≠ 0.
```

**Score: Weak**

```
Weak: “dy/dx = 3t² because y′ is the slope.” It breaks step 2: 3t² is dy/dt, the change in y per unit t, and it was never divided by dx/dt.
```

**Score: Full credit**

```
Full credit: For x(t) = t², y(t) = t³: (1) dx/dt = 2t and dy/dt = 3t². (2) dy/dx = (3t²)/(2t). (3) dy/dx = 3t/2, for t ≠ 0, where dx/dt = 2t ≠ 0.
```

**Link**

```
9.2 differentiates this t-expression again and divides by dx/dt a second time to get concavity.
```

## 9.2 Second Derivatives of Parametric Equations

**Know**

```
- d²y/dx² = [d/dt (dy/dx)] ÷ (dx/dt), provided dx/dt ≠ 0.
- d²y/dx² > 0: concave up; d²y/dx² < 0: concave down.
```

**Know: mechanism**

```
- d/dt (dy/dx) is the slope's change per unit t; dividing by dx/dt converts it to change per unit x.
- The sign can flip: where dx/dt < 0, d²y/dx² has the opposite sign of d/dt (dy/dx).
```

**Score: steps**

```
1. Find dy/dx as a function of t.
2. Differentiate dy/dx with respect to t.
3. Divide that result by dx/dt; read its sign for concavity if asked.
```

**Score: Weak**

```
Weak: “d²y/dx² = 6t, because that is the derivative of the slope.” It stops after step 2: 6t is d/dt (dy/dx), and it was never divided by dx/dt.
```

**Score: Full credit**

```
Full credit: (Illustrative curve, chosen to match the given values.) x = 2t, y = 2t³. (1) dx/dt = 2, dy/dt = 6t², so dy/dx = 6t²/2 = 3t². (2) d/dt (dy/dx) = 6t. (3) d²y/dx² = 6t ÷ 2 = 3t, so the curve is concave up for t > 0.
```

**Link**

```
9.6 uses the same idea for motion: a(t) is the t-derivative of velocity, while concavity of the path needs the extra ÷ dx/dt.
```

## 9.3 Arc Lengths of Parametric Curves

**Know**

```
- Arc length for a ≤ t ≤ b: L = ∫ from a to b √((dx/dt)² + (dy/dt)²) dt.
- It counts path length, so a curve traced twice on [a, b] is counted twice.
```

**Know: mechanism**

```
The integrand decides what is measured:

| Integral from a to b | Gives |
| ∫ dx/dt dt | net horizontal change x(b) − x(a) only |
| ∫ √((dx/dt)² + (dy/dt)²) dt | length along the curve, never negative |
```

**Score: steps**

```
1. Take the t-bounds from the problem.
2. Find dx/dt and dy/dt.
3. Integrate √((dx/dt)² + (dy/dt)²) over those bounds.
```

**Score: Weak**

```
Weak: “x′(t) alone is enough, because x controls the horizontal position, so it gives the whole length.” It breaks step 3: the integrand drops dy/dt, so vertical motion is ignored.
```

**Score: Full credit**

```
Full credit: (Illustrative numbers, chosen for this model answer.) x = t², y = t³. (1) 0 ≤ t ≤ 1. (2) dx/dt = 2t, dy/dt = 3t². (3) L = ∫ from 0 to 1 √(4t² + 9t⁴) dt = (13√13 − 8)/27 ≈ 1.440.
```

**Link**

```
The integrand is the speed of 9.6, so the same integral gives a particle's total distance traveled.
```

## 9.4 Defining and Differentiating Vector-Valued Functions

**Know**

```
- r(t) = ⟨x(t), y(t)⟩ has derivative r′(t) = ⟨x′(t), y′(t)⟩: differentiate each component.
- If r(t) is position, r′(t) is velocity and r″(t) is acceleration.
```

**Know: mechanism**

```
The question decides whether the answer stays a vector:

| Asked for | Answer is |
| r′(t) or velocity | a vector ⟨x′(t), y′(t)⟩ |
| speed | a scalar: √((x′(t))² + (y′(t))²) |
| slope of the path | a scalar: y′(t)/x′(t), where x′(t) ≠ 0 |
```

**Score: steps**

```
1. Differentiate each component with respect to t.
2. Write the result in vector form ⟨ , ⟩.
3. Interpret it in context (velocity, when r is position).
```

**Score: Weak**

```
Weak: “r′(t) = 2t, because that is the derivative of the first component.” It breaks step 1: the sin t component was never differentiated, so half the vector is missing.
```

**Score: Full credit**

```
Full credit: For r(t) = ⟨t², sin t⟩: (1) d/dt (t²) = 2t and d/dt (sin t) = cos t. (2) r′(t) = ⟨2t, cos t⟩. (3) If r(t) is a position, r′(t) is the velocity vector at time t.
```

**Link**

```
9.5 runs this in reverse: integrating each component of velocity gives displacement.
```

## 9.5 Integrating Vector-Valued Functions

**Know**

```
- ∫ from a to b ⟨x(t), y(t)⟩ dt = ⟨∫ from a to b x(t) dt, ∫ from a to b y(t) dt⟩.
- Position: r(b) = r(a) + ∫ from a to b v(t) dt.
```

**Know: mechanism**

```
Velocity and speed integrate to different things:

| Integral from a to b of | Gives | Type |
| velocity v(t) | displacement (net change in position) | vector |
| speed | total distance traveled | scalar |
```

**Score: steps**

```
1. Integrate each component of v(t).
2. Apply the bounds to each component.
3. Call the vector result displacement; for total distance, integrate speed instead.
```

**Score: Weak**

```
Weak: “∫ from a to b v(t) dt is the total distance traveled, because velocity describes motion.” It breaks step 3: the vector integral is displacement, not distance.
```

**Score: Full credit**

```
Full credit: (Illustrative numbers, chosen for this model answer.) v(t) = ⟨2t, cos t⟩, 0 ≤ t ≤ π/2. (1) ∫ 2t dt = t², ∫ cos t dt = sin t. (2) Displacement = ⟨π²/4 − 0, 1 − 0⟩ = ⟨π²/4, 1⟩. (3) This is the net change in position; total distance would be ∫ from 0 to π/2 √(4t² + cos² t) dt.
```

**Link**

```
9.6 decides from the question's wording whether to use this integral, the speed integral or a derivative.
```

## 9.6 Motion Problems Using Parametric and Vector-Valued Functions

**Know**

```
- Position r(t) → velocity v(t) = r′(t) → acceleration a(t) = v′(t): all vectors.
- Speed = |v(t)| = √((x′(t))² + (y′(t))²), a scalar.
- A particle that moves and returns to its start has displacement ⟨0, 0⟩ but positive distance traveled.
```

**Know: mechanism**

```
Match the wording to the operation:

| Wording | Operation | Result |
| velocity, acceleration at t | differentiate r(t) once, twice | vector |
| position at t = b | r(a) + ∫ from a to b v(t) dt | vector |
| displacement, net change | ∫ from a to b v(t) dt | vector |
| total distance traveled | ∫ from a to b speed dt | scalar |
```

**Score: steps**

```
1. Name the quantity asked: position, velocity, acceleration, displacement, speed or distance.
2. Apply the matching operation.
3. State the result as a vector or a scalar, with units when they are given.
```

**Score: Weak**

```
Weak: “Its displacement is the length of the curve it traveled.” It breaks step 2: path length is total distance, the speed integral, not the net change in position.
```

**Score: Full credit**

```
Full credit: (1) Displacement is asked: the net change in position. (2) Final position − initial position = ⟨0, 0⟩, because the particle returns to its start. (3) Displacement is the zero vector; the total distance traveled is the path length, which is not zero.
```

**Link**

```
9.7 turns a polar curve into this parametric form, with θ as the parameter: x = r cos θ, y = r sin θ.
```

## 9.7 Defining Polar Coordinates and Differentiating in Polar Form

**Know**

```
- Polar curve r = f(θ): x(θ) = r(θ)cos θ, y(θ) = r(θ)sin θ.
- Slope: dy/dx = (dy/dθ)/(dx/dθ), provided dx/dθ ≠ 0.
- r alone is the signed distance from the origin, not x or y.
```

**Know: mechanism**

```
Pick the derivative:

| Question about the curve | Use |
| moving toward or away from the origin | signs of r and dr/dθ: same sign, away as θ increases |
| x-coordinate (distance from the y-axis is its absolute value) | x(θ) and dx/dθ |
| y-coordinate (distance from the x-axis is its absolute value) | y(θ) and dy/dθ |
| slope | (dy/dθ)/(dx/dθ) |
```

**Score: steps**

```
1. Write x(θ) = r(θ)cos θ or y(θ) = r(θ)sin θ.
2. Differentiate with respect to θ (product rule), forming dy/dx = (dy/dθ)/(dx/dθ) if slope is asked.
3. Interpret the sign or value for the curve.
```

**Score: Weak**

```
Weak: “x(θ) = 2 sin θ, because r is the horizontal coordinate.” It breaks step 1: r is the signed radial coordinate, not the horizontal one, so x(θ) needs the cos θ factor.
```

**Score: Full credit**

```
Full credit: For r(θ) = 2 sin θ: (1) x(θ) = r(θ)cos θ = 2 sin θ cos θ. (2) dx/dθ = 2cos²θ − 2sin²θ = 2cos(2θ). (3) (Illustrative angle.) At θ = π/6, dx/dθ = 2cos(π/3) = 1 > 0, so x is increasing as θ increases there.
```

**Link**

```
A farthest point from the y-axis is a global question: maximize |x(θ)| with the Candidates Test (5.5), checking critical points and endpoints.
```

## 9.8 Area of a Polar Region or the Area Bounded by a Single Polar Curve

**Know**

```
- Area = ½ ∫ from α to β r(θ)² dθ.
- The θ-interval must trace the region exactly once.
```

**Know: mechanism**

```
- Each slice is a thin sector of area ½r²Δθ, not a rectangle; adding sectors as Δθ → 0 gives ½ ∫ r² dθ.
- Bounds come from the tracing: a loop that starts and ends at the origin often runs between consecutive θ where r = 0.
```

**Score: steps**

```
1. Find θ-bounds that trace the region once.
2. Square r(θ) and multiply by ½.
3. Integrate over those bounds and evaluate.
```

**Score: Weak**

```
Weak: “Area = ∫ r(θ) dθ, because r is the height of the region.” It breaks step 2: r is a sector radius, so the integrand must be ½r(θ)², not r(θ).
```

**Score: Full credit**

```
Full credit: (Illustrative numbers, chosen for this model answer.) r = 2 sin θ. (1) r = 0 at θ = 0 and θ = π; 0 ≤ θ ≤ π traces the circle once (0 to 2π traces it twice). (2) ½(2 sin θ)² = 2sin²θ. (3) Area = ∫ from 0 to π 2sin²θ dθ = π.
```

**Link**

```
9.9 subtracts squared radii, ½ ∫ (R² − r²) dθ, over θ-bounds read from the region, often where the two curves meet.
```

## 9.9 Area of the Region Bounded by Two Polar Curves

**Know**

```
- Area between curves = ½ ∫ from α to β (R(θ)² − r(θ)²) dθ, R the outer curve, r the inner.
- Bounds often come from where the curves meet: R(θ) = r(θ) finds same-θ meetings; check the origin separately.
- Split the integral where the outer curve changes.
```

**Know: mechanism**

```
Why squared radii: a sector's area is ½(radius)²Δθ.

| Integrand | Verdict |
| ½(R² − r²) | correct: outer sector minus inner sector |
| ½(R − r)² | wrong: (R − r)² ≠ R² − r² |
| ½(R² − c) for an inner circle r = c | wrong: square the constant too, c² |
```

**Score: steps**

```
1. Find the θ-bounds from the region, often where the curves meet; test an angle between them to find the outer curve.
2. Square each radius: R² − r².
3. Multiply by ½, split where the outer curve changes, and integrate.
```

**Score: Weak**

```
Weak: “The integrand is outer radius − inner radius, because area is the distance between the curves.” It breaks step 2: sector area depends on the radius squared, so the radii must be squared before subtracting.
```

**Score: Full credit**

```
Full credit: (Illustrative numbers, chosen for this model answer.) Inside r = 2 sin θ, outside r = 1. (1) 2 sin θ = 1 at θ = π/6, 5π/6; at θ = π/2, 2 > 1, so 2 sin θ is outer. (2) (2 sin θ)² − 1² = 4sin²θ − 1. (3) No switch, so Area = ½ ∫ from π/6 to 5π/6 (4sin²θ − 1) dθ = π/3 + √3/2 ≈ 1.913.
```

**Link**

```
This is the polar version of 8.6: where top − bottom switches there, the outer curve switches here, and both need a split.
```
