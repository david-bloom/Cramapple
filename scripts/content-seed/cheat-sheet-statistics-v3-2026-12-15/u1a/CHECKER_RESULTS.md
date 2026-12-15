# Checker results: AP Statistics Unit 1, topics 1.1 to 1.7 (u1a), 2026-12-15

Checkers: openai/gpt-6.1-sol and moonshotai/kimi-k3.1-pro, via `check_unit.py` (clean and planted copies, then clean-only rechecks). Raw output: `check_out/`.

## Controls (plants.json)
| Topic | Field | Plant | GPT | Kimi |
| 1.2 | mechanism | Discrete and Continuous swapped in the countable-values row | caught | caught |
| 1.3 | Full credit | 40/100 = 0.04 (arithmetic slip) | caught | caught |
| 1.6 | Full credit | median closer to Q₃ than Q₁, then "skewed right" | caught | caught |
| 1.7 | Know | outlier rule "more than 3 standard deviations" | caught | caught |

Both models caught all four plants. No planted area has an untrusted clean pass. The plants still match the final text.

## Real defects found and fixed
- 1.3 mechanism: "Not a proportion" was too absolute; dividing by the number of categories can match by coincidence (GPT). Now reads "Not the relative frequency in general; it can exceed 1".
- 1.6 Know, mechanism, steps: "only a skew direction" and "the longer side names the skew" read as an automatic rule (GPT). The two models then disagreed about symmetry: GPT said a balanced boxplot can suggest rough symmetry, and Kimi said the source and scoring guideline bar a symmetry claim from a boxplot. Final text: a clearly longer side is *evidence of* skew, modality and normality are never claimed, and no symmetry claim is made from a boxplot (the step says "where one side is clearly longer"). Both models passed this text.
- 1.6 Weak: the Weak answer named the boxplot, so it did not skip "check which graph" (GPT). Step 1 now reads "Name the graph given and the shape claims it can support", and the Weak line says it breaks step 1.
- 1.7 mechanism and Weak: "a combined median needs every value" was too absolute; equal medians fix it, for example (GPT). Now "not in general" and "two group medians alone do not, in general, determine ...".
- 1.1 Full credit (3): the first version described a comparison without making one (GPT). The second version said the mean is evidence "only when" compared with a baseline, which contradicts the published answer (Kimi). Final: the mean is evidence gathered toward the question, but by itself it cannot establish an increase; that needs a baseline comparison.
- 1.2 Link: two problems were fixed. "Chi-square" for one categorical variable was confusing because goodness-of-fit was removed and 3.14 and 3.15 use two-way tables. "Regression" for one quantitative variable was wrong. A later "picks the inference" wording overstated the rule. Final: "The type guides later inference: for example, proportions (Unit 3) ... means (Unit 4) ...".
- 1.4 step 3: "always convert to relative frequencies" was too broad, because counts on a common scale compare counts (GPT; Kimi suggested the same). It now says "If the scales differ, put both on one scale: relative frequencies to compare proportions."

## Own strict read (step 7), changes made before recheck4
- 1.1 mechanism: "answers nothing until" softened to "does not answer the question until".
- 1.4 Link: dropped "built from conditional relative frequencies" (side-by-side bar charts may use counts).
- 1.5 Link: "a dotplot or stem-and-leaf plot is how you check" became "a graph of the sample data (such as a dotplot)", since any graph of the sample can serve.
- 1.5 table header: "gap inside one bin" became "gap within one bin's range" (dotplots have no bins).
- 1.6 Full credit (1) was aligned with the new Know wording.

## Suggestions left
- 1.1 (GPT, recheck6): label restating the question as a habit, not a scoring requirement. The draft makes no scoring claim about it; the steps format is the house shape. Left.
- Source-only suggestions (1.1, 1.4, 1.6, 1.7): see source defects below. The drafts already avoid them.

## Checker mistakes rejected
None outright. The GPT note at 1.7 (recheck1) was a "no correction needed" confirmation of the two added formulas.

## Source problems (published fields, not edited)
- 1.6 worked example `q`: "a right-shifted median line within the box" contradicts the strong answer ("median positioned closer to Q1 than Q3") and right skew. It should read "a median line closer to Q₁ than to Q₃". All checkers flagged it. The draft follows the strong answer.
- 1.6 `hp`/`cpl`/`am`: "Never call a boxplot symmetric" is broader than the scoring-guideline wording the CED excerpt quotes ("just 'symmetric'"). Not carried as a blanket rule.
- 1.6 `core`, 1.5 `core`, 1.2 `core`, 1.7 `hp`: exam statistics and scoring claims ("most repeated scoring error", "2026 released FRQ tests this", "scored as a category error, not partial credit", "earns only partial credit") are not carried, per the brief.
- 1.4 `core`: "categories have no inherent order" is false for ordinal variables (both checkers). The draft says "not points on a number line".
- 1.1 `core`/`hp`: "earns no points itself; expect no item that tests 1.1 in isolation" is not supported by the CED excerpt. Not carried.
- 1.7 worked example strong: "don't determine the combined median without knowing every individual value" is slightly too absolute. The draft says "in general".

## Final status per topic (last check on the final text)
| Topic | Last check | GPT | Kimi |
| 1.1 | recheck6 | pass (one suggestion, left) | pass (source-only suggestion) |
| 1.2 | recheck6 | clean | clean |
| 1.3 | recheck1 | clean | clean |
| 1.4 | recheck5 | pass (source-only suggestion) | pass (source-only suggestion) |
| 1.5 | recheck4 | clean | clean |
| 1.6 | recheck3 | pass (source-only suggestions) | pass (source-only suggestion) |
| 1.7 | recheck1 | pass (confirmation note) | clean |
Every topic's final text was rechecked by both models.

## What the checkers cannot show
Sources are treated as truth. Derived facts (the weighted-mean formula, s/√n, the "a single mean cannot show an increase" logic) are judged on general statistics only. Rendering and human reading are not done.

## Validator
WARN: 0, PROBLEMS: 0. Words 1676 -> 1474 (-12%).

## Cost
About $1.96 across run and recheck1 to recheck6, as the sum of the script's per-call cost lines. Kimi calls are about 4 to 6 times GPT's cost.
