# AP Physics C: E&M Cheat Sheet v3 drafts: u13

DRAFTS FOR REVIEW. Generated from `proposed.json` by `cheat-sheet-v3-tools/drafts_md.py`; do not edit by hand.

## 13.1 Magnetic Flux

**Know**

```
- Uniform B through a flat area: Φ_B = B · A = BA cos θ, with θ between B and the area vector.
- In general, Φ_B = ∫B · dA.
- The area vector is perpendicular to the surface, and outward for a closed surface.
- The dot product sets the sign: negative when θ > 90°.
```

**Know: mechanism**

```
Which form the situation needs:

| Situation | Flux |
| B uniform, flat area | BA cos θ |
| Same, loop turning at constant ω about an axis ⊥ B | BA cos(ωt), if θ = 0 at t = 0 |
| B varies with position | ∫B · dA |
| Closed surface | 0 (12.1) |
```

**Score: steps**

```
1. Choose the area vector and find the angle between it and B.
2. If B varies over the area, write dΦ_B = B · dA for a small piece; near a long wire, use thin strips parallel to the wire, where B is constant.
3. Integrate across the area, then evaluate at the limits.
```

**Score: Weak**

```
Weak: “B = μ₀I/(2πa), so Φ_B = BA = μ₀Iℓ(b − a)/(2πa).” It breaks step 2: it uses the field at the near side for the whole loop, but B falls off with distance from the wire, so the flux comes out too large.
```

**Score: Full credit**

```
Full credit: A rectangular loop lies in the plane of a long straight wire carrying current I. Its sides of length ℓ are parallel to the wire, at distances a and b (b > a). (1) B is perpendicular to the loop, so take the area vector along B: θ = 0. (2) B = μ₀I/(2πr) varies with r, so use strips dA = ℓ dr: dΦ_B = μ₀Iℓ dr/(2πr). (3) Φ_B = (μ₀Iℓ/2π)∫ from a to b of dr/r = (μ₀Iℓ/2π) ln(b/a).
```

**Link**

```
13.2 uses the rate of change of this flux: a large but constant Φ_B induces no emf.
```

**Worked example: question**

```
A long straight wire carries a current I. A rectangular loop lies in the same plane as the wire. Two sides of the loop have length ℓ and are parallel to the wire, at distances a and b from it, where b > a. Derive an expression for the magnitude of the magnetic flux through the loop in terms of I, ℓ, a, b, and physical constants, as appropriate.
```

**Worked example: weak answer**

```
B = μ₀I/(2πa), so Φ_B = BA = μ₀Iℓ(b − a)/(2πa).
```

**Worked example: full-credit answer**

```
1. The field of the wire is perpendicular to the plane of the loop everywhere inside it, so with the area vector along B, B · dA = B dA.
2. B = μ₀I/(2πr) depends on the distance r from the wire, so divide the loop into strips of length ℓ and width dr: dΦ_B = [μ₀I/(2πr)]ℓ dr.
3. Φ_B = (μ₀Iℓ/2π)∫ from a to b of dr/r = (μ₀Iℓ/2π) ln(b/a).
```

## 13.2 Electromagnetic Induction

**Know**

```
- Faraday: ε = −dΦ_B/dt. Long solenoid of N turns: |ε| = N|dΦ_B/dt|, Φ_B through one turn.
- Lenz: the induced current's own field opposes the change in flux, not the flux itself.
- Through a fixed loop, a changing flux induces an electric field: ∮E · dℓ = −dΦ_B/dt.
- Light in free space: c = 1/√(ε₀μ₀); deriving it from Maxwell's equations is not expected.
```

**Know: mechanism**

```
External field into the page through a loop in the page:

| Flux into the page is | Induced field inside the loop | Induced current |
| increasing | out of the page | counterclockwise |
| decreasing | into the page | clockwise |
| constant | none | none |
```

**Score: steps**

```
1. Write Φ_B as a function of time, showing which of B, A or θ changes.
2. Differentiate to get the emf; multiply by N if the same flux passes through each of N turns.
3. For direction, name the change in flux, the induced field that opposes it, then the current by the right-hand rule.
```

**Score: Weak**

```
Weak: “B is into the page, so the induced field is out of the page and the current is counterclockwise.” It breaks step 3: it opposes the field instead of the change. The flux into the page is decreasing.
```

**Score: Full credit**

```
Full credit: A circular loop of radius a and resistance R lies in the page; a uniform field B = B₀e^(−t/T) points into the page. (1) Only B changes: Φ_B = πa²B₀e^(−t/T). (2) |ε| = |dΦ_B/dt| = |d(πa²B₀e^(−t/T))/dt| = (πa²B₀/T)e^(−t/T), so I = |ε|/R = [πa²B₀/(RT)]e^(−t/T). (3) The flux into the page is decreasing, so the induced field inside the loop is into the page, and the current is clockwise.
```

**Link**

```
13.3 puts this induced current back in the external field, which then pushes on the loop.
```

**Worked example: question**

```
A circular conducting loop of radius a and resistance R lies in the plane of the page. A uniform magnetic field directed into the page has magnitude B = B₀e^(−t/T), where B₀ and T are positive constants. Derive an expression for the magnitude of the induced current in the loop as a function of time, and state its direction. Justify the direction.
```

**Worked example: weak answer**

```
I = [πa²B₀/(RT)]e^(−t/T). B is into the page, so the induced field is out of the page and the current is counterclockwise.
```

**Worked example: full-credit answer**

```
1. Only B changes with time: Φ_B = BA = πa²B₀e^(−t/T).
2. |ε| = |dΦ_B/dt| = |d(πa²B₀e^(−t/T))/dt| = (πa²B₀/T)e^(−t/T), and I = |ε|/R = [πa²B₀/(RT)]e^(−t/T).
3. The flux into the page is decreasing. By Lenz's law the induced current makes a field into the page inside the loop to oppose that decrease. By the right-hand rule, the current is clockwise.
```

## 13.3 Induced Currents and Magnetic Forces

**Know**

```
- The external field pushes on the induced current: F = ∫I(dℓ × B), only on the segments inside the field.
- Straight segment perpendicular to B: F = IℓB.
- The force depends on the rate of change of flux, the loop's resistance and its velocity.
- It can cause translational or rotational acceleration.
```

**Know: mechanism**

```
Rectangular loop moving at v straight across the edges of a region of uniform field perpendicular to the loop:

| Position | Flux | Current | Net magnetic force |
| Entering | increasing | yes | opposite to v |
| Fully inside | constant | none | zero |
| Leaving | decreasing | yes, reversed | opposite to v |
```

**Score: steps**

```
1. Use Faraday's law for the emf, then I = ε/R.
2. Find the force on each segment in the field, with its direction from dℓ × B.
3. Apply Newton's second law, keeping the force as a function of v.
```

**Score: Weak**

```
Weak: “F = B²ℓ²v₀/R, so the rod slows at a constant rate.” It breaks step 3: F depends on the speed v at that moment, not on v₀, so the force shrinks as the rod slows.
```

**Score: Full credit**

```
Full credit: A rod of mass m slides on frictionless horizontal rails a distance ℓ apart, perpendicular to a uniform vertical field B; total resistance R, initial speed v₀. (1) ε = Bℓv, so I = Bℓv/R. (2) F = IℓB = B²ℓ²v/R, opposite to v. (3) m dv/dt = −B²ℓ²v/R; separating, ∫dv/v = −∫B²ℓ² dt/(mR), so v = v₀e^(−B²ℓ²t/(mR)).
```

**Link**

```
Check energy with 11.4: the rate at which the rod loses kinetic energy, Fv = B²ℓ²v²/R, equals the power I²R dissipated in the circuit.
```

**Worked example: question**

```
A conducting rod of mass m slides on two frictionless horizontal conducting rails a distance ℓ apart. The rails are connected at one end, and the total resistance of the circuit is R, which stays constant. A uniform magnetic field of magnitude B is directed vertically, perpendicular to the plane of the rails. At t = 0 the rod has speed v₀, and no external agent pushes it afterward. Derive an expression for the rod's speed v as a function of time.
```

**Worked example: weak answer**

```
F = B²ℓ²v₀/R, so the rod slows at a constant rate: v = v₀ − B²ℓ²v₀t/(mR).
```

**Worked example: full-credit answer**

```
1. The flux changes at the rate Bℓv, so ε = Bℓv and I = ε/R = Bℓv/R.
2. The force on the rod is F = IℓB = B²ℓ²v/R, directed opposite to the rod's velocity.
3. Newton's second law: m dv/dt = −B²ℓ²v/R. Separate and integrate from v₀ at t = 0: ln(v/v₀) = −B²ℓ²t/(mR), so v = v₀e^(−B²ℓ²t/(mR)).
```

## 13.4 Inductance

**Know**

```
- ε_L = −L dI/dt: the emf depends on how fast I changes, not on the size of I.
- Solenoid: L = μ_core N²A/ℓ, set by turns, area, length and core.
- Energy stored in the magnetic field: U_L = ½LI².
- Straight wires are typically modeled as having zero inductance.
```

**Know: mechanism**

```
Capacitor and inductor side by side:

| | Capacitor | Inductor |
| Energy stored in | electric field, q²/(2C) | magnetic field, ½LI² |
| Size of ΔV | q/C (q = size of the charge) | L × size of dI/dt |
| Cannot jump in an instant | q | I |
```

**Score: steps**

```
1. Separate what is asked: the emf needs dI/dt; the stored energy needs I itself.
2. Calculate |ε_L| = L|dI/dt|, or U_L = ½LI² at each current.
3. Give the emf's direction: it opposes the change in I (against I if I is growing, along I if I is falling).
```

**Score: Weak**

```
Weak: “The emf is 15 V and opposes the current, so it points against I.” It breaks step 3: the emf opposes the change in current. Here I is falling, so the emf points along I.
```

**Score: Full credit**

```
Full credit: (Illustrative numbers, chosen for this model answer.) The current in a 0.50 H inductor falls at a constant rate from 4.0 A to 1.0 A in 0.10 s. (1) The emf needs |dI/dt| = 3.0 A/0.10 s = 30 A/s; the energy needs I itself, 4.0 A and then 1.0 A. (2) |ε_L| = (0.50 H)(30 A/s) = 15 V; the stored energy falls from ½(0.50)(4.0)² = 4.0 J to ½(0.50)(1.0)² = 0.25 J, so 3.75 J is released. (3) I is falling, so the emf is along I, opposing the decrease.
```

**Link**

```
Because I in an inductor cannot jump, the current just before a switch moves is the starting current just after it in 13.5.
```

**Worked example: question**

```
(Illustrative numbers.) The current in a 0.50 H inductor decreases at a constant rate from 4.0 A to 1.0 A in 0.10 s. Calculate the magnitude of the induced emf and the energy released by the inductor, and state whether the emf is in the same direction as the current or opposite to it.
```

**Worked example: weak answer**

```
|ε_L| = (0.50 H)(30 A/s) = 15 V and 3.75 J is released. The emf opposes the current, so it points against I.
```

**Worked example: full-credit answer**

```
1. The emf depends on the rate of change of the current, |dI/dt| = (4.0 A − 1.0 A)/(0.10 s) = 30 A/s. The stored energy depends on the current itself, 4.0 A and then 1.0 A.
2. |ε_L| = L|dI/dt| = (0.50 H)(30 A/s) = 15 V. The energy released is ½(0.50 H)(4.0 A)² − ½(0.50 H)(1.0 A)² = 4.0 J − 0.25 J = 3.75 J.
3. The current is decreasing, and the induced emf opposes that change, so it is in the same direction as the current.
```

## 13.5 Circuits with Resistors and Inductors (LR Circuits)

**Know**

```
- Series LR with a battery: ε = IR + L dI/dt.
- τ = L/R_eq: a larger R means a faster approach to steady state. At its initial rate of change, I would reach steady state in one τ.
- Growth from I = 0: I = (ε/R)(1 − e^(−t/τ)), about 63% of final at τ.
- Decay from I₀, no battery: I = I₀e^(−t/τ), about 37% of I₀ at τ. The resistor dissipates the stored energy.
```

**Know: mechanism**

```
Opposite starts, opposite ends, each in series with R and a battery:

| Time | Inductor, I = 0 at first | Capacitor, uncharged at first |
| t = 0 | ΔV_L = ε, no current yet | like a wire, I = ε/R |
| t ≫ τ | like a wire, I = ε/R | ΔV_C = ε, no current |
```

**Score: steps**

```
1. Write the loop rule: ε − IR − L dI/dt = 0.
2. At t = 0, use the current from just before the switch moved. For t ≫ τ, set dI/dt = 0.
3. In between, use the exponential with τ = L/R.
```

**Score: Weak**

```
Weak: “At t = 0 the current is ε/R = 3.0 A.” It breaks step 2: the current was 0 just before the switch closed and cannot jump. 3.0 A is the final current, reached only after t ≫ τ.
```

**Score: Full credit**

```
Full credit: (Illustrative numbers, chosen for this model answer.) A switch connects ε = 12 V, R = 4.0 Ω and L = 0.20 H in series at t = 0. (1) ε − IR − L dI/dt = 0. (2) At t = 0, I = 0, so dI/dt = ε/L = 12 V/0.20 H = 60 A/s. For t ≫ τ, dI/dt = 0, so I = ε/R = 12 V/4.0 Ω = 3.0 A. (3) τ = L/R = 0.20 H/4.0 Ω = 0.050 s, so at t = 0.050 s, I = (3.0 A)(1 − e⁻¹) = 1.9 A.
```

**Link**

```
Connect a charged capacitor to the inductor with no battery and no resistance (13.6): nothing dissipates the energy, so the current oscillates instead of settling.
```

**Worked example: question**

```
(Illustrative numbers.) At t = 0 a switch is closed, connecting an ideal 12 V battery, a 4.0 Ω resistor, and an ideal 0.20 H inductor in series. There is no current before the switch is closed. Calculate the initial rate of change of the current, the final steady current, and the current at t = 0.050 s.
```

**Worked example: weak answer**

```
At t = 0 the current is ε/R = 12 V/4.0 Ω = 3.0 A, and it stays at 3.0 A.
```

**Worked example: full-credit answer**

```
1. Kirchhoff's loop rule: ε − IR − L dI/dt = 0.
2. The current in the inductor cannot jump, so I = 0 at t = 0 and dI/dt = ε/L = 12 V/0.20 H = 60 A/s. A long time later dI/dt = 0, so I = ε/R = 12 V/4.0 Ω = 3.0 A.
3. τ = L/R = 0.20 H/4.0 Ω = 0.050 s. At t = τ, I = (ε/R)(1 − e⁻¹) = (3.0 A)(0.632) = 1.9 A.
```

## 13.6 Circuits with Capacitors and Inductors (LC Circuits)

**Know**

```
- Loop rule without resistance: d²q/dt² = −q/(LC), which is simple harmonic motion in q.
- ω = 1/√(LC), so T = 2π√(LC).
- Starting fully charged with no current: q = Q cos(ωt), and I_max = ωQ.
- Energy is conserved: q²/(2C) + ½LI² stays equal to Q²/(2C), with Q the maximum charge.
```

**Know: mechanism**

```
One cycle, starting fully charged with no current:

| t | Charge q | Current size | Energy is in |
| 0 | +Q | 0 | capacitor |
| T/4 | 0 | maximum | inductor |
| T/2 | −Q | 0 | capacitor |
| 3T/4 | 0 | maximum, reversed | inductor |
```

**Score: steps**

```
1. Set the energy when q is at its maximum equal to the energy when I is at its maximum: Q²/(2C) = ½LI_max².
2. Solve for the unknown, here I_max.
3. For times, use ω = 1/√(LC) and place the instant in the cycle.
```

**Score: Weak**

```
Weak: “When the capacitor is empty, nothing pushes the charge, so the current is zero.” It breaks step 1: at q = 0 the capacitor's energy is zero, so all of the energy is in the inductor and the current is at its maximum.
```

**Score: Full credit**

```
Full credit: (Illustrative numbers, chosen for this model answer.) A 20 μF capacitor charged to 10 V is connected to an ideal 50 mH inductor at t = 0. (1) Q = CΔV = (20 × 10⁻⁶ F)(10 V) = 2.0 × 10⁻⁴ C, and Q²/(2C) = (2.0 × 10⁻⁴ C)²/[2(20 × 10⁻⁶ F)] = 1.0 × 10⁻³ J = ½LI_max². (2) I_max = √[2(1.0 × 10⁻³ J)/(0.050 H)] = 0.20 A. (3) ω = 1/√(LC) = 1/√[(0.050 H)(20 × 10⁻⁶ F)] = 1.0 × 10³ rad/s, and I first peaks at t = T/4 = π/(2ω) = π/[2(1.0 × 10³ rad/s)] = 1.6 × 10⁻³ s.
```

**Link**

```
The starting energy is 10.3's capacitor energy, ½QΔV; the circuit only moves it back and forth between the two fields.
```

**Worked example: question**

```
(Illustrative numbers.) A 20 μF capacitor is charged to a potential difference of 10 V and then, at t = 0, connected across an ideal 50 mH inductor. The circuit has negligible resistance. Calculate the maximum current in the inductor and the first time at which it occurs.
```

**Worked example: weak answer**

```
When the capacitor is empty, nothing pushes the charge, so the current is zero. The current is greatest at t = 0, when the capacitor is full.
```

**Worked example: full-credit answer**

```
1. The initial charge is Q = CΔV = (20 × 10⁻⁶ F)(10 V) = 2.0 × 10⁻⁴ C, and the energy is Q²/(2C) = (2.0 × 10⁻⁴ C)²/[2(20 × 10⁻⁶ F)] = 1.0 × 10⁻³ J. At maximum current all of it is in the inductor: ½LI_max² = 1.0 × 10⁻³ J.
2. I_max = √[2(1.0 × 10⁻³ J)/(0.050 H)] = 0.20 A.
3. ω = 1/√(LC) = 1/√[(0.050 H)(20 × 10⁻⁶ F)] = 1.0 × 10³ rad/s. The current first reaches its maximum a quarter cycle after t = 0: t = T/4 = π/(2ω) = π/[2(1.0 × 10³ rad/s)] = 1.6 × 10⁻³ s.
```
