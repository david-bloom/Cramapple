# AP Physics C: E&M Cheat Sheet v3 drafts: u11

DRAFTS FOR REVIEW. Generated from `proposed.json` by `cheat-sheet-v3-tools/drafts_md.py`; do not edit by hand.

## 11.1 Electric Current

**Know**

```
- I = dq/dt: charge crossing a cross-section per unit time; I = nqv_dA for drift velocity v_d.
- J = nqv_d (a vector), I = ∫J · dA, and E = ρJ inside the conductor.
- Conventional current points the way positive charge would move; in common circuits electrons drift the opposite way.
- I is a scalar: it has a direction but no components.
```

**Know: mechanism**

```
One steady current through a wire of a single material that narrows to half the area:

| | Wide part | Narrow part |
| I | I | I |
| J = I/A | J | 2J |
| v_d = J/(nq) | v_d | 2v_d |
| E = ρJ | E | 2E |
```

**Score: steps**

```
1. Decide whether J is uniform over the cross-section: if so, I = JA; if not, I = ∫J · dA.
2. Write dA to fit the symmetry (J depends only on r: dA = 2πr dr) and set the limits.
3. Integrate, then evaluate at the limits as a separate step.
```

**Score: Weak**

```
Weak: “J = J₀ at the center, so I = J₀ × πR².” It breaks step 1: J falls from J₀ at the center to 0 at the surface, so it cannot be treated as uniform. This answer is three times too large.
```

**Score: Full credit**

```
Full credit: A wire of radius R has J(r) = J₀(1 − r/R) along its axis. (1) J varies with r, so I = ∫J · dA. (2) dA = 2πr dr, with r from 0 to R: I = ∫ from 0 to R of J₀(1 − r/R) 2πr dr. (3) I = 2πJ₀[r²/2 − r³/(3R)] from 0 to R = 2πJ₀(R²/2 − R²/3) = πJ₀R²/3.
```

**Link**

```
12.4 uses the same integral for I_enc: inside the wire, stop at the Amperian loop's radius r; outside it, stop at R.
```

**Worked example: question**

```
A long cylindrical wire of radius R carries current along its axis with current density J(r) = J₀(1 − r/R), where r is the distance from the axis and J₀ is a positive constant. Derive an expression for the total current in the wire in terms of J₀, R, and physical constants, as appropriate.
```

**Worked example: weak answer**

```
J = J₀ at the center, so I = J₀ × πR².
```

**Worked example: full-credit answer**

```
1. J varies with r, so the total current is I = ∫J · dA.
2. Use thin rings of area dA = 2πr dr, with r from 0 to R: I = ∫ from 0 to R of J₀(1 − r/R) 2πr dr.
3. I = 2πJ₀[r²/2 − r³/(3R)] from 0 to R = 2πJ₀(R²/2 − R²/3) = πJ₀R²/3.
```

## 11.2 Simple Circuits

**Know**

```
- Closed circuit: charges can flow. Open circuit: they cannot.
- Short circuit: charges can flow with no change in potential difference.
- One element can belong to several loops.
- Schematics use conventional current unless otherwise specified; a diagonal arrow through a symbol means the element is variable.
```

**Know: mechanism**

```
Two identical bulbs on an ideal battery; what one change does:

| Change | Bulbs in series | Bulbs in parallel |
| One filament breaks | other bulb goes out | other bulb unchanged |
| A wire joins one bulb's ends | that bulb goes out, the other brightens | the battery itself is shorted |
```

**Score: steps**

```
1. Trace every closed loop that includes the battery, before and after the change.
2. Find any element whose two ends are joined by an ideal wire or closed switch: its ΔV is 0.
3. State what happens to the current in each element, and give the path or ΔV that justifies it.
```

**Score: Weak**

```
Weak: “Closing the switch completes the circuit, so bulb B gets brighter.” It breaks step 1: the loop through A and B was already closed. It also misses step 2: the closed switch joins B's two ends.
```

**Score: Full credit**

```
Full credit: Bulbs A and B are in series with an ideal battery; an open switch is connected across B. (1) Before: one closed loop, through A and B. After: a loop through A and the switch also exists. (2) The closed switch joins B's ends, so ΔV across B is 0. (3) No current passes through B, so it goes out. A now has the battery's full potential difference instead of a share of it, so its current rises and it gets brighter.
```

**Link**

```
11.5 puts numbers on these circuits: elements along one unbranched path are in series, and elements joined at both ends are in parallel.
```

**Worked example: question**

```
Bulbs A and B are connected in series with an ideal battery. An ideal switch, initially open, is connected across bulb B (in parallel with it). Both bulbs are lit. The switch is then closed. Describe what happens to the brightness of each bulb and justify your answer.
```

**Worked example: weak answer**

```
Closing the switch completes the circuit, so bulb B gets brighter.
```

**Worked example: full-credit answer**

```
1. Before the switch is closed there is one closed loop, through A and B. Afterward there is also a loop through A and the switch.
2. The closed ideal switch joins the two ends of B, so the potential difference across B is zero.
3. There is no current in B, so B goes out. A now has the battery's full potential difference across it instead of a share, so the current in A increases and A gets brighter.
```

## 11.3 Resistance, Resistivity, and Ohm's Law

**Know**

```
- Uniform resistor: R = ρℓ/A, with A the cross-section the current crosses, not the outer surface.
- Resistivity varying along the length, uniform A: R = ∫ρ(x) dx/A.
- I = ΔV/R. Ohmic: same R for all currents.
- ρ belongs to the material, R to the object. A conductor's ρ typically increases with temperature; an ohmic material is modeled with constant ρ.
```

**Know: mechanism**

```
What a best-fit line's slope gives:

| Plot (y vs x) | Slope | So |
| I vs ΔV, ohmic element | 1/R | R = 1/slope |
| R vs ℓ, same A and material | ρ/A | ρ = slope × A |
| R vs 1/A, same ℓ and material | ρℓ | ρ = slope/ℓ |
```

**Score: steps**

```
1. Measure the diameter d, then calculate the cross-sectional area A = π(d/2)².
2. Find the slope from two well-separated points on the best-fit line, not from one data point and the origin.
3. Match the slope to the formula (R vs ℓ: slope = ρ/A) and solve for ρ with units.
```

**Score: Weak**

```
Weak: “At ℓ = 0.20 m, R = 0.33 Ω, so ρ = RA/ℓ = 1.3 × 10⁻⁶ Ω·m.” It breaks step 2: one point gives the slope only if the line passes through the origin. This line has an intercept of 0.05 Ω.
```

**Score: Full credit**

```
Full credit: (Illustrative numbers, chosen for this model answer.) The best-fit line of R vs ℓ passes through (0.20 m, 0.33 Ω) and (0.80 m, 1.17 Ω). (1) Measured d = 1.0 × 10⁻³ m, so A = π(0.50 × 10⁻³ m)² = 7.85 × 10⁻⁷ m². (2) Slope = (1.17 − 0.33) Ω/(0.80 − 0.20) m = 1.4 Ω/m. (3) Slope = ρ/A, so ρ = (1.4 Ω/m)(7.85 × 10⁻⁷ m²) = 1.1 × 10⁻⁶ Ω·m.
```

**Link**

```
10.3's C = κε₀A/d and this R = ρℓ/A both come from geometry and material, but plate area A raises C while cross-sectional area A lowers R.
```

**Worked example: question**

```
(Illustrative numbers.) Students measure the resistance R of several lengths ℓ of the same uniform cylindrical wire, of diameter 1.0 × 10⁻³ m, and plot R as a function of ℓ. The best-fit line passes through the points (0.20 m, 0.33 Ω) and (0.80 m, 1.17 Ω). Calculate the resistivity of the wire.
```

**Worked example: weak answer**

```
At ℓ = 0.20 m, R = 0.33 Ω, so ρ = RA/ℓ = (0.33 Ω)(7.85 × 10⁻⁷ m²)/(0.20 m) = 1.3 × 10⁻⁶ Ω·m.
```

**Worked example: full-credit answer**

```
1. The cross-sectional area is calculated from the measured diameter: A = π(d/2)² = π(0.50 × 10⁻³ m)² = 7.85 × 10⁻⁷ m².
2. Slope = (1.17 Ω − 0.33 Ω)/(0.80 m − 0.20 m) = 1.4 Ω/m.
3. From R = ρℓ/A, the slope of R vs ℓ is ρ/A, so ρ = (1.4 Ω/m)(7.85 × 10⁻⁷ m²) = 1.1 × 10⁻⁶ Ω·m. The nonzero intercept (0.05 Ω, for example from the leads) does not affect the slope.
```

## 11.4 Electric Power

**Know**

```
- P = IΔV: the rate at which a circuit element transfers, converts or dissipates energy.
- For a resistance R, also P = I²R = (ΔV)²/R.
- A bulb is brighter when its power is greater.
- Scope: you are only expected to analyze "the transfer of mechanical and electrical energy", and should know that electrical energy can also be dissipated as thermal energy.
```

**Know: mechanism**

```
Two bulbs of different resistance, which is brighter:

| Connection | Shared by both | Form to use | Brighter bulb |
| Series | I | P = I²R | larger R |
| Parallel | ΔV | P = (ΔV)²/R | smaller R |
```

**Score: steps**

```
1. Find the current or potential difference of each element itself, not of the whole circuit.
2. Put that value in the matching form of P.
3. Compare the powers, and check that they add up to the power the battery supplies.
```

**Score: Weak**

```
Weak: “P = (ΔV)²/R = (12 V)²/(4.0 Ω) = 36 W, so the 4.0 Ω bulb is brighter.” It breaks step 1: 12 V is across the pair, not across the 4.0 Ω bulb.
```

**Score: Full credit**

```
Full credit: (Illustrative numbers, chosen for this model answer.) Bulbs of 4.0 Ω and 8.0 Ω are in series with an ideal 12 V battery. (1) Both carry I = 12 V/(12.0 Ω) = 1.0 A. (2) P = I²R: (1.0 A)²(4.0 Ω) = 4.0 W and (1.0 A)²(8.0 Ω) = 8.0 W. (3) The 8.0 Ω bulb is brighter. Check: 4.0 W + 8.0 W = 12 W = (1.0 A)(12 V), the power supplied.
```

**Link**

```
In 13.2 an induced emf ε in a loop of fixed resistance R dissipates P = ε²/R (self-inductance neglected): power follows the square of the emf, not the emf.
```

**Worked example: question**

```
(Illustrative numbers.) Two bulbs with constant resistances 4.0 Ω and 8.0 Ω are connected in series with an ideal 12 V battery. Calculate the power of each bulb and state which one is brighter.
```

**Worked example: weak answer**

```
P = (ΔV)²/R = (12 V)²/(4.0 Ω) = 36 W for the 4.0 Ω bulb and 18 W for the 8.0 Ω bulb, so the 4.0 Ω bulb is brighter.
```

**Worked example: full-credit answer**

```
1. In series both bulbs carry the same current: I = 12 V/(4.0 Ω + 8.0 Ω) = 1.0 A.
2. P = I²R: (1.0 A)²(4.0 Ω) = 4.0 W and (1.0 A)²(8.0 Ω) = 8.0 W.
3. The 8.0 Ω bulb has the greater power, so it is brighter. Check: 4.0 W + 8.0 W = 12 W, which equals the battery's IΔV = (1.0 A)(12 V).
```

## 11.5 Compound Direct Current Circuits

**Know**

```
- Series: same I, R_eq = ΣRᵢ. Parallel: same ΔV, 1/R_eq = Σ(1/Rᵢ).
- Battery with internal resistance r supplying I: ΔV_terminal = ε − Ir.
- Ammeter in series (ideal: zero resistance); voltmeter in parallel (ideal: infinite).
- Batteries, wires, meters: ideal unless stated. Not assessed: "batteries of different potential differences connected in parallel".
```

**Know: mechanism**

```
Connect one more resistor in parallel across the battery:

| | Ideal battery | Internal resistance r |
| R_eq | falls | falls |
| Battery current | rises | rises |
| Terminal ΔV | unchanged | falls |
| Current in the old branches | unchanged | falls |
```

**Score: steps**

```
1. If the resistors form series and parallel groups, combine them one at a time into a single R_eq, with r in series if the battery is nonideal.
2. Find the battery current: I = ε/R_total.
3. Work back out: series parts share I, parallel branches share ΔV.
```

**Score: Weak**

```
Weak: “I = 12 V/(3.0 Ω + 4.0 Ω) = 1.7 A, and the terminals are at 12 V.” It breaks step 1: the internal resistance r is left out, so the current and the terminal ΔV are both too large.
```

**Score: Full credit**

```
Full credit: (Illustrative numbers, chosen for this model answer.) ε = 12 V and r = 1.0 Ω; R₁ = 3.0 Ω is in series with R₂ = 6.0 Ω and R₃ = 12 Ω in parallel. (1) 1/R₂₃ = 1/(6.0 Ω) + 1/(12 Ω), so R₂₃ = 4.0 Ω and R_total = 1.0 + 3.0 + 4.0 = 8.0 Ω. (2) I = 12 V/8.0 Ω = 1.5 A. (3) ΔV_terminal = 12 − (1.5)(1.0) = 10.5 V; R₂ and R₃ share (1.5 A)(4.0 Ω) = 6.0 V, so I₂ = 1.0 A and I₃ = 0.50 A.
```

**Link**

```
The same rules give the R_eq seen by the capacitor in 11.8's time constant; capacitors combine the opposite way: parallel adds, series adds inverses.
```

**Worked example: question**

```
(Illustrative numbers.) A battery of emf 12 V and internal resistance 1.0 Ω is connected to a resistor R₁ = 3.0 Ω in series with a parallel pair, R₂ = 6.0 Ω and R₃ = 12 Ω. Calculate the battery current, the battery's terminal potential difference, and the currents in R₂ and R₃.
```

**Worked example: weak answer**

```
I = 12 V/(3.0 Ω + 4.0 Ω) = 1.7 A, and the terminals are at 12 V.
```

**Worked example: full-credit answer**

```
1. R₂ and R₃ in parallel: 1/R₂₃ = 1/(6.0 Ω) + 1/(12 Ω), so R₂₃ = 4.0 Ω. In series with R₁ and r: R_total = 1.0 Ω + 3.0 Ω + 4.0 Ω = 8.0 Ω.
2. I = ε/R_total = 12 V/8.0 Ω = 1.5 A.
3. ΔV_terminal = ε − Ir = 12 V − (1.5 A)(1.0 Ω) = 10.5 V. The parallel pair has ΔV = (1.5 A)(4.0 Ω) = 6.0 V, so I₂ = 6.0 V/6.0 Ω = 1.0 A and I₃ = 6.0 V/12 Ω = 0.50 A. They add to 1.5 A.
```

## 11.6 Kirchhoff's Loop Rule

**Know**

```
- Around any single closed loop, ΣΔV = 0.
- It is energy conservation: a charge q changes energy by ΔU_E = qΔV in each element and returns to its starting potential.
- On a graph of potential against position around the loop, the curve ends at the value where it began.
```

**Know: mechanism**

```
Sign of ΔV as you cross an element:

| You cross | ΔV |
| Battery, − to + terminal | +ε |
| Battery, + to − terminal | −ε |
| Resistor, along I | −IR |
| Resistor, against I | +IR |
| Capacitor, − to + plate | +Q/C (Q: charge on + plate) |
```

**Score: steps**

```
1. Label a direction for the current in each branch and a direction to travel around the loop.
2. Go around once, writing each ΔV with its sign, and set the sum to zero.
3. Solve. A negative current means the real direction is opposite to your label.
```

**Score: Weak**

```
Weak: “9.0 V + 3.0 V − I(6.0 Ω) = 0, so I = 2.0 A.” It breaks step 2: the 3.0 V battery is crossed from + to −, so its term must be −3.0 V.
```

**Score: Full credit**

```
Full credit: (Illustrative numbers, chosen for this model answer.) Ideal 9.0 V and 3.0 V batteries oppose each other in one loop with 2.0 Ω and 4.0 Ω resistors. (1) Take I, and the travel direction, the way the 9.0 V battery drives current. (2) +9.0 V − I(2.0 Ω) − 3.0 V − I(4.0 Ω) = 0. (3) 6.0 V = I(6.0 Ω), so I = 1.0 A. It is positive, so the labeled direction is right.
```

**Link**

```
Put a capacitor (11.8) or an inductor (13.5) in the loop and this same sum becomes a differential equation.
```

**Worked example: question**

```
(Illustrative numbers.) A single loop contains an ideal 9.0 V battery, a 2.0 Ω resistor, an ideal 3.0 V battery, and a 4.0 Ω resistor in series. The batteries are connected so that they oppose each other. Use Kirchhoff's loop rule to calculate the current in the loop.
```

**Worked example: weak answer**

```
9.0 V + 3.0 V − I(6.0 Ω) = 0, so I = 2.0 A.
```

**Worked example: full-credit answer**

```
1. Choose the current I, and the direction of travel around the loop, in the direction the 9.0 V battery drives current.
2. The 9.0 V battery is crossed from − to +, and the 3.0 V battery from + to −: +9.0 V − I(2.0 Ω) − 3.0 V − I(4.0 Ω) = 0.
3. 6.0 V = I(6.0 Ω), so I = 1.0 A. The result is positive, so the current is in the chosen direction.
```

## 11.7 Kirchhoff's Junction Rule

**Know**

```
- At every junction, ΣI_in = ΣI_out.
- It is conservation of charge: the charge entering per unit time equals the charge leaving per unit time.
- In a circuit with two junctions, both give the same equation, so use one of them.
```

**Know: mechanism**

```
What each rule settles:

| | Junction rule | Loop rule |
| Conserved | charge | energy |
| Relates | currents at one point | potential differences around one loop |
| Leaves open | how a current divides | how branch currents add up |
```

**Score: steps**

```
1. Label a current with an assumed direction in every branch.
2. Write ΣI_in = ΣI_out at every junction except one.
3. Add independent loop equations until you have one equation per unknown, then solve. A negative current runs opposite to its label.
```

**Score: Weak**

```
Weak: “I₁ splits at the junction, so I₂ = I₃ = I₁/2.” It breaks step 3: the junction rule fixes only the sum I₂ + I₃. An equal split needs equal branch resistances, and here they are 6.0 Ω and 3.0 Ω.
```

**Score: Full credit**

```
Full credit: (Illustrative numbers, chosen for this model answer.) An ideal 12 V battery is in series with 2.0 Ω, then 6.0 Ω and 3.0 Ω in parallel. (1) I₁ leaves the battery; I₂ is in the 6.0 Ω branch and I₃ in the 3.0 Ω branch. (2) I₁ = I₂ + I₃. (3) Loops: 12 − 2.0I₁ − 6.0I₂ = 0 and 6.0I₂ = 3.0I₃, so I₃ = 2I₂ and I₁ = 3I₂. Then 12 = 12I₂: I₂ = 1.0 A, I₃ = 2.0 A, I₁ = 3.0 A.
```

**Link**

```
In 11.8, once the circuit reaches steady state, a capacitor's branch carries no current, so its term drops out of this equation.
```

**Worked example: question**

```
(Illustrative numbers.) An ideal 12 V battery is connected in series with a 2.0 Ω resistor and a parallel pair of resistors, 6.0 Ω and 3.0 Ω. Use Kirchhoff's rules to calculate the current in each resistor.
```

**Worked example: weak answer**

```
The current I₁ splits at the junction, so I₂ = I₃ = I₁/2.
```

**Worked example: full-credit answer**

```
1. Let I₁ be the current in the battery and the 2.0 Ω resistor, I₂ the current in the 6.0 Ω resistor, and I₃ the current in the 3.0 Ω resistor.
2. Junction rule: I₁ = I₂ + I₃.
3. Loop rule: 12 V − (2.0 Ω)I₁ − (6.0 Ω)I₂ = 0, and around the two parallel branches (6.0 Ω)I₂ = (3.0 Ω)I₃. So I₃ = 2I₂ and I₁ = 3I₂, which gives 12 V = (12 Ω)I₂. I₂ = 1.0 A, I₃ = 2.0 A, and I₁ = 3.0 A.
```

## 11.8 Resistor-Capacitor (RC) Circuits

**Know**

```
- Capacitors in parallel: C_eq = ΣCᵢ. In series: 1/C_eq = Σ(1/Cᵢ), so C_eq is less than the smallest C; each holds the same magnitude of charge.
- Charging by a battery: ε = R dq/dt + q/C.
- When the circuit reduces to one R_eq and one C_eq, τ = R_eqC_eq.
- Discharging: q = Q₀e^(−t/τ).
```

**Know: mechanism**

```
Series RC circuit:

| Time | Charging from q = 0 | Discharging from Q₀ |
| t = 0 | acts like a wire, I = ε/R | I is greatest, Q₀/(RC) |
| t = τ | q ≈ 63% of final | q ≈ 37% of Q₀ |
| t ≫ τ | ΔV_C ≈ ε, I ≈ 0 | q ≈ 0, I ≈ 0 |
```

**Score: steps**

```
1. Write the loop rule with I = dq/dt when charging, or I = −dq/dt when discharging, so that q is the only unknown function.
2. Separate the variables and integrate from the initial charge.
3. Check the result at t = 0 and as t → ∞.
```

**Score: Weak**

```
Weak: “I = ε/R, so q = It = εt/R.” It breaks step 1: ε/R is the current only at t = 0. As q grows, the q/C term in the loop rule makes the current fall.
```

**Score: Full credit**

```
Full credit: An uncharged capacitor C charges through R from an ideal battery of emf ε. (1) ε − R(dq/dt) − q/C = 0. (2) dq/(Cε − q) = dt/(RC); integrating from q = 0 at t = 0, ln[(Cε − q)/(Cε)] = −t/(RC), so q = Cε(1 − e^(−t/(RC))). (3) At t = 0, q = 0; as t → ∞, q → Cε and I = (ε/R)e^(−t/(RC)) → 0.
```

**Link**

```
13.5's LR equation has the same form with I in place of q, so its solution has the same shape with τ = L/R.
```

**Worked example: question**

```
At time t = 0, an uncharged capacitor of capacitance C is connected in series with a resistor of resistance R and an ideal battery of emf ε. Derive an expression for the charge q on the capacitor as a function of time in terms of ε, R, C, and t.
```

**Worked example: weak answer**

```
I = ε/R, so q = It = εt/R.
```

**Worked example: full-credit answer**

```
1. Kirchhoff's loop rule with I = dq/dt: ε − R(dq/dt) − q/C = 0.
2. Separate: dq/(Cε − q) = dt/(RC). Integrate from q = 0 at t = 0: −ln[(Cε − q)/(Cε)] = t/(RC). Solve: q = Cε(1 − e^(−t/(RC))).
3. Check: at t = 0, q = 0, and as t → ∞, q → Cε. The current I = dq/dt = (ε/R)e^(−t/(RC)) starts at ε/R and falls to zero.
```
