# AP Physics 1 Cheat Sheet v3 drafts: u8

DRAFTS FOR REVIEW. Generated from `proposed.json` by `cheat-sheet-v3-tools/drafts_md.py`; do not edit by hand.

## 8.1 Internal Structure and Density

**Know**

```
- Solids, liquids and gases differ because of the interactions between their atoms and molecules.
- A fluid has no fixed shape.
- Density: ρ = m/V (kg/m³).
- Ideal fluid: incompressible AND no viscosity, both together.
```

**Know: mechanism**

```
| Idea | What it fixes |
| ρ of a uniform material | the same for any sample size; mass or volume alone does not set it |
| Incompressible | volume and density stay constant under pressure |
| No viscosity | no viscous energy losses in flow |
```

**Score: steps**

```
1. Write ρ = m/V with units for each sample.
2. Compare the ratios, not the masses or the volumes alone.
```

**Score: Weak**

```
Weak: “Container A has greater density because it has more mass.” It skips step 2: it compares mass alone, not mass to volume.
```

**Score: Full credit**

```
Full credit: (1) B holds mass m in volume V, so ρ = m/V; A holds 2m in 2V, so ρ = 2m/(2V) = m/V. (2) The ratios are equal: the densities are the same (uniform liquid); doubling both mass and volume leaves ρ unchanged.
```

**Link**

```
8.2 and 8.4 rest on the ideal-fluid model: incompressible keeps ρ constant in P = P₀ + ρgh and A₁v₁ = A₂v₂, and no viscosity lets Bernoulli ignore viscous energy losses.
```

## 8.2 Pressure

**Know**

```
- P = F⊥/A: only the force component perpendicular to the surface; unit Pa = N/m².
- Pressure is a scalar.
- At depth h in a fluid at rest: P = P₀ + ρgh (P₀ a reference pressure, e.g. atmospheric); gauge P = ρgh.
- Incompressible fluid: ρ is the same at every depth, so P rises linearly with h.
```

**Know: mechanism**

```
Pressure grows with depth h (measured vertically below the reference level) and with fluid density ρ.

| Asked for | Pressure | Force on area A at one depth |
| Absolute | P₀ + ρgh | (P₀ + ρgh)A |
| Gauge (the fluid column's part only) | ρgh | ρghA |
```

**Score: steps**

```
1. Identify the contact surface and use the force component perpendicular to it.
2. Choose absolute (P₀ + ρgh) or gauge (ρgh) pressure, as the prompt asks.
3. Convert pressure to force with the contact area: F⊥ = PA, where P is uniform over the surface (e.g. a horizontal surface at one depth).
```

**Score: Weak**

```
Weak: “The force is ρgh because pressure already includes the force of the water.” It skips step 3: ρgh is a pressure (and only the gauge part), and without the area it is not a force.
```

**Score: Full credit**

```
Full credit: (1) The plate is horizontal, so its whole face, area A, sits at depth h; the water's force on it is perpendicular to that face. (2) Absolute pressure at depth h is P₀ + ρgh. (3) F = PA = (P₀ + ρgh)A; if only the extra force from the water column compared with atmosphere is asked, F = ρghA.
```

**Link**

```
8.3 builds the buoyant force from this depth dependence: the fluid pushes harder on an object's lower surface than on its upper one, so the net fluid force points up.
```

## 8.3 Fluids and Newton's Laws

**Know**

```
- Newton's laws apply to fluids and to objects in them.
- Buoyant force: the net upward force a fluid exerts on an object, from the fluid particles' collective forces.
- F_b = ρVg = weight of the displaced fluid (ρ of the fluid, V the displaced volume).
```

**Know: mechanism**

```
Keep the two force lines separate, then compare them:

| Line | Built from |
| Buoyant force F_b = ρVg | the fluid's density and the displaced volume |
| Weight mg | the object's mass |
| Floating, sinking or accelerating | the net force: F_b compared with the weight and any other forces |
```

**Score: steps**

```
1. Draw the force diagram: weight down, F_b up, plus any string, applied or contact force.
2. Write F_b = ρVg with the fluid's density and the displaced volume.
3. Apply Newton's second law to the chosen object: ΣF = 0 in equilibrium, ΣF = ma otherwise.
```

**Score: Weak**

```
Weak: “The buoyant force is the block's mass times g because the block is at rest.” It breaks step 2: it puts the block's mass in F_b instead of the displaced water's density and volume.
```

**Score: Full credit**

```
Full credit: (1) Forces on the block: weight mg down, F_b up, and the string force F_T. (2) F_b = ρVg, with ρ the water's density and V the block's full volume, since it is fully submerged. (3) At rest, ΣF = 0 among F_b, F_T and mg; that sets F_T, not F_b. F_b equals mg only if F_T = 0.
```

**Link**

```
8.4 uses conservation of mass flow and of energy to relate fluid speed, pressure and height in ideal-fluid flow.
```

## 8.4 Fluids and Conservation Laws

**Know**

```
- A pressure difference makes a fluid flow; volume flow rate V/t = Av.
- Continuity: A₁v₁ = A₂v₂.
- Bernoulli: P₁ + ρgy₁ + ½ρv₁² = P₂ + ρgy₂ + ½ρv₂².
- Torricelli: v = √(2gΔy) for an opening Δy below the surface; surface and opening at the same pressure, surface speed negligible.
- Fluids ideal and pipes completely filled unless otherwise stated (CED).
```

**Know: mechanism**

```
| Question links | Use | Conserved |
| Area and speed | Continuity | volume (mass) flow rate, incompressible fluid |
| Pressure, height and speed | Bernoulli | mechanical energy per volume |
| Exit speed from an opening below the surface | Torricelli | energy (Bernoulli special case) |
```

**Score: steps**

```
1. Check the assumptions and pick two points in the same flow.
2. Link the speeds at the two points with continuity.
3. For pressure or height, apply Bernoulli between the same two points with one height reference; never use “faster means lower pressure” before the height terms are counted.
```

**Score: Weak**

```
Weak: “The speed stays v because the same fluid is flowing through the pipe.” It skips step 2: the same fluid keeps the volume flow rate Av equal, not the speed.
```

**Score: Full credit**

```
Full credit: (1) Ideal fluid, full horizontal pipe; point 1 in the 2A section, point 2 in the A section. (2) (2A)v = A·v₂, so v₂ = 2v: the same volume per time passes each section. (3) Horizontal, so the ρgy terms cancel: P₁ − P₂ = ½ρ(2v)² − ½ρv² = (3/2)ρv², so pressure is lower in the narrow section.
```

**Link**

```
Bernoulli is Unit 3's energy conservation per unit volume (ρgy for mgy, ½ρv² for ½mv²), and Torricelli's v = √(2gΔy) is the speed of an object falling freely from rest through Δy.
```
