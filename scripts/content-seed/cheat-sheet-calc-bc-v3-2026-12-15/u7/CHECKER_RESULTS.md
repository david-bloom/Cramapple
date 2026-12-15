# Checker results: AP Calculus BC, Unit 7 shared topics (7.1-7.4, 7.6-7.8), reuse folder

Drafted 2026-12-15 from `ab_reused_seed.json` (AB v3) under the AGENT_BRIEF "Reuse" rule. Weak and Full credit rebuilt from BC's own published worked examples (no illustrative examples remain). No hook fields. No Reference pointers.

## Controls (plants.json)
| Topic | Field | Plant | gpt-6.1-sol | kimi-k3.1-pro |
|---|---|---|---|---|
| 7.6 | what_students_need_to_understand | ∫(1/y²) dy = 1/y (sign dropped) | caught | caught |
| 7.7 | answer_move | domain "−2 ≤ x ≤ 2" (endpoints where dy/dx is undefined) | caught | caught |
| 7.1 | what_students_need_to_understand | inversely proportional to √y written as k√y | caught | caught |
Both models caught every plant.

## Real defects found and fixed
- 7.4 Full credit (gpt, twice): flattening slopes alone do not show that a solution below 5 rises toward 5 (counterexamples y′ = y − 5, y′ = −(5 − y)²). The published question gives no slope sign. Fixed by stating the assumption the question implies, labelled: "(Assumed, as the question implies: segments below y = 5 have positive slope, and slope 0 along y = 5.)", and concluding only "increases and levels off as it nears y = 5". Rechecked (recheck2) clean on both.

## Suggestions
- 7.6 (gpt): add the domain condition. Applied: "on an interval where y ≠ 0".
- Own read: 7.8 step 3 reworded ("evaluate y if a value is asked"), since the BC example asks for no value; 7.4 step 2 now allows "its approach to 0" as the reason.
- 7.7 source suggestion (both): closed interval in source; reported below.

## Checker mistakes rejected
None.

## Final status per topic
All 7 topics clean on both models on the final text. 7.1, 7.2, 7.3, 7.7: clean in the first run, unchanged. 7.6, 7.8: recheck1 clean. 7.4: recheck2 clean.

## Source defects
- 7.7 worked strong answer: "valid only for −2 <= x <= 2". At x = ±2, y = 0 and dy/dx = −x/y is undefined; the particular solution's interval is −2 < x < 2.
- 7.4 worked question/strong answer: the question gives only that slopes flatten toward 0 as y → 5 from below; the strong answer concludes solutions approach 5. That needs positive slopes below 5 (and slope 0 on y = 5), which the question does not state.

## What the checkers cannot show
Sources treated as truth except where flagged; derived facts judged on standard calculus. The fact pack notes Unit 7 scoring guidance is lower-confidence (no released scoring guide).

## WARN lines left
- 7.1 common_point_loss (r₀e^(−kt)) and 7.8 answer_move (50e^(−0.3t)): complicated exponents, accepted WARN.

## Word totals (validate.py)
TOTAL words 1598 -> 1546 (−3%), WARN 2, PROBLEMS 0.

## Cost
Run ≈ $0.60 (gpt $0.090, kimi $0.508), recheck1 ≈ $0.170, recheck2 ≈ $0.065. Total ≈ $0.83 (≈ $0.12 per topic).

## Parent pass (parent1, gpt-6.1-sol over all topics) and fixes
- 7.4 defect: Full credit concluded the solution approaches y = 5 from flattening slopes alone (counterexample y′ = e^(−x)(5 − y)). Now assumes the slopes depend only on y, positive below 5 and 0 on y = 5, and says the solution increases toward 5 and levels off. parentfix1 objected that the question does not imply autonomy; the assumption is now labelled "Assumed for this model answer, beyond what the question states". parentfix2 "7.4": pass on both models (source notes only).
