# Checker results: u7bc (AP Calculus BC 7.5, 7.9)

Drafted from scratch from the BC sources. Checkers: openai/gpt-6.1-sol and moonshotai/kimi-k3.1-pro, one batch of 2 topics.

## Controls (plants.json)
| Topic | Field | Plant | gpt-6.1-sol | kimi-k3.1-pro |
| 7.9 | what_students_need_to_understand | K/2 to K row: "concave down" changed to "concave up" | caught | caught |
| 7.5 | answer_move | y(1) ≈ 2.5 changed to y(1) ≈ 3.5 | caught | caught |
Both models caught both plants. Kimi's clean pass flagged nothing in the first run; gpt found three real points.

## Real defects found and fixed (all gpt)
- 7.5 mechanism: the concave-up/underestimate rule needs the step to start on the solution curve being compared (after step 1 the Euler point is generally off the original solution). Rewritten: "A step that starts on a solution curve is a 4.6 tangent-line approximation of it: concave up over the step, it lands below the curve (underestimate); concave down, above it."
- 7.5 mechanism: "the true slope changes" was too absolute (dy/dx = 1); now "may change".
- 7.9 core: added K > 0 alongside k > 0 (the limit, parabola and table need it).

## Suggestions
gpt recheck1 notes were verification only (Euler numbers, logistic table, limit K, the 10.11 Link): no change.

## Checker mistakes rejected
None.

## Source issues raised
None of substance. 7.5's published strong answer is conceptual; the Full credit computes the two steps from the question's own data (dy/dx = x + y, Δx = 0.5, (0, 1)): (0.5, 1.5), then y(1) ≈ 2.5; the Weak's stale-slope value 2 is also derived. Not labelled illustrative because no value was added.

## Final status
| Topic | Status |
| 7.5 | final text rechecked clean by both (recheck1) |
| 7.9 | final text rechecked clean by both (recheck1) |

## What the checkers cannot show
Sources are treated as truth; added standard facts (lim P = K, concavity table, the over/underestimate rule, K/2 by the parabola) were judged on calculus only.

## Validator
WARN: 0. TOTAL words 486 -> 496 (+2%).

## Cost
run 0.279, recheck1 0.139: about $0.42.

## Parent pass (parent1, gpt-6.1-sol over all topics)
- No defects in the draft text; source-only suggestions.
