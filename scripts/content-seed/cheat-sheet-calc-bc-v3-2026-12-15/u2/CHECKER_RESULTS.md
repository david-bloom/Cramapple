# AP Calculus BC Unit 2 (2.1 to 2.10): Cheat Sheet v3 checker results (2026-12-15)

Reuse folder: Learn text starts from the AB v3 drafts (`ab_reused_seed.json`); Weak and Full credit are rebuilt from BC's own published worked examples (`source_snapshot.json`). BC has no Reference entries and no hooks for this unit; no AB hook was carried.

Checkers: openai/gpt-6.1-sol and moonshotai/kimi-k3.1-pro, clean and planted copies, 3 topics per call (`check_out/`).

## Controls (plants.json)
| Topic | Field | Plant | gpt-6.1-sol | kimi-k3.1-pro |
|---|---|---|---|---|
| 2.9 | answer_move | denominator left unsquared: (2·4 − 5·1)/2 = 3/2 | caught | caught |
| 2.10 | core_idea | sign dropped: d/dx csc x = csc x cot x | caught | caught |
| 2.4 | core_idea | converse error: "Not differentiable at a means not continuous at a" | caught | caught |

Both models caught all three plants. kimi returned NO JSON on run_clean_2 (2.7 to 2.9) and recheck1_clean_1 (2.8, 2.9); those topics were rerun (recheck2, one topic per call) and are covered.

## Real defects found by checkers, and fixes
- 2.3 (gpt): "not the exact derivative" overclaims; an estimate can coincide with the exact value. Fixed in Know and Full credit: "the table alone does not give the exact derivative".
- 2.7 (gpt): "eˣ is its own derivative only when the exponent is x itself" is false (e^(x + 1)). Rewritten: "For e^(g(x)), the derivative keeps e^(g(x)) and multiplies it by g′(x)". The published BC core has the same overstatement (source problem below).
- 2.8 (gpt, overlap): Know and step 2 both said "write the structure line before any number". Know now states the rule only: (uv)′ = u′v + uv′, with the at-x = a form.

## Suggestions
- 2.4, 2.5, 2.6, 2.8, 2.9, 2.10: suggestion-level findings were about the SOURCE fields (listed below) or confirmations of standard-calculus additions. No draft change.

## Own strict read (fixes before recheck)
- 2.6 Know: the parentheses bullet first reused the Full-credit example (4t − 4)eᵗ, the same claim in the same situation; changed to a different example, (2x + 1)·cos x.
- 2.8 Weak: "keeps one of its two terms" sharpened to "keeps only one".
- Final read of all ten topics: every number recomputed (60 mph; 30/4 = 7.5; 36/6 = 6; −5 + 8 = 3; (8 − 5)/4 = 3/4 and (5 − 8)/4 = −3/4; table derivatives in 2.5, 2.7, 2.10). No Link points out of scope. No Reference pointers. No exam statistics.

## Source problems (published BC fields; not edited)
- 2.6 worked question: the student's expression is written "2t − 4 times e^t", but d/dt (2t² − 4t) = 4t − 4, and the strong answer itself uses 4t − 4. Corrected value: 4t − 4·eᵗ + (2t² − 4t)eᵗ. Both models confirmed. The draft uses 4t − 4.
- 2.6 and 2.7 topic fit: the published 2.6 example needs the product rule (2.8), and all 2.7 BC fields and its worked example (e^(x²)) are about the chain rule (3.1), not the four basic derivatives. The draft keeps the AB Learn text for the topic's own content and adds one Know line plus steps that cover the example.
- 2.7 core: "e^x is its own derivative only when x itself is the variable" is too absolute (e^(x + c) is its own derivative).
- 2.8 core: "the product rule's two terms are scored as two separate, independent points" conflates terms with points; the CED excerpt separates the structure (setup) point from the value point. The draft uses setup versus value.
- 2.3 core: "distant points produce a worse estimate" is too absolute (generally, not always). 2.4 am: ruling out corners, cusps and vertical tangents does not by itself guarantee differentiability. 2.5 core/wsu: rewriting as a power is a reliable method, not a mathematical prerequisite. 2.10 wsu: "positive/negative derivatives" for sec and csc means the formulas' leading sign, not the values' sign.

## Final status per topic
| Topic | Status |
|---|---|
| 2.1, 2.2, 2.4, 2.5, 2.10 | clean on both models in the run round (suggestions about sources only); unchanged since |
| 2.3, 2.6, 2.7 | changed; recheck1: both pass |
| 2.9 | gpt pass in run; kimi pass in recheck2 (its run call returned NO JSON); unchanged |
| 2.8 | changed; recheck3: both pass |

No final text is unchecked.

## What the checkers cannot show
Sources are treated as truth; derived facts (graph checks in 2.7, quotient-rule derivations in 2.10, the u = v = x test in 2.8, Link facts) are judged only as standard calculus. Nothing has been rendered or read by a human.

## WARN lines left (6)
- 2.5 (core, mechanism, Link): fractional exponents x^(1/2), x^(−1/2), (x² + 1)^(1/2); Unicode superscript fractions do not read cleanly (accepted).
- 2.7 (core, Weak, Full credit): e^(x²) and e^(g(x)), complicated exponents (accepted).

## Word totals (validate.py)
TOTAL words 2182 -> 2096 (−4%). WARN: 6. PROBLEMS: 0.

## Gateway cost (from the script lines)
Run: gpt $0.160, kimi $0.648. Rechecks: gpt $0.056, kimi $0.302. Total about $1.17 (NO JSON calls report no cost).

## Parent pass (parent1, gpt-6.1-sol over all topics)
- No defects in the draft text; source-only suggestions.
