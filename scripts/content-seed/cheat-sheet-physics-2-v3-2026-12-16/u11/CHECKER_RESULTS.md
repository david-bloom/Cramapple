# AP Physics 2 Unit 11 (11.1 to 11.8): checker results (2026-12-16)

Checkers: openai/gpt-6.1-sol and moonshotai/kimi-k3.1-pro, via `check_unit.py` (run, recheck1, recheck2). Raw output is in `check_out/`.

## Controls (plants.json)
| Topic | Field | Planted defect | gpt-6.1-sol | kimi-k3.1-pro |
| --- | --- | --- | --- | --- |
| 11.3 | mechanism table | the slope of an I-vs-ΔV graph gives R (it gives 1/R) | caught | caught |
| 11.4 | mechanism table | same current (series): more power in "the smaller R" (should be larger) | caught | caught |
| 11.5 | answer_move | 9.0 V − (1.8 A)(0.50 Ω) = 8.6 V (arithmetic slip; 8.1 V) | caught | caught |
| 11.6 | mechanism table | a resistor walked against the current "drops by IR" (should rise) | caught | caught |

Both models caught all four plants. Neither clean pass is known to be blind in any area of this unit. No plant sat in 11.1, 11.2, 11.7 or 11.8, so those topics have no direct control.

## Real defects found and fixed
From the first clean run (all from gpt-6.1-sol; kimi passed every topic):
1. 11.2, step 3: "zero everywhere on a loop broken at any point" also covered circuits with other paths. Now: "if the only path is broken, the current is zero in every element on it."
2. 11.5, Know: "the terminal potential difference falls below ℰ whenever current flows" left out the nonideal condition. Now: "A nonideal battery's internal resistance r ... while it supplies current I its terminal potential difference is ℰ − Ir, below ℰ." ("While it supplies current" also excludes a battery that is being charged.)
3. 11.6, Link: "one loop equation plus the junction rule gives two equations" did not hold in general. Now: "combine them with independent loop equations until there are as many equations as unknown currents."
4. 11.8, Know and step 1: τ = R_eq·C_eq had no condition. The Reference entry limits it to a circuit that reduces to one equivalent resistance and capacitance. That condition is now in both places.
5. 11.8, Know: "about 63% of final" needs the capacitor to start uncharged. Now: "charging from zero".

From recheck1 (gpt-6.1-sol; kimi flagged the Link too):
6. 11.2, table and step 2: "a complete path with no change in potential difference" (the CED's wording) also describes an ordinary ideal wire. Now the short row says "a zero-resistance path that bypasses elements, with no change in potential difference along it", and step 2 says "a path bypasses elements". The bypass wording is standard and is listed under NEW.
7. 11.5, table: "Adding an element" raises or lowers the equivalent resistance, but the same table lists ideal meters (zero or infinite R). Now: "Adding a resistor".
8. 11.8, Link: C = κε₀A/d was given without its geometry. Now: "for a parallel-plate capacitor".

## Own strict read (before recheck1, all eight topics)
- 11.1 table: the header "What the charge carriers do" did not fit its third row. Changed it to "What it means physically".
- 11.3: "doubling a wire's diameter makes A four times larger" assumes a round cross-section. Now "a round wire's", and "¼ as large".
- 11.4 Full credit: "3.0 A across 12 V" was awkward. Now "Bulb A, alone across 12 V: I = ...".
- 11.6 Know: "Fix a walking direction and an assumed current direction first" repeated step 1 for the same job. Replaced it with the published wsu point that the walking direction is free and need not match the current, so only consistent signs matter.
- 11.6 table: "battery, − to + terminal: rises by ℰ" is now "ideal battery".
- 11.8 table: "gaining charge" sat in the "acts like" column. Now "neither: charge building up".
All of these were in the recheck1 text. After recheck2 I read the final 11.2, 11.5 and 11.8 again and found nothing more.

## Suggestions
- No style suggestions were left open.
- Source-only notes (both models, every pass): the 11.3 published core says resistance can be read "directly from the slope" of a current-vs-potential-difference graph. That slope is 1/R. The draft's table already gives 1/R for I vs ΔV and R for ΔV vs I. Reported as a source defect.
- Source-only note (kimi, run and recheck2): the 11.8 published `practice_bridge` says the course asks only for a qualitative description of the initial and final RC states. The CED says students "should be able to mathematically describe initial and final states". The draft follows the CED. Reported as a source defect.
- Source-only note (gpt, recheck1): the published short-circuit definition (core, Reference, CED) does not say what is bypassed. This is the CED's own wording, so it is not reported as a defect. The draft adds the bypass (fix 6).

## Checker mistakes rejected
None. Every finding was either a real defect (fixed) or a source note.

## Final status per topic
| Topic | Final text checked by both models | Result |
| --- | --- | --- |
| 11.1 | recheck1 | clean |
| 11.2 | recheck2 | clean |
| 11.3 | recheck1 | clean (kimi made a source-only suggestion) |
| 11.4 | recheck1 | clean |
| 11.5 | recheck2 | clean |
| 11.6 | recheck1 | clean |
| 11.7 | run (unchanged since) | clean |
| 11.8 | recheck2 | clean (kimi made a source-only suggestion) |

## What the checkers cannot show
The checkers treat the sources as true. The following derived statements were judged on physics only:
- 11.3: R ∝ ℓ and R ∝ 1/A (round wire), and the graph table rows for ΔV vs I and for a curving graph
- 11.4: the power-comparison decision table
- 11.5: the series/parallel table rows "larger than the largest" and "smaller than the smallest"
- 11.6: the potential-vs-position table, and the meaning of a negative solved current
- 11.7: the resistor in/out table
- 11.8: the charging table
- the 11.8 → 10.6 Link, whose topic sources are in Unit 10

## WARN lines
There are two WARN lines, both accepted. They are the subscripts R_eq and C_eq in 11.8's core_idea and steps, which the brief lists as having no reliable Unicode form. Everywhere else, subscripts are written out in words: "terminal potential difference", "equivalent resistance", "total in = total out".

## Words (validate.py)
| Topic | Words before | Words after |
| --- | --- | --- |
| 11.1 | 216 | 245 |
| 11.2 | 210 | 265 |
| 11.3 | 214 | 220 |
| 11.4 | 202 | 230 |
| 11.5 | 231 | 253 |
| 11.6 | 229 | 228 |
| 11.7 | 191 | 220 |
| 11.8 | 226 | 277 |
| Total | 1719 | 1938 (+13%) |

WARN 2, PROBLEMS 0.

## Gateway cost
About $1.42 across 20 calls:
- run: $0.86 (gpt $0.17, kimi $0.69)
- recheck1: $0.40
- recheck2: $0.17
