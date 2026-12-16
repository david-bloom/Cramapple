# Checker results: AP Physics 2, Unit 15 (15.1 to 15.8)

Models: openai/gpt-6.1-sol and moonshotai/kimi-k3.1-pro. Rounds: `run` (clean and planted copies, 3 topics per call), `recheck1` (all 8 topics, batches 15.1-15.3; 15.4-15.6; 15.7; 15.8), `recheck2` (15.5; 15.7).

## Controls (plants.json)
| Topic | Field | Plant | GPT | Kimi |
|---|---|---|---|---|
| 15.4 | wsu table | P multiplier for T × 2 written as 8 instead of 16 (wrong exponent) | caught | caught |
| 15.8 | wsu table | β⁺ change in Z written +1 instead of −1 (sign flip) | caught | caught |
| 15.5 | wsu table | higher intensity gives "larger K_max" instead of "same K_max" | caught | caught |
| 15.6 | core_idea | Compton shift with (1 + cos θ) instead of (1 − cos θ) | caught | caught |

Both models caught all four. The 15.8 plant was repointed after the run, when the 15.8 table gained an "Inside the nucleus" column; the planted defect (β⁺ ΔZ = +1) is unchanged. Kimi's `run_plant_0` (15.1 to 15.3, no plants) and `run_clean_2` (15.7, 15.8) returned no JSON; both were covered by `recheck1`, which returned JSON for every batch.

## Real defects found and fixed
- 15.1 core: "energy and momentum take only discrete values" in a bound system. The CED excerpt says "energy/momentum", but linear momentum of a bound state is not discrete in general (GPT). Now energy only, matching the published wsu ("discrete allowed states").
- 15.2 core: kq₁q₂/r² equated to mv²/r is negative for an electron and a nucleus (GPT). Now k|q₁q₂|/r².
- 15.3 core: exact-match rule stated without "between two bound states"; photoionization absorbs photons above the ionization energy (both models; the published wsu asks to distinguish bound-to-bound from ionization). Qualified. "Levels are negative in eV" became "Bound levels are negative in eV".
- 15.3 Link: "toward the violet end" implied every line is visible (GPT). Now "toward the violet and ultraviolet end".
- 15.4 core: emission at the same rate needs "in equilibrium at constant temperature", as the CED says (GPT, and Kimi on the planted copy). Restored.
- 15.5 wsu and step 3: the intensity row and step needed "at the same f" (GPT). Added. Also (recheck suggestion, cheap) "Stopping potential (magnitude)".
- 15.6 core: the shift formula and the momentum statement in the Full-credit answer assume a free electron initially at rest; "lower energy, longer λ" fails at θ = 0° (GPT). Added "(at rest)" and "(θ > 0°)".
- 15.7 Link (recheck1, both models): "each change A and Z" is false for γ. Now "each have a fixed effect on A and Z (γ changes neither)".
- 15.8 core: "Not tested: specific isotopes' decay paths or half-lives; ... the weak force" broadened the CED exclusion (both models). Now "Not expected: memorizing specific isotopes' decays or half-lives" and "Not included: neutron emission, electron capture, neutrino types, ν versus ν̄ traits, explaining or applying the weak force". To fit the cap, the β⁻ and β⁺ nucleon changes moved from core into the wsu table ("Inside the nucleus" column).

## Own strict read (before recheck1)
- 15.1 core: "Light acts as a wave or as photons" changed to "can be modelled as", as the CED words it.
- Checked every number: 1.9 eV; 1240/1.9 = 652.6 ≈ 650 nm; 2⁴ = 16, 3⁴ = 81; 1000/500 = 2; 18/6 = 3, (1/2)³ = 1/8, λt = (ln2/6)(18) = 3 ln2; Compton table 1 − cos θ = 0, 1, 2; decay table ΔA, ΔZ for α, β⁻, β⁺, γ.

## Suggestions left
- GPT (recheck1) asked for the full verbatim boundary statements in 15.2, 15.3, 15.5 and 15.6. The drafts keep the exact scope in shorter words (each was judged accurate by GPT); full quotes do not fit the 360-character Know cap.
- GPT (run) asked that the CED excerpt's 15.1 "energy/momentum values are discrete" and 15.2 "F_e = kq₁q₂/r²" be qualified. These are fact-pack wording, not published fields; noted here, not edited.

## Checker mistakes rejected
None needed rejecting; every defect finding above was accepted on the physics.

## Final status per topic
All eight topics: rechecked clean by both models on the final text (15.1, 15.2, 15.3, 15.4, 15.6, 15.8 in recheck1 with suggestions only; 15.5 and 15.7 in recheck2 with no findings). No text changed after its last check.

## What the checkers cannot show
The sources (published fields, worked examples, the fact-pack CED excerpt) are treated as truth; derived or standard facts (hc = 1240 eV·nm, p = mv, eΔV_stop = K_max, electron at rest in Compton, the decay table) are judged as physics only. Unit 15's excerpt is cut at 16,000 characters (the functional-dependence and scientific-notation conventions); the subject note carries them.

## WARN lines left (12, all accepted)
Underscore subscripts with no reliable Unicode form, per the brief: λ_max (15.4: core, wsu, steps, Weak, Full credit), K_max and ΔV_stop (15.5: core, wsu, steps), and the exponent e^(−λt) in N = N₀e^(−λt) (15.7: core, wsu, steps, Full credit).

## Word totals (validate.py)
TOTAL words 1141 -> 1792 (+57%), WARN 12, PROBLEMS 0. Know caps: every field within 360/360/320.

## Gateway cost (from the script lines)
run: GPT 0.145, Kimi 0.553 (two Kimi calls returned no JSON and printed no cost); recheck1: GPT 0.088, Kimi 0.347; recheck2: GPT 0.029, Kimi 0.109. Total about $1.27.
