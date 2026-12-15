# AP Physics 1 Cheat Sheet v3 drafts: u5

DRAFTS FOR REVIEW. Generated from `proposed.json` by `cheat-sheet-v3-tools/drafts_md.py`; do not edit by hand.

## 5.1 Rotational Kinematics

**Know**

```
- Δθ = θ − θ₀ in radians; average ω = Δθ/Δt, average α = Δω/Δt.
- Constant α: ω = ω₀ + αt; θ = θ₀ + ω₀t + ½αt²; ω² = ω₀² + 2α(θ − θ₀).
- Directions are CW or CCW about a given axis only; neither is positive by rule.
- One object can be a point for one motion and a rotating rigid body for another.
```

**Know: mechanism**

```
Each linear quantity has an angular twin, and the graphs read the same way:

| Linear | Rotational |
| x (m) | θ (rad) |
| v (m/s) | ω (rad/s) |
| a (m/s²) | α (rad/s²) |
| Slope of x–t graph is v | Slope of θ–t graph is ω |
| Area under a–t graph is Δv | Area under α–t graph is Δω |
| Sign from the +x choice | Sign from the +CW or +CCW choice |
```

**Score: steps**

```
1. Name the axis and write +CW or +CCW before substituting anything.
2. Give ω₀, ω and α their signs from that choice, with angles in radians.
3. Use the constant-α equation that links the knowns to the unknown.
```

**Score: Weak**

```
Weak: “ω is negative because rotation is usually negative.” It breaks step 2: the sign comes from the stated +CCW convention, not from a universal rule.
```

**Score: Full credit**

```
Full credit: (1) About the wheel's axis, CCW is positive. (2) The wheel turns CCW and speeds up from rest, so α > 0. (3) ω = ω₀ + αt = 0 + αt > 0, so ω is positive. Had CW been chosen positive, the same motion would give a negative ω.
```

**Link**

```
5.2 turns this ω and α, shared by every point of a rigid body, into each point's own speed and tangential acceleration.
```

## 5.2 Connecting Linear and Rotational Motion

**Know**

```
- Δs = rΔθ; v = rω; a_T = rα, as magnitudes, with θ in radians.
- a_T = rα is the tangential acceleration only, not the total acceleration.
- Every point of a rigid system shares the same ω and α; s, v and a_T depend on the point's distance r from the axis.
```

**Know: mechanism**

```
Two points on one rigid disk, same instant:

| Quantity | Point at r | Point at 2r |
| Δθ, ω, α | same | same |
| Arc length Δs | Δs | 2Δs |
| Speed v | v | 2v |
| Tangential acceleration a_T | a_T | 2a_T |
```

**Score: steps**

```
1. Identify the point and measure its r from the axis.
2. Apply the shared Δθ, ω or α with Δs = rΔθ, v = rω or a_T = rα for that point.
3. Compare points through the ratio of their radii.
```

**Score: Weak**

```
Weak: “They have the same speed because they are on the same rigid disk.” It skips step 1: it never uses each mark's own radius, so it treats a shared ω as a shared v.
```

**Score: Full credit**

```
Full credit: (1) The marks are at r = R and r = 2R and share the angular speed ω. (2) Inner mark: v = Rω; outer mark: v = 2Rω. (3) 2Rω ÷ Rω = 2: the outer mark moves twice as fast. Shared ω does not mean shared v.
```

**Link**

```
5.6 uses a_T = rα as the constraint that ties a linear acceleration to an angular one.
```

## 5.3 Torque

**Know**

```
- τ = rF⊥ = rF sin θ, with r from the axis to where the force acts and θ the angle between r and F.
- Lever arm = perpendicular distance from the axis to the force's line of action.
- A force whose line of action passes through the axis exerts zero torque.
- Not tested: the direction of torque as a vector; magnitude with a CW or CCW sign is expected.
```

**Know: mechanism**

```
Same force F, same point at distance r, different direction:

| Force direction relative to r | F⊥ | τ |
| Perpendicular (θ = 90°) | F | rF, the largest |
| At angle θ | F sin θ | rF sin θ |
| Along r, toward or away from the axis | 0 | 0 |
```

**Score: steps**

```
1. Choose the axis, mark where each force acts and draw its line of action.
2. Find F⊥ or the perpendicular lever arm, then τ = rF sin θ.
3. Give each torque a CW or CCW sign for the net-torque sum.
```

**Score: Weak**

```
Weak: “The torque is rF because the force acts a distance r from the hinge.” It breaks step 2: it uses the full distance when the force points along the rod, where F⊥ = 0.
```

**Score: Full credit**

```
Full credit: (1) Axis at the hinge; the force acts at distance r, and its line of action runs along the rod through the hinge. (2) The lever arm is 0 (equivalently θ = 180°, so F⊥ = F sin 180° = 0), so τ = r × 0 = 0.
```

**Link**

```
5.5 sets the signed torques found here to a zero sum for equilibrium, and 5.6 divides their nonzero sum by I to get α.
```

## 5.4 Rotational Inertia

**Know**

```
- Point mass: I = mr²; several masses: I = Σmᵢrᵢ², each r from the axis.
- In a given plane, I is smallest when the axis passes through the center of mass; parallel axis: I′ = I_cm + Md², d = distance between the axes.
- Not tested: calculating I for more than five objects or outside a 2-D arrangement; extended-object I values are provided on the exam.
```

**Know: mechanism**

```
Distance from the axis counts squared:

| Change | Effect on I |
| One point mass moved from r to 2r | Its mr² quadruples |
| Hoop vs solid disk, same mass and radius, central axis | Hoop is larger: more of its mass is far from the axis |
```

**Score: steps**

```
1. Locate the axis and measure each mass's own r from it.
2. Square each r and form mr² for every mass.
3. Add the contributions to get the total I.
```

**Score: Weak**

```
Weak: “The total is 2mR² because there are two masses and the radius is R.” It breaks step 1: the second mass is 2R from the axis, not R.
```

**Score: Full credit**

```
Full credit: (1) Masses m at R and m at 2R from the axis. (2) mR² and m(2R)² = 4mR². (3) I = mR² + 4mR² = 5mR²; the farther mass contributes four times as much.
```

**Link**

```
5.6 uses this I, about the same axis, as the rotational resistance in α = Στ/I.
```

## 5.5 Rotational Equilibrium and Newton's First Law in Rotational Form

**Know**

```
- Rotational equilibrium: Στ = 0 about the axis, so ω is constant (an object that is not rotating stays not rotating).
- Unbalanced torques mean ω must be changing.
- Rotational and translational equilibrium are separate conditions: either can hold without the other.
```

**Know: mechanism**

```
Force balance and torque balance control different motions:

| ΣF | Στ | Result |
| 0 | 0 | Center-of-mass velocity and ω both constant |
| 0 | not 0 | ω changes, e.g. equal, opposite forces at different lever arms |
| not 0 | 0 | Center of mass accelerates; ω constant |
```

**Score: steps**

```
1. Choose an axis; a force acting at that axis exerts zero torque about it.
2. Sum torques with CW/CCW signs and test or set Στ = 0.
3. Write ΣF = 0 on a separate line only if translational equilibrium is also asked.
```

**Score: Weak**

```
Weak: “Yes, because equal and opposite forces mean the forces balance.” It skips step 2: it checks ΣF only and never sums torques.
```

**Score: Full credit**

```
Full credit: Not necessarily. (1) Axis at the pivot. (2) With both forces on one side of the pivot at perpendicular lever arms d₁ ≠ d₂, their torques Fd₁ and Fd₂ are in opposite senses, so Στ has magnitude F|d₂ − d₁| ≠ 0; on opposite sides the torques are in the same sense and add. (3) ΣF = 0 shows translational balance only.
```

**Link**

```
When Στ is not zero, 5.6 gives the resulting angular acceleration, α = Στ/I.
```

## 5.6 Newton's Second Law in Rotational Form

**Know**

```
- α = Στ/I, with the net torque and I about the same axis.
- For the same I, a larger net torque gives a larger α; for the same torque, a larger I gives a smaller α.
- A rotating rigid system may need a linear analysis and a rotational analysis done separately.
```

**Know: mechanism**

```
The same force can appear in both analyses, in different roles:

| Asked for | Equation | Resistance |
| Linear acceleration of the center of mass | ΣF = ma | Mass m |
| Angular acceleration | Στ = Iα | I about the axis |
| Link, e.g. a string that does not slip on a pulley | a_T = rα | A constraint between the two |
```

**Score: steps**

```
1. Sum torques about the rotation axis with a stated +CW or +CCW.
2. Use I about that same axis and solve α = Στ/I.
3. Connect to a linear acceleration only through a valid constraint such as a_T = rα.
```

**Score: Weak**

```
Weak: “α is τ divided by mass because torque is a force-like quantity.” It breaks step 2: the rotational resistance is I about the axis, not the mass.
```

**Score: Full credit**

```
Full credit: (1) CW is positive; the net torque has magnitude τ and is clockwise, so Στ = +τ. (2) α = Στ/I = +τ/I, a clockwise angular acceleration.
```

**Link**

```
6.3 multiplies a constant (or average) net torque by Δt to get the change in angular momentum (angular impulse).
```
