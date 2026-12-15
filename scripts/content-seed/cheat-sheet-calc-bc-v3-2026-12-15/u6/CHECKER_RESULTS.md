# Checker results: AP Calculus BC, Unit 6 shared topics (6.1-6.10, 6.14), reuse folder

Drafted 2026-12-15 from `ab_reused_seed.json` (AB v3) under the AGENT_BRIEF "Reuse" rule. Weak and Full credit rebuilt from BC's own published worked examples (no illustrative examples remain). No hook fields. No Reference entries exist for BC, and no draft text points at Reference.

## Controls (plants.json)
| Topic | Field | Plant | gpt-6.1-sol | kimi-k3.1-pro |
|---|---|---|---|---|
| 6.7 | answer_move | wrong antiderivative t² − 4t (and 12) while claiming F′ = t − 4 | caught | caught |
| 6.10 | answer_move | −3 arctan(x/2) instead of −(3/2) arctan(x/2) | caught | caught |
| 6.5 | what_students_need_to_understand | f + to − gives relative min (should be max) | caught | caught |
Both models caught every plant, so both clean passes are usable.

## Real defects found and fixed
- 6.3 steps, step 2 (gpt): limit written without "max Δxᵢ → 0". Fixed.
- 6.3 Full credit (3) (gpt): "g(7) − g(2) is not that number" asserted inequality (false for g = eˣ). Now "is not generally that number; the justified route is G(7) − G(2) with G′ = g".
- 6.14 Link (gpt): "Every later integral ... starts with this classification" overgeneralised (numeric evaluation). Now "When a later integral needs an antiderivative, ...".

## Suggestions
- 6.8 (kimi, overlap): core "always write + C" repeated step 3. Applied: core now says "a family of functions that differ by a constant"; + C lives in step 3.
- Own read: 6.6 Full credit (2) reworded for clarity ("Reversing the limits flips the sign of the given value 3").
- Source-only suggestions from both models (6.3, 6.4, 6.5, 6.6, 6.9, 6.10): recorded as source defects below; the drafts already avoid them.

## Checker mistakes rejected
None.

## Final status per topic
All 11 topics clean on both models on the final text. 6.1, 6.2, 6.4, 6.5, 6.7, 6.9, 6.10: clean in the first run, unchanged since. 6.3, 6.6, 6.8, 6.14: changed after the run, rechecked (recheck1) clean on both models (only source suggestions).

## Source defects (BC published worked examples / fields)
- 6.3 worked strong answer: calls g(7) − g(2) a "(later-justified) evaluation shortcut" and the integral "the total accumulated change in the rate g". The FTC gives G(7) − G(2) with G′ = g; g(7) − g(2) is ∫ from 2 to 7 of g′(x) dx. The integral of a rate g is the change in the underlying quantity, not in g.
- 6.4 worked strong answer and wsu: call f(8) − f(6) a "difference quotient" (no denominator; it is a difference of f-values); the strong answer also calls g′(8) = f(8) the "general rule" (the general statement is g′(x) = f(x)).
- 6.5 worked strong answer: "F″(x) = f′(x) < 0" inferred from f decreasing; a decreasing f can have f′ = 0 at points or be non-differentiable. Correct reason: F′ = f is decreasing.
- 6.6 worked strong answer: "Two different properties were needed"; only reversal is needed (−3); additivity only explains the student's 5.
- 6.9 core: calls any mixed x/u expression "not a valid intermediate step" (overstated); wsu requires converting bounds (returning to x is also valid). Minor.
- 6.10 worked strong answer: "(integrates to (3/2)arctan(x/2))" drops the minus sign of −3/(x² + 4); the antiderivative is x − (3/2) arctan(x/2) + C.

## What the checkers cannot show
The sources are treated as truth except where flagged; derived facts are judged on standard calculus only. The CED excerpt is the fact-pack summary, not the full CED.

## WARN lines left
- 6.8 wsu (x^(1/2), x^(3/2)), 6.9 wsu (e^(sin x)), 6.9 answer_move (u^(3/2)): complicated exponents, an accepted WARN per the subject notes.

## Word totals (validate.py)
TOTAL words 2420 -> 2779 (+15%), WARN 3, PROBLEMS 0.

## Cost
Run ≈ $1.06 (gpt $0.185, kimi $0.876), recheck1 ≈ $0.245. Total ≈ $1.31 (≈ $0.12 per topic).

## Parent pass (parent1, gpt-6.1-sol over all topics)
- No defects in the draft text; source-only suggestions.
