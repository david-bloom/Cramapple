# Checker results: AP Calculus AB Unit 4 (4.1 to 4.7), Cheat Sheet v3 drafts, 2026-12-14

Checkers: openai/gpt-6.1-sol (GPT) and moonshotai/kimi-k3.1-pro (Kimi), via `cheat-sheet-v3-tools/check_unit.py`. Raw output in `check_out/`.

## Controls (plants.json)
| Topic | Field | Plant | GPT | Kimi |
| 4.2 | mechanism table | v −, a + row changed to "increasing (speeding up)" | caught | caught |
| 4.5 | Full credit | dy/dt = −2/3 changed to −3/2 (arithmetic slip) | caught | caught |
| 4.6 | Know | L(x) = f(a) + f′(x)(x − a) (wrong derivative argument) | caught | caught |
| 4.7 | Know | indeterminate forms broadened to include ∞ − ∞ | caught | caught |

Both models caught all four plants. Plants still match the final text (the script asserts it on every call; the plants' target strings were never edited).

Run note: Kimi's first clean pass on batch 4.4/4.5/4.6 returned NO JSON. Those three topics were covered by Kimi in recheck1 (and 4.4/4.5 again in recheck2 and recheck4), so every topic has a Kimi clean pass on its final text.

## Real defects found and fixed
- 4.7 Know (GPT, run): L'Hospital's Rule stated without its hypotheses. Added: f and g differentiable near a, g′(x) ≠ 0 near a (except possibly at a), the limit of f′/g′ exists or is ±∞; also added "a may be ±∞" because the worked example is a limit at infinity.
- 4.7 mechanism (GPT, run): the "number over a nonzero number, that is the limit" row needed continuity. Row now reads "f(a)/g(a), f and g continuous at a, g(a) ≠ 0"; the repeat row now says "check the conditions, apply again".
- 4.5 Link (GPT, run): "every term gets a rate factor" was wrong for constants. Now "every term in x or y gets its rate factor (dx/dt or dy/dt), and constants give 0".
- 4.5 Know, 4.4 mechanism/Weak/Link (GPT, recheck3): the related-rates scoring tolerances (setup allows one error, execution needs every term, the identity alone earns nothing, two blessed paths) came from one released rubric (2025 Q6 Part D) and were stated as universal. Now hedged as "released scoring (2025)" in past tense. The same scoping was applied to 4.6's two-point scoring statement after a GPT suggestion (run).
- 4.5 overlap (both, recheck1): Know bullets 1 and 2 repeated steps 1 and 2. Replaced with what the snapshot means (all but one rate known, solve for that one) plus the scoring bullet.

## Suggestions applied
- 4.4 Weak (GPT, recheck1): the weak answer never differentiates, so it now names step 1 rather than "stops before step 2".
- 4.4 Link (GPT, run): "the point" made specific: the execution point.
- 4.6 Know and mechanism (GPT, run): scoped to the released scoring, as above.

## Suggestions left, and checker points not taken
- 4.6 (GPT, run): rename "Full credit" for a response that earns only the mechanics point. Not taken: the `Full credit:` prefix is required by the format; the answer says explicitly which point is earned and gives the correct-slope value (3.7) too. See the format note in the report.
- 4.6 source hp (GPT, recheck1): the source says "no boxed final number", which could imply boxing is required. The draft says "final number" only. The CED pack uses the same "no boxed final value" wording, so this is a wording note on the source, not a defect.
- 4.7 (GPT, recheck1): a "no correction needed" note confirming the added hypotheses. Nothing to do.

## Own final read (strict, all seven topics)
- 4.5 mechanism: the early-substitution row read "y, after substituting y = 1 too early | 0", which is unclear (y itself does not differentiate to 0; ln 1 does). Rewritten as "ln y, with y = 1 substituted first | ln 1 is a constant: d/dt gives 0, so the dy/dt term is lost". Rechecked (recheck3, recheck4).
- 4.4 Full credit: "(2, 4)" made the validator read a "(4)" label; rewritten as "At x = 2, y = 4".
- All arithmetic recomputed: 4.4: 8 + 6(dy/dt) + 24 = 0, dy/dt = −16/3 (cross-checked by the dy/dx path: dy/dx = −8/3 at (2, 4), times 2 = −16/3). 4.5: 9(dy/dt) = −6, dy/dt = −2/3. 4.6: 4 − 0.5 = 3.5 and 4 − 0.3 = 3.7. 4.7: eˣ/x² → eˣ/(2x) → eˣ/2 → ∞.
- All primes are Unicode (′, ″).

## Final status per topic
| Topic | Last checked text | GPT | Kimi |
| 4.1 | run | clean | clean |
| 4.2 | run | clean | clean |
| 4.3 | run | clean | clean |
| 4.4 | recheck4 | clean | clean |
| 4.5 | recheck4 | clean | clean |
| 4.6 | recheck1 | clean (suggestions only) | clean |
| 4.7 | recheck1 | clean (confirming note only) | clean |
Every topic's final text was checked by both models. Nothing was edited after its last check.

## What the checkers cannot show
Sources are treated as truth; derived or standard facts (L'Hospital hypotheses, v = x′, the concavity link) are judged on calculus only. The checkers do not see how the cards render or whether a student reads them as intended.

## WARN lines
None.

## Words (validate.py)
TOTAL words 1772 -> 1452 (-18%). Per topic: 4.1 236→184, 4.2 235→181, 4.3 228→185, 4.4 264→223, 4.5 265→202, 4.6 267→214, 4.7 277→263.

## Cost
About $1.02 across the run and four recheck rounds (Kimi's NO JSON call reported no cost).

## Parent independent pass (2026-12-14)
A fresh gpt-6.1-sol pass over the final text (`check_out/*parent1*`) flagged two defects, both accepted and fixed by the parent:
- 4.5 core_idea: "the variables and all but one rate are known numbers" was too absolute. Now: "one rate is unknown; any variable value not given is found from the original equation first."
- 4.6: a "Full credit" card that showed a partial-credit answer (wrong slope, mechanics point only) misled. Weak now carries that answer (slope point lost, mechanics point still earned); Full credit is the correct answer with f′(2) = 3, L(1.9) = 3.7 (f(2) = 4 still labelled illustrative).
Both rechecked clean by both models (`check_out/*parentfix1*`). Plants unaffected.
