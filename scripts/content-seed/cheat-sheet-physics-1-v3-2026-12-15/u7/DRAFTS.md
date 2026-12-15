# AP Physics 1 Cheat Sheet v3 drafts: u7

DRAFTS FOR REVIEW. Generated from `proposed.json` by `cheat-sheet-v3-tools/drafts_md.py`; do not edit by hand.

## 7.1 Defining Simple Harmonic Motion (SHM)

**Know**

```
- SHM is a special case of periodic motion: repeating back and forth is not enough.
- Equilibrium: the position where the net force is zero.
- SHM condition: the restoring force points opposite the displacement from equilibrium, with magnitude proportional to it: ma_x = −kΔx.
```

**Know: mechanism**

```
Which restoring interaction to name:

| Oscillator | Restoring interaction |
| Spring-object | spring force opposite Δx, magnitude ∝ Δx |
| Pendulum, small angle | restoring torque ∝ angular displacement |

The minus sign means acceleration points opposite the displacement, whichever way the object is moving.
```

**Score: steps**

```
1. Mark equilibrium, where the net force is zero.
2. Give the displacement from equilibrium and show the restoring force points the opposite way.
3. State that the force's magnitude is proportional to the displacement.
```

**Score: Weak**

```
Weak: “The spring force has to make the cart move back and forth, so any changing force works.” It skips steps 2 and 3: back-and-forth motion alone does not show a restoring force proportional to displacement.
```

**Score: Full credit**

```
Full credit: (1) Equilibrium is where the net force on the cart is zero. (2) With the cart to the right of equilibrium, the spring force points left, toward equilibrium. (3) Its magnitude is proportional to the displacement from equilibrium, so the motion is SHM.
```

**Link**

```
7.2: once this condition holds, the same k sets the period, Tₛ = 2π√(m/k).
```

## 7.2 Frequency and Period of SHM

**Know**

```
- T = 1/f: period and frequency are reciprocals.
- Spring-object oscillator: Tₛ = 2π√(m/k).
- Simple pendulum, small angle: Tₚ = 2π√(ℓ/g).
- Amplitude appears in neither period equation.
```

**Know: mechanism**

```
Read the dependence from the square root (other variables fixed):

| Oscillator | T ∝ | Not in T |
| Spring-object | √m and 1/√k | amplitude |
| Small-angle pendulum | √ℓ and 1/√g | amplitude, mass |

f = 1/T, so f changes by the inverse factor.
```

**Score: steps**

```
1. Identify the oscillator type and its period equation.
2. Find the factor change in the whole quantity inside the root (m/k or ℓ/g); T changes by the square root of that factor.
3. Use f = 1/T if frequency is asked.
```

**Score: Weak**

```
Weak: “The period becomes four times as large because the mass is four times as large.” It breaks step 2: T ∝ √m, so the period changes by √4, not 4.
```

**Score: Full credit**

```
Full credit: (1) Mass on a spring: Tₛ = 2π√(m/k). (2) m → 4m with k unchanged, so m/k grows by 4: 2π√(4m/k) = 2 × 2π√(m/k), so the period doubles to 2T, not 4T. (3) f = 1/(2T): the frequency halves.
```

**Link**

```
2.6 Gravitational Force sets g on another planet; Tₚ = 2π√(ℓ/g) turns that into a period change.
```

## 7.3 Representing and Analyzing SHM

**Know**

```
- x = A cos(2πft) or x = A sin(2πft).
- On an x–t graph, amplitude A is read vertically (maximum displacement from equilibrium) and period horizontally (one full cycle, back to the same point moving the same way).
- Changing the amplitude does not change the period.
```

**Know: mechanism**

```
Where the zeros and extremes fall:

| Point in the cycle | x | v | a |
| Turning point (x = ±A) | maximum magnitude | 0 | maximum magnitude, toward equilibrium |
| Equilibrium (x = 0) | 0 | maximum magnitude | 0 |
```

**Score: steps**

```
1. Read the period horizontally (one full cycle) and the amplitude vertically.
2. Map each zero and extreme of x to a physical state (turning point or equilibrium) and give v and a there.
```

**Score: Weak**

```
Weak: “The larger-amplitude graph has the larger period because the object travels farther.” It breaks step 1: it reads the vertical size as time, but the period is the horizontal spacing of one cycle.
```

**Score: Full credit**

```
Full credit: (1) Both graphs have the same horizontal spacing between peaks, so the periods are equal; doubling the amplitude only doubles the peak height. (2) At each peak or trough v = 0 and a has maximum magnitude toward equilibrium; at each equilibrium crossing a = 0 and speed is maximum. The larger-amplitude motion has greater total energy and can have greater maximum speed, but the cycle time is unchanged.
```

**Link**

```
1.3 explains the table: velocity is the slope of the x–t graph, zero at each peak and trough and steepest where the graph crosses equilibrium.
```

## 7.4 Energy of Simple Harmonic Oscillators

**Know**

```
- Total energy E = U + K stays constant for an ideal oscillator.
- Spring-object system: E = ½kA².
- Changing the amplitude changes the maximum U, and therefore the total energy.
```

**Know: mechanism**

```
Energy trades between K and U while the total stays fixed:

| Position | K | U |
| Turning point (x = ±A) | 0 | maximum (= E) |
| Equilibrium (x = 0) | maximum | minimum |

Momentary rest at a turning point is not energy loss: the energy is stored as U.
```

**Score: steps**

```
1. Treat the oscillator's total energy E = U + K as constant through the cycle.
2. Locate the extremes: K = 0 and U maximum at turning points; K maximum at equilibrium.
3. For amplitude comparisons, use E = ½kA², so E ∝ A².
```

**Score: Weak**

```
Weak: “The energy doubles because the object moves twice as far from equilibrium.” It breaks step 3: E ∝ A², so doubling A multiplies E by 4, not 2.
```

**Score: Full credit**

```
Full credit: (1) The spring-object system's total energy is constant, so compare at a turning point. (2) There K = 0, so E = U = ½kA². (3) A → 2A: E = ½k(2A)² = 4(½kA²), so the total energy quadruples.
```

**Link**

```
3.3 gives spring U = ½k(Δx)² at any position, so for a horizontal spring-object system E = U + K also finds the speed between the turning points.
```
