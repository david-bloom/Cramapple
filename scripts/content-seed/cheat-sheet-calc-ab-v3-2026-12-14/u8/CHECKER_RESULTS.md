# AP Calculus AB Unit 8 (8.1 to 8.12): Cheat Sheet v3 checker results (2026-12-14)

Checkers: openai/gpt-6.1-sol and moonshotai/kimi-k3.1-pro, via `check_unit.py` (3 topics per call, clean and planted copies). 8.13 (arc length) is BC-only and not in the snapshot. Unit 8 has no Reference entries and no hooks.

## Source state
Every Unit 8 worked example (`w`) is a generic placeholder (question "A calculus prompt asks you to justify a conclusion involving ...", weak "I would write the final value or conclusion without showing why it follows", strong = the topic's `am` + `hp` restated). Every `practice_bridge` is a generic placeholder ("Practice this topic by doing one focused item ..."). So every Weak and Full-credit answer is a labelled illustrative example built from the topic's `core`/`hp`/`am`/`cpl`, every number recomputed, and every Link is newly written.

## Controls (plants.json)
| Topic | Field | Plant | GPT | Kimi |
| 8.10 | answer_move | 8π/3 changed to 4π/3 (arithmetic slip) | caught | caught |
| 8.8 | core_idea | semicircle area πs²/8 changed to πs²/4 | caught | caught |
| 8.2 | mechanism | v ≤ 0 row: distance = −displacement changed to = displacement | caught | caught |
| 8.12 | mechanism | line above region: outer and inner radii swapped | caught | caught |

Both models caught all 4 plants; no area is flagged as untrustworthy for either model. All plants still match the final text (the script asserted it on the last report).

## Real defects found by the checkers and fixed
- 8.2 mechanism intro said distance and displacement differ "only when the particle turns around" (both models): false for v ≤ 0 throughout. Now "Distance equals |displacement| unless v changes sign".
- 8.4 mechanism and step 2 implied one test point fixes the top curve over the whole interval (GPT). Now "between consecutive intersections ... on that piece".
- 8.4 "so the area is positive" (GPT, recheck 2): only nonnegative is guaranteed. Reworded to "cannot come out negative".
- 8.4 table and step 1 treated intersections as the only source of bounds (GPT, recheck 3). Step 1 now "Use the interval given, or solve f(x) = g(x) ...".
- 8.4 mechanism restated steps 1 and 2 (Kimi overlap, recheck 4; a real violation of the "never restate the steps" rule). Replaced with a new table: slice height is top − bottom wherever the x-axis lies.
- 8.6 Link claimed outer/inner radii always swap where boundary curves cross (GPT, counterexample about y = 1). Now "retest which one is farther from the line of rotation".
- 8.8 mechanism gave V = constant × ∫ s² dx with no dy case (Kimi). Added "(dy for slices perpendicular to the y-axis)".
- 8.9 core said "the region borders the axis" as the disc condition (GPT; a region can touch the axis at one point and still give washers). Now "every slice reaches from the axis to the curve". Same fix applied to 8.10 core.
- 8.9 mechanism equated R with a signed coordinate (both models). Table now opens "For a region above the x-axis or right of the y-axis".
- 8.11 core said every slice has a hole (GPT; the worked region has r = 0 at x = 0). Now "a slice that does not reach the axis has a hole ... (r = 0 gives a disc)".
- 8.12 core formula had no bounds or differential (GPT). Now "V = π ∫ from a to b (R² − r²) dx (or dy)".

## Found in my own reads and fixed
- 8.2 table cell contained "|displacement|": the pipes would break the table row. Reworded to "exceeds the size of the displacement".
- 8.12 Link implied 8.4's top/bottom curves set the radii for any axis; limited to a horizontal line of rotation.
- Final independent read of all 12 topics: every integral and number recomputed (4/3, 2, 4 and 0 m, 27 and 77, 1/6 and −1/6, 9/2 with 10/3 and −7/6, 1/4 + 1/4 = 1/2, 8, π, 8π and 32π, 8π/3, 2π/15 and π/30, 7π/15); no further defects.

## Suggestions
- Applied: Kimi 8.4 Link, make the 8.5 analogy explicit, now "8.5 switches to horizontal slices, (right − left) dy".
- GPT "Review note" suggestions on 8.2, 8.4, 8.6, 8.11, 8.12 said "no correction needed"; nothing to apply.

## Checker mistakes rejected
None. Every finding was accepted as a defect or applied as a suggestion.

## Final status per topic
All 12 topics are clean on both models on their final text: 8.1, 8.3, 8.5, 8.7 clean in the first run (no later edits); 8.2, 8.6, 8.8, 8.9, 8.10, 8.11, 8.12 clean in recheck1 (their final text); 8.4 clean in recheck5 (its final text). No unchecked final text.

## What the checkers cannot show
Sources are treated as truth. Because the worked examples and Links are placeholders, almost every formula, table, example and Link here is standard calculus beyond the published fields; the checkers judged those as calculus only, not against an authoritative source. No scoring claims or exam statistics were used.

## WARN lines
None (validate.py: WARN 0, PROBLEMS 0).

## Word totals (validate.py)
TOTAL words 1655 -> 2932 (+77%). The rise is expected: the old fields were one-line generic statements, and every topic now carries a worked example with numbers.

## Gateway cost
run 0.969; recheck1 0.342; recheck2 0.041; recheck3 0.062; recheck4 0.056; recheck5 0.055. Total about $1.53.
