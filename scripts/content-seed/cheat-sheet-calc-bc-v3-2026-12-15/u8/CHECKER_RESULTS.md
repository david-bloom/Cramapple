# AP Calculus BC Unit 8 (8.1 to 8.12, reuse folder): Cheat Sheet v3 checker results (2026-12-15)

Checkers: openai/gpt-6.1-sol and moonshotai/kimi-k3.1-pro, via `check_unit.py` (3 topics per call, clean and planted copies). 8.13 is drafted in `u8bc`. Unit 8 has no Reference entries and no hooks; the AB `hook` field was not carried (none existed in the seed either).

## Reuse approach
Learn (`core_idea`, mechanism, `practice_bridge`) is kept from the AB v3 drafts in `ab_reused_seed.json` for all 12 topics: each is true for BC and consistent with BC's published fields. Weak and Full credit are rebuilt from BC's own published worked examples (the AB labelled illustrative examples are dropped; no illustrative numbers remain). Steps changed where the BC example does not demonstrate the AB steps: 8.1, 8.2, 8.3, 8.4, 8.6 (step 1 wording), 8.9, 8.10, 8.11. Steps kept: 8.5, 8.7, 8.8, 8.12.

## Controls (plants.json)
| Topic | Field | Plant | GPT | Kimi |
| 8.7 | answer_move | 512/15 changed to 256/15 (arithmetic slip) | caught | caught |
| 8.12 | answer_move | r = g(x) + 2 changed to g(x) − 2 (sign of the shift) | caught | caught |
| 8.8 | answer_move | π(6 − x)²/8 changed to /4 (semicircle area) | caught | caught |
| 8.2 | answer_move | antiderivative of 3t² changed to t³/3 (wrong antiderivative) | caught | caught |

Both models caught all 4 plants. All plants still match the final text.

## Real defects found by the checkers and fixed
- 8.2 steps (both models): step 2 said "antidifferentiate v" for every case although step 1 lists change in velocity, which integrates a. Step 2 now: integrate v for displacement, a for change in velocity, |v| for distance. Kimi suggestion applied too: "check every constant" became "check leading constants" (differentiating back cannot check s₀).
- 8.5 Weak (GPT): the diagnosis implied a dx setup is invalid, and both boundaries are already x in terms of y. Now: the reused setup has no y-bounds and no right − left; a dx setup works only after splitting x = y² into y = ±√x, which the reused setup never does.

## Suggestions applied or left
- 8.2 Weak hedged after GPT's source-level suggestion (the leading-constant gate comes from one scoring guideline): "can make the final position ineligible".
- 8.3 (GPT): follow-through is not unconditional; the draft already says "can earn full credit". Left.
- 8.4 (GPT): the source overstates that intersections are always the bounds; the draft's step 1 and example are limited to a region enclosed by the curves. Left.
- 8.10 (both): confirm the draft's washer correction of the source example (see source defects).

## Checker mistakes rejected
None.

## Source defects (BC published fields)
- 8.10 worked example: the region under y = f(x), above y = 0, revolved about y = −3 does not reach the line, so the solid has a hole of radius 3. f(x) + 3 is the outer radius only; the volume is π ∫ ((f(x) + 3)² − 3²) dx, not a disc. The draft uses the corrected setup (both checkers agree).
- 8.7 worked strong answer: "would compute a length, not an area": ∫ (4 − x²) dx is an area, not a volume. The draft says "it is not a volume".
- 8.5 worked strong answer and weak framing: a dx setup with branches y = ±√x is valid (∫ from 0 to 4 2√x dx = 32/3); horizontal slices are simpler, not required. Minor.
- 8.4 worked question: "on [0,3]" with an enclosed-region answer is ambiguous; the area between the curves on [0, 3] would use the whole interval, split at x = 2. The draft states "region enclosed by".

## Final status per topic
All 12 clean on both models on their final text: 8.1, 8.3, 8.4, 8.6 to 8.12 in the first run (no defects; suggestions only, no later edits); 8.2 and 8.5 in recheck1. No unchecked final text.

## Own independent read
Every number recomputed: 4/3 (8.4), 32/3 with ±16/3 (8.5), 512/15 = 2 × 256/15 (8.7), π(6 − x)²/8 and the factor 8 (8.8), (x + 1)² − x² = 2x + 1 (8.11), d/dt(2t³) = 6t² (8.2). No further defects.

## What the checkers cannot show
Sources are treated as truth. The scoring conventions used (wrong leading constant gates the answer point; follow-through credit; missing π costs only the constant-and-limits point; reversed washer resolvable by sign or bounds; unshifted radii lose the form point) come from BC's published fields and the CED excerpt; no exam statistics or question numbers are used. Worked computations beyond the published answers (8.4, 8.5, 8.7 integrals; 8.11 simplification) are derived from the published examples' own functions and judged as calculus.

## WARN lines
None (validate.py: WARN 0, PROBLEMS 0).

## Word totals (validate.py)
TOTAL words 2823 -> 2987 (+6%).

## Gateway cost
run 1.18 (GPT 0.18, Kimi 1.00, 16 calls); recheck1 0.10 (GPT 0.02, Kimi 0.09). Total about $1.29 (about $0.11 per topic).

## Parent pass (parent1, gpt-6.1-sol over all topics) and fixes
- 8.3 defect: the follow-through rule read as unconditional. Steps, Weak and Full credit now say "where the rubric allows follow-through". parentfix1 "8.3": clean on kimi-k3.1-pro; pass on gpt-6.1-sol.
- 8.10 suggestion not applied: add a genuine shifted-axis disc example. The published example is a washer (source defect); a new example would be new content. Left as a decision.
