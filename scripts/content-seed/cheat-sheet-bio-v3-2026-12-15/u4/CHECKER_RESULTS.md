# AP Biology Unit 4 (4.1 to 4.6): checker results, 2026-12-15

Models: openai/gpt-6.1-sol and moonshotai/kimi-k3.1-pro, via `check_unit.py`. Raw output is in `check_out/`.

## Controls (plants.json)
| Topic | Field | Planted defect | gpt-6.1-sol | kimi-k3.1-pro |
| 4.2 | answer_move | the peptide called "hydrophobic" (it is hydrophilic) | caught | caught |
| 4.4 | mechanism table | "opposes it → returns toward set point" labelled positive feedback | caught | caught |
| 4.5 | mechanism table | unreplicated DNA labelled G2 instead of G1/G0 (repointed after the row was reworded) | caught | caught |
| 4.6 | core_idea | exclusion broadened from "specific cyclin-CDK pairs" to "cyclin-CDK interactions" | caught | caught |

Both models caught all four plants. Kimi's planted calls returned JSON, so no `kimi_plant_rerun/` was needed. Kimi returned NO JSON on two clean calls (run_clean_0 for 4.1 to 4.3, recheck1_clean_1 for 4.4 to 4.6). Later rechecks covered both sets of topics.

## Real defects found by checkers, and fixes
- 4.3 mechanism table and step 2 (gpt; kimi in the planted pass): the locked-on/locked-off predictions hold only for a chain where each step activates the next, and a change need not lock a component fully on or off. Fix: the intro now reads "If each step activates the next (an inhibitory link flips the result)". Step 2 now asks how the activity changes (locked active, locked inactive, reduced). Step 3 traces whether each link activates or inhibits. Full credit (1) now states "each step activating the next".
- 4.1 (gpt, planted pass): the table tied long-distance signaling to the bloodstream only. Fix: "Long-distance (e.g. endocrine)" with "e.g. a hormone carried in the bloodstream". Step 2 now says "long-distance transport (e.g. the bloodstream)".
- 4.2 (gpt): the hydrophobic row generalized the steroid's direct effect on gene expression to every hydrophobic ligand. Fix: the header is now "Typical receptor", and the cell reads "for a steroid, ...". Recheck 1 (gpt): Full credit (3) assigned stages only to the peptide pathway. Fix: it now gives the steroid's reception (binding the intracellular receptor) and response (changed gene expression).
- 4.3 Link (gpt, recheck 1): it claimed checkpoint failure and growth signaling were categorically separate routes to a definite outcome. Fix: "4.6 shows another route to uncontrolled division: disrupted cell-cycle regulation, such as a failed checkpoint, can lead to cancer."
- 4.4 Link (gpt): it said "the response is a signal". Fix: "insulin and oxytocin are signals that act only on target cells with matching receptors".
- 4.5 Weak and Full credit (gpt): "intact envelope and no spindle rule out every later stage" overlooked telophase, where the envelope reforms. Fix: the evidence now says "no spindle yet formed", and the reasoning says mitosis "has not begun". Recheck 2 and 3 (gpt): the core listed cytokinesis as a stage of mitosis, then implied it strictly follows mitosis. Fix: "telophase (nuclei reform), often overlapping cytokinesis (cytoplasm divides)". G0 moved into the table row to stay within the cap.
- 4.6 mechanism table (gpt): "damaged DNA is not passed on" and "is copied and passed on" were stated absolutely. Fix: "helps keep damaged DNA from being passed on" and "can be copied and passed to daughter cells".

## Suggestions left
- 4.5 (gpt suggestion): centrosome duplication starts in S phase and finishes by the end of G2. The CED excerpt and the published fields place centrosome replication in G2, and the draft follows them. This is flagged for the owner, not changed.
- 4.6 (both models, suggestion): the source worked answer says cyclin-CDK activity detects DNA damage. This is a source defect (see below). The draft already avoids it.

## Checker mistakes rejected
None. Every defect finding was either fixed or was an over-hedging request that was cheap and faithful to apply.

## Own independent read (final text)
I read all six topics top to bottom. The only change was spelling in 4.1 ("neighbouring" → "neighboring"), rechecked clean (recheck5). There were no other findings.

## Final status per topic (both models clean on the final text)
| Topic | Final check |
| 4.1 | recheck5: gpt clean, kimi clean |
| 4.2 | recheck2: gpt clean, kimi clean |
| 4.3 | recheck2: gpt clean, kimi clean |
| 4.4 | recheck2: gpt clean, kimi clean |
| 4.5 | recheck4: gpt clean, kimi clean |
| 4.6 | recheck2: gpt and kimi pass, source suggestion only |

## What the checkers cannot show
The sources (published fields, worked examples, CED excerpt) are treated as truth. Derived or standard facts were judged on biology alone. The checkers do not test rendering or how a student reads the cards.

## WARN lines
None. Word totals from validate.py: 1207 → 1551 (+29%), PROBLEMS 0.

## Gateway cost
About $1.01 in total, summed from the printed per-call costs: gpt about $0.22, kimi about $0.80. NO JSON calls printed no cost.

## Parent pass (2026-12-15)
An independent gpt-6.1-sol pass (`parent1`) over 4.1-4.6 found no draft defects; its only note is the 4.6 worked example's "cyclin-CDK activity detects DNA damage" (a source defect the draft avoids). Final words 1207 -> 1551 (+29%).
