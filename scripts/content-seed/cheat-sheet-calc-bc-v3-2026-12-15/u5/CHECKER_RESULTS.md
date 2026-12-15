# Checker results: AP Calculus BC, Unit 5 (5.1 to 5.12), reuse folder

Checkers: openai/gpt-6.1-sol and moonshotai/kimi-k3.1-pro, via `check_unit.py`. Raw output is in `check_out/`. The drafts start from the AB v3 drafts (`ab_reused_seed.json`). Weak and Full credit were rebuilt from BC's own worked examples, and the AB hook field was dropped.

Kimi returned NO JSON for the 5.7 to 5.9 batch in the first run. I reran Kimi alone (`CHECK_MODELS=kimi ... run "5.1;5.7"`) to get its 5.7 plant control. That overwrote Kimi's first-pass `run_clean_0/1` and `run_plant_0/1` files. The originals are kept in `check_out/kimi_firstpass_overwritten/`: they flagged only the 5.3 overlap and the 5.5 source suggestion, and caught the 5.1 plant.

## Controls (plants.json)
| Topic | Field | Plant | GPT | Kimi |
|---|---|---|---|---|
| 5.1 | core_idea | dropped "and differentiable on (a, b)" from MVT | caught | caught |
| 5.7 | core_idea | swapped min and max in the Second Derivative Test | caught | caught (rerun) |
| 5.12 | mechanism table | xy → "x·dy/dx" (lost the y term) | caught | caught |

## Real defects found and fixed
- 5.1 (GPT, run and recheck1): the table row "sum or product of familiar differentiable functions" (from AB), and then my "built from functions differentiable on all of [a, b]", did not guarantee the hypotheses (for example 1/(x − 2) on [0, 4]). Final row: "f differentiable on an open interval containing [a, b], such as any polynomial | one sentence justifies both: differentiable implies continuous".
- 5.3 (both, overlap): the core bullet "Answer in x-intervals and name f′" repeated step 3. Cut from the core.
- 5.7 (GPT): "f concave up (f″(c) > 0)" assumed concavity on a neighbourhood. The mechanism is now "f′(c) = 0 and f″(c) > 0 force f′ < 0 just left of c and f′ > 0 just right".
- 5.7 (both, suggestion applied): "or undefined" was added to the inconclusive case (core and step 3), matching BC's am and pb.
- 5.8 (GPT): step 2 said concavity needs f″ only. It now reads "from f″, or from where f′ increases or decreases". Then Kimi: "claim no concavity" could be read as asserting absence, so it now says "make no concavity or inflection-point claim". The Weak line now says "a sign change of f′, with f continuous there, marks a local extremum", and the Full credit says "assuming f is continuous there".
- 5.9 (Kimi): "the graph of f′ itself only crosses zero at x = 5" implied it was the only zero. It now says "simply crosses zero there" (the source's wording).
- 5.10 (GPT): "no length can be negative, so the constraint bounds the variable" was too general. It now says "The domain comes from the constraint and the context". The overlap between the core and the substitution bullet was fixed by replacing that bullet with the mechanism: treating y as a constant gives dA/dx = y = 20 − x, while A(x) = 20x − x² gives 20 − 2x.

## Suggestions applied
- 5.10: closed domain explained as "(the endpoints are zero-area rectangles)".
- 5.12: "(x = 0 is not on the curve, since 0 ≠ 10)" added before dividing by x.

## Source problems reported (not edited)
- 5.5 core, wsu, hp, am, pb and the strong answer state that only the Candidates Test justifies an absolute extremum. The CED (and the BC brief) also accept an interval-wide f′ sign argument, or a local extremum that is the only critical point. The draft keeps AB's correct table. Both checkers agreed.
- 5.6 core ("decided entirely by the sign of f″") and hp: increasing or decreasing f′ also justifies concavity (GPT).
- 5.8 strong answer: it calls x = 2 a local maximum without assuming continuity (both checkers). The draft adds the assumption.
- 5.8 strong answer: "an inflection point requires evidence about concavity from f″" is too narrow (GPT).
- 5.11 am, pb: "or apply a derivative test" needs the single-critical-point condition to be a global argument (GPT).
- 5.12 am, pb: "any term mixing x and y requires the product rule" overgeneralizes (for example sin(x + y) uses the chain rule) (GPT).

## Checker mistakes rejected
None. The 5.9, 5.10 and 5.12 "verification note" suggestions needed no action.

## Final status per topic (final text checked clean by both models)
| Topic | Last check |
|---|---|
| 5.2, 5.4, 5.5, 5.6, 5.11 | run (unchanged since) |
| 5.12 | recheck1 |
| 5.1, 5.3, 5.7, 5.10 | recheck2 |
| 5.8, 5.9 | recheck3 |

Kimi returned NO JSON for 5.1 and 5.3 in recheck1. Both passed in recheck2.

## Labelled illustrative values (recomputed)
5.4 f′(x) = 3 − x; 5.5 critical points 1 and 4, f = 3, 1, 7, 5; 5.6 f(x) = x³ − 3x; 5.7 f(x) = −(x − 2)⁴.

## What the checkers cannot show
They treat the sources as true. Derived facts (5.1's "no c exists", 5.12's "no horizontal tangent", 5.10's domain 0 ≤ x ≤ 20) were judged on the mathematics only.

## WARN lines
None. validate.py: TOTAL words 2378 -> 2781 (+17%), WARN 0, PROBLEMS 0.

## Parent pass (parent1, gpt-6.1-sol over all topics) and fixes
- 5.11 defect: Weak said a "derivative test" alone would justify the maximum. Now: a global argument (an interval-wide sign of A′, or the only critical point with a derivative test). parentfix1 "5.11": clean on both models.
