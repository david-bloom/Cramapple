# AP Calculus BC Unit 3 (3.1 to 3.6): Cheat Sheet v3 checker results (2026-12-15)

Reuse folder: Learn text starts from the AB v3 drafts (`ab_reused_seed.json`); Weak and Full credit are rebuilt from BC's own published worked examples (`source_snapshot.json`). The AB `hook` field ("Times the derivative of what's inside", on all six AB topics) is dropped: BC has no published hooks. BC has no Reference entries for this unit.

Checkers: openai/gpt-6.1-sol and moonshotai/kimi-k3.1-pro, clean and planted copies, 3 topics per call (`check_out/`).

## Controls (plants.json)
| Topic | Field | Plant | gpt-6.1-sol | kimi-k3.1-pro |
|---|---|---|---|---|
| 3.2 | answer_move | sign flipped: dy/dx = (x − 2)/y | caught | caught |
| 3.4 | mechanism table | arccos sign given as + | caught | caught |
| 3.6 | answer_move | wrong derivative: s″(t) = 6t² − 12 | caught | caught |

Both models caught all three plants. kimi returned NO JSON on run_clean_0 (3.1 to 3.3); those topics were covered by kimi in recheck1.

## Real defects found by checkers, and fixes
- 3.1 Link and 3.2 Know/step 1 (gpt): "every differentiated y-term picks up dy/dx" is too broad for mixed terms (d/dx (xy) = y + x·dy/dx). Reworded: "each derivative of y gives a dy/dx factor (product rule for x·y)"; the Link now says "differentiating any expression in y, such as y³, gives a dy/dx factor".
- 3.2 step 3 (gpt): the CED excerpt requires stating which root meets a stated domain restriction. Step 3 now ends "state which points meet any stated restriction". (The BC example has no restriction; both points stand.)
- 3.6 Link (gpt): the parametric d²y/dx² formula needs dx/dt ≠ 0. Added.
- 3.5 Weak (gpt, then kimi, in opposite directions): gpt objected that the product split (3x + 1)·(3x + 1)⁴ is valid, so the Weak line could not call it simply wrong; a version tied to step 2 was then flagged by kimi as changing the source's diagnosis (structure choice, step 1). Final: step 1 is missed (the outer structure is a power of one expression, so its rule is the chain rule), and the split is described as an unfinished detour that would still need the chain rule, with no derivative given. recheck3: both pass.

## Suggestions
- 3.3 (gpt): "they coincide only when f(a) = a" could be read as being about derivative values. Applied: "the inputs b and a coincide only when f(a) = a".
- 3.2, 3.3, 3.5: other suggestions were about SOURCE fields (below). No draft change.

## Own strict read
Final read of all six topics: every derivative and number recomputed (2 sin x·cos x; dy/dx = (2 − x)/y, x² − 4x = 0 giving x = 0, 4 with numerator ±2 ≠ 0; 1/5; 3/(1 + 9x²); 15(3x + 1)⁴; s″(2) = 0, s′(2) = −3). Over-cap 3.2 Know (366 chars after the fix) shortened to fit. No Reference pointers, no exam statistics, Links in BC scope (3.2, 3.4, 3.6, 4.4, 4.5, 5.6, 6.8, 9.2).

## Source problems (published BC fields; not edited)
- 3.5 core, wsu, cpl and worked weak answer: treat the product rule on (3x + 1)·(3x + 1)⁴ as invalid ("not a product of two separate factors"). That split is valid if the chain rule is also used on the 4th power; the chain rule is the direct route, not the only one.
- 3.3 hp/am: "never 1/f′(a)" is too absolute; when f(a) = a, b = a.
- 3.2 core/wsu: the numerator/denominator tangent rules omit the condition that the other part is nonzero. The draft keeps that condition.
- 3.2 core and pb cite "the Chief Reader Report" as the authority; the draft keeps no reader-report claims.

## Final status per topic
| Topic | Status |
|---|---|
| 3.4 | clean on both models in the run round; unchanged since |
| 3.1, 3.2, 3.3, 3.6 | changed; recheck1: both pass |
| 3.5 | changed twice; recheck3: both pass |

No final text is unchecked.

## What the checkers cannot show
Sources are treated as truth; derived facts (the table rows in 3.1, 3.2, 3.4 and 3.5, the arcsec form carried from AB, Link facts) are judged only as standard calculus. Nothing has been rendered or read by a human.

## WARN lines left (2)
- 3.1 (core, mechanism): e^(x²), a complicated exponent (accepted).

## Word totals (validate.py)
TOTAL words 1444 -> 1248 (−14%). WARN: 2. PROBLEMS: 0.

## Gateway cost (from the script lines)
Run: gpt $0.088, kimi $0.321. Rechecks: gpt $0.062, kimi $0.332. Total about $0.80.

## Parent pass (parent1, gpt-6.1-sol over all topics) and fixes
- 3.5 defect: Weak implied the product rule on (3x + 1)(3x + 1)⁴ is invalid. Now: a product split can work, but only if (3x + 1)⁴ is then differentiated by the chain rule; this answer stops with no derivative. parentfix1 "3.5": clean on kimi-k3.1-pro; pass on gpt-6.1-sol (source note).
