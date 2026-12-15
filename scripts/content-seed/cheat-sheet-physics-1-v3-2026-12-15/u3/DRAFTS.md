# AP Physics 1 Cheat Sheet v3 drafts: u3

DRAFTS FOR REVIEW. Generated from `proposed.json` by `cheat-sheet-v3-tools/drafts_md.py`; do not edit by hand.

## 3.1 Translational Kinetic Energy

**Know**

```
- K = ½mv²: a scalar that is never negative; the direction of the velocity does not enter.
- v is the speed measured in the reference frame the question names, so different observers can find different K for the same object; no frame is the "correct" one.
```

**Know: mechanism**

```
K depends on the square of the speed:

| Change | Effect on K |
| Speed doubled | K × 4 (K ∝ v²) |
| Mass doubled | K × 2 |
| Velocity reversed, same speed | K unchanged |
| Speed changes from v₁ to v₂ | ΔK = ½m(v₂² − v₁²), not ½m(Δv)² |
```

**Score: steps**

```
1. Find the object's speed relative to the frame named (in 1-D, subtract the observer's velocity, signs included).
2. Compute K = ½mv² with that speed; K is never negative.
3. Compare frames: different relative speeds give different K, and each value is valid in its own frame.
```

**Score: Weak**

```
Weak: “K = ½(2)(6)² = 36 J for the ground and for the running observer, since it is the same ball.” It skips step 1: the ball's speed relative to the runner is not 6 m/s.
```

**Score: Full credit**

```
Full credit: (1) Ground frame: v = 6 m/s; runner moving at 4 m/s the same way: v = 6 − 4 = 2 m/s. (2) Ground: K = ½(2 kg)(6 m/s)² = 36 J; runner: K = ½(2 kg)(2 m/s)² = 4 J. (3) The values differ because K depends on speed relative to the observer's frame; both are correct.
```

**Link**

```
6.1 adds rotational kinetic energy, ½Iω², to this translational K for an object that spins as it moves.
```

## 3.2 Work

**Know**

```
- Only the force component parallel to the displacement does work: W = F∥d = Fd cos θ for a constant force (never a dot product in this course).
- Force that changes with position: W = area under the F∥-versus-displacement graph.
- Work-energy theorem: ΔK = ΣW.
```

**Know: mechanism**

```
The angle θ between force and displacement sets the sign:

| θ | cos θ | Work by that force |
| 0° | 1 | +Fd, the whole force does work |
| between 0° and 90° | between 0 and 1 | positive, less than Fd |
| 90° | 0 | zero (normal force on a level floor) |
| 180° | −1 | −Fd (kinetic friction on an object sliding across a stationary surface) |
```

**Score: steps**

```
1. Find the angle θ between the force and the displacement.
2. Take the parallel component, F∥ = F cos θ.
3. Multiply by the displacement, W = F∥d, keeping the sign; for a force that varies with position, use the signed area under the F∥-versus-displacement graph instead.
```

**Score: Weak**

```
Weak: “Work is force times distance: 50 N × 10 m = 500 J.” It skips step 2: part of the 50 N points upward and does no work on a horizontal displacement.
```

**Score: Full credit**

```
Full credit: (1) The 50 N force is 37° above the horizontal displacement. (2) F∥ = (50 N)(cos 37°) ≈ (50 N)(0.8) = 40 N. (3) W = (40 N)(10 m) = 400 J, positive because F∥ points along the motion.
```

**Link**

```
6.2 uses the rotational version: a constant torque does work W = τΔθ; a varying torque, the signed area under a torque-versus-angular-position graph.
```

## 3.3 Potential Energy

**Know**

```
- Potential energy belongs to a system whose objects interact by conservative forces; it depends on their configuration.
- U = 0 is the observer's choice; the physics depends only on changes in U.
- Near a planet's surface, changes in the general U_g = −Gm₁m₂/r (spherical masses) are approximately mgΔy.
- More than two objects: total U sums every pair.
```

**Know: mechanism**

```
| System | Formula | Where U = 0 |
| Object and Earth, near the surface | ΔU_g = mgΔy | any height you choose; only Δy enters |
| Object and spring | Uₛ = ½k(Δx)² | natural length; compression and stretch both give Uₛ ≥ 0 |
```

**Score: steps**

```
1. Name the interaction (gravitational or spring) and state where you set U = 0.
2. Find the configuration change: Δy for gravity, Δx from natural length for a spring.
3. Compute ΔU_g = mgΔy or Uₛ = ½k(Δx)², squaring Δx.
```

**Score: Weak**

```
Weak: “200 × 0.3 = 60 J, measured from the ground, where potential energy is zero.” It breaks step 1 (the ground is not a fixed zero for a spring) and step 3 (no ½ and no square).
```

**Score: Full credit**

```
Full credit: (1) Spring interaction; Uₛ = 0 chosen at the natural length, a choice rather than a universal rule. (2) Δx = 0.3 m of compression. (3) Uₛ = ½(200 N/m)(0.3 m)² = ½(200)(0.09) = 9 J, relative to that chosen zero.
```

**Link**

```
6.6 analyzes satellites with the general form U_g = −Gm₁m₂/r (zero at infinite separation), needed when the separation changes enough that g is not constant.
```

## 3.4 Conservation of Energy

**Know**

```
- A single object modeled as a point mass has only K; U needs conservative interactions inside a system (object–Earth, object–spring) or reversible shape change.
- No work on the system, no nonconservative forces inside: K + U constant.
- Otherwise ΔE(total) = energy transferred in or out; friction can dissipate mechanical energy as thermal energy or sound.
```

**Know: mechanism**

```
Block on a frictionless ramp (the normal force does no work), two valid system choices:

| System | Gravity enters as | Energy equation |
| Block alone | work by an external force, W_g = −mgΔy | ΔK = −mgΔy |
| Block and Earth | internal energy, ΔU_g = mgΔy | ΔK + ΔU_g = 0 |
```

**Score: steps**

```
1. Choose the system and list its energies (K, U_g, Uₛ) at the start and at the point asked.
2. Write initial energy + energy transferred in = final energy + energy transferred out or dissipated.
3. Compute each energy at the point asked from its own height or speed; never assume an even K/U split.
```

**Score: Weak**

```
Weak: “Partway down, kinetic and potential energy split evenly: 50 J each.” It skips step 3: U at 2 m was never computed from the actual height.
```

**Score: Full credit**

```
Full credit: (1) System: block and Earth, frictionless ramp, U_g = 0 at the ground; at rest at the top, so K = 0 there. (2) E at top = mgh = (2 kg)(10 m/s²)(5 m) = 100 J = E at 2 m. (3) At 2 m: U_g = (2)(10)(2) = 40 J, so K = 100 − 40 = 60 J; the split is 60/40, not 50/50.
```

**Link**

```
7.4 runs this K + U bookkeeping on a spring oscillator, where K and Uₛ trade back and forth each cycle.
```

## 3.5 Power

**Know**

```
- Power is the rate of energy transfer: P_avg = ΔE/Δt = W/Δt.
- Constant force: P = F∥v = Fv cos θ, derived from the rate of work.
- The course gives no treatment of instantaneous power when force or velocity changes with time.
```

**Know: mechanism**

```
Power compares rate, not amount:

| Energy transferred | Time | Average power |
| W | Δt | W/Δt |
| W | Δt/2 | 2W/Δt: twice the power |
| 2W | 4Δt | W/(2Δt): half the power, despite twice the work |
```

**Score: steps**

```
1. Decide which power is asked: average (energy over an interval) or instantaneous (a force acting at a speed).
2. Average: P = ΔE/Δt or W/Δt, with the actual elapsed time.
3. Instantaneous, constant force: find F∥ (Newton's second law if needed), then P = F∥v.
```

**Score: Weak**

```
Weak: “The power is the weight of the crate, 500 N, since that force does the lifting.” It skips step 3: a force is never a power; F∥ must be multiplied by the speed.
```

**Score: Full credit**

```
Full credit: (1) A constant lifting force at a known speed: instantaneous power. (3) Constant velocity, so the net force is zero and F = mg = (50 kg)(10 m/s²) = 500 N, parallel to v (θ = 0). P = Fv cos θ = (500 N)(2 m/s)(1) = 1000 W.
```

**Link**

```
3.4 links the two forms: lifting at constant speed v raises U_g by mgΔy in time Δt, so average power = mgΔy/Δt = mgv.
```
