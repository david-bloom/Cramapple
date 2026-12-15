# AP Statistics Unit 5 (5.1 to 5.5): checker results, 2026-12-15

Checkers: openai/gpt-6.1-sol and moonshotai/kimi-k3.1-pro via `check_unit.py` (raw output in `check_out/`). Claude authored and arbitrated.

## Controls (plants.json)
| Topic | Field | Plant | gpt-6.1-sol | kimi-k3.1-pro |
|---|---|---|---|---|
| 5.2 | mechanism table | "Is a linear model appropriate?" answered "Yes, when r is near ±1" | caught | caught |
| 5.3 | mechanism table | inside-range row labelled Extrapolation | caught | caught |
| 5.4 | Full credit | negative residual read as "underpredicted" | caught | caught |
| 5.5 | core_idea | LSRL minimizes the sum of residuals Σ(y − ŷ) (square dropped) | caught | caught |

Both models caught all four plants. No plant in 5.1, so the clean 5.1 passes rest on the models' general reliability shown by the other plants. The 5.3 plant was repointed after the 5.3 fix below (same wrong label, new row text).

## Findings on the clean text, arbitrated
- **5.3, real defect (gpt-6.1-sol, defect).** The draft said "Where x sits decides reliability, not r or r²" and step 3 "Judge its reliability from step 2, not from how well the model fits". The source says location decides the classification (interpolation vs extrapolation), not reliability on its own; an inside-range prediction from an inappropriate model is not made reliable by being in range. Fixed: intro now "Where x sits decides the name, not r or r², and a strong fit does not rescue an extrapolation"; step 3 "Treat an extrapolation as less reliable, however well the model fits the original data."
- **5.3, suggestion applied (gpt-6.1-sol).** Interpolation row "Reliable" (the CED excerpt's own word) hedged to "Generally reliable, if the linear model is appropriate"; the extrapolation row "Still unreliable" became "Still less reliable" (the CED says less reliable, more so the further out). The Full-credit answer keeps the published "unreliable" for $200,000, which is four times the top of the data range.
- **5.1, suggestion applied (gpt-6.1-sol).** "Naming only some of them loses credit" was a scoring claim; now "A description that leaves one out is incomplete, even when what it names is accurate."
- kimi-k3.1-pro flagged nothing on the clean text.

No checker mistakes to reject.

## Final status per topic
| Topic | Status |
|---|---|
| 5.1 | Changed after run; rechecked (recheck1) clean by both models |
| 5.2 | Clean by both models in the run; unchanged since |
| 5.3 | Changed after run; rechecked (recheck1) clean by both models |
| 5.4 | Clean by both models in the run; unchanged since |
| 5.5 | Clean by both models in the run; unchanged since |

Own final strict read of every topic: no further changes.

## What the checkers cannot show
Sources (published fields, worked examples, CED excerpt) are treated as truth; derived statements are judged as statistics only. Unit 5 has no Reference entries, so the formulas the topics need (ŷ = a + bx, residual = y − ŷ, Σ(y − ŷ)²) live in Know.

## Source defect
5.5 worked example question: "predicts adult height from age in months for ages 24 to 60 months". "Adult" contradicts the model (height of children aged 24 to 60 months; the published weak answer reads the intercept as a newborn's height). Should read "predicts height from age in months". The Full-credit draft avoids the word.

## WARN lines and word totals
validate.py: WARN 0, PROBLEMS 0. TOTAL words 1115 -> 1063 (-5%).

## Cost
Run: about $0.43; recheck1: about $0.06; total about $0.49.

## Parent pass (parent1, gpt-6.1-sol over all topics) and fix
- 5.2 defect: the Link said the residual plot "settles" whether a linear model is appropriate. Fixed to "helps assess".
- parentfix1 "5.2": clean on gpt-6.1-sol and kimi-k3.1-pro.
