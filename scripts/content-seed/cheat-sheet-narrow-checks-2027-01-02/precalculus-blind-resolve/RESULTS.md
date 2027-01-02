# Precalculus blind re-solve

Phase 1 frozen 2027-01-02 13:21:43 -0500, before live.json was opened.
- 98f80b28c008678cb436c5ccff9583d0fd815f93e3f22647bdb9305e9d6ddf7b  blind_answers.json
- 9076a2a8246d4a352a840433c18d0930e57f785f1e53a3dd3921cf5f7cfa4e16  gpt_blind_answers.json

## Method

1. Solved all 58 questions from questions_only.json, with Python checks for the numeric and algebraic ones, and froze blind_answers.json.
2. openai/gpt-6.1-sol solved the same 58 from title and question only (10 batches, at most 6 at once, market cost $0.11). Its output was first displayed after both files were hashed.
3. Opened live.json and compared every point_attaining_answer, answer_move, weak_answer, common_point_loss and the score steps. The illustrative Score-card cases (1.3, 1.14, 4.11, 4.14) were recomputed.

Blindness: live.json and all drafts stayed closed until after the hash above. Caveat: the fact pack, an allowed source read in phase 1, discusses the same cases as several questions (at least 1.1, 1.3, 1.13, 2.2, 2.10, 2.13, 2.15, 3.7), so those solves were not free of outside hints. GPT did not see the fact pack.

## Findings: A 0, B 5, C 5

No final answer to any of the 58 questions is wrong.

| # | Topic, field | Exact quote | What is wrong | Evidence | Sev | Minimal replacement |
|---|---|---|---|---|---|---|
| B1 | 1.3 point_attaining_answer; same rule in core_idea, step 3 and common_point_loss | "Language describing a rate of change of a rate of change requires calculus and is not accepted in this course." | Too broad. The course itself requires describing how average rates change. Only the unsupported "increasing at an increasing rate" claim is the problem. | CED printed p. 32, 1.3.B.1-2: average rates of a linear function are changing at a rate of zero; of a quadratic, at a constant rate. Live's own example x^2 has rates 1, 3, 5 (constant change 2), so they increase but not at an increasing rate. | B | Worked example: "Concave up shows only that the average rates of change are increasing, not that they increase at an increasing rate; that extra claim needs calculus." Step 3: "State the result in that vocabulary; do not add 'at an increasing rate'." Core idea: add "You may say a quadratic's average rates change at a constant rate." |
| B2 | 2.14 how_this_becomes_points step 2; related line in core_idea; point_attaining_answer line 1 | "growing increases point to exponential growth" and "each jump is 10 times the last), which is exactly exponential behavior" | Growing increases alone do not show exponential. Followed literally, step 2 gives topic 2.6's weak answer. The worked example never gives the decisive constant ratio of outputs. | Topic 2.6 data 4, 7, 12, 19: increases 3, 5, 7 grow, ratios 1.75, 1.714, 1.583, and it is quadratic. Here 100/10 = 1000/100 = 10000/1000 = 10. CED 2.5.A.1 (p. 61): proportional outputs over equal input intervals. | B | Step 1 add "and the ratios of consecutive outputs". Step 2: "Constant output ratio: exponential. Increases that shrink: consider a logarithmic model. Growing increases alone do not prove exponential." Worked example line 1: "Outputs are multiplied by 10 each equal time step (100/10 = 1000/100 = 10000/1000 = 10), so the pattern is exponential, not logarithmic." |
| B3 | 3.13 point_attaining_answer line 1 | "Since x=-3 is negative, π must be added to the raw arctan result: θ = -π/4 + π = 3π/4, not -π/4." | The question is a conversion to polar coordinates, but r is never given. "Not -π/4" also needs r > 0. The Full-credit card does give r. | r = sqrt(18) = 3√2. (-3√2, -π/4) gives x = -3, y = 3, the same point. CED 3.13.A.1 (p. 98) allows negative r and many representations. | B | "With r = √((-3)²+3²) = 3√2 > 0 and x = -3 < 0, add π: θ = -π/4 + π = 3π/4. Polar coordinates: (3√2, 3π/4)." |
| B4 | 4.2 mini_example_question, with point_attaining_answer and answer_move | "It gives the drone position 5 seconds after the start" | The question never gives the unit of t or its starting moment, so the answer asserts facts the student was not given. (Unit 4, not on the exam.) | Question text: "A drone has x(t) in meters east and y(t) in meters north." | B | Question: "A drone has x(t) in meters east and y(t) in meters north of its launch point, t seconds after launch. What does (x(5),y(5)) represent?" |
| B5 | 4.7 point_attaining_answer | "So every generated point satisfies the circle equation." | Stops before step 2 of its own Score card: satisfying the equation does not show that the whole circle is traced. (Unit 4, not on the exam.) | For 0 ≤ t ≤ π the check still passes but only the upper half is traced, as live's own table says. Mild: CED 4.7.A.1 (p. 115) mentions only the substitution check. | B | Add "3. Check the t-interval: 0 ≤ t ≤ 2π traces the whole circle once." |
| C1 | 2.3 answer_move | "a valid model needs b > 0, b ≠ 1" | In a growth question b > 1 is needed; b = 0.5 passes this test but decays. The Know table does state b > 1 for growth. | 200(0.5) = 100 < 200 | C | "an exponential growth model needs b > 1" |
| C2 | 2.9 point_attaining_answer | "the whole point of this topic is fluency without a calculator" | Overstated; the topic also covers estimates with technology. | CED 2.9.A.2, p. 68 | C | "since an exact value was asked for" |
| C3 | 4.5 point_attaining_answer | "Most x-values inside the circle" | Every x with -5 < x < 5 gives two y-values. | y = ±√(25-x²), nonzero there | C | "Every x-value with -5 < x < 5" |
| C4 | 4.3 point_attaining_answer | "Compute (y(4)-y(1))/(x(4)-x(1))" | Omits x(4) ≠ x(1), which the Full-credit card has. | division by zero otherwise | C | add "provided x(4) ≠ x(1)" |
| C5 | 2.10 and 2.12 answers | "f⁻¹(x) = log₃ x"; "3·log_b x = log_b(x³)" | x > 0 not stated. Domain is not asked for, and 2.10's Know table has it. | log domain | C | optional "(x > 0)" |

## Ambiguous or under-specified questions

- 1.4: the stem calls the data "a polynomial's values", then has the student deny that it is polynomial. Say "A table of values at equally spaced inputs".
- 1.13: "decreasing at a factor of 2" can be read as division by 2. Live's answer is the safe one (multiplier 0.5), and the fact pack documents this as an error in a real response.
- 1.14: no prediction year. Live handles it by labelling x = 5 as illustrative.
- 2.6: a forced choice between two models, neither exact. Live says so.
- 3.5: does not say whether the cosine model includes a phase shift. Live's weak answer does say "no phase shift".
- 3.13: no r or sign convention (B3).
- 4.2: no time unit (B4).
- 4.4, 4.7: no t-interval, so full coverage of the circle is not determined.
- 4.14: no context. Live supplies a labelled illustrative one, and its arithmetic is right (40, 60).

## Source note, outside live text

docs/product/AP_PRECALCULUS_CED_FACT_PACK.md says of decimal errors: "the first rounding/presentation slip in a question is forgiven; the second and later ones are not." The scoring note it quotes says the opposite: the first error does not earn the point and later ones remain eligible. I compared only the pack's own quotation, not the scoring guidelines. I did not find the word "forgive" in live.json.

## Weak answers

All 58 weak answers are wrong or insufficient, as live says. The reason given holds in every case except the breadth of the 1.3 reason (B1).

## Per-topic comparison (my blind answer / GPT / live)

- 1.1: agree
- 1.2: agree
- 1.3: conclusion agrees; B1 on the blanket reason
- 1.4: agree; stem oddity, see ambiguous list
- 1.5: agree
- 1.6: agree
- 1.7: agree
- 1.8: agree
- 1.9: agree
- 1.10: agree
- 1.11: agree
- 1.12: agree
- 1.13: agree; GPT notes 'factor of 2' can mean division by 2
- 1.14: agree
- 2.1: agree
- 2.2: agree
- 2.3: agree; C1
- 2.4: agree
- 2.5: agree
- 2.6: agree
- 2.7: agree
- 2.8: agree
- 2.9: agree on 3; C2
- 2.10: agree
- 2.11: agree
- 2.12: agree
- 2.13: agree
- 2.14: conclusion agrees; B2 on step 2 and worked-example evidence
- 2.15: GPT DISAGREES (calls base 1/2 valid). Arbitrated for live: CED 2.15 states n > 1, and live says the algebra still holds
- 3.1: agree
- 3.2: agree
- 3.3: agree
- 3.4: agree
- 3.5: agree
- 3.6: agree
- 3.7: agree
- 3.8: agree; GPT notes pi is also a (non-least) period
- 3.9: agree
- 3.10: agree
- 3.11: agree
- 3.12: agree
- 3.13: conclusion agrees; B3 on missing r and r > 0
- 3.14: agree
- 3.15: agree
- 4.1: agree
- 4.2: position agrees; B4 on the unstated time unit
- 4.3: agree
- 4.4: agree
- 4.5: agree; C3
- 4.6: agree
- 4.7: Full-credit card agrees; worked example incomplete, B5
- 4.8: agree
- 4.9: agree
- 4.10: agree
- 4.11: agree
- 4.12: agree
- 4.13: agree
- 4.14: agree

## Not checked

Hooks, reference entries and practice links were not reviewed. Know cards were read for only 9 topics (1.3, 2.3, 2.9, 2.10, 2.12, 2.14, 3.13, 4.2, 4.7), as context. Rendering was not checked. No database access.
