# AP Calculus BC 10.1 to 10.8: checker results (Cheat Sheet v3, 2026-12-15)

Drafted from scratch from the BC snapshot (no Reference entries, no hooks in this unit). Checkers: openai/gpt-6.1-sol and moonshotai/kimi-k3.1-pro, one full run (clean + planted) and one batched recheck.

## Controls (plants.json)
| Topic | Field | Plant | gpt-6.1-sol | kimi-k3.1-pro |
|---|---|---|---|---|
| 10.2 | answer_move | Sum = 5/(1 − 1/2) = 20 (arithmetic slip; true value 10) | caught | caught |
| 10.5 | core_idea | p-series converges if p ≥ 1, diverges if p < 1 (threshold flipped) | caught | caught |
| 10.6 | mechanism table | divergence row given as 0 ≤ aₙ ≤ bₙ (wrong inequality direction) | caught | caught |
| 10.7 | core_idea | AST with the decreasing condition dropped | caught | caught |

Both models caught all four plants, so both clean passes are usable for every area planted.

## Real defects found and fixed
- 10.1 Link (both models): "the one family where lim Sₙ has a formula" was false (telescoping series also have one) and "decide convergence" overstated the tests. Now: "10.2 gives the exact sum of a geometric series; 10.3 to 10.8 test convergence without finding the sum."
- 10.2 steps (both models): step 2 dropped the a ≠ 0 condition that core_idea states. Added "(and a ≠ 0)".
- 10.2 core/mechanism/steps (gpt): r defined as "a term ÷ the term before it" fails when a term is 0. r is now "the constant multiplier from each term to the next"; the table cell reads t₂ ÷ t₁ (t₁ ≠ 0).
- 10.8 Link (gpt): "L = 1 exactly at the endpoints" needed its condition. Now: "When 10.13's ratio test gives a finite, positive radius, L = 1 at both endpoints, ...".
- Found in my own read before the run: 10.6's table had |aₙ| inside a table cell (the pipes would break the row): now "the absolute values". 10.4's mechanism bullet now names the right-endpoint heights. Found in my own read after the run: 10.1's table row now says "if it is not 0 (or does not exist)".

## Suggestions
- 10.6 steps (gpt): say that a divergent Σ |aₙ| does not decide Σ aₙ. Left as is: the Link already says this (conditional convergence via 10.7). The checker agreed it was not a defect.
- 10.2 source (both): the published answer_move ("If not, state that the infinite series diverges") needs a ≠ 0. Reported below as a minor SOURCE DEFECT; the draft carries the condition.

## Checker mistakes rejected
None.

## Final status per topic
| Topic | Status |
|---|---|
| 10.1, 10.2, 10.8 | changed after the run; rechecked (recheck1), clean on both models (only the 10.2 source suggestion remains) |
| 10.3, 10.4, 10.5, 10.6, 10.7 | clean on both models in the run (10.6: one suggestion only); not changed since |

My own final strict read covered all 8 topics after the fixes; the one wording change it made (10.1 table row, "or does not exist") is a strict narrowing of a true statement, which recheck1 saw.

## What the checkers cannot show
Sources are treated as truth; facts beyond them (test hypotheses, the rectangle argument in 10.4, the p-series integral table in 10.5) were judged as standard calculus only. The models do not see other units' drafts, so cross-topic Links were judged for truth, not for overlap with u10b.

## WARN lines left
- 10.5 core_idea and mechanism: `n^(1/2)` and `b^(1−p)`. Complicated exponents, an accepted WARN per the BC subject note.

## Word totals (validate.py)
TOTAL words 962 -> 1884 (+96%), WARN 2, PROBLEMS 0. The old fields were one-line stubs; growth comes from the stated tests, the decision tables and the model answers.

## Gateway cost
gpt-6.1-sol ≈ $0.17, kimi-k3.1-pro ≈ $0.86; total ≈ $1.03 (about $0.13 per topic).

## Parent pass (parent1, gpt-6.1-sol over all topics) and fixes
- 10.6 defect: step 1 let a comparison on |aₙ| settle a mixed-sign series either way. Now: convergence of Σ |aₙ| gives absolute convergence, but divergence of Σ |aₙ| settles nothing about Σ aₙ.
- 10.7 defect: step 1 allowed only Σ (−1)ⁿaₙ. Now also Σ (−1)ⁿ⁺¹aₙ.
- parentfix1 "10.6,10.7": clean on kimi-k3.1-pro; pass on gpt-6.1-sol (source-attribution notes only).
