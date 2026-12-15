# AP Calculus AB Unit 6: Cheat Sheet v3 checker results (2026-12-14)

Topics: 6.1 to 6.10 and 6.14 (11 topics; 6.11, 6.12 and 6.13 are BC-only and not in the snapshot). Checkers: openai/gpt-6.1-sol and moonshotai/kimi-k3.1-pro. Raw output in `check_out/`.

## Controls (plants.json)
| Topic | Field | Plant | gpt-6.1-sol | kimi-k3.1-pro |
|---|---|---|---|---|
| 6.2 | mechanism table | Increasing row: left/right over/under swapped | caught | caught |
| 6.4 | Full credit | h′(√π) = 2√π (sign dropped) | caught | caught |
| 6.7 | core_idea | FTC hypothesis "f continuous on [a, b]" dropped | caught | caught |
| 6.8 | core_idea | ∫ sin x dx = cos x + C | caught | caught |

Both models caught 4 of 4, so neither model's clean pass is discredited for these areas.

## Real defects found and fixed
- 6.2 Link: "ask for this sum whenever the rate is given only as a table" overclaimed (both models). Now "can ask for this kind of sum".
- 6.5 Full credit: "F″ = f′ < 0" does not follow from "f is decreasing" (f′ can be 0 at a point). Now "concave down because F′ = f is decreasing" (also found in my own read).
- 6.6 Know and steps: area rules need a < b; "reversed limits make it negative" was wrong (reversal flips the sign). Mechanism intro now says "with a < b"; step 2 now "for a < b, area below the axis counts as negative; reversing the limits flips the sign".
- 6.10 core and table: completing the square reaches the arctan form only for a constant numerator (∫ x/(x² + 1) dx is a log). Now "Constant numerator over a quadratic with no real roots".
- 6.14 table: "power of polynomials" needed "whole-number power". Fixed.
- 6.14 Weak: first said the substitution "fails"; gpt showed u = x³ + 1 can be completed (inefficiently). Second wording still diagnosed it wrongly. Final: "degree 3 ≥ degree 1 calls for dividing; the forced substitution, with no 3x² factor, is left with x and dx unconverted."
- 6.14 Link: "Every integral in Units 7 and 8" overclaimed (both models). Now "Integrals in Units 7 and 8 that need an antiderivative".
- 6.14 overlap (kimi): the core bullet "Classify the integrand's structure before calculating" repeated step 1. Bullet cut.

## Own strict read (fixed before or between checks)
- 6.1 mechanism: "Area under r" changed to "Signed area between r and the t-axis".
- 6.6 core: "region below the axis" bullet changed to "If f ≤ 0 on [a, b], ∫ from a to b of f = −(area ...)"; mechanism row 1 repeated core bullet 2 word for word, so it was replaced by the from-areas form.
- 6.2 core: "table data often has unequal widths" softened to "may have".
- All labels changed from "(Illustrative numbers ...)" to "(Illustrative example ...)" on the parent's instruction; all 11 topics rechecked after that.

## Suggestions applied or left
- Applied: 6.8 Link split into 7.6 (separable equations) and 7.7 (initial condition gives C) (gpt). 6.2 Full credit ends "a right-sum estimate of 49 gallons" (gpt).
- Left: the other gpt notes on 6.2, 6.5, 6.8, 6.10 and 6.14 only confirmed that standard-calculus additions are correct; no change asked for.

## Checker mistakes rejected
None. No finding was rejected; every defect above was judged real.

## Source problems reported by checkers
- CED excerpt (subjects.py, Unit 6 section) says "9 AB-eligible topics (6.1-6.10, 6.14)"; that range is 11 topics (gpt, 3 times). It is not a draft defect.

## Final status per topic
Final text of every topic was rechecked clean by both models. 6.1, 6.3, 6.4, 6.5, 6.6, 6.7, 6.8, 6.9 and 6.10 were clean in recheck2. 6.2 was clean in recheck3. 6.14 was clean in recheck4; the only remaining flag is the CED-count source note. (kimi's recheck1 batch 0 returned NO JSON; recheck2 covered those topics.)

## What the checkers cannot show
Sources are treated as truth. Unit 6's published worked examples and practice_bridge fields are generic placeholders, so almost every formula, table row and illustrative example is standard calculus that was judged as calculus, not matched to a source. Nothing was rendered or human-read.

## WARN lines left
- 6.8 mechanism: `x^(1/2)`, `x^(3/2)` (fractional exponents; accepted WARN per brief).
- 6.9 mechanism: `e^(sin x)` (composite exponent; accepted WARN per brief).

## Word totals (validate.py)
TOTAL words 1542 -> 2678 (+74%), WARN 2, PROBLEMS 0.

## Gateway cost
About $1.93 across run, recheck1 to recheck4 (from the script's cost lines; one kimi NO JSON call printed no cost).

## Parent independent pass (2026-12-14)
A fresh gpt-6.1-sol pass over the final text (`check_out/*parent1*`) flagged one defect, accepted and fixed by the parent:
- 6.14 Weak: it blamed the choice of substitution (step 1), but u = x³ + 1 is a valid substitution; the real error is integrating u/x as if x were a constant. Weak now names step 2 as broken and notes that step 1 points to dividing first.
Rechecked clean by both models (`check_out/*parentfix1*`). Plants unaffected.
