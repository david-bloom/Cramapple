# AP Physics C: E&M Cheat Sheet v3 drafts: u12

DRAFTS FOR REVIEW. Generated from `proposed.json` by `cheat-sheet-v3-tools/drafts_md.py`; do not edit by hand.

## 12.1 Magnetic Fields

**Know**

```
- Gauss's law for magnetism: ∮B · dA = 0 through every closed surface.
- No isolated magnetic charge (monopole) is part of the model: field lines form closed loops and never start or end on a pole.
- Sources of B: moving charges and currents, magnetic dipoles, aligned domains in materials.
- A compass (a dipole) aligns with the local B.
```

**Know: mechanism**

```
Same closed-surface question, different answer:

| | Electric | Magnetic |
| Closed-surface flux | ∮E · dA = q_enc/ε₀ | ∮B · dA = 0 |
| Field lines | begin on + charge or at infinity, end on − charge or at infinity | close on themselves |
| Enclosing one pole or charge | net flux reveals q_enc | net flux still 0 |
```

**Score: steps**

```
1. Draw the field lines as continuous closed loops, including where they pass through the magnet.
2. Apply ∮B · dA = 0: every line that leaves the closed surface enters it somewhere else.
3. State the net flux as zero, with no magnetic-charge term, whatever pole the surface encloses.
```

**Score: Weak**

```
Weak: “The net flux is positive because field lines leave the north pole.” It breaks step 2: it treats the north pole as an enclosed magnetic charge; the lines that leave the surface re-enter it where the magnet crosses the surface.
```

**Score: Full credit**

```
Full credit: (1) The closed surface surrounds the north end of the magnet; its field lines are closed loops that continue through the magnet. (2) ∮B · dA = 0: lines leaving the surface near the north pole enter it again elsewhere, and there is no enclosed monopole term. (3) The net magnetic flux through the surface is zero.
```

**Link**

```
∮B · dA = 0 never gives a field's size by itself; with enough symmetry, 12.4's closed-loop law ∮B · dl = μ₀I_enc does.
```

## 12.2 Magnetism and Moving Charges

**Know**

```
- F_B = q(v × B): perpendicular to both v and B; reversed for negative q.
- Magnitude |q|vB sin θ (θ between v and B): |q|vB when v ⊥ B, zero when v ∥ B.
- F_B ⊥ v, so it changes the direction of motion, not the speed.
- With E and B both present, add qE and q(v × B) as vectors.
```

**Know: mechanism**

```
Three look-alike laws; the actor picks the law:

| Actor | Law |
| Moving point charge feels a force | F_B = q(v × B) |
| Current-carrying wire feels a force | F_B = ∫I(dl × B) |
| Current element makes a field | dB = (μ₀/4π) I(dl × r̂)/r² |
```

**Score: steps**

```
1. Name the actor: a moving charged particle or object uses F_B = q(v × B), not the wire law.
2. Find the direction of v × B with the right-hand rule, then reverse it if q < 0.
3. Find the magnitude: |q|vB sin θ, which is |q|vB when v ⊥ B.
```

**Score: Weak**

```
Weak: “Use the wire formula ∫I dl × B, because the moving charge is like a current.” It breaks step 1: a single moving charged sphere is not a current-carrying wire segment, so the point-charge law applies.
```

**Score: Full credit**

```
Full credit: (1) The sphere is a moving charged object, not a wire segment: F_B = q(v × B). (2) With right = +x, up = +y and out of the page = +z: v is +y and B is +x, and ŷ × x̂ = −ẑ, so the force on the positive sphere is into the page. (3) v ⊥ B, so F_B = qvB.
```

**Link**

```
Near a long wire (B = μ₀I/2πr, from 12.4) the force on a moving charge takes the right-hand rule twice: once for B from the wire, then once for v × B.
```

## 12.3 Magnetic Fields of Current-Carrying Wires and the Biot-Savart Law

**Know**

```
- dB = (μ₀/4π) I(dl × r̂)/r², with r̂ from the current element to the field point.
- At a loop's center, B = μ₀I/2R.
- Quantitative Biot-Savart only expected for cases such as "at a location along the perpendicular bisector of a straight conductor, at a location along the central axis of a circular loop, or at the center of a segment of a circular loop".
```

**Know: mechanism**

```
What the geometry does to the integral:

| Field point | Why it reduces |
| Center of a loop or arc | r = R and dl ⊥ r̂ for every element, all dB in one direction |
| On a loop's axis | dB components perpendicular to the axis cancel in pairs |
| Perpendicular bisector of a straight conductor | every dl × r̂ points the same way; the two halves match |
```

**Score: steps**

```
1. Draw a current element dl and the field point, with r̂ from the element to the point.
2. Find the direction of dl × r̂ by the right-hand rule, and decide whether the contributions add or cancel by symmetry.
3. Integrate the surviving magnitude over the conductor and state B with its direction.
```

**Score: Weak**

```
Weak: “The field points radially outward from the loop because the current goes around the circle.” It breaks step 2: dl and r̂ both lie in the loop's plane, so dl × r̂, and B at the center, is perpendicular to that plane, never radial.
```

**Score: Full credit**

```
Full credit: (1) At the center, each element dl is tangent to the loop and r̂ points from it to the center, so dl ⊥ r̂ and r = R. (2) Curling the fingers with the counterclockwise current (viewed from above), the thumb points up: every dB points up the axis, so they add. (3) B = ∮(μ₀I/4πR²) dl = (μ₀I/4πR²) × 2πR = μ₀I/2R, upward along the axis.
```

**Link**

```
Biot-Savart is the tool where symmetry does not let 12.4's Ampère's law pull B out of the integral (loop center, arc, finite wire); for long straight wires and long solenoids, Ampère's law is shorter.
```

## 12.4 Ampere's Law

**Know**

```
- Steady currents: ∮B · dl = μ₀I_enc. Long wire B = μ₀I/2πr; long solenoid B = μ₀nI inside.
- Only expected quantitatively for symmetrical fields: "Long straight wires, long solenoids ... conductive slabs or cylindrical conductors carrying a current density".
- Not expected: Maxwell's fourth equation with a changing E; yet a changing E generates B.
```

**Know: mechanism**

```
Long cylindrical conductor of radius R, current along its axis; coaxial circular loop of radius r, so B is tangent and constant on it:

| Loop | ∮B · dl | I_enc |
| r < R | B(2πr) | ∫ from 0 to r of J(r′)·2πr′ dr′ |
| r > R | B(2πr) | the total current I |
```

**Score: steps**

```
1. Choose an Amperian loop that matches the symmetry: on each segment B is constant and parallel to dl, or is perpendicular to dl or zero (no contribution); evaluate ∮B · dl.
2. Find I_enc by integrating J · dA over the area inside the loop only.
3. Set ∮B · dl = μ₀I_enc and solve for B.
```

**Score: Weak**

```
Weak: “Use the total current in the whole conductor, because the wire carries that current.” It breaks step 2: a loop of radius r inside the conductor encloses only part of the current, so I_enc must be integrated over the area inside r.
```

**Score: Full credit**

```
Full credit: (1) A circle of radius r < R, coaxial with the conductor: B is tangent with constant magnitude, so ∮B · dl = B(2πr). (2) I_enc = ∫ from 0 to r of J(r′)·2πr′ dr′, the current through the area inside the loop only. (3) B(2πr) = μ₀I_enc, so B = (μ₀/r) ∫ from 0 to r of J(r′) r′ dr′. The total current is used only for loops outside the conductor.
```

**Link**

```
8.6 runs the same pattern with a Gaussian surface: symmetry turns the integral into a product (E·2πrl there, B·2πr here), and the enclosed amount comes from a density (ρ there, J here).
```
