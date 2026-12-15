# Checker results: u8bc (AP Calculus BC 8.13)

Drafted from scratch from the BC sources. Checkers: openai/gpt-6.1-sol and moonshotai/kimi-k3.1-pro. One topic, so both plants sit in 8.13 (the script needs 2 to 4 plants).

## Controls (plants.json)
| Topic | Field | Plant | gpt-6.1-sol | kimi-k3.1-pro |
| 8.13 | core_idea | √(1 + (f′(x))²) changed to √(1 + f′(x)) | caught | caught |
| 8.13 | answer_move | √(1 + 4x²) changed to √(1 + 2x²) | caught | caught |
Both models flagged both planted fields.

## Real defects found and fixed (gpt)
- Mechanism: the hypotenuse is the chord, not the exact arc. Now: "A short piece of curve is close to its chord ... Summing chords as Δx → 0 gives L."
- Mechanism table: the area row needed f ≥ 0 (otherwise ∫ f is signed). Now "Area under the curve (f ≥ 0)".

## Suggestions
- Left (gpt recheck1): add a "BC-only" label to core_idea. The sheet is a BC sheet, so the label tells the student nothing; the source's BC-only bullets are not carried.

## Checker mistakes rejected
None.

## Source issues raised
- 8.13 `hp` step 4, "Recognize the topic as BC-only content", is not a solution step; not carried.
- The published point-attaining answer stops at the setup; the Full credit adds the value L ≈ 4.647 (computed: √17 + (1/4) ln(4 + √17) = 4.64678; confirmed by gpt).

## Final status
| Topic | Status |
| 8.13 | final text rechecked clean by both (recheck1) |

## What the checkers cannot show
Sources are treated as truth; the arc-length formulas (dx and dy forms), the chord argument and the 9.3 parametric formula are standard facts judged on calculus only.

## Validator
WARN: 0. TOTAL words 215 -> 223 (+4%).

## Cost
run 0.176, recheck1 0.064: about $0.24.

## Parent pass (parent1, gpt-6.1-sol over all topics)
- No defects in the draft text; source-only suggestions.
