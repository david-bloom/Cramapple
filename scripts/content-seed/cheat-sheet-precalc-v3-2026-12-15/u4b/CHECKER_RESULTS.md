# Checker results: AP Precalculus u4b (topics 4.8 to 4.14), 2026-12-15

Unit 4 is course content that the AP Exam does not assess; the checkers saw no Unit 4 CED excerpt beyond the boundary note, so every Unit 4 fact beyond the published fields is standard precalculus, judged as such, and listed as NEW in the agent report. Score cards describe what a complete answer shows; no AP scoring rule is claimed.

## Controls (plants.json)
| Topic | Field | Planted | gpt-6.1-sol | kimi-k3.1-pro |
| 4.8 | answer_move | √(9 + 16) = √25 = 5 -> √(9 − 16) = √7 ≈ 2.65 | caught | caught |
| 4.10 | mechanism table | AB defined when rows of A = columns of B, size columns × rows | caught | caught |
| 4.11 | core_idea | det A = ad − bc -> ab − cd | caught | caught |
| 4.12 | mechanism table | rows (0, −1), (1, 0) labelled rotation 90° clockwise | caught | caught |

Both models caught all four plants, so neither clean pass is known to be blind in these areas.

## Real defects found (run, clean) and fixes
- 4.9 Link (both models): "each output entry uses every input entry" was too absolute (a diagonal matrix acts componentwise). Now: "each output entry can combine several input entries."
- 4.12 steps (gpt): step 1 allowed "another test vector", but one test vector does not determine a 2 × 2 transformation. Now: "Multiply A by both ⟨1, 0⟩ and ⟨0, 1⟩."
- 4.14 overlap (gpt): Know bullet "Label first ..." repeated Score step 1. Replaced by the source's other point: "The same numbers can model different situations; the labels, not the entries, set the meaning."
- Own read before recheck: 4.11 Weak named only step 3; ignoring the determinant also skips step 2. Now "It skips steps 2 and 3".
- Own read during authoring: 4.11 table cell "|det A|" would have broken the table (ASCII pipes); written as "the absolute value of det A".

## Suggestions
All remaining gpt suggestions were verification notes ("correct, no change needed") on 4.8, 4.9, 4.10, 4.11, 4.12 and 4.14. Nothing to apply.

## Checker mistakes rejected
None.

## Final status per topic
| Topic | Status |
| 4.8, 4.10, 4.13 | clean on both models in run (gpt notes only); unchanged since |
| 4.9, 4.11, 4.12, 4.14 | changed, then recheck1 clean on both models (gpt notes only); unchanged since |
No topic was edited after its last check. Final own strict read of all seven topics found nothing further.

## What the checkers cannot show
Sources are treated as truth. Unit 4 has no CED excerpt, so the matrix and vector facts (determinant and inverse formulas, transformation table, transition-matrix convention, area scaling) are judged as standard precalculus only, not against the course framework. The transition-model table uses the column-state-vector convention (next = A × now) and says so; a course using row vectors would transpose it. The 4.11 Link assumes 4.13 treats A⁻¹ as the inverse matrix function (standard, but not in the published 4.13 fields).

## WARN lines
None (validate.py: WARN 0, PROBLEMS 0).

## Word totals (validate.py)
TOTAL words 898 -> 1612 (+80%). The published Unit 4 fields are very short; the drafts add the formulas and tables the topics need, since Unit 4 has no Reference entries.

## Gateway cost
run: gpt 0.0862, kimi 0.4795; recheck1: gpt 0.0260, kimi 0.1266. Total about $0.72.

## Parent pass (2026-12-15)
An independent gpt-6.1-sol pass (`parent1`) over every topic in this folder found no defect in the draft text. Its findings were source notes (each already reported above or in `../SUMMARY.md`), verification notes on standard-precalculus additions, and optional suggestions, which were not applied. No text changed.
