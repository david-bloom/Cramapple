# AP Physics 1 Cheat Sheet v3 drafts: u1

DRAFTS FOR REVIEW. Generated from `proposed.json` by `cheat-sheet-v3-tools/drafts_md.py`; do not edit by hand.

## 1.1 Scalars and Vectors in One Dimension

**Know**

```
- Distance and speed are scalars; position, displacement, velocity and acceleration are vectors.
- In 1-D a signed component carries the direction: v_x = −4 m/s needs no arrow.
```

**Know: mechanism**

```
One trip with a backward leg, two different answers:

| Quantity | Type | A leg in the negative direction |
| Distance | Scalar | Adds its length |
| Displacement | Vector | Subtracts (final minus initial position) |
```

**Score: steps**

```
1. State the positive direction.
2. Sort each quantity asked for: scalar (distance, speed) or vector (displacement, velocity, acceleration).
3. Distance adds the leg lengths; displacement is a signed value, final minus initial position.
```

**Score: Weak**

```
Weak: “The ball moved 13 m, and its displacement is also 13 m since that's how far it moved.” It breaks step 2: it treats displacement, a vector, as the scalar distance.
```

**Score: Full credit**

```
Full credit: (1) Positive is the +x direction of the given axis. (2) Distance is a scalar; displacement is a vector. (3) Distance = 7 m + 6 m = 13 m. Displacement = final − initial = 3 m − 2 m = +1 m, so 1 m in the positive direction: the backward leg adds to distance but subtracts from displacement.
```

**Link**

```
Every later vector sum along an axis, such as net force in Unit 2 and total momentum in Unit 4, is added as signed values in the same way.
```

## 1.2 Displacement, Velocity, and Acceleration

**Know**

```
- Average velocity and average acceleration use only the initial and final states of the interval.
- An instantaneous value is very close to the average over a very small time interval; this course never uses derivatives.
- An object accelerates when its speed, its direction of motion, or both change.
```

**Know: mechanism**

```
What the data can give:

| Asked for | What to do |
| Average over an interval | Change (final − initial) ÷ elapsed time |
| Value at one instant | Approximately the average over a very small interval around it, or a tangent slope (1.3) |
| Instant, from two widely spaced points | Not fixed by the data; constant velocity would make it equal the average |
```

**Score: steps**

```
1. Write each change as final minus initial (Δx = x − x₀, or Δv).
2. Divide by the elapsed time Δt to get the average.
3. Do not equate the average with an instantaneous value unless the given information establishes it; a very small interval gives a close approximation.
```

**Score: Weak**

```
Weak: “20 ÷ 4 = 5 m/s, which is also the car's speed at t = 3 s since that's the midpoint.” It breaks step 3: a 4 s average is not automatically the value at one instant.
```

**Score: Full credit**

```
Full credit: (1) Δx = 24 m − 4 m = 20 m over Δt = 5 s − 1 s = 4 s. (2) Average velocity = 20 m ÷ 4 s = 5 m/s. (3) Two endpoint positions do not fix the velocity at t = 3 s: unless the car moves at constant velocity throughout, it can differ from 5 m/s. The instantaneous value is what the average approaches as the interval around t = 3 s shrinks.
```

**Link**

```
Topic 1.3's constant-acceleration equations and graph slopes both reduce back to these two ratios.
```

## 1.3 Representing Motion

**Know**

```
- The three kinematic equations hold only for constant acceleration, along any single dimension.
- Not tested: quantitative analysis of nonuniform acceleration; you still analyze it qualitatively, sketch its graphs and discuss it.
- g = 10 m/s² in numeric work; 9.8 or 9.81 m/s² is not penalized.
```

**Know: mechanism**

```
Each equation leaves out one quantity; pick the one without the quantity you neither know nor need:

| Left out | Equation |
| Displacement x − x₀ | v = v₀ + at |
| Final velocity v | x = x₀ + v₀t + ½at² |
| Time t | v² = v₀² + 2a(x − x₀) |
```

**Score: steps**

```
1. Check that the acceleration is constant over the interval; if it is not, do not use the equations: reason qualitatively, with graphs.
2. List the knowns and the unknown; pick the equation from the table.
3. Substitute with signs and units, then check with a second equation.
```

**Score: Weak**

```
Weak: “v = 4 × 5 = 20 m/s, and distance = 20 m/s × 5 s = 100 m.” It breaks step 2: distance = vt assumes the car moved at 20 m/s the whole time, but it started from rest and sped up.
```

**Score: Full credit**

```
Full credit: (1) a = 4 m/s² is constant for the 5 s, so the equations apply. (2) Knowns v₀ = 0, a = 4 m/s², t = 5 s; unknowns v and x − x₀. Use v = v₀ + at (leaves out displacement) and x = x₀ + v₀t + ½at² (leaves out v). (3) v = 0 + (4 m/s²)(5 s) = 20 m/s; x − x₀ = 0 + ½(4 m/s²)(5 s)² = 50 m. Check: v² = (20 m/s)² = 400 m²/s², and 2a(x − x₀) = 2(4 m/s²)(50 m) = 400 m²/s².
```

**Link**

```
Topic 1.5 runs these equations once per axis of a projectile, with acceleration g downward vertically and zero horizontally.
```

## 1.4 Reference Frames and Relative Motion

**Know**

```
- Velocity depends on the observer's frame; acceleration is the same in every inertial frame.
- Assume the frame is inertial unless the problem says otherwise.
- Not tested: adding or subtracting vectors for relative velocity beyond motion along one dimension (for example, a boat crossing a river).
```

**Know: mechanism**

```
v(object, ground) = v(object, frame) + v(frame, ground), all signed along one line:

| Object moves, relative to the frame | Ground-frame velocity |
| Same direction as the frame | Sum of the two speeds, in that shared direction |
| Opposite direction | Difference of the speeds, in the direction of the larger; zero if equal |
```

**Score: steps**

```
1. Confirm both velocities lie along one line; choose the positive direction.
2. Add the signed velocity relative to the frame and the frame's signed velocity relative to the ground.
3. Report the result with its sign and the frame it is measured in.
```

**Score: Weak**

```
Weak: “The passenger's velocity relative to the floor is 1.2 m/s, since that's their own walking speed.” It skips step 2: the walkway's 1.5 m/s is never added.
```

**Score: Full credit**

```
Full credit: (1) Both velocities point forward along the walkway, one line; forward is positive. (2) v = +1.2 m/s + 1.5 m/s = +2.7 m/s. (3) The passenger moves 2.7 m/s forward relative to the airport floor; simple addition works because the motion is one-dimensional.
```

**Link**

```
Because acceleration is the same in every inertial frame, Newton's second law in Unit 2 gives the same net force whichever inertial frame you analyze from.
```

## 1.5 Vectors and Motion in Two Dimensions

**Know**

```
- Projectile motion: zero acceleration horizontally, constant acceleration g downward vertically.
- The two axes are independent 1-D problems; only the time is shared.
- Components of the launch velocity: v_x0 = v₀ cos θ and v_y0 = v₀ sin θ, with θ measured from the horizontal.
```

**Know: mechanism**

```
Each axis, with up as positive:

| Quantity | Horizontal | Vertical |
| Acceleration | 0 | −g |
| Velocity | v_x0, constant | v_y0 − gt; zero at the peak |
| Usually gives | Range = v_x0 × t | Time in the air |
```

**Score: steps**

```
1. Resolve the launch velocity into v_x0 and v_y0.
2. Solve the vertical axis for the time and the horizontal axis for the distance, sharing t.
3. When asked, explain in words why the motion behaves as it does; this reasoning can be scored separately from the math.
```

**Score: Weak**

```
Weak: “Time in the air is 20 ÷ 10 = 2 s, and range is 20 × 2 = 40 m.” It skips step 1: it uses the 20 m/s launch speed directly instead of its components.
```

**Score: Full credit**

```
Full credit: (1) v_x0 = (20 m/s) cos 30° ≈ 17.3 m/s; v_y0 = (20 m/s) sin 30° = 10 m/s. (2) Time to the peak = v_y0/g = (10 m/s)/(10 m/s²) = 1 s; same launch and landing height, so 2 s in the air. Range ≈ 17.3 m/s × 2 s ≈ 34.6 m. (3) Gravity slows the upward motion until the vertical velocity is zero and then reverses sign; that instant is the peak.
```

**Link**

```
Unit 2 resolves forces on an incline into perpendicular components with the same sine and cosine.
```

**Remember it**

```
SOH-CAH-TOA
```
