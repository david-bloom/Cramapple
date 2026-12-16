# AP Physics C: E&M Unit 10 (10.1 to 10.4): checker results (2026-12-16)

Checkers: openai/gpt-6.1-sol and moonshotai/kimi-k3.1-pro, clean and planted copies, then clean rechecks of every changed topic. Raw output: `check_out/`.

## Controls (plants.json)
| Topic | Field | Plant | gpt-6.1-sol | kimi-k3.1-pro |
| --- | --- | --- | --- | --- |
| 10.1 | steps | field inside "zero everywhere except near the most sharply curved region" | caught | caught |
| 10.2 | mechanism | Q_A/Q_B = R_B/R_A (inverted ratio) | caught | caught |
| 10.3 | mechanism table | coaxial field λ/(2πε₀r²) (wrong power of r) | caught | caught |
| 10.4 | mechanism table | disconnected ΔV = κΔV₀ instead of ΔV₀/κ | caught | caught |

Both models caught all four plants, so both clean passes are informative for every topic.

## Real defects found and fixed
1. 10.1 Know (gpt): "excess charge sits on the outer surface" ignored charged cavities. Now "sits on its surface" (matches the Reference entry).
2. 10.1 Know (gpt): curvature rule stated as universal. Now scoped to an "isolated irregular conductor", as in the worked example.
3. 10.3 Know (gpt): the boundary statement was paraphrased and dropped "and description". Now quoted verbatim from the CED.
4. 10.3 Know and mechanism (gpt): parallel-plate and coaxial results lacked the edge/end-effects idealization; ΔV sign convention undefined. Added "edges ignored", "edge and end effects ignored", and "the magnitude ΔV = ∫ from R₁ to R₂ of E dr".
5. 10.4 Know (gpt): "the field inside is reduced" is false for a connected capacitor (ΔV and d fixed, E unchanged). Now "for the same free charge the field inside is smaller".
6. 10.2 mechanism (gpt, recheck1): my own-read addition (σ ∝ 1/R) and the charge comparison needed magnitudes for negative totals. Now "more charge (in magnitude)" and "the larger |σ|".

## Own strict read
- 10.2 mechanism: the second bullet ("conservation alone leaves the split undetermined; the two together fix both") restated step 3; replaced by the σ = Q/(4πR²) ∝ 1/R consequence linking 10.2 to 10.1 (NEW, derived).
- Checked every number: 10.2 1.5 nC and 4.5 nC; 10.3 4.17 × 10⁻¹¹ F (weak), 4.17 × 10⁻¹¹/1.386 = 3.01 × 10⁻¹¹ F; 10.4 0.5 nF, 2 nF, 2 V, 4 × 10⁻⁹ J against 1.6 × 10⁻⁸ J, weak 6.4 × 10⁻⁸ J. All agree with the published examples.
- Dropped from sources, not carried: 10.1 lightning rod / Faraday-cage "same mechanism" link; 10.3 "single most costly documented error"; 10.3 strong's general "parallel-plate formula overestimates ... for this converging-field geometry"; 10.3 hp "earns no credit"; 10.2 wsu "the most common way this topic loses points"; the Unit 10 `am` boilerplate; all `practice_bridge` habit lines (replaced by real Links).

## Suggestions
- Left: 10.4 (gpt) show κ = ε/ε₀ and κ = E₀/E in Know. They are Reference entries for 10.4; repeating them in Know would be the same job (guidelines section 8).
- Source notes (gpt, kimi): 10.1 source conflates sharp-point charge concentration with Faraday-cage shielding; 10.3 source over-generalizes the overestimate; 10.4 source/Reference κ = E₀/E needs "at the same free charge". Reported as source defects; the drafts avoid them.

## Checker mistakes rejected
None.

## Final status per topic
| Topic | Final text rechecked clean by both models |
| --- | --- |
| 10.1 | yes (recheck1: gpt pass; kimi pass with a source-only suggestion) |
| 10.2 | yes (recheck2: both pass) |
| 10.3 | yes (recheck1: both pass) |
| 10.4 | yes (recheck1: kimi pass; gpt pass with the κ-relations suggestion, left) |

## What the checkers cannot show
Sources (published fields, worked examples, CED excerpt) are treated as truth; derived or standard facts (the conductor-equilibrium "why" rows, σ ∝ 1/R for connected spheres, the spherical-capacitor ΔV, the connected-capacitor column in 10.4) are judged on physics only.

## WARN lines left
Six "^ or _ notation" WARNs: Q_A, Q_B, R_A, R_B (10.2) and U_C (10.3 Link, 10.4 table and steps). Unicode has no reliable subscript A, B or C; accepted per the subject notes.

## Word totals (validate.py)
10.1 296 → 283; 10.2 274 → 222; 10.3 266 → 236; 10.4 295 → 265; TOTAL 1131 → 1006 (−11%). WARN: 6, PROBLEMS: 0.

## Gateway cost
run 0.483 + recheck1 0.367 + recheck2 0.094 ≈ $0.94.
