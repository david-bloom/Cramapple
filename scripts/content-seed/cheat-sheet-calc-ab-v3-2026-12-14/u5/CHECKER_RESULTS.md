# AP Calculus AB Unit 5: Cheat Sheet v3 checker results (2026-12-14)

Topics 5.1 to 5.12 (12 published topics). No Reference entries, no hooks. Checkers: openai/gpt-6.1-sol and moonshotai/kimi-k3.1-pro, via `check_unit.py` (run, recheck1 to recheck4). Raw output in `check_out/`.

## Controls (planted defects)
| Topic | Field | Plant | gpt-6.1-sol | kimi-k3.1-pro |
| --- | --- | --- | --- | --- |
| 5.1 | core_idea | MVT hypothesis "differentiable on (a, b)" dropped | caught | caught |
| 5.4 | mechanism table | "+ to − ⇒ local max" flipped to local min | caught | caught |
| 5.9 | mechanism table | f′ rising/falling ⇒ concave down/up (swapped) | caught | caught |
| 5.11 | answer_move | A(10) = 200 changed to 300 square feet | caught | caught |

Both models caught all four plants, so neither clean pass is untrusted on these areas.
Note: kimi returned NO JSON twice for the 5.7/5.8/5.9 batch (run_clean_2, recheck1_clean_1); those topics were rechecked one per call in recheck2 and recheck3, where kimi answered.

## Real defects found by the checkers, and fixes
- 5.2 mechanism: "only a value comparison confirms" a global extremum was too absolute (both models). Now "a value comparison or an interval-wide f′ sign argument confirms it" (the source says "sign behavior or a value comparison"; the CED accepts the interval-wide sign form).
- 5.3 core: sign-chart breaks were "the critical points"; a point outside the domain of f (e.g. 1/x at 0) must also break the chart. Now "every x where f′ = 0 or f′ is undefined" (gpt).
- 5.4 core: critical point now requires c in the domain of f; mechanism table now opens "For f continuous at the critical point c" (gpt; counterexample with a removable jump).
- 5.5 mechanism: last row "f′ sign change at c, endpoints never compared | no" contradicted the accepted interval-wide sign row; now "only a local f′ sign change at c | no" (gpt, recheck3).
- 5.8 core: inflection point was defined by the f″ sign change; now "f is continuous and its concavity changes, shown by a sign change of f″" (gpt).
- 5.9 mechanism/steps: a peak or valley of f′ now explicitly means "rising to falling, or the reverse" (a local extremum alone is not sufficient in full generality; f″ may not exist there) (gpt). Core no longer says "Name f, f′ and f″ in every justification" (overstated CED; now "Name the function you mean").
- 5.11 mechanism: both shortcut rows now require the objective to be continuous on the interval (gpt; a one-critical-point shortcut fails on a disconnected domain).

## Suggestions applied
- 5.7 link: the second derivative shows a local max/min, then a global argument finishes it (gpt).
- 5.9 link: "a continuous f" added for the FTC reading (gpt).
- 5.12 core/steps: "attach dy/dx wherever y is differentiated" (the xy term's first summand has no dy/dx) (gpt).
- Overlaps (gpt/kimi): 5.9 core bullet "say which graph is given" repeated step 1, cut; 5.11 core "answer in context with units" repeated step 3, replaced with "keep only candidates inside the domain set up in 5.10"; 5.12 core repeated step 1, replaced by the d/dx(y²) chain-rule fact (y² row then dropped from the table).
- 5.8 link (gpt): a graph of f′ gives where f has extrema and inflection points, not their heights.

## Found in my own strict reads (not flagged by checkers)
- 5.1 mechanism: "Both hypotheses hold and are stated" mixed truth with what is written; now "Both hypotheses hold" (the stating is a scoring matter, already in step 1 and the Weak card).
- 5.5 mechanism: the accepted global forms need f continuous on [a, b]; intro now says so.
- 5.10 mechanism: the domain bullet used the garden's y = 40 − 2x without naming the garden; now "In the garden, ...".
- 5.6 Full credit tests h″(−2) as well (the source tests only 0 and 2 and infers the third interval).

## Checker mistakes rejected
None rejected: every defect finding was judged real (some are standard-calculus precision beyond AP level, e.g. 5.9's oscillating-extremum case, but the fixes were cheap and kept the text correct).

## Source problems (reported, not inherited)
- 5.6 practice_bridge: "confirm the sign chart is built from f', not f'" should read "built from f″, not f′" (lost prime; known).
- 5.7 practice_bridge: "check whether f'(c) is nonzero before ever naming a maximum or minimum from the Second Derivative Test" should read f″(c) (lost prime; the test needs f′(c) = 0 and f″(c) ≠ 0).
- 5.7 worked weak answer: computes k″(0) and then says "since f''(0) is not negative" (function name switches from k to f).
- 5.12 worked weak answer: "2x+0=0 and dy/dx=-2x" is not a coherent derivation (no dy/dx term exists to solve for). Draft shortens it to "d/dx(y²) = 0, so 2x + 0 = 0."
- 5.2 core/wsu: EVT stated "on a closed interval" without the continuity hypothesis.
- 5.6 wsu: "f′ increasing, which happens exactly where f″ > 0" is an overstated equivalence (x⁴: f′ increasing, f″(0) = 0).
- 5.9 core/wsu/am: peaks/valleys of f′ are called the points where f″ = 0 (f″ may not exist there, and f″ = 0 alone is not an inflection point).
- 5.11 worked strong answer: "A''(x)=-4<0 confirms a maximum" is a local argument for an absolute maximum; the draft adds "the only critical point on the domain" (CED single-critical-point shortcut). Source core also bundles justification and answer credit, which the CED treats as separable points.
- 5.12 wsu: "x²+y²=25 defines y as a function of x" (it defines two local branches).
- 5.4 wsu: sign changes stated as "required" for local extrema (they are sufficient under the test's hypotheses).
- 5.1 core: "the conclusion is only valid once both hypotheses are stated" conflates the theorem's truth with scoring.
All other primes in the snapshot (5.1 to 5.12, every field) read correctly: f″/h″/k″/m″ appear where the second derivative is meant, and f′ where the first is meant.

## Final status per topic
| Topic | Last check of final text | Result |
| --- | --- | --- |
| 5.1 | recheck3 | clean, both |
| 5.2, 5.3, 5.4 | recheck1 | clean, both (gpt source-only suggestions) |
| 5.5 | recheck4 | clean, both |
| 5.6 | run | clean, both (source-only suggestions) |
| 5.7 | recheck2 | clean, both (source-only suggestions) |
| 5.8 | recheck4 | clean, both |
| 5.9 | recheck3 | clean, both (gpt source-only suggestion) |
| 5.10 | recheck1 | clean, both |
| 5.11, 5.12 | recheck2 | clean, both (gpt source-only suggestions) |

No topic was edited after its last check.

## What the checkers cannot show
Sources are treated as truth except where a model or I flagged a defect; derived facts (NEW items below, the 5.5/5.11 justification tables) are judged as standard calculus only. Nothing has been rendered or human-read.

NEW (standard calculus, not in the topic sources): 5.7 mechanism "x³ has neither" (f″(0) = 0, no extremum); 5.12 table rows y³ → 3y²·dy/dx and xy → y + x·dy/dx; 5.8 table combining signs of f′ and f″ into shape; 5.3/5.4 domain conditions on critical points; 5.12 link to 7.3 slope fields.

## Validator
WARN lines: none. PROBLEMS: 0. Word totals: 3368 -> 2963 (-12%).
Tool note: validate.py reads any single digit in parentheses in answer_move as a step label, so f(0), f(4), g(0) etc. fail it; Full-credit answers were reworded ("At x = −1, 0, 4, 5, f = −2, 5, −27, −20") to avoid this.

## Cost
Gateway: about $2.14 in total (run, recheck1 and recheck2 $1.76; recheck3 and recheck4 $0.38). kimi-k3.1-pro was most of it (about $0.08 to $0.17 per call).
