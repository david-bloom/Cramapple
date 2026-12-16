# AP Calculus BC, Cheat Sheet v3 drafts: summary and decisions (2026-12-15)

Status: DRAFTS FOR REVIEW. Nothing has been written to Development or Production. Nothing has been rendered, and no human has read the drafts.

All 111 published AP Calculus BC topics were drafted under `docs/product/CHEAT_SHEET_GUIDELINES_2026_11_21.md` by nine subagents, following `../cheat-sheet-v3-tools/AGENT_BRIEF.md` (the AP Calculus AB and BC notes).

**Folders.**
- Reuse folders `u1a`, `u1b` and `u2` to `u8` hold the 81 topics BC shares with AB.
- BC-only folders `u6bc`, `u7bc`, `u8bc`, `u9`, `u10a` and `u10b` hold the other 30.

Each folder holds `source_snapshot.json`, `proposed.json`, `DRAFTS.md`, `CHECKER_RESULTS.md`, `plants.json` and `check_out/`. Reuse folders also hold `ab_reused_seed.json`, the AB v3 drafts they started from. The snapshot is a read-only SELECT from Production on 2026-12-15 through the Supabase connector, with each row's md5 kept for a later apply guard.

**Snapshot check.** The parent recomputed all 111 explainer md5s from the saved text, and all match Production. Every unit has 0 Reference entries and 0 hooks published for BC. No CED excerpt was cut at the cap; Unit 10 is the largest at 15,115 characters.

**Placeholder topics: 0.** Units 6 to 8 have real worked examples in BC, unlike AB.

## How the AB drafts were reused
81 BC topics share their code and title with AB. However, every BC published field and every worked example differs from AB's text, and the guidelines require Weak and Full credit to come from the topic's own example. So for the reuse topics:
- **Learn** (`core_idea`, mechanism, Link): the AB v3 text was kept where it is true for BC and consistent with BC's fields.
  - 6.10 and 6.14 were adapted, because in BC parts (6.11) and linear partial fractions (6.12) are tested. 6.14 now lists every BC technique, with a table row for each.
  - Text pointing at "Reference" was replaced, because BC has none (1.8, 1.11, 1.12).
  - Each agent's report lists, per topic, what was kept, adapted or rewritten. In short: most Learn text was kept as is, and about a third of the topics were adapted.
- **Score** (Weak and Full credit) was rebuilt from BC's own worked example for all 81 topics.
  - The AB labelled illustrative examples for Units 6 to 8 are gone.
  - Steps were changed only where BC's example could not demonstrate them; roughly a third of the topics had their steps adjusted.
- The AB `hook` field was dropped, because BC has no published hooks.
- One AB defect surfaced in reuse: the 1.12 table row about piecewise boundaries. It is fixed here as "Interior piecewise boundary". **The same defect remains in `../cheat-sheet-calc-ab-v3-2026-12-14/u1b/proposed.json` (1.12)**, which this run did not touch.

## What was checked
- **Validator:** 0 problems in all 15 folders. 15 WARN lines are left on purpose, all complicated exponents (`x^(1/2)`, `e^(x²)`, `u^(3/2)`, `n^(1/2)`).
- **Controls:** 48 planted defects across the folders.
  - gpt-6.1-sol caught all 48.
  - kimi-k3.1-pro caught 47. It missed 10.10 (step 1 had its "magnitudes decrease to 0" condition dropped while Know still states it), both in the agent's run and in a parent rerun on a copy (`u10b/kimi_plant_rerun/`). The parent read 10.10 in full and found it correct. Kimi's clean pass on 10.10 is not relied on.
  - Several Kimi calls returned NO JSON. Each affected topic was rechecked by Kimi later.
- **Agents' own runs:** both models ran on clean and planted copies, then arbitration, rechecks, and each agent's own strict read. Every agent ended with every topic clean on both models.
- **Parent's independent pass:** a fresh gpt-6.1-sol pass over the final text of all 111 topics found 9 defects the agents had passed:
  - 3.5: Weak treated a valid product-rule route as invalid.
  - 5.11: Weak let a "derivative test" alone justify an absolute maximum.
  - 7.4: Full credit concluded the limit y = 5 from flattening slopes alone. It now states a labelled assumption, "beyond what the question states".
  - 8.3: follow-through credit was stated as unconditional.
  - 10.6: a comparison on |aₙ| was allowed to settle a mixed-sign series either way.
  - 10.7: only one alternating sign pattern was allowed.
  - 10.13: no test was named at x = 7, and the ratio-test limit was assumed to exist.
  - 10.15: endpoints were not rechecked after differentiating or integrating term by term.

  All were fixed and rechecked clean or passing (source notes only) on both models.
- **Parent spot read:** 6.12, 6.14, 8.10 and 10.10 were read in full. Numbers were recomputed:
  - 9.3: L = (13√13 − 8)/27.
  - 9.9: π/3 + √3/2.
  - 8.13: L = √17 + ¼ ln(4 + √17) ≈ 4.647.
  - 10.10: 0.04.
  - 10.11: P₃(2.1) = 2.922.
  - 10.13: 1 ≤ x < 7.
  - 6.12: A = 1/3, B = −1/3.
  - 6.10: x − (3/2) arctan(x/2).
  - 4.4: (2, 1) is on x³ + 2xy = 12.
  - 4.5: 12 + e² at (1, 2).
- **Scope scan:**
  - No root test, and no test outside the six named in 10.8.
  - Epsilon-delta appears only as "not assessed" (1.2).
  - Repeated and irreducible factors appear only as out of scope (6.12, 6.14).
  - No exam statistics. The only scoring mentions are the "released AP scoring (2025)" lines in 4.4 to 4.6, inherited from the AB drafts, where they are already AB decision 4.
  - No hooks.
- **Cost:** about $14.5 for the agents (as reported; some NO JSON calls printed no cost) plus about $1.6 for the parent pass, fixes and the Kimi rerun. That is about $16 in all, or $0.15 a topic, at the top of the guide.

## Length
| Folder | Topics | Now | Drafted | Change |
|---|---|---|---|---|
| 1.1-1.8 | 8 | 1,671 | 1,937 | +16% |
| 1.9-1.16 | 8 | 1,731 | 1,913 | +11% |
| 2 | 10 | 2,182 | 2,096 | -4% |
| 3 | 6 | 1,444 | 1,251 | -13% |
| 4 | 7 | 1,336 | 1,524 | +14% |
| 5 | 12 | 2,378 | 2,795 | +18% |
| 6 shared | 11 | 2,420 | 2,779 | +15% |
| 6.11-6.13 | 3 | 735 | 772 | +5% |
| 7 shared | 7 | 1,598 | 1,562 | -2% |
| 7.5, 7.9 | 2 | 486 | 496 | +2% |
| 8 shared | 12 | 2,823 | 3,000 | +6% |
| 8.13 | 1 | 215 | 223 | +4% |
| 9 | 9 | 1,260 | 1,801 | +43% |
| 10.1-10.8 | 8 | 962 | 1,899 | +97% |
| 10.9-10.15 | 7 | 873 | 1,725 | +98% |
| All | 111 | 22,114 | 25,773 | +17% |

The shared topics grew 7%; the BC-only topics grew 53%. Unit 10's published fields are one-line stubs, and every Unit 10 `practice_bridge` copies that topic's `common_point_loss` word for word. So the Unit 10 drafts state the test hypotheses and error bounds the CED names but does not write out. Each is listed as NEW.

## The biggest finding: BC worked examples carry real errors
BC's worked examples are real, unlike AB's Units 6 to 8, but many have slips. The worst are:
- **8.10:** the published "disc" example is a washer.
- **4.4 and 4.5:** the published points are not on the curves.
- **6.10:** the published antiderivative drops a minus sign.
- **6.12:** the published question uses an integrand outside the CED scope.
- **2.6:** the published question has a wrong derivative.

The drafts correct each one and say so. If the drafts are applied without fixing these fields, a student sees the two versions disagree.

## Decisions for David
1. **Reuse approach.** Learn text comes from AB, and Score comes from BC's own examples. AB and BC sheets for the same topic will share most of their Learn text but have different Weak and Full credit. Accept this, or align the two subjects' worked examples at the source.
2. **Corrected examples.** Accept the drafts' corrections for 4.4 (point (2, 1)), 4.5 (constant 12 + e², labelled), 6.12 (in-scope integrand), 8.10 (washer setup) and 2.6, or fix those worked examples in Production first.
3. **8.10's title says "Disc Method", but its only example is a washer.** Either author a genuine shifted-axis disc example, or accept the draft. The draft keeps the disc rules in Know and shows the washer correction in Score.
4. **Labelled illustrative additions.** Accept or remove these, all labelled in the text:
   - 4.6: g(5) = 1.
   - 5.4 to 5.7: illustrative functions.
   - 9.2, 9.3, 9.5, 9.7, 9.8 and 9.9: illustrative curves.
   - 10.4, 10.6, 10.8, 10.9, 10.10, 10.11, 10.13 and 10.14: illustrative series or values.
   - 7.4: an assumption.
5. **"Released AP scoring (2025)" lines in 4.4 to 4.6** are inherited from AB; this is the same open decision as AB's item 4.
6. **AB follow-up.** Fix the AB 1.12 piecewise-boundary row in the AB drafts (one line) before any AB apply.

## Source defects in Production (reported, none edited)
Wrong:
- **8.10 worked example.** The region under f, above y = 0, revolved about y = −3 has a hole of radius 3, so it is a washer: V = π ∫ ((f(x) + 3)² − 3²) dx, not a disc.
- **4.4 worked question.** The point (2, 2) is not on x³ + 2xy = 12, because it gives 16. Corrected to (2, 1), so dx/dt = 6/7.
- **4.5 worked question.** The point (1, 2) is not on 3xy² + eʸ = 20, because it gives 12 + e² ≈ 19.389. Corrected to constant 12 + e², so dy/dt ≈ −3.095.
- **6.10 strong answer.** The arctan term drops its minus sign. It should be x − (3/2) arctan(x/2) + C.
- **6.12 worked question.** It asks for 1/((x − 1)(x + 2)²), a repeated factor and outside the CED scope. The strong answer swaps in 1/((x − 1)(x + 2)) and stops before finding A and B, which are A = 1/3 and B = −1/3.
- **2.6 worked question.** "2t − 4 times eᵗ" should be 4t − 4. The strong answer uses 4t − 4.
- **7.7 strong answer.** −2 ≤ x ≤ 2 should be −2 < x < 2, because dy/dx is undefined where y = 0.
- **8.7 strong answer.** "Would compute a length, not an area" is wrong: ∫ (4 − x²) dx is an area, not a volume.
- **1.3 `core` and strong answer.** An open circle never gives f(c).
- **1.5 strong answer.** "Before any conclusion can be drawn" is wrong: f/g has no finite limit.
- **2.7 `core`.** "eˣ is its own derivative only when x is the variable" is false; e^(x + c) is a counterexample. All of 2.7's fields and its example, e^(x²), are chain-rule content (3.1).
- **3.5 `core`, `wsu`, `cpl` and weak answer.** They treat the product rule on (3x + 1)(3x + 1)⁴ as invalid.
- **5.5, many fields.** They say only the Candidates Test justifies an absolute extremum. The CED also accepts an interval-wide sign argument, or the only critical point.
- **6.3 strong answer.** It calls g(7) − g(2) a "later-justified shortcut"; the correct expression is G(7) − G(2). It also calls the integral the "accumulated change in the rate g".
- **6.4 `wsu` and strong answer.** They call f(8) − f(6) a "difference quotient", and g′(8) = f(8) the "general rule".
- **6.5 strong answer.** It gives the wrong reason for F″ < 0.
- **6.6 strong answer.** It says "two properties needed"; only reversal is.
- **6.13 `core`.** "Discontinuous integrand" should be "unbounded".
- **10.2 `am`.** It needs a ≠ 0.
- **10.2 to 10.15 `pb`.** Each copies that topic's `cpl` word for word: a placeholder pattern.

Overstated or loose (the drafts hedge them):
- 1.6 `core`.
- 1.10 `hp`, `am` and `pb`.
- 1.11 `wsu`.
- 2.3 `core`.
- 2.4 `am`.
- 2.5.
- 2.8 `core`.
- 2.10 `wsu`.
- 3.2 `core`.
- 3.3 `hp` and `am` ("never 1/f′(a)").
- 4.2 `core`.
- 4.3 `core`.
- 4.4 `hp` and `am`.
- 5.6 `core` and `hp`.
- 5.8 strong answer.
- 5.11 `am` and `pb`.
- 5.12 `am` and `pb`.
- 6.9 `core` and `wsu`.
- 7.4 question (the answer goes beyond the question).
- 8.4 question ("on [0, 3]").
- 8.5.
- 8.13 `hp` step 4.
- 6.11 `wsu` aside.
- 9.9 `hp` and `am`.

Scoring claims in student-facing fields, none carried into the drafts:
- 1.16 `core`: "the single lowest-scoring point on the entire exam" (also garbled).
- 1.15: "a documented, common exam error".

Fact pack (`docs/product/AP_CALCULUS_AB_BC_CED_FACT_PACK.md`):
- The 9.1-9.2 line "d²y/dx² ≠ d/dx(dy/dx)" should read d/dt.
- The AB-run note on the incomplete BC-only list still stands.

## NEW items (standard calculus, not written in the BC sources)
These are listed per folder in `CHECKER_RESULTS.md` and the agents' reports. The main ones:
- **Unit 10:** the hypotheses of the nth-term, integral, comparison, limit comparison, alternating series and ratio tests; p-series; the alternating series error bound; the Lagrange error bound; Pₙ(x); the Maclaurin series for eˣ, sin x, cos x and 1/(1 − x); f⁽ⁿ⁾(0) = n!·coefficient; and the radius under substitution, differentiation and integration.
- **Unit 9:** the arc-length, speed, vector and polar area formulas, and the polar dy/dx.
- **BC-only Units 6 to 8:** definite integration by parts, ∫ A/(x − a) dx, the improper-integral limit forms, the logistic limit K, the K/2 reason, and the arc-length formula.
- **Shared topics:** 1.8 squeeze bounds, 1.12 continuous function types, 3.4 arcsec, 5.1, 5.10 and 5.12 derived facts, and the 6.14 table rows.

## Not done
- No human read.
- No render check (desktop and 375px; question-page modal and topic route).
- No Development or Production write.

Before any apply:
- the same app changes as Chemistry (one merged Score card; no recap when `quick_take` is null);
- an approval record;
- a Development rehearsal guarded on the snapshot md5s;
- rollback snapshots;
- an independent read-back.


## Fixes applied (2026-12-16, APPROVAL-0308)
The worked-example and Reference defects in this subject that were still live were fixed in Development and Production; see `scripts/content-seed/source-defect-remediation-2026-12-16/README.md` for the per-subject list and what was left unchanged.
