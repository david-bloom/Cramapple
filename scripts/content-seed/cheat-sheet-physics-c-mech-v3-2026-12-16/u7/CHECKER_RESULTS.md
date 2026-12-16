# AP Physics C: Mechanics Unit 7 (7.1 to 7.5): checker results

Checkers: openai/gpt-6.1-sol and moonshotai/kimi-k3.1-pro, clean and planted copies, arbitrated by Claude.

## Controls (plants.json)
| Topic | Field | Plant | gpt-6.1-sol | kimi-k3.1-pro |
|---|---|---|---|---|
| 7.2 | mechanism table | pendulum row columns swapped: T grows with √g, shrinks with √ℓ (wrong dependence) | caught | caught |
| 7.3 | Know | a = dv/dt = ω²x (minus sign dropped) | caught | caught |
| 7.4 | mechanism table | m doubled: E_total ×2 instead of unchanged (mass-energy confusion) | caught | caught |
| 7.5 | Full credit | T = 2π√(3L/(2g)) instead of 2π√(2L/(3g)) (inverted ratio) | caught | caught |

Both models caught all four plants, so their clean passes are usable for every topic.

Run note: kimi's first clean call (7.1 to 7.3) returned NO JSON; it was rerun per topic (rerun1), which also gave gpt a second clean pass on those three.

## Real defects found and fixed
1. 7.1 steps, step 3 (gpt, run and rerun1): step 2 allowed a torque, but step 3 required only the translational form m d²x/dt² = −kx. Fixed: "Show it reduces to the linear form m d²x/dt² = −kx (or I d²θ/dt² = −kθ for rotation) ...".
2. 7.2 mechanism (kimi): "ω² is a restoring constant over an inertia" was stated as a universal rule; the source says "often" for complex systems. Fixed: "For these oscillators (and often in more complex ones), ω² is ...".
3. 7.4 Full credit (kimi): "only the timing changes" then named v_max, which is not a timing quantity. Fixed: "T grows by √2 and v_max falls by √2, but the total energy does not change."

## Suggestions
- 7.3 Know (gpt): quote the 7.3 boundary statement exactly. Partly applied: the scope line now quotes the operative clause verbatim (not expected "to mathematically prove that the solution is correct") and paraphrases the "only expects" half. The full two-sentence statement (about 250 characters) does not fit the 360-character Know cap with the solution and derivatives; gpt's recheck repeats the suggestion with verdict pass. Left, reasoned.
- 7.3 Link (gpt): name the system as a spring-object oscillator. Applied.
- 7.4 and 7.5 (gpt): verification notes only (v_max scaling, rod I = ML²/3, T = 2π√(2L/(3g)) confirmed). No change.

Found in my own read (fixed before the recheck): 7.2 Full credit said "frequency drops to f/3" with f undefined in the question; now "f = 1/T drops to one third". 7.3 Full credit did not demonstrate the ω half of step 1; now "(1) The amplitude is the release distance A, and ω = 2π/T."

## Checker mistakes rejected
None.

## Final status per topic
| Topic | gpt-6.1-sol | kimi-k3.1-pro | Final text checked by |
|---|---|---|---|
| 7.1 | pass (recheck1) | pass (recheck1) | both |
| 7.2 | pass (recheck1) | pass (recheck1) | both |
| 7.3 | pass (recheck1; one suggestion, above) | pass (recheck1) | both |
| 7.4 | pass (recheck1) | pass (recheck1) | both |
| 7.5 | pass (run) | pass (run) | both, unchanged since |

## What the checkers cannot show
Sources are treated as truth. Derived facts not in the unit's sources (listed as NEW in the report: rod I = ML²/3 and I_cm = ML²/12, T = 2π√(2L/(3g)), the v_max column, the sine and −cosine starting forms, the k_eq and U = ½kx² links) are judged as physics only.

## WARN lines left
All 10 are accepted subscripts from the subject notes: F_x (7.1 Link), k_eq (7.2 Link), v_max and a_max (7.3), E_total and v_max (7.4), I_cm (7.5 Link).

## Word totals (validate.py)
TOTAL words 843 -> 1254 (+49%), WARN: 10, PROBLEMS: 0. Per topic: 7.1 172 -> 264, 7.2 170 -> 234, 7.3 151 -> 278, 7.4 171 -> 223, 7.5 179 -> 249.

## Gateway cost
About $0.73 from the script lines (run $0.35, rerun1 $0.18, recheck1 $0.21), plus the unreported cost of the one kimi NO JSON call.
