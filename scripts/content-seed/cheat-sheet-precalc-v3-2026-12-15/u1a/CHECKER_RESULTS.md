# Checker results: AP Precalculus u1a (topics 1.1 to 1.7), 2026-12-15

Checkers: openai/gpt-6.1-sol (GPT) and moonshotai/kimi-k3.1-pro (Kimi), through `check_unit.py`. Raw output is in `check_out/`. Claude arbitrated every finding against the sources.

## Controls (plants.json)
| Topic | Field | Plant | GPT | Kimi |
| --- | --- | --- | --- | --- |
| 1.2 | answer_move | 15/3 = 5 changed to 15/4 = 3.75 (arithmetic slip) | caught | caught |
| 1.4 | answer_move | degree-3 (cubic) changed to degree-2 (quadratic) | caught | caught |
| 1.5 | how_this_becomes_points | "With real coefficients" dropped from the conjugate step (dropped condition) | MISSED | MISSED |
| 1.6 | mechanism table | odd degree, aₙ < 0 row with both ends flipped | caught | caught |

Both models missed the 1.5 dropped condition. The condition is still stated in the 1.5 core_idea, which may be why both models let the step pass, but it means neither model's clean pass is trustworthy for a dropped hypothesis in a step line. Claude checked every condition in the 1.5 text by hand (real coefficients scopes the pairing, the even-count consequence and the odd-degree real zero).

Kimi returned NO JSON on the first clean call (1.1, 1.2, 1.3). That call was not planted, so no kimi_plant_rerun folder was needed; all three topics were later rechecked by Kimi on their final text (recheck1), clean.

## Real defects found and fixed
- 1.1 (GPT): Full credit (3) did not demonstrate step 3 as written. Step 3 now ends "open or closed endpoints are both acceptable", which the answer demonstrates.
- 1.2 (GPT, Kimi): the point-rate bullet dropped the reference entry's "if such values exist". Added.
- 1.2 (GPT): the Link presented signs and trends of sampled rates as conclusive. Reworded to "to describe increasing behavior and concavity".
- 1.3 (GPT, Kimi): the mechanism table turned a finite trend into an unconditional concavity conclusion. The intro now says what the rates "support" and that a firm concavity claim needs the pattern on all small-length intervals (the Reference entry's condition); column renamed "Supports".
- 1.4 (GPT): step 3 and the core bullet named "the degree" of the generating polynomial from finite data. Now "the least degree that fits the data".
- 1.4 (GPT, recheck1): constant outputs (first differences all 0) would read as degree 1. Core now says "constant outputs: degree 0"; table intro says "for nonconstant outputs".
- 1.4 (GPT): the Link's "constant ratio means exponential, not a polynomial" was too absolute. Now "a constant positive factor other than 1 supports an exponential model".

## Suggestions applied
- 1.2: step 1 says "two distinct inputs".
- 1.3: Link restated as a concave up/down switch (point of inflection) instead of "rate of change switches".
- 1.3: Full credit (3) names f(x) = x², so the conclusion is about the known model, not only the three sampled rates.

## Suggestions left
- 1.3 (GPT): add the linear/quadratic rate patterns to Know. Left: the Reference entry "Average rates of change for linear and quadratic functions" (codes 1.3, 1.13) carries them; repeating it in Know would be the same job.

## Checker findings rejected (documented disagreements)
- 1.2 core_idea, "The rate of change at a point can be approximated by average rates of change over small intervals containing it, if such values exist." GPT flagged this as a defect in run and recheck1, citing the no-instantaneous-rates subject note. Rejected: the sentence is the Production Reference entry for 1.2 ("Rate of change at a point") and CED 1.2 content. It uses no calculus notation or method, only average rates. The published 1.2 fields saying instantaneous rates are "outside this course" are the over-claim (reported as a source defect). Kimi passed this text. This is the only finding still open on final text.
- 1.3 title (GPT, defect): use the current CED title "Rates of Change in Linear and Quadratic Functions". Rejected for the draft: titles are the Production records and are not changed in this pass. Reported to the parent as a source note.
- 1.5 (Kimi, suggestion): the Reference entry "Non-real zeros come in conjugate pairs" omits the real-coefficient condition. Correct about the source; reported as a source defect. The draft states the condition.

## Final status per topic
| Topic | GPT on final text | Kimi on final text |
| --- | --- | --- |
| 1.1 | clean (recheck1) | clean (recheck1) |
| 1.2 | 1 defect flag, rejected with reasons above (recheck1) | clean (recheck1) |
| 1.3 | clean (recheck1) | clean (recheck1) |
| 1.4 | clean, source suggestion only (recheck2) | clean (recheck2) |
| 1.5 | clean (run) | clean, source suggestion only (run) |
| 1.6 | clean, Link suggestion "retain" (run) | clean (run) |
| 1.7 | clean, suggestion "no correction needed" (recheck1) | clean (recheck1) |

No topic was edited after its last check. Claude's own final read found nothing further to change.

## What the checkers cannot show
Sources (published fields, worked examples, Reference entries, the CED excerpt) are treated as true. Facts not in the sources were judged as standard precalculus only. The Unit 1 CED excerpt is thin (topic list, key formulas, the 1.1 exclusion), so content scope beyond it rests on the Reference entries.

## WARN lines and word totals
validate.py: WARN 0, PROBLEMS 0. TOTAL words 1562 -> 1436 (-8%).

## Gateway cost
About $0.96 in all (run $0.59, recheck1 $0.31, recheck2 $0.06). The Kimi NO JSON call reported no cost.

## Parent pass (2026-12-15)
An independent gpt-6.1-sol pass (`parent1`) over every topic found two draft defects, both fixed:
- **1.6 mechanism:** the four end-behavior patterns are false for a constant polynomial (degree 0 is even). The table intro now says "For a nonconstant polynomial (degree n ≥ 1)".
- **1.2 Know:** both models again objected to the rate-at-a-point line. A shortened version the parent tried dropped the "if such values exist" condition, and both models flagged that (`parentfix1`). The line is the 1.2 Reference entry's job, so it was removed; Know now reads "An average rate of change needs two inputs: it describes an interval [a, b], not a single point."
- Rechecks: 1.6 clean on both models (`parentfix1`); 1.2 clean on both models (`parentfix2`).

**The missed 1.5 plant, rerun.** Both models had missed the first-run 1.5 plant (a dropped "With real coefficients" in step 2, while Know still stated the condition). The parent reran on a copy (`plant_rerun_1_5/`, topics 1.5 and 1.6) with a plant in the 1.5 Know line ("holds for every polynomial") and one in 1.6: both models caught both. The parent also read 1.5 against its sources: correct.

Final word total: 1562 → 1423 (−9%).
