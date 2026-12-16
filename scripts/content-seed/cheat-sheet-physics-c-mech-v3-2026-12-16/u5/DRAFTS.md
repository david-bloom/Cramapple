# AP Physics C: Mechanics Cheat Sheet v3 drafts: u5

DRAFTS FOR REVIEW. Generated from `proposed.json` by `cheat-sheet-v3-tools/drafts_md.py`; do not edit by hand.

## 5.1 Rotational Kinematics

**Know**

```
- ω = dθ/dt and α = dω/dt; Δθ = ∫ω dt and Δω = ∫α dt, with θ in radians.
- Constant α only: ω = ω₀ + αt; θ = θ₀ + ω₀t + ½αt²; ω² = ω₀² + 2α(θ − θ₀).
- Not assessed: the directions of the angular displacement, velocity and acceleration vectors. Describe them as CW or CCW about the given axis.
```

**Know: mechanism**

```
The form of the given information picks the method:

| Given | Move |
| θ(t) | ω = dθ/dt, then α = dω/dt |
| α(t) and ω₀ | ω(t) = ω₀ + ∫₀ᵗ α dt |
| ω(t) and θ₀ | θ(t) = θ₀ + ∫₀ᵗ ω dt |
| α stated constant | the three constant-α equations |
```

**Score: steps**

```
1. Fix the axis and a positive sense, CW or CCW, before reading signs.
2. If θ, ω or α is given as a function of t, differentiate or integrate it.
3. Use the constant-α equations only after showing that α is constant.
```

**Score: Weak**

```
Weak: “Use the constant-angular-acceleration equations because the disk is rotating.” It breaks step 3: rotation alone does not make α constant, and for θ = Bt³ it is not.
```

**Score: Full credit**

```
Full credit: For θ(t) = Bt³: (2) ω(t) = dθ/dt = 3Bt², and α(t) = dω/dt = 6Bt. (3) α changes with t, so the constant-α equations do not apply; evaluate ω(t) and α(t) at the requested time.
```

**Link**

```
5.2 turns the ω and α that every point of the body shares into each point's own v = rω and a_T = rα.
```

## 5.2 Connecting Linear and Rotational Motion

**Know**

```
- Δs = rΔθ, v = rω and a_T = rα, with r the point's own distance from the axis and θ in radians.
- Every point of a rigid body shares ω and α; Δs, v and a_T scale with each point's r.
- a_T = rα is the tangential component only; the radial (centripetal) part is v²/r = rω².
```

**Know: mechanism**

```
Sizes of the two components of one point's acceleration at radius r, with ω and α as magnitudes:

| Component | Size | Direction | Zero at an instant when |
| Tangential | rα | along the path | α = 0 |
| Radial | v²/r = rω² | toward the axis | ω = 0 |
```

**Score: steps**

```
1. Pick the point and measure its own r from the axis.
2. Use the ω and α shared by the whole rigid body.
3. Compute that point's v = rω and a_T = rα; compare points by the ratio of their radii.
```

**Score: Weak**

```
Weak: “The sensors have the same speed and tangential acceleration because the disk is rigid.” It skips step 1: it shares ω and α correctly but never uses each sensor's own r.
```

**Score: Full credit**

```
Full credit: (1) Inner sensor at r = R, outer at r = 3R. (2) Both share the disk's ω and α. (3) Inner: v = Rω, a_T = Rα; outer: v = 3Rω, a_T = 3Rα. The outer values are three times larger because r is three times larger.
```

**Link**

```
6.1 sums each point's ½mv² with v = rω to get the rotational kinetic energy K = ½Iω².
```

## 5.3 Torque

**Know**

```
- τ = r × F, with r from the axis to the point where F acts; |τ| = rF sin θ = rF⊥, θ the angle between r and F.
- Lever arm: perpendicular distance from the axis to F's line of action; |τ| = F·(lever arm).
- Direction: perpendicular to the plane of r and F, by the right-hand rule.
- A force whose line of action passes through the axis gives zero torque.
```

**Know: mechanism**

```
Order matters: r × F = −(F × r). Unit-vector cases:

| r along | F along | τ along |
| +x | +y | +z |
| +y | +x | −z |
| +y | +z | +x |
| any | parallel to r | zero |
```

**Score: steps**

```
1. Draw r from the axis to the point where F acts.
2. Magnitude: rF sin θ, or F times the lever arm.
3. Direction: right-hand rule on r × F, r first; CW or CCW describes the same torque seen from one side.
```

**Score: Weak**

```
Weak: “The torque is simply counterclockwise, so no vector direction is needed.” It skips step 3: the prompt asks for the torque vector's direction, and CCW alone does not name an axis direction.
```

**Score: Full credit**

```
Full credit: (1) r points along +x from the axis to the force point. (2) r ⊥ F, so |τ| = rF sin 90° = rF. (3) τ = r × F: fingers along +x, curled toward +y, thumb along +z. The torque points in +z; seen from +z, that is counterclockwise.
```

**Link**

```
6.3 applies the same cross product, r first, to angular momentum: L = r × p.
```

## 5.4 Rotational Inertia

**Know**

```
- I = Σmᵢrᵢ² or ∫r² dm, r from the axis.
- I′ = I_cm + Md², d between parallel axes; of those, the cm axis has least I.
- Farther mass, larger I: a hoop exceeds a solid disk of equal M, R.
- Calculus derivations of I only expected for thin rods, any density (axis ⊥ rod), and thin cylindrical shells, disks or bodies of coaxial rings or shells (central axis).
```

**Know: mechanism**

```
Write dm in the integration variable, then set limits from where the mass sits:

| Body and axis | dm | Limits |
| Uniform rod, axis at one end | (M/L) dx | 0 to L |
| Uniform rod, axis at center | (M/L) dx | −L/2 to L/2 |
| Nonuniform rod | λ(x) dx | the rod's ends |
| Disk or annular ring, central axis | σ·2πr dr | inner to outer radius |
```

**Score: steps**

```
1. Fix the axis; choose Σmr² for discrete masses or ∫r² dm for a continuous body.
2. Write dm in the integration variable (λ dx, σ dA) and r for that element.
3. Set limits that cover the body as measured from the axis, then evaluate.
```

**Score: Weak**

```
Weak: “I = ML² because all of the mass is a distance L from the axis.” It skips step 2: it puts every mass element at r = L instead of at its own distance x.
```

**Score: Full credit**

```
Full credit: (1) Axis through one end, perpendicular to the rod, with x measured along the rod from it; the rod is continuous, so I = ∫r² dm. (2) Uniform rod: dm = (M/L) dx and r = x. (3) I = ∫₀ᴸ x²(M/L) dx = (M/L)(L³/3) = ML²/3, a third of the weak answer's ML².
```

**Link**

```
5.6 needs I about the torque axis; from I_cm about a parallel axis, I′ = I_cm + Md² shifts it there.
```

## 5.5 Rotational Equilibrium and Newton's First Law in Rotational Form

**Know**

```
- Rotational equilibrium: Στ = 0, so ω is constant (possibly zero); unbalanced torques mean ω is changing.
- Translational equilibrium: ΣF = 0. A system can have either one without the other.
- Not expected: analyzing rotation in multiple planes at the same time.
```

**Know: mechanism**

```
Choose the torque axis to remove an unknown:

- A force whose line of action passes through the axis has zero torque about it, so its unknown size drops out of Στ = 0.
- If translational equilibrium also holds, ΣF = 0 then gives that force from the ones already found.
```

**Score: steps**

```
1. Decide which equilibrium the prompt needs: translational, rotational or both.
2. Write each needed condition as its own equation; for Στ = 0, name the axis and set +CW or +CCW.
3. Give each torque its own lever arm and sign, then sum.
```

**Score: Weak**

```
Weak: “Yes. If the forces sum to zero, the beam cannot rotate.” It skips step 2: it writes only ΣF = 0 and never sums torques about the pivot.
```

**Score: Full credit**

```
Full credit: (Illustrative numbers, chosen for this model answer.) No. (1) The question is about rotational equilibrium; ΣF = 0 shows translational equilibrium only. (2) Rotational equilibrium needs Στ = 0 about the pivot; take +CCW. (3) 10 N up at 1 m and 10 N down at 3 m, both right of the pivot: ΣF = 10 − 10 = 0 N, but Στ = 10 × 1 − 10 × 3 = −20 N·m ≠ 0, so the beam's ω changes.
```

**Link**

```
5.6 handles the case Στ ≠ 0: the net torque divided by I gives the angular acceleration.
```

## 5.6 Newton's Second Law in Rotational Form

**Know**

```
- α_sys = τ_net/I_sys, with τ_net and I_sys about the same axis.
- Linear and rotational analyses may need to be done separately: ΣF = ma for the center of mass, Στ = Iα for the rotation.
- No-slip constraints link the two: a_cm = rα for a body rolling without slipping; a string's a = rα where it leaves a fixed-axis pulley without slipping.
```

**Know: mechanism**

```
Block of mass m hanging from a string wound on a pulley (radius R, inertia I), down positive:

| Object | Equation |
| Block | mg − T = ma |
| Pulley, about its axle | TR = Iα |
| String does not slip | a = Rα |

Solve the three together; a is less than g.
```

**Score: steps**

```
1. Draw the forces and choose the rotation axis.
2. Sum torques about that axis with signs, and use I about the same axis: α = τ_net/I.
3. Add ΣF = ma for any translating object, and a = rα where no slipping justifies it; solve together.
```

**Score: Weak**

```
Weak: “α = T/m because tension is the force causing the motion.” It breaks step 2: it divides a force by mass instead of the net torque by I about the axle.
```

**Score: Full credit**

```
Full credit: (1) Axis at the axle; the axle's force (and gravity, for a disk centered on the axle) acts through it, so only the tension has a torque. (2) With the string tangent at R, τ_net = RT, so α = τ_net/I = RT/I. Mass alone is not the rotational resistance; I about the axle is.
```

**Link**

```
6.5 solves ΣF = ma and Στ = Iα together for an object rolling freely up an incline: static friction points up the slope and need not equal μₛF_N.
```
