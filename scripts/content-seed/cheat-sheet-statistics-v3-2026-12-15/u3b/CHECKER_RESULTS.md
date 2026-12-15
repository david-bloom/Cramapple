# AP Statistics Unit 3, topics 3.9 to 3.15: checker results (2026-12-15)

Checkers: openai/gpt-6.1-sol and moonshotai/kimi-k3.1-pro, via `check_unit.py`. Claude arbitrated every finding against the sources.

## Controls (plants.json)
| Topic | Field | Planted defect | gpt-6.1-sol | kimi-k3.1-pro |
| 3.9 | core_idea | variance of p̂₁ − p̂₂ is the *difference* of the variances | caught | caught |
| 3.13 | answer_move | z ≈ 2.43 instead of 2.12 (repointed after the SE fix to "z = (0.50 − 0.30)/SE ≈ 2.12") | caught | caught |
| 3.15 | core_idea | "every observed count at least 5" instead of every expected count greater than 5 | caught | caught |
| 3.11 | mechanism table | "convincing evidence of no difference" when 0 is inside | caught | caught |

Both models caught all four plants, so both clean passes are taken as informative. kimi's first clean call on 3.12 to 3.14 returned NO JSON; those topics were covered by recheck1 instead.

## Real defects found and fixed
- 3.9 Full credit labelled (1) and (3) only, skipping step 2 (random, 10%). Added (2): the stem gives no design, so random sampling and 10% must be stated as assumptions for each sample.
- 3.10 steps checked only large counts (no random or 10%). Step 1 now checks random and 10% (if sampling without replacement), then large counts; Full credit states the assumption.
- 3.10 Full credit interpretation used generic "population 1 / population 2": the stem has no context; the answer now says so and that a real answer names both populations and the response.
- 3.13 pooled SE: the published worked answer's 0.0942 is a rounding slip; √((45/110)(65/110)(1/60 + 1/50)) = 0.094147 → 0.0941. Draft uses 0.0941 and z ≈ 2.12 from the unrounded SE (SOURCE DEFECT).
- 3.13 steps omitted random and 10%; added, with the 10% condition limited to sampling without replacement (gpt, recheck1).
- 3.13 two-sided p-value row: first version used |z| inside a table cell (breaks the table markup); the rewrite left out z = 0 (gpt, recheck3). Final: "2·P(Z ≥ z) if z ≥ 0; 2·P(Z ≤ z) if z < 0".
- 3.14 "count the samples" missed randomized experiments (gpt, plant run on the clean 3.14 text). Core and step 1 now name "separate samples or randomized treatment groups" as homogeneity.
- 3.15 "a larger χ² gives a smaller p-value" needed "for a given df". Fixed.
- 3.15 steps omitted random and 10%; Full credit did not do step 3. Step 1 now includes them; Full credit opens with a labelled illustrative frame (α = 0.05; the table treated as one random sample under 10% of its population, classified on two variables) and concludes non-definitively.

## Suggestions applied or left
- Applied: 3.15 mechanism table now says which proportion the 10-count uses (p̂, p₀ or pooled p̂c) and that it counts successes and failures.
- Left: repeated source suggestions (3.10 wsu "as in 3.9" wording; 3.13 SE rounding; 3.15 means threshold) are source notes, reported below; the drafts already avoid them.

## Checker mistakes rejected
- gpt (plant run, 3.13 Weak): said the unpooled SE is ≈ 0.0895 and z ≈ 2.24. Wrong: 0.25/60 + 0.21/50 = 0.0083667, √ = 0.09147 → 0.0915, z = 2.19. Weak kept as published.
- kimi and gpt (plant run, 3.13): conclusion not in context. The stem has no context; the Full credit says so explicitly ("with context, name both populations and the response"). Both models passed it on recheck.

## Final status per topic
| Topic | Final text rechecked clean by both models |
| 3.9 | yes (recheck2) |
| 3.10 | yes (recheck3) |
| 3.11 | yes (run, unchanged since) |
| 3.12 | yes (gpt run, kimi recheck1; unchanged since) |
| 3.13 | yes (recheck4; source-rounding suggestion only) |
| 3.14 | yes (recheck1; unchanged since) |
| 3.15 | yes (recheck3; source suggestion only) |

My own final strict read found three more items, all fixed before recheck3: 3.10 step 1 grammar, the |z| pipe inside a table cell in 3.13, and the 3.15 Link ("no count threshold" sharpened to "check no success or failure counts", since n ≥ 30 is itself a threshold).

## What the checkers cannot show
Sources are treated as truth except where a model flagged a source line; derived facts (p-values from the published z and χ², the 3.9 SD and center, the pooled counts in 3.13, the large-counts values in 3.10) were judged as statistics only. Pedagogical fit, overlap with u3a topics and rendering were not checked by the models.

## WARN lines
None (validate.py: WARN 0, PROBLEMS 0).

## Word totals (validate.py)
3.9 225 → 278; 3.10 233 → 259; 3.11 246 → 223; 3.12 253 → 260; 3.13 206 → 264; 3.14 245 → 250; 3.15 234 → 311. TOTAL 1642 → 1845 (+12%).
