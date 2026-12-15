# AP Calculus AB Unit 3 (3.1 to 3.6): checker results, 2026-12-14

Checkers: openai/gpt-6.1-sol and moonshotai/kimi-k3.1-pro, via `cheat-sheet-v3-tools/check_unit.py` (run, recheck1, recheck2). Raw output: `check_out/`.

## Controls (plants.json)
| Topic | Field | Plant | gpt-6.1-sol | kimi-k3.1-pro |
|---|---|---|---|---|
| 3.1 | mechanism | inner derivative of tan(2x − 1): 2 → 2x | caught | caught |
| 3.3 | answer_move | g′(3) = 1/4 → 1/3 | caught | caught |
| 3.4 | mechanism | arccos denominator √(1 − u²) → √(1 + u²) | caught | caught |
| 3.6 | answer_move | f″(x) = 12x² − 18x → 12x² − 9x | caught | caught |

Both models caught 4 of 4, so neither clean pass is discounted for any area. Plants still match the final text (asserted).

## Findings on the clean text and how each was arbitrated
| Topic | Model | Finding | Ruling | Action |
|---|---|---|---|---|
| 3.3 | gpt | "never evaluate f′ at a itself" too absolute (fixed point f(a) = a gives b = a) | Real defect (inherited from the source wording) | Know now says "evaluate f′ at b, not automatically at a (they coincide only when f(a) = a)"; source overstatement reported |
| 3.3 | gpt | g used without saying g = f⁻¹ | Real defect | Full credit (1) now opens "g = f⁻¹ with f(x) = …" |
| 3.4 | gpt | overlap: "name the function first" in Know and step 1 | Valid overlap | Know bullet cut; the mechanism table does the telling-apart |
| 3.5 | gpt | overlap: Know restated the two-step procedure | Valid overlap | Know rewritten: rules nest (what is true) + the CED "answers need not be simplified" convention |
| 3.5 | kimi | "Equation in x and y" broader than "implicit relation" | Real defect | Row now "Implicit relation in x and y (y not isolated)" |
| 3.6 | gpt | Link: f″ is acceleration only when f is position over time | Real defect | Link now states the condition |
| 3.6 | gpt | overlap: "label each result" in Know and step 1 | Valid overlap | Know bullet replaced by a polynomial-degree check |
| 3.6 (recheck1) | gpt | "each order lowers a polynomial's degree by one" needs "nonconstant" | Real defect (my addition) | Fixed: "nonconstant polynomial's" |
| 3.3 (recheck1) | both | SOURCE suggestion: published "never at a" wording is too absolute | Source problem | Reported as SOURCE DEFECT, not edited |

Own strict read (before recheck1): 3.2's mechanism table repeated the Full-credit differentiation of the same equation (same claim, same situation); replaced with a general term map (x·y, y³, sin y, constant). Rechecked clean. Final read after recheck2 found nothing further.

Checker mistakes rejected: none.

## Final status per topic
| Topic | Last checked | Status |
|---|---|---|
| 3.1 | run | clean, both models (unchanged since) |
| 3.2 | recheck1 | clean, both models |
| 3.3 | recheck1 | clean, both (only the source suggestion) |
| 3.4 | recheck1 | clean, both models |
| 3.5 | recheck1 | clean, both models |
| 3.6 | recheck2 | clean, both models |
No final text is unchecked.

## What the checkers cannot show
Sources are treated as truth; derived facts (the NEW list below) were judged on standard calculus only. Checkers saw a CED excerpt, not the full CED, so topic numbers used in Links (4.2, 4.4, 4.5, 5.6, 6.8) rest on the AB course outline, not on a source field.

## NEW (standard, certain; not in a published field)
- 3.1 mechanism: (sin x)² → 2 sin x · cos x; tan(2x − 1) → sec²(2x − 1) · 2 (expressions named in the CED excerpt; derivatives standard).
- 3.2 Know: tangent bullet's "(in each case with the other part nonzero)"; mechanism row sin y → cos y·dy/dx.
- 3.3 Know: "they coincide only when f(a) = a"; mechanism table of points (b, a) / (a, b) with reciprocal slopes.
- 3.4 Link: 1/(1 + x²) has antiderivative arctan x + C (topic 6.8).
- 3.5 mechanism: starting-rule table (Unit 2 rules); Know "a quotient can contain a product".
- 3.6 Know: polynomial degree drops by one per order; mechanism: substituting into f′ first gives 0; Link: acceleration (position over time) and concavity.

## WARN lines left
4 × `^` notation in 3.1 (e^(x²)): accepted per the AB subject notes (complicated exponents may stay as e^(…)).

## Word totals (validate.py)
3.1 261 → 184; 3.2 258 → 218; 3.3 263 → 180; 3.4 260 → 163; 3.5 279 → 192; 3.6 256 → 173. TOTAL 1577 → 1110 (−30%). PROBLEMS: 0.

## Cost
run $0.506, recheck1 $0.286, recheck2 $0.048: total ≈ $0.84.
