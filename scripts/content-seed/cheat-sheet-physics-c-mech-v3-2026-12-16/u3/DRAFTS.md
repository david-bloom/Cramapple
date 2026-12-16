# AP Physics C: Mechanics Cheat Sheet v3 drafts: u3

DRAFTS FOR REVIEW. Generated from `proposed.json` by `cheat-sheet-v3-tools/drafts_md.py`; do not edit by hand.

## 3.1 Translational Kinetic Energy

**Know**

```
- K = ½mv²: a scalar that is never negative; the sign or direction of v does not enter.
- v is measured in a reference frame, so observers in different inertial frames can correctly find different K for the same object at the same instant.
- In an energy problem, pick one frame at the start and measure every velocity in it.
```

**Know: mechanism**

```
K depends on the square of the speed (each row changes one quantity, the other held fixed):

| Change | Effect on K |
| Speed doubled | K × 4 (K ∝ v²) |
| Mass doubled | K × 2 |
| Velocity reversed, same speed | K unchanged |
| Speed changes from v₁ to v₂ | ΔK = ½m(v₂² − v₁²), not ½m(Δv)² |
```

**Score: steps**

```
1. Name the frame and find the object's velocity relative to it (in 1-D, subtract the observer's velocity, signs included).
2. Compute K = ½mv² with that frame's speed; K is never negative.
3. With more than one observer, state each K with its frame: different values can all be correct.
```

**Score: Weak**

```
Weak: “K is a property of the ball, so both observers get the same 36 J.” It skips step 1: relative to observer B's cart the ball moves at 2 m/s, not 6 m/s.
```

**Score: Full credit**

```
Full credit: (1) Ground frame (A): v = 6 m/s. B moves at 4 m/s the same way, so relative to B: v = 6 − 4 = 2 m/s. (2) K_A = ½(2 kg)(6 m/s)² = 36 J; K_B = ½(2 kg)(2 m/s)² = 4 J. (3) The observers correctly disagree: K depends on the velocity measured in each one's frame.
```

**Link**

```
4.4 uses this K to classify collisions: momentum is conserved in an isolated system in every collision type, but only elastic collisions also conserve total K.
```

## 3.2 Work

**Know**

```
- Definition: W = ∫ from a to b of F · dr; the dot product keeps only the component of F along the displacement.
- W = F∥d = Fd cos θ is the special case of a constant parallel component, not the definition.
- Work is a signed scalar; the work-energy theorem is ΔK = ΣWᵢ.
```

**Know: mechanism**

```
Pick the method from how the force is given:

| Force given as | Work |
| Constant F at angle θ to the displacement | Fd cos θ |
| F∥ as a function of position, F(x) | ∫ F(x) dx between the actual endpoints |
| A graph of F∥ against displacement | signed area between the endpoints |
| Always perpendicular to the displacement | zero |
```

**Score: steps**

```
1. Decide whether the force's parallel component is constant or varies with position.
2. Constant: W = F∥d. Varying: set up W = ∫ F∥ dx (or the area under the F∥-versus-x graph) with the real limits.
3. Evaluate the integral or area, keeping the sign and units.
```

**Score: Weak**

```
Weak: “F(0) = 10 N, so W = Fd = 10 × 5 = 50 J.” It skips step 1: F grows with x, so the starting force times the distance undercounts the work.
```

**Score: Full credit**

```
Full credit: (1) F(x) = 10 + 2x changes with x, so W = Fd does not apply. (2) W = ∫ from 0 to 5 of (10 + 2x) dx. (3) W = [10x + x²] from 0 to 5 = 50 + 25 = 75 J. Check: the F-versus-x graph is a trapezoid from 10 N to 20 N over 5 m, area ½(10 + 20)(5) = 75 J.
```

**Link**

```
6.2 repeats this setup for rotation: a torque that varies with angle does work W = ∫ τ dθ, or the area under a τ-versus-θ graph.
```

## 3.3 Potential Energy

**Know**

```
- ΔU = −∫ from a to b of F_cf · dr: only conservative forces have a potential energy.
- F_x = −dU/dx: differentiate U(x) for the force; U itself is an energy, not a force.
- Equilibrium where dU/dx = 0: a local minimum of U is stable, a local maximum unstable.
- U = 0 is the observer's choice; only changes in U enter.
```

**Know: mechanism**

```
Reading a U-versus-x graph, with F_x = −dU/dx:

| Where on the U(x) curve | F_x | Result |
| U falling as x increases | positive | pushed toward lower U |
| U rising as x increases | negative | pushed toward lower U |
| Local minimum | zero | stable: small shifts are pushed back |
| Local maximum | zero | unstable: small shifts are pushed away |
```

**Score: steps**

```
1. Differentiate: F_x = −dU/dx, then evaluate at the position asked.
2. For equilibrium, show dU/dx = 0 at the point.
3. Classify it: a local minimum of U is stable, a local maximum unstable (the sign of d²U/dx² is one way to show which).
```

**Score: Weak**

```
Weak: “F = U(2) = 8 − 6 = 2 N.” It skips step 1: plugging into U gives an energy in joules; the force needs the derivative −dU/dx.
```

**Score: Full credit**

```
Full credit: (1) U = x³ − 3x, so F_x = −dU/dx = −(3x² − 3) = 3 − 3x²; at x = 2 m, F_x = 3 − 12 = −9 N, in the −x direction. (2) At x = 1 m, dU/dx = 3 − 3 = 0, so it is an equilibrium. (3) d²U/dx² = 6x = 6 > 0 at x = 1 m: a local minimum of U, so a stable equilibrium.
```

**Link**

```
7.1 builds simple harmonic motion on this: near a stable minimum of U, F_x = −dU/dx is a restoring force, and when it is proportional to the displacement the motion is SHM.
```

## 3.4 Conservation of Energy

**Know**

```
- Choose the system first: a single object has only K; U needs conservative interactions inside the system (object–Earth, object–spring) or reversible shape change.
- No work on the system and no nonconservative interactions inside it: K + U is constant.
- Nonconservative forces such as friction can dissipate mechanical energy as thermal energy or sound.
```

**Know: mechanism**

```
Terms for each state:

| Term | Include it when | Expression |
| K | the object moves in that state | ½mv² |
| U_g | Earth is in the system (near its surface) | mgy, y from the chosen zero |
| Uₛ | a spring in the system is deformed | ½k(Δx)², never negative |
| Dissipated | it slides with constant kinetic friction F_f along a path of length s | ≈ F_f·s |
```

**Score: steps**

```
1. Choose the system, then list every energy term in the initial state and in the final state.
2. Write one equation: initial energy + energy transferred in = final energy + energy dissipated or transferred out.
3. Compute each term from its own data and solve for the unknown.
```

**Score: Weak**

```
Weak: “Energy is conserved, so mgh = ½kx²: 15 = 250x², x ≈ 0.245 m.” It skips step 1: the energy friction dissipates on the rough 2 m is never listed, so the compression is overstated.
```

**Score: Full credit**

```
Full credit: (1) Block–Earth–spring system: initially U_g = mgh and K = 0; at maximum compression Uₛ = ½kx² and K = 0; friction dissipates μₖmgd on the rough stretch. (2) mgh = ½kx² + μₖmgd. (3) mgh = 0.5 × 10 × 3 = 15 J; μₖmgd = 0.25 × 0.5 × 10 × 2 = 2.5 J; 15 = 250x² + 2.5, so x² = 0.05 m² and x ≈ 0.224 m.
```

**Link**

```
6.5 applies this bookkeeping to rolling: without slipping, friction need not dissipate energy; while an object slips, kinetic friction can remove mechanical energy.
```

## 3.5 Power

**Know**

```
- Average power covers an interval: P_avg = ΔE/Δt = W/Δt.
- Instantaneous power is a true derivative: P_inst = dW/dt, evaluated at the moment asked.
- P_inst = F∥v = Fv cos θ is the derived special case for a force with a constant parallel component.
```

**Know: mechanism**

```
On a graph of W against t:

| Power asked | Read it as | Equals |
| Average over t₁ to t₂ | slope of the secant line | [W(t₂) − W(t₁)]/(t₂ − t₁) |
| Instantaneous at t | slope of the tangent line | dW/dt at that t |

The two agree whenever power is constant; if power increases throughout the interval, P_inst at its end exceeds P_avg.
```

**Score: steps**

```
1. Read the request: power at one instant (instantaneous) or over an interval (average).
2. Instantaneous: differentiate W(t), then evaluate at that t. Average: ΔW/Δt over the whole interval.
3. Report each value with units and say which power it is.
```

**Score: Weak**

```
Weak: “Average power is W/t, so the power at t = 2 s is W(2)/2 = 24/2 = 12 W.” It skips step 1: W(2)/2 is the average over 0 to 2 s, not the power at t = 2 s.
```

**Score: Full credit**

```
Full credit: (1) “At t = 2 s” is an instant; “from t = 0 to 2 s” is an interval. (2) P_inst = dW/dt = 12t² − 4t, so at t = 2 s, P_inst = 48 − 8 = 40 W. W(2) = 32 − 8 = 24 J and W(0) = 0, so P_avg = 24 J ÷ 2 s = 12 W. (3) Instantaneous power at t = 2 s: 40 W; average power over 0 to 2 s: 12 W.
```

**Link**

```
4.2 repeats this pattern for momentum: F_net = dp/dt is the rate at one instant, while Δp = ∫ F_net dt accumulates over an interval.
```
