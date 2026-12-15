# Checker results: u6bc (AP Calculus BC 6.11, 6.12, 6.13)

Drafted from scratch from the BC sources (`source_snapshot.json`, CED excerpt for Unit 6). Checkers: openai/gpt-6.1-sol and moonshotai/kimi-k3.1-pro, one batch of 3 topics.

## Controls (plants.json)
| Topic | Field | Plant | gpt-6.1-sol | kimi-k3.1-pro |
| 6.11 | answer_move | x eˣ − eˣ + C changed to x eˣ + eˣ + C (sign) | caught | caught |
| 6.13 | core_idea | "it converges only if both do" changed to "it converges if either one does" | caught | caught |
Both models caught both plants, so their clean passes are usable for 6.11 and 6.13. No plant sat in 6.12; gpt raised real findings there, kimi none.

## Real defects found and fixed
- 6.13 Link (kimi): the integral test is 10.4, not 10.5 (10.5 is harmonic series and p-series). Fixed to 10.4.
- 6.12 steps (gpt): after long division, step 3 said only "integrate each term to a logarithm", losing the polynomial quotient. Step 3 now reads "Integrate any polynomial quotient, and each fraction term to a logarithm, + C."

## Suggestions
- Applied (gpt, recheck1): 6.12 Full credit says "the exam-scoped technique does not apply" (repeated factors can be decomposed mathematically; they are outside the CED scope).
- Applied in own read: 6.12 Full credit names the constant numerator, so step 1 (degree check) is demonstrated.
- Verification-only notes from gpt (added examples, definite by-parts form, 6.13 table limits, logistic split) needed no change.

## Checker mistakes rejected
None.

## Source issues raised
- 6.13 `core`: "an improper integral, with ... a discontinuous integrand" is too broad: a bounded integrand with a jump is a proper integral. The draft says "unbounded" instead.
- 6.12 worked example: the question asks to integrate an out-of-scope integrand; the point-attaining answer swaps in 1/((x − 1)(x + 2)) and stops before finding A and B. The draft finishes it: A = 1/3, B = −1/3, antiderivative (1/3) ln|x − 1| − (1/3) ln|x + 2| + C (derived, checked by gpt).
- 6.11 `wsu` compares the BC tagging to "L'Hospital's other-indeterminate-forms exclusion": irrelevant to the student, not carried.

## Final status
| Topic | Status |
| 6.11 | final text rechecked clean by both (recheck1) |
| 6.12 | final text rechecked clean by both (recheck2) |
| 6.13 | final text rechecked clean by both (recheck1) |

## What the checkers cannot show
Sources are treated as truth; added standard facts (definite by-parts form, the 6.13 table, the logistic split in the 6.12 Link) were judged on calculus only.

## Validator
WARN: 0. TOTAL words 735 -> 772 (+5%).

## Cost
run 0.288, recheck1 0.151, recheck2 0.062: about $0.50.

## Parent pass (parent1, gpt-6.1-sol over all topics)
- No defects in the draft text; source-only suggestions.
