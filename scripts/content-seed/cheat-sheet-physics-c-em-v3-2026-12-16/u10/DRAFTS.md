# AP Physics C: E&M Cheat Sheet v3 drafts: u10

DRAFTS FOR REVIEW. Generated from `proposed.json` by `cheat-sheet-v3-tools/drafts_md.py`; do not edit by hand.

## 10.1 Electrostatics with Conductors

**Know**

```
- Electrostatic equilibrium: E = 0 inside the conductor; excess charge sits on its surface.
- The whole conductor is one equipotential; E just outside is perpendicular to the surface.
- Isolated irregular conductor: σ is not uniform; it is greater at points and edges than on flat or gently curved regions.
- Tested in words; no formula is given.
```

**Know: mechanism**

```
| Fact | Why it holds in equilibrium |
| E = 0 inside | free charges would move in any interior field, so they rearrange until it is zero |
| E ⊥ surface just outside | a component along the surface would push surface charge along it |
| E just outside, compared | larger where σ is larger, so strongest at the sharpest points |
```

**Score: steps**

```
1. Name the most sharply curved region and compare σ there with gently curved or flat regions.
2. State the field inside the conductor: zero everywhere, at that region too.
3. State the field just outside: perpendicular to the surface, stronger where σ is greater.
```

**Score: Weak**

```
Weak: “One connected conductor with +8 nC, so the charge spreads evenly and σ and the outside field are the same everywhere, tip included.” It skips step 1: it never compares curvature, so it treats σ as uniform.
```

**Score: Full credit**

```
Full credit: (1) The needle tip is the most sharply curved region, so its σ is much greater than on the smooth spherical part; the charge is not uniform. (2) Just inside the surface E = 0, near the tip too, because the conductor is in electrostatic equilibrium. (3) Just outside, E is perpendicular to the surface everywhere and is strongest near the tip, where σ is greatest.
```

**Link**

```
10.2 uses the equipotential fact: conductors joined by a wire end at one shared potential, and that condition sets how their charge splits.
```

## 10.2 Redistribution of Charge Between Conductors

**Know**

```
- Conductors joined by a wire: charge moves until both are at the same potential.
- Total charge is conserved: the final charges add to the initial total.
- Equal final potential is not equal final charge.
- Spheres far enough apart to treat as isolated: each has V = kQ/R, with its own radius.
```

**Know: mechanism**

```
- Equal potential kQ_A/R_A = kQ_B/R_B gives Q_A/Q_B = R_A/R_B: the larger sphere holds more charge (in magnitude) at the same potential.
- Then σ = Q/(4πR²) ∝ 1/R: the smaller sphere ends with the larger |σ|, the 10.1 sharp-curvature pattern.
```

**Score: steps**

```
1. Write charge conservation: the final charges add to the initial total.
2. Write equal final potential with each conductor's own potential and radius: kQ_A/R_A = kQ_B/R_B.
3. Solve the two equations together for each final charge.
```

**Score: Weak**

```
Weak: “The wire shares the +6 nC, so each sphere ends with 3 nC.” It skips step 2: with no equal-potential equation, the equal split is assumed, not derived.
```

**Score: Full credit**

```
Full credit: (1) Q_A + Q_B = 6 nC. (2) kQ_A/(0.05 m) = kQ_B/(0.15 m), so Q_B = 3Q_A. (3) Q_A + 3Q_A = 6 nC, so Q_A = 1.5 nC and Q_B = 4.5 nC: the larger sphere holds three times the charge at the same potential.
```

**Link**

```
10.3 makes charge per unit potential difference a property of geometry: capacitance C = Q/ΔV for a pair of conductors.
```

## 10.3 Capacitors

**Know**

```
- The CED “only expects the quantitative analysis and description of parallel-plate capacitors, concentric spherical capacitors, and coaxial cylindrical capacitors”.
- C = κε₀A/d: flat, evenly spaced plates only, edges ignored.
- Other allowed geometries: ΔV from their own field, then C = Q/ΔV.
- Coaxial (length L, filled with κ): C = 2πκε₀L/ln(R₂/R₁).
```

**Know: mechanism**

```
E in the gap from Gauss's law, then the magnitude ΔV = ∫ from R₁ to R₂ of E dr (vacuum gap, edge and end effects ignored):

| Geometry | E in the gap | ΔV |
| Parallel plates | σ/ε₀, uniform | Qd/(ε₀A) |
| Coaxial, λ = Q/L | λ/(2πε₀r) | (λ/(2πε₀)) ln(R₂/R₁) |
| Concentric spheres | kQ/r² | kQ(1/R₁ − 1/R₂) |
```

**Score: steps**

```
1. Name the geometry and write its own ΔV from the field between the conductors.
2. Write C = Q/ΔV with that ΔV, symbolically.
3. Substitute the given values and evaluate, with units.
```

**Score: Weak**

```
Weak: “Unroll the cylinders: C = κε₀(2πR₂L − 2πR₁L)/(R₂ − R₁) = 4.17 × 10⁻¹¹ F.” It skips step 1: it forces the parallel-plate formula onto a coaxial capacitor instead of using the coaxial ΔV.
```

**Score: Full credit**

```
Full credit: (1) Coaxial: with λ = Q/L on the inner conductor, ΔV = (λ/(2πκε₀)) ln(R₂/R₁). (2) C = Q/ΔV = 2πκε₀L/ln(R₂/R₁). (3) C = 2π(2.5)(8.85 × 10⁻¹² F/m)(0.3 m)/ln(0.02/0.005) = (4.17 × 10⁻¹¹ F)/1.386 = 3.01 × 10⁻¹¹ F, about 30.1 pF.
```

**Link**

```
10.4 fills the gap with a dielectric: C rises by the factor κ, and whether Q or ΔV stays fixed then decides how U_C = ½QΔV changes.
```

## 10.4 Dielectrics

**Know**

```
- An external field polarizes a dielectric; the induced dipoles' field opposes the applied field, so for the same free charge the field inside is smaller.
- A dielectric adds no free charge to the plates.
- Needed: this mechanism and the κ relations, no molecular-dipole derivation.
- Disconnected capacitor: Q fixed. Still connected to a battery: ΔV fixed.
```

**Know: mechanism**

```
Fill the gap with dielectric κ (starting values C₀, Q₀, ΔV₀, U₀):

| Quantity | Disconnected (Q fixed) | Connected (ΔV fixed) |
| C | κC₀ | κC₀ |
| ΔV | ΔV₀/κ | ΔV₀ |
| Q | Q₀ | κQ₀ |
| U_C = ½QΔV | U₀/κ, falls | κU₀, rises |
```

**Score: steps**

```
1. Decide what is fixed: Q if the capacitor is disconnected, ΔV if it stays connected.
2. Find C = κC₀, then the changed quantity from C = Q/ΔV.
3. Compute U_C = ½QΔV from the new values and compare it with the starting energy.
```

**Score: Weak**

```
Weak: “C = κC₀ = 2 nF, so U = ½(2 × 10⁻⁹ F)(8 V)² = 6.4 × 10⁻⁸ J: the energy rises.” It skips step 1: the capacitor was disconnected, so Q is fixed and ΔV is no longer 8 V.
```

**Score: Full credit**

```
Full credit: (1) Disconnected, so Q stays 4 nC. (2) C₀ = 4 nC/8 V = 0.5 nF, C = 4 × 0.5 nF = 2 nF, so ΔV = 4 nC/2 nF = 2 V. (3) U = ½(4 × 10⁻⁹ C)(2 V) = 4 × 10⁻⁹ J, against U₀ = ½(4 × 10⁻⁹ C)(8 V) = 1.6 × 10⁻⁸ J: the energy falls to a quarter.
```

**Link**

```
Back in 10.3, a dielectric filling a coaxial or spherical gap scales C by the same κ, as the coaxial result 2πκε₀L/ln(R₂/R₁) shows.
```
