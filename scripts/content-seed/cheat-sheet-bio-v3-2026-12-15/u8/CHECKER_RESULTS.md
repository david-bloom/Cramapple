# AP Biology Unit 8 (8.1 to 8.7): checker results

Checkers: openai/gpt-6.1-sol and moonshotai/kimi-k3.1-pro, through `check_unit.py`. Batches in the full run: 8.1-8.3, 8.4-8.6, 8.7. No model returned NO JSON or ERROR, so no kimi plant rerun folder was needed.

## Controls (plants)
| Topic | Field | Planted defect | gpt-6.1-sol | kimi-k3.1-pro |
| 8.3 | core_idea | dN/dt = B − D changed to B + D | caught | caught |
| 8.4 | answer_move | 0.2 × 900 × (100 ÷ 1,000) = 18 changed to 162 | caught | caught |
| 8.5 | mechanism table | Commensalism + / 0 changed to + / − | caught | caught |
| 8.6 | core_idea | "less resilient" changed to "more resilient" | caught | caught |

Both models caught all four plants. Batch 3 (8.7) carried no plant, so its first clean pass has no control; 8.7 was later rechecked four times and both models engaged with it in detail (gpt flagged real hedging gaps), so that pass is credible but not formally controlled.

## Real defects found and fixed
All are "stated more absolutely than biology allows" (the brief's first defect pattern), none a wrong fact:
- 8.1 (both models): step 3 and Link implied that any response that raises survival is heritable and raises reproduction. Fixed: "if it raises reproductive success, selection can favor heritable variation in the response"; Full credit and Link reworded to match.
- 8.3 (gpt): table mapped "increase rises with N" straight to "exponential, resources unlimited"; now "at a constant per capita rate ... consistent with exponential". Step 2 used B − D with no closed-population condition; now adds immigration and subtracts emigration for an open population, and the Full credit states the culture is closed. Recheck: S-curve row now "consistent with logistic", Link rephrased as what the logistic model represents.
- 8.4 (kimi): Full credit (2) said "as N rises, growth slows", false for total dN/dt below K/2 (and inconsistent with the K/2 row). Fixed to per capita births, deaths and growth rate; step 2 changed to match.
- 8.5 (gpt): Full credit (3) claimed a change in species composition the scenario did not show. Now: the herbivore population rose and plant foliage fell, across two lower trophic levels.
- 8.6 (gpt): Link said invasives and human activity remove keystone species, unconditionally. Now "can", and geological and weather events are added (CED LO 8.7.D).
- 8.7 (gpt, over four rounds): table rows hedged ("may fall", "low O₂ can kill fish"); "runoff" restored to "nutrient runoff"; biomagnification row now names a persistent, poorly excreted toxin passed on by feeding (not just any toxin); the invasive row is labelled "Invasive competitor" because invaders can also act by predation or disease; the Full-credit scenario now states that algae are limited, the fish relies on the native snail, and the data show the invader rising and the native falling, and step (3) is conditional ("if a native species is lost locally, diversity drops"). Link hedged ("can let some individuals survive").

My own final read also changed the 8.2 Link ("respiration releases much of the heat lost", not "respiration's heat is the energy lost"), rechecked clean.

## Suggestions and source concerns raised by checkers
- gpt (8.2, twice): the CED excerpt's "chemosynthesis (anaerobic)" (EK 8.2.D.1 paraphrase) implies chemosynthesis is always anaerobic; standard biology says not. The draft does not carry the restriction. Source-excerpt concern, reported, not a draft change.
- gpt (8.4): the CED excerpt's "density-dependent/independent limits produce logistic growth" overgeneralizes (logistic growth models density-dependent regulation). The draft states the equation and classifies the factors without that claim. Source-excerpt concern, reported.

## Checker mistakes rejected
None. Every defect finding was applied, as each was a faithful hedge at low cost.

## Final status per topic
| Topic | Final check | Status |
| 8.1 | recheck1 | clean, both models |
| 8.2 | recheck5 (after the Link edit) | clean, both (one source suggestion) |
| 8.3 | recheck2 | clean, both |
| 8.4 | recheck1 | clean, both (one source suggestion) |
| 8.5 | recheck1 | clean, both |
| 8.6 | recheck1 | clean, both |
| 8.7 | recheck4 | clean, both |

No topic was edited after its last check.

## What the checkers cannot show
Sources are treated as truth; the CED excerpt is a paraphrase (fact pack section 10), and two of its lines look loose (above). Every Unit 8 worked example and practice_bridge is a placeholder, so all Score cards are built from the CED excerpt and the published core, steps and point-loss lines, on labelled illustrative scenarios and numbers; the checkers judged those as biology only. Standard-biology additions (see the NEW list in the parent report) were judged on the subject, not against a source.

## WARN lines and word totals
No WARN lines (rₘₐₓ is written in Unicode subscripts, so there is no underscore WARN). validate.py: TOTAL words 886 -> 1862 (+110%), PROBLEMS: 0. The growth comes from replacing placeholder Score text with concrete model answers.

## Cost
Gateway cost from the script lines: about $1.44 in total (full run $0.79, rechecks $0.64). Kimi made up about 85% of it ($1.22). This is above the brief's guideline of about $0.10 per topic.

## Parent pass (2026-12-15)
An independent gpt-6.1-sol pass (`parent1`) over 8.1-8.7 found one draft defect:
- **8.2 Full credit:** stated the rabbit and fox declines as inevitable. Now "if food becomes limiting and other factors stay the same, the rabbit population is expected to decline, and then the fox population."
- Recheck: clean on both models (`parentfix1`). Parent recomputed 8.3 (75 − 25 = 50/day; 0.1/day; 100/day) and 8.4 (50/yr, 18/yr). Final words 886 -> 1872 (+111%).
