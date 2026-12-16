# AP Physics C: E&M Cheat Sheet v3 drafts: u8

DRAFTS FOR REVIEW. Generated from `proposed.json` by `cheat-sheet-v3-tools/drafts_md.py`; do not edit by hand.

## 8.1 Electric Charge and Electric Force

**Know**

```
- Coulomb's law, k|q₁q₂|/r², gives each pairwise force's magnitude only; its direction is along the line of separation, set by the signs.
- Forces on one charge add as vectors, by components.
- Only expected: force calculations for "four or fewer interacting charged objects or systems"; more charges are allowed "in situations of high symmetry".
```

**Know: mechanism**

```
How two forces on the same charge combine:

| Directions of F₁ and F₂ | Net force magnitude |
| Same direction | F₁ + F₂ |
| Opposite directions | larger minus smaller |
| Perpendicular | √(F₁² + F₂²) |
| Any other angle | add x- and y-components separately, then √(Fx² + Fy²) |
```

**Score: steps**

```
1. For each source charge, find the force magnitude from Coulomb's law and its direction from the signs (repel or attract).
2. Resolve each force into components on one axis system.
3. Sum each component separately, then combine them into the net magnitude (and direction, if asked).
```

**Score: Weak**

```
Weak: "Net force = 9.99 × 10⁻⁵ N + 5.62 × 10⁻⁵ N = 1.56 × 10⁻⁴ N." It skips step 2: the two forces are perpendicular, so their magnitudes cannot simply be added.
```

**Score: Full credit**

```
Full credit: q₀ = +5 nC at the origin, qA = +2 nC at x = 0.03 m, qB = −2 nC at y = 0.04 m. (1) F_A = k|q₀qA|/r² = (8.99 × 10⁹)(5 × 10⁻⁹)(2 × 10⁻⁹)/(0.03)² ≈ 9.99 × 10⁻⁵ N, repulsive, so −x; F_B = k|q₀qB|/r² = (8.99 × 10⁹)(5 × 10⁻⁹)(2 × 10⁻⁹)/(0.04)² ≈ 5.62 × 10⁻⁵ N, attractive, so +y. (2) Fx = −9.99 × 10⁻⁵ N, Fy = +5.62 × 10⁻⁵ N. (3) |F| = √((9.99 × 10⁻⁵)² + (5.62 × 10⁻⁵)²) ≈ 1.15 × 10⁻⁴ N.
```

**Link**

```
9.1 sums electric potential energy over every distinct pair in the system (three pairs for three charges), as signed scalars with no components to resolve.
```

## 8.2 Conservation of Electric Charge and Charge Distribution

**Know**

```
- An isolated system's net charge does not change; a change means charge (typically electrons) moved to or from the surroundings.
- An extended object's charge comes from the density that matches its dimensionality: Q = ∫λ dl, ∫σ dA or ∫ρ dV.
- A uniform density still needs the object's own length, area or volume (Q = σA for a uniform surface).
```

**Know: mechanism**

```
Match the density to where the charge lives:

| Charge lives on | Density (unit) | Element |
| A line: thin wire, rod, ring, arc | λ (C/m) | dl |
| A surface: thin sheet, disk, annulus, shell | σ (C/m²) | dA |
| A volume: solid sphere, solid cylinder | ρ (C/m³) | dV |
```

**Score: steps**

```
1. Name where the charge lives (line, surface or volume) and the matching density.
2. Write Q = ∫(density)(element) with that element only; never add a dimension the object does not have.
3. Integrate over the object's real extent (for a uniform density, multiply by its length, area or volume).
```

**Score: Weak**

```
Weak: "Treat σ like a volume charge: Q = σ × (assumed thickness) × (area)." It skips step 1: the annulus is a surface, so σ multiplies area alone (σ × thickness × area is not even a charge).
```

**Score: Full credit**

```
Full credit: (1) The charge lives on a flat surface, so use σ with dA. (2) Q = ∫σ dA = σ∫dA, since σ is constant. (3) Q = σπ(R₂² − R₁²) = (5 × 10⁻⁹ C/m²)π(0.05² − 0.02²) m² = (5 × 10⁻⁹)π(0.0021) ≈ 3.30 × 10⁻¹¹ C.
```

**Link**

```
8.6 uses the same matching density for q_enc: a Gaussian cylinder that encloses length l of a cylindrical shell of radius R₁ holds σ(2πR₁l).
```

## 8.3 Electric Fields

**Know**

```
- E = F/q is a property of the point, set by the source charges; it exists whether or not a test charge is there.
- A charge q placed there feels F = qE: along E if q is positive, opposite E if q is negative.
- Point charge: E = k|Q|/r², away from +Q and toward −Q.
- Field-line density shows relative field strength.
```

**Know: mechanism**

```
One point source Q; change one thing at a time:

| Change | E at the point | F on the charge placed there |
| Double the test charge q | unchanged | doubles |
| Flip the sign of q | unchanged | reverses |
| Double the source charge Q | doubles | doubles |
| Double r from a point charge | × ¼ | × ¼ |
```

**Score: steps**

```
1. Find E at the point from the source charges alone, with its direction.
2. Then find the force on the named charge as a separate step, F = qE, along E for positive q and opposite E for negative q.
```

**Score: Weak**

```
Weak: "E depends on which test charge is used, so it cannot be stated until a charge is placed there and the force is known." It skips step 1: E is set by the source charge and the distance alone.
```

**Score: Full credit**

```
Full credit: (1) E = k|Q|/r² = (8.99 × 10⁹)(4 × 10⁻⁹)/(0.2)² ≈ 899 N/C, directed radially outward from +Q. (2) F = qE = (2 × 10⁻⁶ C)(899 N/C) ≈ 1.80 × 10⁻³ N, outward, along E because q is positive; E did not depend on the 2 μC.
```

**Link**

```
8.4 builds E for an extended charge by adding point-charge fields of magnitude dE = k|dq|/r², component by component.
```

## 8.4 Electric Fields of Charge Distributions

**Know**

```
- Only expected with calculus: an infinitely long, uniformly charged wire or cylinder (at a distance from its axis); a thin ring (on its axis); a semicircular arc or part of one (at its center); a finite line charge (collinear, or on its perpendicular bisector).
- Use symmetry first: drop the components that cancel, then integrate the one that survives.
```

**Know: mechanism**

```
Uniform charge; what symmetry leaves:

| Distribution, point | Surviving component |
| Ring, on its axis | along the axis |
| Semicircular arc, at its center | along its symmetry axis |
| Finite line, bisector point | perpendicular to the line |
| Finite line, collinear point | along the line (none cancel) |
| Infinite wire, from its axis | radial |
```

**Score: steps**

```
1. Name the geometry and the field component that survives by symmetry.
2. Write dE = k dq/r² with the true element-to-point distance, times the projection onto that component.
3. Integrate over the charge, then substitute values as a separate step.
```

**Score: Weak**

```
Weak: "Put all the charge at the center: E = kQ/x² = 337 N/C." It skips step 2: each element is √(x² + R²) away, not x, and only the axial projection x/√(x² + R²) of its field survives.
```

**Score: Full credit**

```
Full credit: (1) Ring, point on its axis: the perpendicular components cancel; only the axial component survives. (2) Each element is r = √(0.4² + 0.3²) = 0.5 m away, with axial projection cos θ = x/r = 0.8, so the axial part is k dq·x/(x² + R²)^(3/2). (3) E = ∫kx dq/(x² + R²)^(3/2) = kQx/(x² + R²)^(3/2) = (8.99 × 10⁹)(6 × 10⁻⁹)(0.4)/(0.25)^(3/2) ≈ 172.6 N/C, along the axis.
```

**Link**

```
9.2 uses the same listed geometries for V by integration, but V is a scalar, so no components cancel and no projection is needed.
```

## 8.5 Electric Flux

**Know**

```
- Uniform field, flat surface: Φ_E = EA cos θ; otherwise Φ_E = ∫E · dA.
- θ is measured from the area vector (the normal, outward for a closed surface), not from the surface's plane; with E on the normal's side, the two angles are complementary.
- The sign of the flux comes from the dot product: positive where E has a component out of a closed surface.
```

**Know: mechanism**

```
The angle from the normal sets the flux:

| E relative to the surface | θ from the normal | Φ_E |
| Along the normal (face-on) | 0° | EA |
| Tilted from the normal | θ | EA cos θ |
| Parallel to the surface (grazing) | 90° | 0 |
| Against the normal | 180° | −EA |
```

**Score: steps**

```
1. Find the area vector's direction (outward for a closed surface).
2. Measure θ between E and that normal; an angle α from the plane gives θ = 90° − α when E crosses on the normal's side.
3. Compute Φ_E = EA cos θ, or set up ∫E · dA if E or the surface varies; units N·m²/C.
```

**Score: Weak**

```
Weak: "Use the 30° angle between E and the surface's plane: Φ_E = (500)(0.2)cos 30° = 86.6 N·m²/C." It skips step 2: θ must be measured from the normal, not from the plane.
```

**Score: Full credit**

```
Full credit: (1) The area vector is the outward normal. (2) The normal makes θ = 60° with E, as given. (3) Φ_E = EA cos θ = (500 N/C)(0.2 m²)cos 60° = 50 N·m²/C.
```

**Link**

```
8.6 takes the flux over a closed surface: the net outward flux equals q_enc/ε₀, whatever the surface's size, as long as the enclosed charge is the same.
```

## 8.6 Gauss's Law

**Know**

```
- ∮E · dA = q_enc/ε₀: the net outward flux through a closed surface depends only on the charge enclosed.
- Only expected quantitatively: "point charges and charge distributions that have spherical, cylindrical, or planar symmetry".
- Choose the surface so E is perpendicular or parallel to each part of it.
```

**Know: mechanism**

```
q_enc is the charge inside: outside a shell, its own R₁ and σ (not r); inside a uniform ρ, the part within r.

| Symmetry | Gaussian surface | ∮E · dA |
| Point or spherical | sphere, radius r | E(4πr²) |
| Cylindrical | coaxial cylinder, radius r, length l | E(2πrl); ends carry none |
| Planar, thin sheet | pillbox, face area A | E(2A), EA per face |
```

**Score: steps**

```
1. Write ∮E · dA = q_enc/ε₀ and name the symmetry and the Gaussian surface.
2. Evaluate the flux on that surface (cylinder: E(2πrl), never πr² or 4πr²).
3. Find q_enc, the charge actually inside the surface, from the object's own dimensions and density type, then solve for E.
```

**Score: Weak**

```
Weak: "q_enc = σ₁(2πrl), so E = σ₁/ε₀ = 452 N/C at every radius outside the shell." It skips step 3: the charge sits only on the shell at R₁, so q_enc uses R₁, not the Gaussian radius r.
```

**Score: Full credit**

```
Full credit: (1) ∮E · dA = q_enc/ε₀, with a coaxial Gaussian cylinder of radius r = 0.03 m and length l. (2) Flux: E(2πrl); the flat ends carry none. (3) q_enc = σ₁(2πR₁l), so E = σ₁R₁/(ε₀r). Then E = (4.0 × 10⁻⁹)(0.01)/((8.85 × 10⁻¹²)(0.03)) ≈ 150.7 N/C, falling off as 1/r.
```

**Link**

```
12.4 repeats this setup for steady currents: a symmetric Amperian loop, ∮B · dl = μ₀I_enc, with I_enc the current actually piercing the loop.
```
