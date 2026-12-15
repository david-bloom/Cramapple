# AP Calculus AB Unit 2 (2.1 to 2.10): Cheat Sheet v3 checker results (2026-12-14)

Checkers: openai/gpt-6.1-sol and moonshotai/kimi-k3.1-pro, clean and planted copies, 3 topics per call (`check_out/`).

## Controls (plants.json)
| Topic | Field | Plant | gpt-6.1-sol | kimi-k3.1-pro |
|---|---|---|---|---|
| 2.9 | answer_move | denominator left unsquared: (6·3 − 2·1)/3 = 16/3 | caught | caught |
| 2.5 | mechanism table | d/dx x^(−1/2) given as −(1/2)x^(1/2) (wrong exponent) | caught | caught |
| 2.4 | core_idea | converse error: "Not differentiable at a means not continuous at a" | caught | caught |
| 2.1 | practice_bridge | MVT hypothesis "differentiable on (a, b)" dropped | caught | caught |

Both models caught all four plants, so neither clean pass is known to be blind in these areas (theorem hypotheses, exponents, arithmetic, logical direction).

## Real defects found by checkers, and fixes
- 2.2 Weak (gpt): "the notation point is lost" asserted a fixed rubric outcome; source says renaming "can cost the point". Fixed to "can cost the notation point"; core_idea hedged the same way.
- 2.5 core_idea (gpt): "only after each term is written as c·xⁿ" made the rewrite a mathematical prerequisite. Fixed: rewriting "makes it apply reliably".
- 2.8 steps (gpt): three-decimal instruction stated as a general requirement. Fixed: "if a calculator value is required, give three places after the decimal point" (CED convention). core_idea hedged: structure missing "can lose" the structure point.

## Suggestions
- 2.8 (gpt, both rounds): a separate structure point is not universal in every rubric. Left: the CED excerpt states plainly that failing to present the product-rule structure costs the point, and calls setup and value separate line items. core_idea already says "can lose"; the Weak line keeps the CED's own wording for this example. Documented disagreement, suggestion-level only; gpt verdict was pass.
- 2.1, 2.3, 2.5, 2.6 suggestions were all about the SOURCE fields (see source problems); the drafts already avoid them. No change.

## Own strict read (fixes made before the recheck)
- 2.3: Know restructured; dropped an unsourced table row ("no data near a: no reliable local estimate"); the "generally better" two-sided claim moved into the table; units per input unit added to Know.
- 2.7: "The minus sign belongs to cosine's derivative only" scoped to "Of these four".
- 2.5: duplicate "rewrite first" wording between two core bullets removed.
- Validator label check counts any "(digit)" as a step label, so f(4), 3(4), (4)(e²) were rephrased (2.1, 2.2, 2.3, 2.8) without changing values.

## Source problems (published fields; not edited)
- 2.5 worked weak answer: says the reciprocal and radical terms were left "undifferentiated as if they were constants", but the shown answer turns −1/x² into −1/x and √x into 1, which matches neither description. The draft describes it as derivatives that are wrong (−1/x and 1) because the terms were never rewritten.
- 2.5 wsu/hp: "every term must be rewritten" and "an un-rewritten radical costs the computation point" overstate it; rewriting is a method, not a scoring requirement.
- 2.1 wsu: "costs the whole answer, not partial credit" is too absolute against the CED's separable-points convention.
- 2.3 core: calls "one point on each side" symmetric and claims it is always better; symmetric needs equal spacing and better accuracy is general, not guaranteed.
- 2.6 core: "only works because the derivative of a constant term is zero" gives the wrong reason; linearity is the reason, d/dx c = 0 is a separate fact.
- 2.6 worked weak answer: besides the kept constant 9, it also leaves −7x undifferentiated; the published weak note mentions only the constant. The draft names both.

## Final status per topic
| Topic | Status |
|---|---|
| 2.1, 2.4, 2.6, 2.9, 2.10 | clean on both models in the run round; unchanged since |
| 2.2, 2.3, 2.5, 2.7, 2.8 | changed, rechecked (recheck1): both pass; gpt left suggestions only (2.3, 2.5 about source; 2.8 as above) |

No final text is unchecked.

## What the checkers cannot show
Sources are treated as truth; derived facts (graph checks in 2.7, quotient-rule derivations in 2.10, the u = v = x test in 2.8, Link facts) are judged only as standard calculus by the models and by me. Nothing has been rendered or read by a human.

## WARN lines left (7)
- 2.2 (steps, Weak, Full credit): `x_H` is the CED's own notation and the topic is about keeping that exact name, so the underscore stays.
- 2.5 (core, mechanism, Full credit, Link): fractional exponents written x^(1/2), x^(−1/2), (x² + 1)^(1/2); Unicode superscript fractions do not read cleanly (accepted per subject notes).

## Word totals (validate.py)
TOTAL words 2373 -> 2069 (−13%). WARN: 7. PROBLEMS: 0.

## Gateway cost
Run: gpt $0.157, kimi $0.681. Recheck: gpt $0.041, kimi $0.205. Total about $1.08.
