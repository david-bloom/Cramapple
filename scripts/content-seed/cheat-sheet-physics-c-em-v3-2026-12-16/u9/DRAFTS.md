# AP Physics C: E&M Cheat Sheet v3 drafts: u9

DRAFTS FOR REVIEW. Generated from `proposed.json` by `cheat-sheet-v3-tools/drafts_md.py`; do not edit by hand.

## 9.1 Electric Potential Energy

**Know**

```
- U_E belongs to the interacting configuration, not to one isolated charge.
- Zero at infinite separation: like charges give U_E > 0, opposite charges U_E < 0.
- Several charges: one term per distinct pair (three charges → three pairs), signs kept, added as scalars.
- U_E < 0 means external work is needed to pull the pair apart to infinity.
```

**Know: mechanism**

```
| Feature | Force between two charges | Potential energy of the pair |
| Adds as | vectors, by components | signed scalars, one per pair |
| Sign of q₁q₂ | sets attract or repel | kept in kq₁q₂/r |
| Distance r | enters as 1/r² | enters as 1/r |
```

**Score: steps**

```
1. List each distinct pair and the sign of its q₁q₂.
2. Write kq₁q₂/r for each pair, signs kept, r the pair's separation, and add the terms as scalars.
3. Interpret the sign of the total against the zero at infinite separation.
```

**Score: Weak**

```
Weak: “The student is right because energy cannot be negative; stored energy should be positive.” It skips step 1: it never checks the sign of q₁q₂, which is negative for +q and −q.
```

**Score: Full credit**

```
Full credit: (1) One pair, with q₁q₂ = (+q)(−q) < 0. (2) U_E = k(+q)(−q)/r = −kq²/r. (3) The claim is incorrect: with U_E = 0 at infinite separation, U_E is negative, which means external work is needed to separate the attractive pair to infinity.
```

**Link**

```
9.2 divides out the test charge: V = U_E/q at a point, and V from point charges keeps each source charge's sign the same way.
```

## 9.2 Electric Potential

**Know**

```
Calculus to find V from a distribution, only expected for:

- an infinitely long, uniformly charged wire or cylinder at a distance from its central axis
- a thin ring of charge at a point on its axis
- a semicircular arc or part of a semicircular arc at its center
- a finite wire or line charge at a point collinear with it or on its perpendicular bisector
```

**Know: mechanism**

```
V is a signed scalar: E = 0 at a point does not make V = 0 there.

| Given | Route |
| Point charges | V = Σkqᵢ/rᵢ, signed scalars, zero at infinity |
| Finite listed distribution | V = ∫k dq/r |
| Infinite wire or cylinder, or E known | ΔV = V_b − V_a = −∫ from a to b of E · dr |
| V(x) known, E wanted | E_x = −dV/dx; E points toward lower V |
```

**Score: steps**

```
1. Decide whether the prompt asks for E (a vector) or V (a scalar).
2. For V, write each charge's signed kq/r with its own distance.
3. Add the terms as scalars and state V with its zero reference.
```

**Score: Weak**

```
Weak: “The potential is zero because the fields cancel at P.” It skips step 1: it treats V like a field and cancels it by direction.
```

**Score: Full credit**

```
Full credit: (1) E is a vector: the two equal fields at P point in opposite directions and cancel. V is a scalar, so nothing cancels by direction. (2) Each positive charge, a distance r from P, contributes +kq/r. (3) V = kq/r + kq/r = 2kq/r, positive relative to infinity, while E = 0 at P.
```

**Link**

```
10.3 uses the field route: for spherical or coaxial capacitors, ΔV comes from −∫E · dr across the gap before C = Q/ΔV.
```

## 9.3 Conservation of Electric Energy

**Know**

```
- ΔU_E = qΔV keeps the sign of q: the charge's sign, not the direction of the move alone, decides whether U_E rises or falls.
- ΔK = −ΔU_E when no other force does net work on the charge.
- So K rises only on a move with ΔU_E < 0; on a move with ΔU_E > 0, a charge gains K only if external work supplies the energy.
```

**Know: mechanism**

```
With no other work on the charge (ΔK = −qΔV):

| Charge | To lower V (ΔV < 0) | To higher V (ΔV > 0) |
| q > 0 | ΔU_E < 0, ΔK > 0 | ΔU_E > 0, ΔK < 0 |
| q < 0 | ΔU_E > 0, ΔK < 0 | ΔU_E < 0, ΔK > 0 |
```

**Score: steps**

```
1. Find ΔV = V_f − V_i.
2. Multiply by the signed charge: ΔU_E = qΔV.
3. With no other work, apply ΔK = −ΔU_E and state whether K rises or falls.
```

**Score: Weak**

```
Weak: “Both charges move to lower potential, so both lose potential energy and gain kinetic energy.” It skips step 2: it never multiplies by the sign of q, so the negative charge gets the wrong sign of ΔU_E.
```

**Score: Full credit**

```
Full credit: (1) ΔV = 20 V − 80 V = −60 V. (2) Positive q: ΔU_E = q(−60 V) < 0. Negative q: ΔU_E = q(−60 V) > 0. (3) ΔK = −ΔU_E, so the positive charge gains kinetic energy. The negative charge's U_E would rise, so it cannot gain kinetic energy from this move unless external work supplies the energy.
```

**Link**

```
10.1: a conductor in electrostatic equilibrium is one equipotential, so moving a charge between points on it gives ΔV = 0 and ΔU_E = 0.
```
