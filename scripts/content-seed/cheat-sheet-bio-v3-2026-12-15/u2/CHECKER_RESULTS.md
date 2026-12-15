# AP Biology Unit 2 (2.1 to 2.10): checker results

Checkers: openai/gpt-6.1-sol and moonshotai/kimi-k3.1-pro, run through `cheat-sheet-v3-tools/check_unit.py`. Raw output: `check_out/`. Claude arbitrated every finding against the sources (published fields, worked examples, 44 Unit 2 Reference entries, the CED excerpt).

## Controls (plants.json)
| Topic | Field | Plant | gpt-6.1-sol | kimi-k3.1-pro |
|---|---|---|---|---|
| 2.2 | answer_move | Cell B SA:V 1.5 : 1 changed to 2 : 1 (arithmetic slip) | caught | caught |
| 2.7 | core_idea | "more negative Ψ" changed to "less negative Ψ" (direction reversed; repointed after the 2.7 fix) | caught | caught |
| 2.8 | mechanism table | K⁺ row "outside → inside" changed to "inside → outside" | caught | caught |
| 2.10 | answer_move | circular/linear DNA swapped (bacterial vs nuclear) | caught | caught |

Both models caught all 4 plants. Kimi returned NO JSON on the clean batch 2.7 to 2.9 in the first run. It was rerun one topic per call (`rerun1 "2.7;2.8;2.9"`). No planted call failed, so no `kimi_plant_rerun/` was needed.

## Real defects found and fixed
- 2.2 core: "the better exchanger is the one with higher SA:V" was categorical. Now reads "Other things equal, ..." (the Reference says smaller cells "typically" exchange more efficiently). gpt.
- 2.3 mechanism table: said polar stretches always sit at a surface. Now scoped to "For a protein spanning the bilayer, its exposed stretches typically sit". The core bullet "each part sits where its polarity is stable" was too absolute because buried protein regions exist. It now covers membrane-exposed regions only. gpt (two rounds).
- 2.5: gradient direction was given as concentration only. Ions follow the electrochemical gradient, and the 2.8 EK names electrochemical gradients. Core, the table intro, the row labels and step 1 now say "concentration (electrochemical for ions)". The table column "Direct energy input" is now "Energy needed", because coupling to another ion's gradient is not direct ATP use. gpt (two rounds).
- 2.6 step 2: now "down the gradient (concentration; water potential for water; electrochemical for ions)". gpt.
- 2.7: "toward the more negative Ψ, which is toward higher solute concentration" needed the equal-pressure condition. Now "with equal pressure potentials, that is toward higher solute concentration". The Weak explanation now reasons from Ψ and no longer from solute alone. The Link no longer says solute "decides" water movement; it now says it "helps set" it. Both models flagged this.
- 2.9 step 2: required a "condition different from the cytosol", which does not fit a surface-area case. It now reads "keeps a condition different from the cytosol, or adds membrane surface". Kimi.

## Suggestions
- Applied: 2.10 Full credit no longer says the outer mitochondrial membrane came from the host vesicle; it now says "a double membrane fits a prokaryote engulfed by a host cell" (gpt: the assignment is a traditional simplification). 2.3 lead-in wording (Kimi).
- Left: 2.5 table "none" to "no direct metabolic energy input" (gpt, recheck3). The field is at 360/360 and the intro line already carries the ion qualification.

## Own strict read (after the first check, before the rechecks)
- 2.7 table: "Higher temperature T → Ψs more negative" holds only with solute present. Now reads "(solute present)".
- 2.9 core: "multiply the surface" was overstated. Now reads "add surface".
- 2.1 Full credit: "make the enzyme into the ER lumen" was awkward. Now reads "make the enzyme, which enters the ER lumen".
- Recomputed: 2.2: A SA = 6 × 2² = 24 μm², V = 8 μm³, ratio 3 : 1; B SA = 96 μm², V = 64 μm³, ratio 1.5 : 1; doubling the side gives SA ×4, V ×8, ratio ×½; cube SA:V = 6/s. 2.7: Ψ = 0 + (−0.5) = −0.5 MPa < −0.2 MPa, so water enters the cell. 2.8: 3 Na⁺ out, 2 K⁺ in, net one positive charge out per cycle. All published arithmetic is correct.

## Checker comments about sources (reported, not edited)
- 2.1 wsu lists "nucleus" as an endomembrane component. The CED and the Reference say the nuclear envelope (gpt).
- 2.3 Reference "Orientation of embedded protein regions" says hydrophilic regions are "inside the protein or exposed to the cytosol". Read as a general rule this is too narrow, because they can also face the extracellular fluid. The worked example itself puts them on both sides (Kimi).
- 2.5 and 2.6 published fields ("always moves a substance from high to low concentration") and the Facilitated diffusion Reference entry use concentration only. For ions the relevant gradient is electrochemical (both models).
- 2.7 am and the Reference entry "Direction of osmosis" equate lower Ψ with higher solute concentration and do not state the equal-pressure condition (both models).
- 2.10 core and the worked strong answer assign the outer membrane to the host vesicle, which is a simplification (gpt).

## Final status per topic (final text)
| Topic | gpt-6.1-sol | kimi-k3.1-pro | Last check |
|---|---|---|---|
| 2.1 | clean | clean | recheck1 |
| 2.2 | clean | clean | recheck1 |
| 2.3 | clean | clean (source suggestion only) | recheck2 |
| 2.4 | clean | clean | run (unchanged since) |
| 2.5 | pass (one style suggestion, left) | clean | recheck3 |
| 2.6 | pass (source suggestion only) | pass (source suggestion only) | recheck1 |
| 2.7 | pass (source suggestion only) | clean | recheck1 |
| 2.8 | clean | clean | run / rerun1 (unchanged since) |
| 2.9 | clean | clean | recheck1 |
| 2.10 | clean | clean | recheck1 |

Every final text was rechecked by both models. Two edits had no recheck: the 2.7 table "(solute present)" and the 2.9 "add surface" wording. Both were made before recheck1, so recheck1 covered them.

## What the checkers cannot show
They treat the sources as true. A claim that is wrong in a published field and repeated in a draft would pass unless the model knows the biology. Derived facts (NEW items) were judged on standard biology only. The excerpt is a paraphrase of the CED, not the CED text.

## WARN lines and totals
validate.py: WARN 0, PROBLEMS 0. Words 2039 → 2196 (+8%). The old total includes the retired `qt`.

## Gateway cost
About $1.99 summed from the script lines. The one NO JSON call did not print a cost, so it is not included.

## Parent pass (2026-12-15)
An independent gpt-6.1-sol pass (`parent1`) over 2.1-2.10 found one draft defect, and the parent applied one suggestion:
- **2.8:** Know and step 2 treated every pump as ATP-driven (the CED says metabolic energy, e.g. ATP). Now "ATP-driven pump such as Na⁺/K⁺" and "For an ATP-driven pump".
- **2.2 (suggestion applied):** microvilli and cristae enlarge different membranes; the bullet now says so.
- Rechecks: 2.2 and 2.8 clean on both models (`parentfix1`). Other items were source notes (nuclear envelope, concentration-only gradient, osmosis condition, ions need channel proteins). Final words 2039 -> 2206 (+8%).
