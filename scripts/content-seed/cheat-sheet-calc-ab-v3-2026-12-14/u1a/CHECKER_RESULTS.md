# Checker results: AP Calculus AB, topics 1.1 to 1.8 (u1a), 2026-12-14

Checkers: openai/gpt-6.1-sol and moonshotai/kimi-k3.1-pro, through `cheat-sheet-v3-tools/check_unit.py`. Raw output is in `check_out/`.

## Controls (plants.json)
| Topic | Field | Plant | gpt-6.1-sol | kimi-k3.1-pro |
| 1.3 | core_idea | filled dot and open circle swapped (open circle "shows f(c)") | caught | caught |
| 1.5 | mechanism | quotient row A ≠ 0 over 0 given as "0" | caught | caught |
| 1.6 | answer_move | lim x→3 (x + 3) = 9 (arithmetic slip) | caught | caught |
| 1.8 | core_idea | squeeze theorem with the lower bound's limit condition dropped | caught | caught |

Both models caught 4 of 4, so neither clean pass is known to be blind in these areas. All plants still match the final text (asserted).

## Real defects found and fixed
- 1.3 mechanism (gpt): the hole row said "open circle at height L" without saying both sides approach it, so it did not establish the one-sided limits. Now "Both sides approach an open circle at height L; filled dot at another height".
- 1.6 Link (gpt): "a rewrite like this one finishes it" overgeneralized (some difference quotients need trig limits; |h|/h has no limit). Now "algebraic rewrites like this one often evaluate those limits".
- 1.6 step 3 (gpt, then both): "Substitute into the rewritten form" lacked a condition; the first fix ("if it is defined at c") was still too weak (defined is not continuous). Final: "Substitute if the rewritten form is continuous at c (as a polynomial is); otherwise keep analyzing."
- 1.7 mechanism (both): the substitution row ("substitution gives a real number, that is the limit") lacked a continuity condition. Now cued by function type: "Polynomial, or rational with denominator ≠ 0 at c | substitute (1.5)".
- 1.7 mechanism and Full credit (kimi): "0/0 with a square root" overgeneralized the conjugate cue; the Reference entry says conjugate of a sum or difference. Now "0/0 with a radical sum or difference", and the Full credit matches.
- 1.7 steps (kimi suggestion, then gpt defect): step 1 classified "nonzero over 0" but the table had no row for it; a row was added ("no real limit; check each side's sign") and the "Graph or table given" row was dropped for space. Later gpt flagged step 3 ("carry out the method and state the limit") as never demonstrated, since the published example asks only which method to consider first; the steps were cut to two, ending at naming the method.
- 1.5 step 2 (gpt): step 1 lists composites but step 2 did not check that the outer function is continuous at the inner limit; added.

## Found in my own strict read (then rechecked)
- 1.1 mechanism table used unlabelled numbers ([2, 5], t = 4) in cells; rewritten with letters.
- 1.2 exclusion now quotes the CED scope exactly ("not assessed on the AP Calculus AB or BC Exam").
- 1.5 mechanism intro claimed the quotient property is "the one that most often fails" (an unsupported frequency claim); now "Quotients, sorted by the two limits:".
- 1.7 core bullet 1 restated step 1 as a procedure; now states what decides the method (the substituted form and the representation given).
- 1.8 Link softened from "are what give" to "are the limits behind" the derivatives of sin x and cos x.

## Suggestions left
- 1.1 (both models, every pass): the published worked answer calls the limit of average velocities "speed". Both agree the draft's correction (velocity, with speed as its absolute value) is right and should stay. Reported as a source defect, not changed in the source.
- 1.7 (gpt): note that the substitution, bounded-product and nonzero-over-0 cues are standard calculus rather than supplied facts. Listed as NEW in the report.

## Checker mistakes rejected
None. Every defect raised was a real (if strict) mathematical condition and was fixed.

## Final status per topic (clean text, both models)
| Topic | Last check | gpt-6.1-sol | kimi-k3.1-pro |
| 1.1 | recheck1 | pass (source suggestion only) | pass (source suggestion only) |
| 1.2 | recheck1 | clean | clean |
| 1.3 | recheck1 | clean | clean |
| 1.4 | run (unchanged since) | clean | clean |
| 1.5 | recheck5 | clean | clean |
| 1.6 | recheck3 | clean | clean |
| 1.7 | recheck6 | clean | clean |
| 1.8 | recheck1 | clean | clean |

No topic was edited after its last check.

## What the checkers cannot show
Sources (published fields, worked examples, Reference entries, CED excerpt) are treated as true; facts beyond them are judged as standard calculus only. The checkers do not see the sibling u1b drafts, so overlap between Links here and 1.9 to 1.16 content was judged by me alone. Nothing has been rendered or human-read.

## WARN lines
None.

## Word totals (validate.py)
TOTAL words 747 -> 1812 (+143%). Per topic: 1.1 110→237, 1.2 93→234, 1.3 92→235, 1.4 94→218, 1.5 96→208, 1.6 93→222, 1.7 75→215, 1.8 94→243.

## Gateway cost
About $1.62 in all (run about $0.70; rechecks 1 to 6 about $0.92). kimi-k3.1-pro accounts for about 80 percent.
