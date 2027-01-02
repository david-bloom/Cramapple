# AP Calculus BC cheat sheets: number tracing (2027-01-02)

Scope: all 111 live topics, all 9 text fields each. Report only; nothing was edited. `reference_and_hooks.json` is empty for this subject.

**Result: no wrong number (A = 0). B = 5, C = 4.** The B findings are two outdated notes, one unlabelled set of added values and two "about" mismatches.

## Method

1. `build_inventory.py` extracts every numeric token (integers, decimals, superscripts, subscripts, ½, π, ∞) into `inventory.json`. A fraction counts as its separate integers. Step markers and "step N" references are skipped.
2. Each derived number is marked inside an exact live quote in a `recompute_*.py` script and tied to a sympy, exact-fraction or numeric check. If the live text changes, the quote is reported as missing. Results are in `ledger_*.json`.
3. Tokens not marked as derived were listed and read, to find any missed: all those outside the question that the rules could not place, and those following =, ≈ or →. Both lists were read in full; none had been missed.
4. `sweep_equalities.py` is a second check that does not use the ledger: it parses plain numeric relations straight from the text. It tested 66; 63 hold. The other 3 are numbered-list markers misread as decimals (2.8, 2.9, 3.6).
5. The full text was read for rules, source claims, card-against-card consistency and whether each weak number follows from its stated error. Worked examples were also compared with the earlier published `source_snapshot.json`.

Rerun: `python3 -I recompute_u1_3.py` (and `u4_5`, `u6_7`, `u8`, `u9_10`), then `python3 -I build_inventory.py`. Each takes about 2 seconds. Sympy is the copy already installed for the user; `trace_lib.py` adds its path because `-I` hides it.

## Counts

| Class | Tokens |
| --- | --- |
| GIVEN | 1,766 |
| DERIVED | 1,312 |
| RULE | 739 |
| TOPIC REF (the number exists; purpose checked by reading) | 169 |
| ILLUSTRATIVE | 135 |
| INDEX (subscripts such as x₀, P₃) | 68 |
| SOURCE FACT (the year 2025) | 3 |
| Total | 4,192 |

The split between GIVEN, RULE and ILLUSTRATIVE is made by rules in the script, so it is approximate at the edges. DERIVED is marked by hand.

- Derived numbers recomputed by script: 1,190 of 1,312 (90.7%), through 497 quote checks; all pass.
- Derived numbers checked by hand: 122 (9.3%), through 62 quote checks. These are mostly wrong expressions in weak answers, and values read straight off the problem.
- On the first run 10 quote checks failed. All were faults in the scripts (a float compared with an exact fraction; an unsimplified tan²/sec² identity), not in the text. They were fixed and rerun.

## Findings

| # | Topic | Field | Exact quote | What is wrong | Evidence | Sev. | Suggested replacement |
| --- | --- | --- | --- | --- | --- | --- | --- |
| 1 | 4.5 | answer_move | "(Constant corrected to 12 + e², so that the point (1, 2) is on the curve.)" | Outdated note. The live question already says 12 + e^2, so the student is told of a correction to a number they never saw. | Snapshot question had "= 20"; live question has "= 12 + e^2". The maths is right: 3·1·2² + e² = 12 + e². | B | Delete the note. Start "Full credit: For 3xy² + eʸ = 12 + e² with x = 1, …" |
| 2 | 7.4 | answer_move | "(Assumed for this model answer, beyond what the question states: the slopes depend only on y, are positive below y = 5, and are 0 along y = 5.)" | False as it stands. The live question states all three facts. | Live question: "whose slopes depend only on y, shows positive-slope segments … and horizontal segments along y = 5". The snapshot question did not. | B | "(Given: the slopes depend only on y, are positive below y = 5, and are 0 along y = 5.)" |
| 3 | 10.12 | answer_move | "For P₂ centered at x = 1, with max \|f‴(x)\| = 60 for x between 1 and 1.1" | Added values with no label. The question gives only 0.01. The arithmetic is right: 60/3! · 0.1³ = 0.01. | The guidelines require a label on added figures. The values match the 2025 BC scoring example quoted in the fact pack (60/6 · (0.1)³ = 0.01), so they are also a released exam's numbers. | B | Start "Full credit: (Illustrative numbers, chosen for this model answer.) For P₂ …". Consider different values if released exam numbers should not be reused. |
| 4 | 4.1 | point_attaining_answer | "decreasing at about 3.2 degrees Celsius per minute" | "About" on an exact given value; the Full-credit card says "at a rate of 3.2". | Question gives C'(4) = -3.2. | B (mild) | "decreasing at 3.2 degrees Celsius per minute" |
| 5 | 4.3 | point_attaining_answer | "decreasing at about 15 gallons per minute" | Same as 4.1; the Full-credit card says "at 15 gallons per minute". | Question gives V'(8) = -15. | B (mild) | "decreasing at 15 gallons per minute" |
| 6 | 5.5 | what_students_need_to_understand | "CED global justifications" | Source label too broad. The f′-sign-across-the-interval row is not in the CED text found; the fact pack traces it to scoring guidelines. The maths is right. | CED FUN-4.A.3 and FUN-4.A.8 cover the other accepted rows. | C | "Accepted global justifications" |
| 7 | 2.3 | how_this_becomes_points | "Find the two table rows closest to the target x-value, one on each side when possible." | x = 5 is itself a row in the example, so "closest" could be read as including it. | Table lists f(5) = 20; the answer uses x = 3 and x = 7. | C | "Find the nearest table row on each side of the target x-value, when possible." |
| 8 | 6.7 | answer_move, point_attaining_answer | "the particle ends 6 units to the left" | Left assumes that positive means right, which is not stated. | The question names no direction. | C | "6 units in the negative direction" |
| 9 | 7.6 | mini_example_question | "integrates the left side as ln\|y\| dx" | Stray "dx" after an antiderivative. | Notation. | C | "integrates the left side as ln\|y\|" |

## Source facts

- The scoring claims in 4.4, 4.5 and 4.6 that name 2025 match the fact pack's notes on 2025 Question 6. They were not checked against the scoring guidelines themselves, which are not among the sources supplied.
- Checked in the CED text: the epsilon-delta exclusion (1.2), three places after the decimal point (2.8), the list of assessed convergence tests and the quoted sentence (10.8), nonrepeating linear factors (6.12), regrouping (10.9) and the constant of integration (7.6).

## Could not trace

No number was left untraced. The numbers in finding 3 trace to a released exam, not to the question.

## Not checked

- Numbers written as words ("two", "half") were read, not counted. The constant e is counted only through its exponents.
- RULE numbers were checked by reading against standard calculus and, where the CED states the formula, the CED. Some were also confirmed by script.
- The link between each quote and its formula was written by hand.
- How the pages display was not checked, nor whether the same notes appear in the live AP Calculus AB text.

Cost: $0 in gateway calls. No second-opinion model was used.
