# Fact pack audit against the CED: Calculus AB/BC, Precalculus, Statistics

Report only. No pack, live text, database or git change was made. Page numbers are printed CED pages. CED content is paraphrased; quotes are a few words at most.

Severity: **A** = would make content or grading wrong. **B** = misleading, incomplete or internally contradictory.

## Counts

| Pack | A | B |
|---|---|---|
| Calculus AB/BC | 2 | 9 |
| Precalculus | 2 | 7 |
| Statistics | 4 | 10 |
| Total | 8 | 26 |

## Editions

- Statistics: the PDF is the "Effective Fall 2026" five-unit edition, the same edition as the pack. No edition differences are reported as errors.
- Precalculus and Calculus: the PDF SHA-256 matches the value recorded in each pack.

## Coverage

| Pack | Lines | Compared with the CED | Not verifiable from the CED |
|---|---|---|---|
| Calculus | 1-453, all read | 23-83 scope, exam, weights, practices; 85-129 skills; 131-166 topic/practice grid (against page images, pp. 18-21); 168-208 titles; 210-427 CED claims, exclusions, formulas, EK quotations | Scoring Guidelines, Chief Reader and sample-response claims in 253-427; database history in 17-21, 137-140, 216-235, 353 |
| Precalculus | 1-206, all read | All Units 1-3 claims, titles, weights, exam format, directions, formulas, Appendixes A and B | Chief Reader means and quotes, 2025 Scoring Guidelines, 2025-vs-2026 scratch-paper wording (142) |
| Statistics | 1-269, all read | Exam structure, weights, 55 skill tags, practices, archetypes, task verbs, removals, all topic entries, formula sheet, sample questions and sample scoring | Chief Reader and 2025/2026 FRQ claims, old topic numbers in section 8, Bluebook/Desmos/booklet claims |

Precalculus Unit 4 (not assessed) was checked only for topic titles and its not-assessed status.

## The corrections dated 2027-01-02

Two of the three are in these packs; the third is in the Physics 1 pack and was not checked here.

- Precalculus line 141 (penalize once): the summary now agrees with the pack's own quotation. The source document is not available here.
- Precalculus line 174 (function versus rate of change "at an increasing rate"): right. Supported by the Unit 1 overview (p. 25), sample MCQ 2 (p. 134), sample MCQ 22 (p. 145), 1.3.B.1-2 (p. 32) and Appendix A (p. 165). Live precalculus 1.3 still carries the old error (see "Live text" below).

## Findings: Calculus AB/BC

| ID | Line and quote | What the CED says | Sev. | Replacement |
|---|---|---|---|---|
| C1 | 27: "Within Unit 6, Topics 6.12 and 6.13 are also BC-only." 212: "AB scope excludes all of Units 9 and 10, linear partial fractions, and improper integrals." Topic map 192, 196, 200 tags only 6.12 and 6.13 | Six topics in Units 6-8 are BC only: 6.11 (p. 123), 6.12 (p. 124), 6.13 (p. 125), 7.5 (p. 136), 7.9 (p. 140), 8.13 (p. 159); also shaded on p. 20. The pack contradicts its own lines 138, 216, 233 and 327 | A | 27: "Units 9 and 10 are BC-only. Six topics in the shared units are also BC-only: 6.11 Integration by Parts, 6.12 Linear Partial Fractions, 6.13 Improper Integrals, 7.5 Euler's Method, 7.9 Logistic Models and 8.13 Arc Length." 212: "AB scope excludes all of Units 9 and 10 and topics 6.11, 6.12, 6.13, 7.5, 7.9 and 8.13." Add "(BC only)" after 6.11, 7.5, 7.9 and 8.13 in the topic map; 8.13's title is "The Arc Length of a Smooth, Planar Curve and Distance Traveled" |
| C2 | 412: "endpoint testing must use one of the six tests named in Topic 10.8's boxed exclusion" (also 218 and 402, "closes the entire in-scope convergence-test list to exactly six") | Geometric series (10.2, p. 182) and harmonic and p-series (10.5, p. 185) are required content for deciding convergence, and absolute convergence implies convergence (10.9, p. 189). The CED's own model solution settles an endpoint by calling the series a convergent p-series (p. 224) | A | 412: "Endpoints may be settled by any of the six tests in Topic 10.8, by recognizing a geometric, harmonic or p-series (10.2, 10.5), or by absolute convergence (10.9). The CED's sample solution uses 'convergent p-series' at one endpoint (p. 224)." Add to 218 and 402: "The six-test list does not exclude geometric-series, harmonic and p-series recognition or absolute convergence, which are required content." |
| C3 | 251: "scoped to three canonical patterns ... Stay within these patterns; do not invent exotic DNE cases the CED doesn't illustrate." (245: illustrative examples "function as the real boundary") | LIM-1.C.4 (p. 35) introduces the three as "some ways" a limit might not exist. The side panel also lists 1/x at 0, which the pack omits. They are examples, not a cap | B | "LIM-1.C.4 names unbounded behavior, oscillation and unequal one-sided limits as some ways a limit can fail to exist. The illustrative examples are 1/x², 1/x, sin(1/x) and \|x\|/x at 0. They are examples, not a closed list." In 245 delete "which function as the real boundary" |
| C4 | 263: the "Failure to present this structure" quotation is given as the product/quotient-rule note | On p. 51 that sentence is about showing a **difference quotient** when estimating a slope from a table (topic 2.3). The product-rule expectation follows, introduced by "Similarly". The pack never states the difference-quotient requirement | B | "Topic 2.3: when a derivative is estimated from a table, the difference quotient with values must be shown; the CED says omitting it costs the point even if the number is right (p. 51). Topics 2.8-2.9: similarly, show the product-rule structure and import the values." |
| C5 | 380: "Do not treat a specific integrand notation as CED-mandated"; 382: the CED never writes a componentwise form | True of the EK text only. The CED's sample scoring (p. 222) writes the integral of √((dx/dt)²+(dy/dt)²) for distance, the same root for speed, and a component-form acceleration vector, with points for the definite integral, speed equation and vector | B | Add to 380 and 382: "The EK text gives no formula, but the CED's sample Question 3 scoring (p. 222) uses √((dx/dt)²+(dy/dt)²) for speed and distance and ⟨x″, y″⟩ for acceleration. Treat these as required working forms." |
| C6 | 396: parametric and vector scoring guidance is "inferred by analogy ... not independently confirmed against a real BC FRQ" | The CED contains a full parametric-motion FRQ with a 9-point scoring guide (pp. 214, 221-222): slope, line; integral, answer; integral, answer; speed equation, time, acceleration vector | B | "No 2025 or 2026 released BC FRQ covers 9.1-9.6, but the CED's sample Question 3 (pp. 214, 221-222) does, with a 9-point guide: tangent line 2, position 2, distance 2, speed time and acceleration vector 3." |
| C7 | 400: 10.3, 10.4, 10.6 and 10.7 each say the named test "is a method to determine whether a series converges or diverges" | Not for 10.3 or 10.7. The nth term test is a test for **divergence** only (p. 183). The alternating series test determines whether an alternating series **converges** (p. 187) | B | "10.4 and 10.6 call their tests methods to determine whether a series converges or diverges. 10.3 calls the nth term test a test for divergence only. 10.7 says the alternating series test determines whether an alternating series converges." |
| C8 | 406: EK LIM-7.B.1 "states the concept only ('...the alternating series error bound can be used...')" | The ellipsis drops the condition: the series must converge by the alternating series test (p. 190). Sample scoring applies the first omitted term as the bound (p. 224). LIM-8.C.2 (p. 192) extends the bound to Taylor approximations in some situations; the pack omits that | B | "The bound applies when an alternating series converges by the alternating series test. The CED's sample scoring uses the first omitted term as the bound (p. 224). In some situations it also bounds a Taylor polynomial's error (LIM-8.C.2, p. 192)." |
| C9 | 408: use the Scoring-Guidelines form "since the CED itself does not supply one" | Sample MCQ 22 (p. 211, key p. 216) uses max of the 5th derivative times 2⁵/5! for P₄ | B | Replace the clause with: "the EK text gives no formula, but sample MCQ 22 (p. 211) uses the standard form max\|f⁽ⁿ⁺¹⁾\|·\|x−a\|ⁿ⁺¹/(n+1)!" |
| C10 | 162: "A topic's candidate skills are the assessed sub-skills of its aligned practice" | This is a Cramapple labelling choice. The CED says exam content may be paired with a variety of skills (p. 11) and any of the skills (p. 25). The grid itself is right; it is on printed pp. 18-21, not "pp. 9-10" (133) | B | Add: "This is an internal labelling rule, not a CED limit: exam questions can pair a topic with any skill (pp. 11, 25). Do not reject an item because its skill falls outside the topic's practice." Change 133 to "printed pp. 18-21" |
| C11 | 21: "Units 4-10 remain at partial tier"; 451: Units 9-10 "remain partial tier" | Contradicts lines 17-19 and the detail sections for Units 4-10. Internal contradiction; no CED issue. Also 253 calls the 0.27-0.28 mean the exam's lowest, while 390 and 414 give 0.06, 0.14 and 0.16 | B | 21 and 451: "(Superseded the same day: Units 4-10 were later brought to deep tier.)" 253: "among the lowest-scoring point patterns" |

## Findings: Precalculus

| ID | Line and quote | What the CED says | Sev. | Replacement |
|---|---|---|---|---|
| P1 | 37-47: "exactly **one** boxed exclusion ... scope discipline in this course comes from what the required content states positively, not from stated negatives" (repeated at 135, 156, 166, 194-198, 206) | One *boxed* exclusion (p. 30) is right, but Appendix B (pp. 168-169) states more limits for Units 1-3, all missing from the pack | A | "One exclusion is boxed (1.1, p. 30). Appendix B (pp. 168-169) adds: 1.4 recognize polynomials, no formal definition required; 1.5 non-technology factoring is limited to common factors and quadratic rules, and the rational root theorem and Descartes' rule of signs are not included; 1.11 partial fractions are not included and synthetic division is not required; 2.1 series are out of scope; 2.14 interpreting a and b in a + b·log_n x in context is not included; 2.15 only the y-axis is log-scaled; 3.12 half-angle, tangent sum/difference and other unlisted identities are not assessed, while Pythagorean and sine/cosine sum, difference and double-angle identities are." |
| P2 | 52-53: "authoring must not introduce derivatives, integrals, or limit-based reasoning" (178-179 similar) | Limit notation is required: 1.6.A (p. 37), 1.7.A.6 (p. 39), 1.9.A.2 (p. 41), 1.10.A.2 (p. 42), 2.3.A.5 (p. 59), 2.11.A.4 (p. 70). Sample FRQ 1 asks for it (p. 147) and awards a point for it (p. 153). Rate of change at a point is approximated with average rates (1.2.A.2-3, p. 31) | A | "It does not assess derivatives or integrals, or their notation. Limit notation for end behavior, vertical asymptotes and holes is required and scored. Rate of change at a point is approximated by average rates over small intervals containing it." |
| P3 | 140, under "rules that apply to every FRQ": "**No-calculator sections:** 'Solutions to equations must be real numbers ... combine terms ...'" | These directions belong to Question 4 only (pp. 150, 159). The general Part B instructions (p. 131) and Question 3 (p. 149) do not contain them | B | "**Question 4 (Symbolic Manipulations) only:** ... Do not remove points on Question 3 for uncombined terms on this basis." |
| P4 | 158: linear form "with the constraint n>1 (not just n≠1) stated in the EK itself" | The linear form, 2.15.B.2, is stated for n>0, n≠1. The n>1 condition is in 2.15.A.1 and describes the log-scaled axis (both p. 74) | B | "The linear form holds for n>0, n≠1 (2.15.B.2). The n>1 condition belongs to the log-scaled axis of a semi-log plot (2.15.A.1)." |
| P5 | 156(1): "don't author an inverse-derivation item assuming the general a≠1 case is in scope for that specific topic" | Right for 2.10 (p. 69), but 2.13.B.1-2 (p. 72) requires inverses of transformed exponentials and logs, including a≠1 | B | Add: "General inverses, with a≠1 and shifts, are in scope under 2.13.B.1-2 (p. 72); tag those items 2.13." |
| P6 | 170: difference and double-angle identities "referenced as derivable ... not separately given" | True of 3.12.B.3 (p. 96), but p. 169 says sine/cosine difference and double-angle identities **are** assessed, and half-angle and tangent sum/difference are not | B | Add: "They are nonetheless assessed for sine and cosine (p. 169). Half-angle, tangent sum/difference and other unlisted identities are not." |
| P7 | 102-103: "1.3 Rates of Change and Behavior of Graphs" | Title is "Rates of Change in Linear and Quadratic Functions" (p. 32). 1.11 is "Equivalent Representations of Polynomial and Rational Expressions" (p. 43). Line 94 notes the 1.3 mismatch but the map was left wrong | B | Use the CED titles in the map |
| P8 | 184-186: polar scope is coordinate conversion, graph features and average rates | Omits complex numbers in rectangular and polar form, 3.13.A.4 (p. 99) | B | Add "and complex numbers written in rectangular and polar form (3.13.A.4)" |
| P9 | 160: 0.14 and 0.10 are "the two lowest point-means on the whole exam"; 162: 0.28 "second-lowest"; 150: 0.30 "second-lowest reasoning point" | Internal contradiction: 172 reports 0.06 as lowest and 0.18 on Q3. Not a CED matter | B | 160: "among the lowest point-means on the exam (the lowest is 0.06, Q2 Part B(iii))". Remove the ranking words in 150 and 162 |

## Findings: Statistics

| ID | Line and quote | What the CED says | Sev. | Replacement |
|---|---|---|---|---|
| S1 | 179: "every FRQ part is scored Essentially correct (E) / Partially correct (P) / Incorrect (I) ... Cramapple rubrics ... should mirror this" | The current exam scores four 10-point questions on an analytic scale (p. 156). Sample guides award ten separate 0/1 points, each independent unless noted (pp. 176-224). Contradicts pack line 131 | A | "E/P/I was the format through the 2026 exam. From May 2027 each FRQ has 10 points, each scored 0 or 1 and normally independent (CED pp. 156, 176-224). Write rubrics as ten one-point criteria; do not use E/P/I." |
| S2 | 174: "no EK anywhere states a distribution-shape claim is acceptable from a boxplot ... shape claims from a boxplot always score Incorrect" | 1.9.A.1 (p. 43) includes skewness or symmetry among what boxplots may compare. Sample scoring credits "likely right-skewed" from quartile distances (p. 185). Contradicts pack line 193 | A | "Skewness or approximate symmetry may be judged from a boxplot or five-number summary (1.9.A.1, p. 43; sample scoring p. 185), worded as 'likely' or 'suggests'. Modality, normality, gaps and clusters may not." |
| S3 | 182: "means always use t in this course, since σ is never given for a mean scenario at this level" (echoed 247) | 4.1 (pp. 121-122) and 4.6 (pp. 132-133) use known σ for sampling distributions and normal probabilities. 4.2.B.1 (p. 123) says σ is "not typically known". The t-versus-z note the line credits to the CR report is on CED p. 117 | A | "Inference for means (intervals and tests) uses t. Sampling-distribution probability questions for x̄ or x̄₁−x̄₂ (4.1, 4.6) give σ and use the normal model." |
| S4 | 178: criteria for identifying the statistic or interval "should accept the generic template as well as the fully-substituted unit-specific formula" | Sample scoring requires the specific procedure or its formula. Even "two-sample z-test", without proportions, does not earn the point (p. 205); the same specificity is required on p. 219. The guides do not list the bare generic template as an example, so its failure is inferred from these | A | "The two templates are on the formula sheet (p. 228). To earn an identify-the-procedure point, a response must name the specific procedure and parameter type, or give its specific formula. The generic template alone does not earn it (pp. 205, 219)." |
| S5 | 239: pooled proportion is used for the test's SE and large-counts check, "unlike the CI" | Right as the required method (3.12.C.1.iii, p. 107; 3.13.A.1, p. 108). But sample scoring also credits observed counts from unpooled proportions for the condition (p. 209) and a z from the unpooled SE (p. 210) | B | Add: "Pooled is the model method, but do not deny the condition or test-statistic point for correct unpooled work: the CED's sample scoring credits both (pp. 209-210)." |
| S6 | 241: "**all expected counts >5**" | 3.14.D.1.iii says greater than 5 (p. 111); the unit guide says at least 5 (p. 82) | B | "all expected counts greater than 5 (EK, p. 111); the unit guide says at least 5 (p. 82). Do not write items that turn on exactly 5, and do not mark either wording wrong." |
| S7 | 180: lists 3.15.D.3 among EKs requiring "the parameter and the population" | 3.15.D.3 (p. 113) asks for the population(s) only; a chi-square test has no single parameter | B | Remove 3.15.D.3 from the list and add: "Chi-square conclusions refer to the population(s), not a parameter (3.15.D.3, p. 113)." |
| S8 | 181: fixed three conditions "across every inference procedure"; 10% "waived for randomized experiments" | The 10% condition applies only when sampling without replacement (pp. 82, 87, 107, 111, 124). Chi-square's third condition is expected counts (p. 111), not a shape condition | B | "10% condition (only when sampling without replacement; not needed for a randomized experiment) ... third condition: large counts (proportions), sample-data/normality (means) or expected counts (chi-square)." |
| S9 | 241: homogeneity vs. independence "is a naming distinction only" | They differ in design, hypotheses and parameter/population references (3.14.B-D, pp. 110-111), and students must know how to choose (p. 81) | B | "The statistic, expected-count formula and df are the same. The sampling design, hypotheses and conclusion differ, and choosing correctly is assessed." |
| S10 | 223: randomization distribution "explicitly distinguished from a sampling distribution" | 2.12.A.3 (p. 77) says it approximates the sampling distribution of the statistic | B | "a randomization distribution, produced by reallocating responses to treatments, approximates the sampling distribution of the statistic (2.12.A.3)" |
| S11 | 156: "only the 'departures from linearity' framing is removed"; 265: curvature "indicates the linear model is not appropriate" | The Unit 5 overview (p. 145) still has students explore departures from a linear pattern. 5.4.C.4 (p. 152) is softer: curvature suggests a linear model is not the most appropriate | B | 156: "The separate old topic is removed, but the Unit 5 overview still refers to departures from a linear pattern (p. 145)." 265: "suggests that a linear model is not the most appropriate" |
| S12 | 189: 1.3-1.4 entry names only tables | 1.4.A.1-2 (p. 35) requires bar charts and pie charts | B | Add "bar charts and pie charts for one categorical variable (1.4.A.1-2)" |
| S13 | 161: "This table (all 60 topics)" | The CED and the pack's own table have 55 topics (pack line 12 also says 55) | B | "all 55 topics" |
| S14 | 235: "H₀: p=p₀; one- or two-sided Hₐ" | 3.5.B.2 (p. 92) also allows a one-sided null written with an inequality, tested at the boundary of equality | B | Add: "For a one-sided test, a null written with ≤ or ≥ is also acceptable (3.5.B.2, p. 92)." |

## Live text

Search of the four live files (81 AB, 111 BC, 58 precalculus, 55 statistics topics).

| Live topic | Field | Text | Finding |
|---|---|---|---|
| Precalculus 1.3 | core_idea | "Not credited: describing a rate of change of a rate of change ('increasing at an increasing rate')" | Old error behind the line 174 correction. The quoted phrase is course language for a function. A fix is already drafted in cheat-sheet-narrow-fixes-2027-01-02 |
| Precalculus 2.13 | core_idea | "No-calculator solutions must be real numbers." | P3: a Question 4 direction, stated as a general rule. Harmless mathematically |
| Precalculus 2.12 | core_idea | "No-calculator answers combine logs: ln 3 + ln 5 = ln 15." | P3: applies to Question 4 |
| Statistics 3.13 | core_idea, common_point_loss, point_attaining_answer | The unpooled SE gives "a different, generally incorrect z"; the unpooled answer is labelled weak; "The unpooled SE is the wrong one for a test" | S5: pooled is right to teach, but the CED's sample scoring credits an unpooled z (p. 210), so the implied point loss is wrong |
| Statistics 3.15 | core_idea, what_students_need_to_understand, how_this_becomes_points, point_attaining_answer | Every expected count "greater than 5" / "exceed 5" | S6: matches the EK; the unit guide's "at least 5" is not mentioned. No example turns on exactly 5 |
| Statistics 5.4 | what_students_need_to_understand | Clear curvature: "A linear model is not appropriate" | S11: slightly stronger than the EK |
| Statistics 2.12 | core_idea | Randomization distribution comes from reallocating, "not from new samples" | S10: true, but omits that it approximates the sampling distribution |

No live text was found that inherits C1-C11, P1, P2, P4-P6, P8, S1-S4, S7-S9 or S12-S14. Live precalculus 1.3 and 1.11 titles match the pack's wrong or shortened titles (P7). Live precalculus 1.6 and 1.9 use limit notation correctly, live 2.15 states the n>1 point correctly, and live statistics 1.6 handles boxplot shape correctly.

Live precalculus 3.7 (core_idea) says "the rate is increasing at an increasing rate" is not credited. That agrees with the corrected line 174 and is not an error.

## Claims that could not be verified here

- **Released-exam sources (all three packs):** 2025 Scoring Guidelines, 2025 Chief Reader Report means and quotations, 2025/2026 released FRQ content, sample-response commentaries. Where a pack quotes these, the summary was compared with the pack's own quotation; apart from C11 and P9, no mismatch was found.
- **Calculus:** the one-rounding-point cap (269), "answers need not be simplified" (291), follow-through and scratch-work rules (292-293, 368-369), tolerance and threshold rules (305, 333, 337, 359-363), naming a test being sufficient (426). The CED neither states nor contradicts them.
- **Precalculus:** 2025-versus-2026 scratch-paper wording (142); the penalize-once quotation (141); "requires calculus" quotation (174).
- **Statistics:** Bluebook, Desmos, symbols menu, scratch paper and printed booklet (18, 146) are not mentioned in the CED; old topic numbers in section 8 (the absence of that content from the current CED is confirmed); calculator-syntax penalty (183), which comes from the old exam format.
- **Internal records:** production counts, item IDs and moves, review sign-off status, Drive file ID.

## Not checked

- The third 2027-01-02 correction (Physics 1 pack).
- The College Board revision webpage and any source outside the three PDFs.
- Live text was searched for inherited errors by keyword, with the matching topics then read. It was not proofread in full.
