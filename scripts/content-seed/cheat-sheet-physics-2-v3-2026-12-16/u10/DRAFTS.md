# AP Physics 2 Cheat Sheet v3 drafts: u10

DRAFTS FOR REVIEW. Generated from `proposed.json` by `cheat-sheet-v3-tools/drafts_md.py`; do not edit by hand.

## 10.1 Electric Charge and Electric Force

**Know**

```
- Point charges: k|q₁q₂|/r² gives the force's size only; |q₁q₂| drops the signs.
- Direction: from the signs, along the line joining them.
- A pair's two forces are equal and opposite (Newton's third law), even for unequal charges.
- Scope: calculations for four or fewer interacting charged objects or systems; more allowed in situations of high symmetry.
```

**Know: mechanism**

```
Scaling from k|q₁q₂|/r², other things fixed:

| Change | Force |
| r doubled | ¼ as large |
| r halved | 4 times as large |
| One charge doubled | 2 times as large |
| Both charges doubled | 4 times as large |
| Sign of one charge flipped | same size, direction reversed |
```

**Score: steps**

```
1. Draw the line joining the charges and mark attract or repel from their signs.
2. Find the magnitude with k|q₁q₂|/r², r being the separation of the point charges.
3. Point the force along the line, toward or away from the other charge; with several charges, add the forces as vectors.
```

**Score: Weak**

```
Weak: “Left, because the positive charge pushes away from the negative charge.” It breaks step 1: opposite charges attract, so treating them as repelling reverses the direction.
```

**Score: Full credit**

```
Full credit: (Illustrative numbers, chosen for this model answer: +2.0 μC on the left, −3.0 μC on the right, 0.30 m apart; k = 9.0 × 10⁹ N·m²/C².) (1) Opposite signs, so the charges attract along the line joining them. (2) |F_E| = (9.0 × 10⁹)(2.0 × 10⁻⁶)(3.0 × 10⁻⁶)/(0.30)² = 0.60 N. (3) The force on the positive charge points right, toward the negative charge.
```

**Link**

```
10.3 divides this force by a small positive test charge, E = F_E/q, so the field at a point takes its direction from the same attract-or-repel rule.
```

## 10.2 Conservation of Electric Charge and the Process of Charging

**Know**

```
- Charging moves charge (typically electrons), never creates it. Net charge changes only if charge crosses the system boundary.
- Friction or contact can transfer electrons, changing net charges.
- Induced separation: charges shift within an object; net charge unchanged.
- Grounding: connection to a much larger, nearly neutral system such as Earth.
```

**Know: mechanism**

```
Why a charged rod attracts a neutral object:

- The rod pulls opposite charge toward the near side and pushes like charge to the far side; the object's net charge stays zero.
- The near side is closer, and Coulomb force falls as 1/r², so attraction on the near side can dominate the far-side repulsion, and the object can be attracted.
```

**Score: steps**

```
1. Define the system and say whether charge crosses its boundary.
2. Track the electrons: between objects (net charge changes) or within one object (only the distribution changes).
3. Conserve total charge, then explain the force from where the charge now sits.
```

**Score: Weak**

```
Weak: “The rod creates positive charge in the sphere, so the sphere becomes positive overall.” It breaks step 2: no electrons cross between rod and sphere; they only shift within the sphere, so nothing is created and the net charge stays zero.
```

**Score: Full credit**

```
Full credit: (1) System: the neutral metal sphere. Nothing touches or grounds it, so no charge crosses its boundary. (2) Electrons in the sphere shift away from the negative rod, leaving the near side relatively positive; the sphere stays neutral overall. (3) The positive near side is closer to the rod than the negative far side, so attraction on the near side can dominate and the sphere can be attracted.
```

**Link**

```
11.7 applies the same conservation at a circuit junction: charge does not build up there, so the current in equals the current out.
```

## 10.3 Electric Fields

**Know**

```
- Source charges set E at a point; a charge q placed there feels F_E = qE.
- Positive q: force along E. Negative q: force opposite E; E does not flip.
- A point source's field ∝ 1/r²: twice as far, ¼ the field.
- Scope: calculations for four or fewer charged objects or systems (more in situations of high symmetry); fields inside insulators qualitative only.
```

**Know: mechanism**

```
Why conductors and insulators differ in electrostatic equilibrium:

- Conductor: charges move freely, so any field inside would keep pushing them; they settle with E = 0 inside, excess charge on the surface and E perpendicular to the surface.
- Insulator: charges cannot move freely, so excess charge can stay inside and E inside may be nonzero.
```

**Score: steps**

```
1. At the point, draw each source's field as a positive test charge would feel it: away from positive sources, toward negative ones.
2. Find each magnitude (k|q|/r² for a point source) and add the field vectors.
3. Only then apply the actual charge: F_E = qE, opposite E if q is negative.
```

**Score: Weak**

```
Weak: “Away from the negative charge because fields always point outward.” It breaks step 1: outward holds for a positive source only; a positive test charge is pulled toward a negative source.
```

**Score: Full credit**

```
Full credit: (Illustrative numbers, chosen for this model answer: source −4.0 nC, point 0.20 m away; k = 9.0 × 10⁹ N·m²/C².) (1) A positive test charge would be attracted to the negative source, so E points toward it. (2) E = (9.0 × 10⁹)(4.0 × 10⁻⁹)/(0.20)² = 900 N/C; with one source, this is the net field. (3) An electron placed there feels a force opposite E, away from the source; the field still points toward it.
```

**Link**

```
10.5 maps the same field with equipotential lines: E crosses them at right angles and points toward lower potential.
```

## 10.4 Electric Potential Energy

**Know**

```
- U_E belongs to the system of charges, not to one charge.
- Signs carry the physics (zero at infinite separation): a like pair has U_E > 0, an opposite pair U_E < 0.
- One term per unique pair: 3 charges give 3 pairs, 4 charges give 6.
- Scope: calculations only for four or fewer point charges (methods for extended distributions exceed the course).
```

**Know: mechanism**

```
U_E = kq₁q₂/r with signed charges, as the separation r changes:

| Pair | r increases | r decreases |
| Like (U_E > 0) | U_E decreases toward 0 | U_E increases |
| Opposite (U_E < 0) | U_E increases toward 0 | U_E decreases (more negative) |
```

**Score: steps**

```
1. List each unique pair once with the sign of q₁q₂.
2. Write each term kq₁q₂/r with signed charges, or reason from its sign as r changes.
3. Add the terms; state the total and its sign, or how it changes.
```

**Score: Weak**

```
Weak: “It decreases because the charges are farther apart and the force is weaker.” It breaks step 2: it reasons from the force's size and drops the sign; for an opposite pair U_E is negative, so a smaller magnitude means a larger value.
```

**Score: Full credit**

```
Full credit: (1) One pair, opposite charges, so q₁q₂ < 0. (2) U_E = kq₁q₂/r is negative, and a larger r makes its magnitude smaller. (3) U_E increases toward zero (it becomes less negative).
```

**Link**

```
10.7 turns a change in U_E into kinetic energy: with only electric forces doing work, ΔK = −ΔU_E.
```

## 10.5 Electric Potential

**Know**

```
- V is a signed scalar: add each kq/r with its sign; no components, no directions.
- Along one equipotential ΔV = 0, so ΔU_E = qΔV = 0: no work by the field.
- With equal ΔV steps between lines, closer equipotentials mean a stronger field.
- Scope: potential calculations for four or fewer particles (or more in situations of high symmetry).
```

**Know: mechanism**

```
Field and potential answer different questions. Two equal-magnitude charges, at the midpoint:

| Pair | Net E | V |
| + and + | 0: the two fields cancel | positive: the two kq/r add |
| + and − | not 0: points toward the − charge | 0: the two kq/r cancel |
```

**Score: steps**

```
1. Find ΔV between the start and end points (signed kq/r sums, or read from the equipotential lines).
2. Compute ΔU_E = qΔV; the field's work is −ΔU_E.
3. Check with the map: E is perpendicular to the equipotentials and points toward lower V.
```

**Score: Weak**

```
Weak: “It is positive because the particle is moving through an electric field.” It skips step 1: being in a field is not enough; along one equipotential ΔV = 0, so there is no energy change.
```

**Score: Full credit**

```
Full credit: (1) Start and end lie on the same equipotential, so ΔV = 0. (2) ΔU_E = qΔV = 0, so the field does zero work for that displacement. (3) Consistent with the map: E is perpendicular to the equipotential, so it has no component along the motion.
```

**Link**

```
10.6 uses |E| = |ΔV|/d between parallel plates, where the field is uniform except near the edges.
```

## 10.6 Capacitors

**Know**

```
- C depends only on plate area, separation and the material between the plates, not on Q or ΔV.
- Air-filled (κ = 1) unless stated; a dielectric changes C.
- Disconnected (isolated) capacitor: Q stays fixed. Connected directly across a battery: ΔV stays fixed.
- Scope: only parallel-plate capacitors; edge effects ignored unless stated.
```

**Know: mechanism**

```
Plate separation d doubled:

| Quantity | Q fixed (disconnected) | ΔV fixed (connected) |
| C = κε₀A/d | halves | halves |
| ΔV | doubles | same |
| Q | same | halves |
| E between plates | same | halves |
| U_C = ½QΔV | doubles | halves |
```

**Score: steps**

```
1. Identify what is held fixed: Q (disconnected) or ΔV (connected across a battery).
2. Find the new C from the geometry and material: C = κε₀A/d.
3. Use C = Q/ΔV with the fixed quantity to find the other, then E and U_C if asked.
```

**Score: Weak**

```
Weak: “The capacitance stays the same because the same charge remains on the plates.” It breaks step 2: C is set by A, d and κ, not by the charge; the fixed charge matters only in step 3.
```

**Score: Full credit**

```
Full credit: (1) The capacitor is disconnected, so Q stays fixed. (2) C = κε₀A/d, so a larger d gives a smaller C: the capacitance decreases. (3) With Q fixed, ΔV = Q/C increases.
```

**Link**

```
11.8 puts this capacitor in a circuit: C = Q/ΔV, with ΔV across the capacitor, fixes its charge once it is fully charged.
```

## 10.7 Conservation of Electric Energy

**Know**

```
- ΔV = final V − initial V; ΔU_E = qΔV with q signed.
- Charge-field system with only the electric force doing work: ΔK + ΔU_E = 0.
- If another force or an external agent also does work W on the charge: ΔK + ΔU_E = W.
```

**Know: mechanism**

```
Only the electric force doing work:

| Charge | Moves to higher V | Moves to lower V |
| Positive | U_E rises, K falls | U_E falls, K rises |
| Negative | U_E falls, K rises | U_E rises, K falls |
```

**Score: steps**

```
1. Write the initial and final potentials and find ΔV with its sign.
2. Compute ΔU_E = qΔV with q signed.
3. Apply energy conservation: ΔK = −ΔU_E if only the field does work (otherwise include the other work), then say whether the charge speeds up or slows down.
```

**Score: Weak**

```
Weak: “It increases because the final potential is higher.” It skips step 2: it reads only the sign of ΔV; q is negative, so qΔV is negative.
```

**Score: Full credit**

```
Full credit: (Illustrative charge, chosen for this model answer: q = −2.0 × 10⁻⁶ C.) (1) ΔV = 6 V − 2 V = +4 V. (2) ΔU_E = qΔV = (−2.0 × 10⁻⁶ C)(+4 V) = −8.0 × 10⁻⁶ J: U_E decreases. (3) Only the electric force does work, so ΔK = −ΔU_E = +8.0 × 10⁻⁶ J: the charge speeds up.
```

**Link**

```
11.6 applies ΔU_E = qΔV around a closed circuit loop: the charge returns to its starting potential, so the potential changes sum to zero.
```
