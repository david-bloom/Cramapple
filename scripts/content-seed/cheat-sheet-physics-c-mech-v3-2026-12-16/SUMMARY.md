# AP Physics C: Mechanics, Cheat Sheet v3 drafts: summary and decisions (2026-12-16)

Status: DRAFTS FOR REVIEW. Nothing has been written to Development or Production. Nothing has been rendered, and no human has read the drafts.

All 41 published Mechanics topics were drafted under `docs/product/CHEAT_SHEET_GUIDELINES_2026_11_21.md`. Seven subagents did the drafting, one per unit (`u1` to `u7`), working from `../cheat-sheet-v3-tools/AGENT_BRIEF.md` (Mechanics notes).

Each folder holds `source_snapshot.json` (Production, read-only SELECT on 2026-12-16), `proposed.json`, `DRAFTS.md`, `CHECKER_RESULTS.md`, `plants.json` and `check_out/`.

**Snapshot check.** The parent recomputed every row md5 from the snapshot text: all 41 match, and the subject aggregate equals Production's (`e520e73d0fe6e321b6b2b6a2331336a1`). 41 worked examples, 113 Reference entries. Topics per unit: 5, 10, 5, 4, 6, 6, 5. No published topic has a `quick_take` or hook.

## What was checked
- **Validator:** 0 problems in all seven folders. 100 WARN lines are left on purpose: subscripts with no reliable Unicode form (`a_x`, `v_x0`, `v_y0`, `F_net`, `F_N`, `F_f,s`, `K_rot`, `v_cm`, `I_cm`, `a_cm`, `x_cm`, `τ_net`, `U_g`, `E_total`, `v_esc`, `P_avg`, `P_inst`, `k_eq`, `v_max`, `a_max`, `a_T`, `α_sys`, `I_sys`) and one exponent in 2.9. The Mechanics subject note accepts these.
- **Controls:** 28 planted defects, 4 per folder. gpt-6.1-sol and kimi-k3.1-pro each caught all 28. Unit 2's first round lost three Kimi calls (one reset, two empty replies), so the whole unit was rerun; Kimi returns empty replies on 3-topic recheck batches, so agents rechecked one topic per call.
- **Agents' own runs:** both models on clean and planted copies, arbitration, rechecks, then a strict read. Every topic's final text was rechecked after its last edit; every agent ended clean on both models.
- **Rejected checker claim:** GPT wanted the 3.1 Link to point to 4.3; Production's 4.4 is "Elastic and Inelastic Collisions", so 4.4 stays (parent checked).
- **Documented disagreement:** 5.4 and 7.3 paraphrase CED boundary sentences of about 400 characters, over the 360-character Know cap, without changing scope.
- **Parent's independent pass:** a fresh gpt-6.1-sol pass on a sample of 5 topics (1.3, 3.3, 4.2, 6.5, 7.5) found no defects; suggestions only. The sample stopped there to stay inside the owner's gateway budget.
- **Parent's own checks:**
  - read 1.5 and 3.3 in full and recomputed their numbers (−9 N; 1.5 s, 11.25 m);
  - recomputed every labelled illustrative value (below);
  - every Link points to a published Mechanics topic;
  - no exam statistics in any draft.

## Length
Words 7,414 → 10,645 (+44%). By unit: u1 +26%, u2 +60%, u3 +23%, u4 +39%, u5 +44%, u6 +59%, u7 +49%. Score cards now carry concrete model answers, and Know tables carry derived relationships.

## The biggest finding: rules stated too absolutely, and boundaries misread
- Most real defects the checkers found in first drafts were rules missing their conditions, which the published text also lacks: net torque (not torque) for angular impulse; a fixed direction for impulse and angular impulse; F = dp/dt for variable mass only in the conveyor case; directly joined blocks with no pulley for a shared acceleration; Δx from the relaxed length; friction = mv²/r only at constant speed; the parallel-axis theorem's condition.
- The published 1.5 text applies E&M's 3-D boundary ("may only be described qualitatively") to Mechanics. The Mechanics CED only expects quantitative 2-D analysis; the drafts quote that.

## Decisions for David
**Illustrative values.** Added where the published example has none. All recomputed by the parent:
- 2.1: λ(x) = bx, b > 0 → x_cm = 2L/3.
- 2.9: starting from rest, v(0) = 0 → v(t) = (mg/k)(1 − e^(−kt/m)), v_T = mg/k.
- 5.5: 10 N up at 1 m and 10 N down at 3 m, both right of the pivot, +CCW → ΣF = 0 N, Στ = −20 N·m.

Keep, or cut back to the published examples only.

## Source defects in Production (reported, none edited)
**Wrong statements**
- **3.3 core and pb:** "not by 'reading a slope'". The slope of a U-versus-x graph is −F_x; reading it is correct.
- **1.5 core and pb:** "three-dimensional motion may only be described qualitatively" is the E&M boundary; Mechanics expects quantitative 2-D analysis.
- **1.2 wsu:** "true derivatives (not as limits of an average)". A derivative is the limit of the average rate (the Reference "Instantaneous value" says so). 1.2 am and pb restrict average-rate formulas to "two data points, not a continuous function"; the average velocity over an interval also comes from x(t).
- **2.6 CED paraphrase:** "weightlessness = zero net force". A rider at rest has zero net force and a nonzero normal force. (The Reference "no forces, or gravity the only force" is right.)
- **2.6 Reference "Apparent weight":** "differs … when the system accelerates". A horizontal acceleration on a level floor leaves F_N = mg; it differs with a vertical acceleration.
- **2.9 Reference item 5:** calls position, velocity and acceleration all exponential with asymptotes. Under linear drag x(t) = x₀ + (mg/k)t − (m²g/k²)(1 − e^(−kt/m)) has a linear term and no asymptote. "Terminal velocity … maximum speed" assumes a start below v_T.

**Wrong or incomplete reasoning in worked examples**
- **1.3 strong answer:** "wrong here because a_x(t) = 4t² is not linear". The 36 m/s answer is right, but nonlinearity alone does not sink the midpoint shortcut; here the average acceleration is 12 m/s² and the midpoint value 9 m/s².
- **2.10:** the question never states constant speed, but the strong answer treats static friction as purely radial. Add "at constant speed".
- **7.4 strong answer:** "Doubling mass changes the period and maximum speed relationship" is muddled; T is multiplied by √2 and v_max divided by √2.
- **3.3 cpl** (spring PE treated as negative) does not match the 3.3 worked example (plug x into U for the force).

**Imprecise**
- 2.8 core: "proportional to displacement from equilibrium"; the Reference has "change in length from its relaxed length".
- 6.2 wsu and 6.3 core: angular impulse ∫τ dt = ΔL omits "net".
- CED excerpts (fact pack, not published fields): 4.2 impulse direction and F = (dm/dt)v without conditions; 6.3 angular-impulse direction without a fixed-direction condition; Unit 5 misconception notes contradict themselves on disk and ring friction.

**Exam and scoring claims (not carried)**
- Exam-frequency or exam-evidence: 1.3, 1.5 wsu ("Nearly every …", "Almost every …"); 2.7 wsu (2025 guidance); 3.4 wsu ("the single most tested idea"); 4.2 wsu (2025 FRQ); 7.2 pb ("Most wrong answers …"); 7.4 wsu (2025 evidence); 7.5 wsu (internal fact-pack note).
- Unsupported scoring claims: 1.1, 3.1, 3.2, 3.3, 3.4, 3.5 hp ("not full credit", "credit requires …", "graded as distinct calculations"); 5.3 strong answer ("the scored Physics C statement"); 6.3 cpl.
- Cross-course comparisons with Physics 1 or "the algebra-based boundary" (4.3, 5.3, 6.3, 6.5 wsu): dropped.
- All 41 `practice_bridge` fields are habit lines, not links. Every draft has a new Link.
- Unit 3 `am` fields use the "First name the quantity, structure …" template; Unit 3 `cpl` fields have no final period.

## NEW items (standard physics, not in the topic's published fields)
Each agent's `CHECKER_RESULTS.md` lists them in full. The main ones:
- Derived tables: 1.1 vector combination; 1.5 axis per question (peak time, maximum height, range); 2.6 elevator apparent weight; 2.10 radial equations (loop top and bottom, orbit, flat curve); 3.1 kinetic-energy scaling; 3.3 U-graph sign table; 5.3 cross-product order and unit-vector rows; 5.4 rod and disk integrals; 5.6 pulley with a hanging block; 6.5 slipping sphere (with its assumptions); 7.4 v_max = A√(k/m) scaling.
- Derived results: 2.9 v(t) and v_T = mg/k; 4.3 component equations; 4.4 v_f = (m₁v₁ + m₂v₂)/(m₁ + m₂); 5.4 I = ML²/3 evaluated; 6.1 K = ½Iω² from Σ½m(rω)²; 6.6 K = GMm/2r; 7.5 rod pendulum T = 2π√(2L/(3g)).
- Cross-unit facts in Links: 7.1 F_x = −dU/dx (Unit 3); 7.5 parallel axis ML²/12 + M(L/2)² = ML²/3 (Unit 5); 2.6 F = −kr leads to SHM (Unit 7).

## Gateway cost
About $8.80 for the subject: agents $8.77 (u1 1.13, u2 2.21, u3 0.76, u4 0.91, u5 1.87, u6 1.16, u7 0.73) and the parent's sample pass about $0.04. Unit 2's full rerun and Unit 5's six rechecks of 5.6 account for most of the overrun.

## Not done
- No signed-in render and no human read. Render check: underscore subscripts, especially the comma subscript `F_f,s` in Unit 2.
- No Development or Production apply; that needs a per-subject approval.
- The Production source defects above are reported only.

## Fixes applied (2026-12-16, APPROVAL-0307)
The defects above that sat in the six explainer fields were replaced by the v3 apply. The worked-example and Reference defects still live were fixed in Development and Production; see `scripts/content-seed/physics-source-defect-fixes-2026-12-16/README.md` for the per-row list and what was left unchanged.
