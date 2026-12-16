# AP Physics 2 Cheat Sheet v3 drafts: u11

DRAFTS FOR REVIEW. Generated from `proposed.json` by `cheat-sheet-v3-tools/drafts_md.py`; do not edit by hand.

## 11.1 Electric Current

**Know**

```
- Current is the rate charge passes a cross-section: Δq = IΔt for a constant current, with Δt in seconds.
- Current has a direction but is not a vector: no components, no coordinate axes.
- Conventional current points the way positive charge would move; in a wire, electrons drift the opposite way.
```

**Know: mechanism**

```
| Statement | What it means physically |
| Conventional current to the right | electrons drift to the left |
| I = 0 in a wire section | zero net motion; each carrier still moves |
| 5.0 A splits into two wires | the branch currents add as amounts of charge per second, not as components |
```

**Score: steps**

```
1. Convert Δt to seconds, then use Δq = IΔt (constant current).
2. Give the conventional current direction: the way positive charge would move.
3. Name the real carriers: in a wire, electrons drifting opposite the conventional current.
```

**Score: Weak**

```
Weak: “Q = It = (2.5)(4.0) = 10 C, carried by positive charges moving with the current.” It skips step 1 (minutes never converted) and gets step 3 wrong: in a wire the carriers are electrons moving the other way.
```

**Score: Full credit**

```
Full credit: (1) 4.0 min = 240 s, so Δq = IΔt = (2.5 A)(240 s) = 600 C. (2) That charge flows in the conventional direction, the way positive charge would move. (3) Physically it is carried by electrons drifting opposite the conventional current.
```

**Link**

```
11.8 shows where Δq = IΔt fails: an RC branch current keeps changing, so one current reading times the elapsed time does not give the capacitor's charge.
```

## 11.2 Simple Circuits

**Know**

```
- A circuit is built from closed loops; one element can belong to more than one loop.
- A circuit's properties depend on how its elements are arranged, not only on which elements it has.
- Unless otherwise specified, schematics are drawn with conventional current.
- In a single loop with no other path, every element carries the same current.
```

**Know: mechanism**

```
Classify by the path charge can take:

| Path for charge | Circuit | Current |
| complete loop through the elements | closed | can flow |
| the only loop broken anywhere (open switch) | open | zero everywhere on that loop |
| a zero-resistance path that bypasses elements, with no change in potential difference along it | short | flows along the bypass |
```

**Score: steps**

```
1. Trace every complete path charge could take from the battery back to it.
2. Classify: open if no complete path, closed if one exists, short if a path bypasses elements with no change in potential difference.
3. State each element's current: if the only path is broken, the current is zero in every element on it.
```

**Score: Weak**

```
Weak: “Opening the switch only stops current in that branch; the rest of the loop keeps flowing.” It skips step 1: the loop is the only path, so there is no other branch to carry current.
```

**Score: Full credit**

```
Full credit: (1) Battery, resistor and switch form one loop with no other path, so all three share one current. (2) The open switch breaks that only path: an open circuit. (3) The current is zero everywhere in the loop, not just at the switch.
```

**Link**

```
11.5 uses the same path tracing to sort elements into series (one path, same current) and parallel (several paths, same potential difference).
```

## 11.3 Resistance, Resistivity, and Ohm's Law

**Know**

```
- Resistivity ρ (Ω·m) belongs to the material; resistance R (Ω) belongs to one object, material plus shape.
- R ∝ ℓ and R ∝ 1/A: doubling a round wire's diameter makes A 4 times larger, so R is ¼ as large.
- Resistivity typically rises with temperature; an ohmic resistor (the default) keeps R constant.
- Resistors convert electrical energy to thermal energy.
```

**Know: mechanism**

```
Reading resistance from a graph:

| Graph | Feature | Gives |
| I vs ΔV, ohmic | slope of the straight line | 1/R |
| ΔV vs I, ohmic | slope of the straight line | R |
| I vs ΔV that curves | ratio ΔV/I changes | not ohmic: R is not constant |
```

**Score: steps**

```
1. Write R = ρℓ/A with SI units (Ω·m, m, m²).
2. Substitute: resistivity times length, divided by area; check that the size is sensible.
3. Use I = ΔV/R (or a graph slope) for the unknown current or potential difference.
```

**Score: Weak**

```
Weak: “R = ρA/ℓ = (1.7 × 10⁻⁸)(4.0 × 10⁻⁷)/2.0 ≈ 3.4 × 10⁻¹⁵ Ω, so the current is enormous.” It breaks step 2: it multiplies by area and divides by length.
```

**Score: Full credit**

```
Full credit: (1) R = ρℓ/A. (2) R = (1.7 × 10⁻⁸ Ω·m)(2.0 m)/(4.0 × 10⁻⁷ m²) = 0.085 Ω. (3) I = ΔV/R = 6.0 V/0.085 Ω ≈ 71 A.
```

**Link**

```
11.4 turns resistance into power: P = I²R or (ΔV)²/R decides which resistor or bulb dissipates more.
```

## 11.4 Electric Power

**Know**

```
- Bulb brightness increases with the power the bulb dissipates: compare P, not current or potential difference alone.
- Equal resistance does not mean equal power: the arrangement sets each element's current and potential difference.
```

**Know: mechanism**

```
Which power form compares two resistors fastest (other things equal):

| Shared by both | Compare with | More power in |
| current (series) | P = I²R | the larger R |
| potential difference (parallel) | P = (ΔV)²/R | the smaller R |
| neither | P = IΔV for each | compute both |
```

**Score: steps**

```
1. From the arrangement, find each bulb's current and potential difference.
2. Compute each power with the form that fits the known quantities.
3. Rank brightness by power.
```

**Score: Weak**

```
Weak: “Both bulbs are 4.0 Ω, so they dissipate the same power and are equally bright.” It skips step 1: bulb B shares the 12 V with a series resistor, so it gets less current and less potential difference.
```

**Score: Full credit**

```
Full credit: (1) Bulb A, alone across 12 V: I = 12 V/4.0 Ω = 3.0 A. Bulb B: series total 8.0 Ω, so I = 12 V/8.0 Ω = 1.5 A and ΔV = (1.5 A)(4.0 Ω) = 6.0 V. (2) Bulb A: P = (3.0 A)²(4.0 Ω) = 36 W. Bulb B: P = (1.5 A)(6.0 V) = 9.0 W. (3) Bulb A is brighter.
```

**Link**

```
11.5 supplies the current and potential difference these comparisons need: reduce the network to one equivalent resistance, then split back to each element.
```

## 11.5 Compound Direct Current (DC) Circuits

**Know**

```
- A nonideal battery's internal resistance r is in series with the rest of the circuit, so while it supplies current I its terminal potential difference is ℰ − Ir, below ℰ.
- Batteries, wires and meters are ideal unless stated; nonideal meter effects are qualitative only.
- Not tested: batteries of different potential differences connected in parallel.
```

**Know: mechanism**

```
| | Series | Parallel |
| Same for each element | current | potential difference |
| Adding a resistor | equivalent R rises | equivalent R falls (more paths) |
| Equivalent R compared with each resistor | larger than the largest | smaller than the smallest |
| Ideal meter placed this way | ammeter (zero R) | voltmeter (infinite R) |
```

**Score: steps**

```
1. Reduce series and parallel groups to one equivalent resistance, with the internal resistance r in series.
2. Find the total current: ℰ divided by the total resistance.
3. Work back to each element's current or potential difference, and the terminal potential difference ℰ − Ir.
```

**Score: Weak**

```
Weak: “I = 9.0/4.5 = 2.0 A, and the terminal voltage equals the 9.0 V emf.” It skips step 1: r is left out of the total resistance, so the current is too large and the terminal potential difference never drops.
```

**Score: Full credit**

```
Full credit: (1) Total resistance = 4.5 Ω + 0.50 Ω = 5.0 Ω. (2) I = 9.0 V/5.0 Ω = 1.8 A. (3) Terminal potential difference = ℰ − Ir = 9.0 V − (1.8 A)(0.50 Ω) = 8.1 V, less than the 9.0 V emf.
```

**Link**

```
11.8 reduces capacitor networks the same way, with the rules swapped: capacitors in parallel add directly, and in series combine by reciprocals.
```

## 11.6 Kirchhoff's Loop Rule

**Know**

```
- ΣΔV = 0 around any closed loop follows from energy conservation: ΔU = qΔV, and a charge back at its starting point has no net change in electric potential energy.
- The walking direction is your choice and need not match the current; only consistent signs matter.
- A negative solved current means the real current runs opposite the assumed direction.
```

**Know: mechanism**

```
Electric potential vs position around one loop:

| Element walked | Change in V |
| ideal battery, − to + terminal | rises by ℰ |
| resistor, with the current | drops by IR |
| resistor, against the current | rises by IR |
| ideal wire | no change |
| back at the start | net change 0 |
```

**Score: steps**

```
1. Choose a walking direction and an assumed current direction.
2. Write each element's ΔV with its sign: rises positive, drops negative, relative to the walk.
3. Set the sum to zero and solve for the unknown.
```

**Score: Weak**

```
Weak: “12 + I(2.0) + I(4.0) = 0, so I = −2.0 A.” It breaks step 2: walked with the current, each resistor is a drop (−IR), not a rise.
```

**Score: Full credit**

```
Full credit: (1) Walk the loop in the direction of the assumed current. (2) Battery: +12 V; each resistor: −IR. (3) 12 V − I(2.0 Ω) − I(4.0 Ω) = 0, so I = 12 V/6.0 Ω = 2.0 A.
```

**Link**

```
11.7 adds junction equations: combine them with independent loop equations until there are as many equations as unknown currents.
```

## 11.7 Kirchhoff's Junction Rule

**Know**

```
- Total current into a junction = total current out: charge is conserved, so it cannot pile up or vanish at a point.
- Elements do not use up current: the current leaving a resistor equals the current entering it.
- Currents at a junction add as amounts of charge per second, not as vector components.
```

**Know: mechanism**

```
What changes as charge passes through a resistor:

| Quantity | Into vs out of the resistor |
| current (charge per second) | the same |
| electric potential | drops by IR, walking with the current |
| electrical energy | converted to thermal energy at the rate I²R |
```

**Score: steps**

```
1. Label every current at the junction as in or out.
2. Set the total in equal to the total out.
3. Solve for the unknown branch current and check that in and out balance.
```

**Score: Weak**

```
Weak: “Current is used up as it splits, so the outgoing wires might carry 3.0 A and 1.0 A.” It breaks step 2: 4.0 A out against 5.0 A in would leave charge piling up at the junction.
```

**Score: Full credit**

```
Full credit: (1) In: 5.0 A. Out: 3.0 A and the unknown current I. (2) 5.0 A = 3.0 A + I. (3) I = 2.0 A, so 5.0 A leaves, matching the 5.0 A that enters.
```

**Link**

```
11.8 applies the same charge conservation to capacitors in series: each carries the same magnitude of charge on its plates.
```

## 11.8 Resistor-Capacitor (RC) Circuits

**Know**

```
- τ = R_eq·C_eq for a circuit that reduces to one R_eq and one C_eq.
- After one τ: charging from zero, charge is about 63% of final; discharging, about 37% of initial.
- Branch current keeps changing: one reading × elapsed time is not the charge.
- Not expected: modelling RC behavior mathematically with respect to time; initial- and final-state math is.
```

**Know: mechanism**

```
Charging an uncharged capacitor through a resistor:

| Moment | Capacitor acts like | Branch current | Capacitor ΔV |
| just after the switch closes | a wire | maximum, set by the resistance | 0 |
| while charging | neither: charge building up | decreasing | increasing |
| after a long time (t ≫ τ) | an open switch | 0 | maximum |
```

**Score: steps**

```
1. Reduce to one R_eq and one C_eq, then compute τ = R_eq·C_eq.
2. Just after the switch closes, treat the uncharged capacitor as a wire.
3. After a long time, treat it as an open switch: zero branch current, maximum charge and ΔV.
```

**Score: Weak**

```
Weak: “τ = R/C = 2.0/(5.0 × 10⁻⁶) = 4.0 × 10⁵ s; at first no current flows, and later current flows freely.” It breaks step 1 (divides instead of multiplying) and swaps the states in steps 2 and 3.
```

**Score: Full credit**

```
Full credit: (1) τ = (2.0 Ω)(5.0 × 10⁻⁶ F) = 1.0 × 10⁻⁵ s. (2) Just after closing, the uncharged capacitor acts like a wire: the current is at its maximum, set by the resistor alone. (3) After many τ, the capacitor holds maximum charge and potential difference, and the branch current is zero: it acts like an open switch.
```

**Link**

```
10.6 sets the C in τ: for a parallel-plate capacitor, C = κε₀A/d, so a dielectric or closer plates raise C and lengthen τ for the same resistance.
```
