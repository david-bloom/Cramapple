# Narrow checks on live Cheat Sheets: parent rulings (2027-01-02)

Report only. Nothing was changed in Development or Production. Four agents each ran one narrow check on the live Production text (read-only copy, 2027-01-02). The parent checked every A and B finding against the live text, and the key ones against the CED PDFs. Details and suggested wording are in each folder's `RESULTS.md`; **where this file differs, this file wins.**

| Subject | Check | Topics | A | B |
|---|---|---|---|---|
| Precalculus | blind re-solve | 58 | 1 | 4 |
| Biology | exam-reader grading | 60 | 4 | 11 |
| Physics 1 | overclaiming | 43 | 2 | 6 |
| Calculus BC | number tracing | 111 | 0 | 5 |
| Total | | 272 | 7 | 26 |

A = wrong, or could cost a student points. B = misleading, missing a condition, or inconsistent.

## A
1. **Precalculus 1.3** (raised from B; do not use the agent's fix). Know says "increasing at an increasing rate" is not credited. The CED's sample questions use that wording: question 2 ("increasing at a decreasing rate") and question 22 (all four choices). Not credited is "the RATE OF CHANGE of f is increasing at an increasing rate". The agent's fixes would keep the error. Suggested Know bullet: "You may say the function is increasing at an increasing rate. Not credited: saying its rate of change is increasing at an increasing rate; that needs calculus." Step 3, the Weak reason and the worked answer need the same narrowing. Topic 3.7 is correct.
2. **Physics 1 2.4:** "the forces balance, not that there are none" is false when no force acts along the axis.
3. **Physics 1 3.5:** claims instantaneous power is not treated when velocity changes. CED 3.5.A.4 requires only a constant force.
4. **Biology 7.2:** "tends to stay rare" does not say how the allele changes on sand, or why.
5. **Biology 1.4:** never says what about the organization makes one polymer digestible and the other rigid.
6. **Biology 1.7 (worked answer):** calls secondary structure "likely disrupted"; backbone hydrogen bonds hold it, not disulfide bridges.
7. **Biology 8.5:** the question asks for the effect on each participant's population; only the caterpillars' is given.

## B
- Precalculus: 2.14 (growing increases are not a test for exponential), 3.13 (no r in the worked example), 4.2 (time unit not given), 4.7 (skips step 2; minor).
- Biology: 7.1 (lowered from A: the allele statement largely answers the question), 2.3, 6.1, 6.2, 8.3 (the Weak card gives the wrong reason), 1.7 Full-credit card, 2.1, 3.1, 3.5 (judgment call), 8.6, and the table-only worked answers (the CED directions require paragraph form; tables are not named).
- Physics 1: 2.5, 5.5 (two), 6.2, 7.1, 1.5.
- Calculus BC: 4.5 and 7.4 (outdated notes), 10.12 (unlabelled numbers), 4.1 and 4.3 ("about" for an exact value).

**Not accepted:** Physics 1 8.4. It repeats the CED's own sentence (8.4.A.1).

## Cause worth fixing first: the fact packs
The checkers were given our fact packs as the source, so they could not catch an error that is in the pack.
- Physics 1, section 3.5: "no treatment given for instantaneous power under a time-varying force/velocity". Wrong for velocity. This is the source of A3.
- Precalculus line 174: quotes the scoring rule correctly, then generalizes it to all "rate-of-a-rate language". It likely led to A1.
- Precalculus line 141: the plain-terms summary reverses the decimal rule it quotes. The quote says the first slip does not earn the point and later ones stay eligible. The text was copied into the October FRQ briefs (`frq-u13-gap-fill-2026-10-09/briefs/precalc_*.md`) and the question pipeline pack. Checked later the same day (read-only): none of the 655 live Precalculus items uses the reversed rounding rule in a rubric, and no answer choice uses the rate-of-a-rate phrase. One criterion to clarify, not wrong: `apprecalc-frq-np2-003`, part c, criterion 2.

**Follow-up:** all ten subjects' fact packs were then compared with the CEDs (`fact-pack-audit/`): 21 A and 78 B, all corrected on 2027-01-02. Those RESULTS files describe the packs before the corrections. Sheet fixes are drafted in `../cheat-sheet-narrow-fixes-2027-01-02/`.

## Limits
- Each subject had one check, so these counts do not rank the checks and say nothing about the other subjects.
- The miss rate was not measured. A1 was found by comparing with the CED's sample questions, not by the blind solve.
- Biology rubrics are ours, not official.
- Precalculus: the agent's solve was not fully independent, because the fact pack discusses some of the same cases.
- No human read. Suggested replacement text has not been checked by a second model.
- The parent reran the Calculus BC scripts: 559 checks, 0 failures.

Gateway cost: about $0.81.
