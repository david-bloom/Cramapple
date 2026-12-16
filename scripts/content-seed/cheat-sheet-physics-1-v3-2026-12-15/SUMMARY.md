# AP Physics 1, Cheat Sheet v3 drafts: summary and decisions (2026-12-15)

Status: DRAFTS FOR REVIEW. Nothing has been written to Development or Production. Nothing has been rendered, and no human has read the drafts.

All 43 published AP Physics 1 topics were drafted under `docs/product/CHEAT_SHEET_GUIDELINES_2026_11_21.md`. Eight subagents did the drafting, one per unit (`u1` to `u8`), working from `../cheat-sheet-v3-tools/AGENT_BRIEF.md` (AP Physics 1 notes).

Each folder holds:
- `source_snapshot.json`: Production, read-only SELECT on 2026-12-15 through the Supabase connector, with each row's md5 for a later apply guard.
- `proposed.json`
- `DRAFTS.md`
- `CHECKER_RESULTS.md`
- `plants.json`
- `check_out/`

**Snapshot check.** The parent recomputed every md5 and all match Production:
- all 43 explainers;
- all 43 worked examples;
- the Reference aggregates for Units 1-3 (31, 43 and 25 entries).

Units 4-8 have no Reference entries. Topics per unit: 5, 9, 5, 4, 6, 6, 4, 4. No CED excerpt was cut at the cap.

**Placeholder topics: 0.**

## What was checked
- **Validator:** 0 problems in all eight folders. 55 WARN lines are left on purpose. They are subscripts with no reliable Unicode form (`a_x`, `v_x0`, `F_g`, `F_N`, `F_T`, `F_b`, `U_g`, `P_avg`, `a_T`, `I_cm`, `v_cm`, `K_rot`, `τ_net`, `v_esc`), plus the `___` blanks in 2.3. The Physics 1 subject note accepts these.
- **Controls:** 32 planted defects, 4 per folder. Examples: a dropped small-angle condition, sin 0° vs sin 180°, a flipped ω direction, v_esc = √(GM/r), and a K ∝ v slip.
  - gpt-6.1-sol and kimi-k3.1-pro each caught all 32.
  - Kimi's first planted call for 2.4-2.6 returned NO JSON. Its 2.6 plant was rerun alone and caught.
- **Agents' own runs:** each agent ran both models on clean and planted copies, arbitrated the findings, rechecked, then did its own strict read. Every agent ended with every topic clean on both models.
- **Parent's independent pass:** a fresh gpt-6.1-sol pass over the final text of all 43 topics found 2 defects the agents had passed:
  - 4.4: Full credit made "negligible external impulse" follow from "nearly frictionless".
  - 5.4: the parallel-axis d did not say the reference axis is through the center of mass.

  One suggestion was also applied: 6.5 now says I is about the center of mass. All three topics were rechecked clean by both models (`parentfix1`).
- **Parent spot read:**
  - Read 3.4, 4.1 and 7.2 in full and recomputed their numbers: 100 J, 40 J and 60 J; +6 and −6 kg·m/s; T doubles with 4m.
  - Recomputed 1.5: 20 cos 30° = 17.3 m/s and 34.6 m.
  - Scanned every draft for exam statistics, reader-report claims and dates: none.
  - The only Kepler mentions are the CED's own "not expected" boundary, in 2.9 and 6.6.
- **Hooks:** "SOH-CAH-TOA" is carried once on 1.5, verbatim. Production holds it in three duplicate rows.
- **No `quick_take` anywhere.**
- **Cost:** about $8.7 for the agents (as reported; some failed Kimi calls printed no cost), plus about $0.5 for the parent pass and fixes. About $9.2 in all, or $0.21 a topic. That is above the $0.10-0.15 guide, and Kimi was most of it.

## Length
| Unit | Topics | Now | Drafted | Change |
|---|---|---|---|---|
| 1 | 5 | 1,360 | 1,287 | -5% |
| 2 | 9 | 1,580 | 2,060 | +30% |
| 3 | 5 | 1,193 | 1,230 | +3% |
| 4 | 4 | 865 | 942 | +9% |
| 5 | 6 | 1,209 | 1,418 | +17% |
| 6 | 6 | 1,280 | 1,414 | +10% |
| 7 | 4 | 855 | 857 | 0% |
| 8 | 4 | 859 | 981 | +14% |
| All | 43 | 9,201 | 10,189 | +11% |

The live Physics 1 text is already short. The added words are mostly conditions the published text leaves out, plus one mechanism table per topic. The conditions are:
- negligible external impulse;
- rolling without slipping;
- constant torque;
- small-angle;
- relaxed length;
- uniform pressure.

## The biggest finding: conditions dropped from published physics
Readers expect conditions to be stated, and the published fields often drop them. The drafts restore every one that the checkers or agents found. The main ones:
- Momentum conservation without the negligible-external-impulse condition (4.1, 4.2 Links).
- τΔt = ΔL without "constant net torque" (6.3).
- Torricelli without its conditions (8.4).
- The spring Δx measured from "equilibrium" instead of the relaxed length (2.8; also the Reference entry "Direction of spring force").
- The kinetic-energy split tied to rolling without slipping (6.5).

The published worked examples have no arithmetic slips.

## Decisions for David
1. **Boundary statements.** Every CED boundary statement in scope is carried into Know as a "Not tested" or "qualitative only" line. Examples: banked curves with friction (2.9), Kepler (2.9, 6.6), rolling friction (6.5), more than five objects for I (5.4). Some are paraphrased to fit the 360-character cap. The gpt checker asked for the 8.4 and 6.3 boundaries verbatim. Keep the paraphrases or drop the lines.
2. **Underscore subscripts (55 WARN).** `F_N`, `U_g`, `v_cm` and similar are the CED's own labels. They need a render check: the app may need to show them as subscripts.
3. **Hook duplicates.** "SOH-CAH-TOA" sits in three rows for 1.5 in Production. The draft carries it once.
4. **Partial Full credit.** 2.6, 2.8, 3.5 and 6.3 Full credit label only the steps their worked example can show (for example (1)(2), or (1)(3)). Check that this reads right.

## Source defects in Production (reported, none edited)
Wrong or internally inconsistent:
- **2.8 `core` and `wsu`, and the Reference "Direction of spring force".** Δx and the force direction are given relative to the system's "equilibrium". That is true only when no other force acts along the spring; a hanging mass is the counterexample. They should use the spring's relaxed length, as the Reference "Ideal spring" does.
- **6.5 `answer_move` (also `qt`).** It makes K = ½mv_cm² + ½Iω² conditional on rolling without slipping. Only v_cm = rω needs that condition; the energy split holds either way.
- **8.4 `cpl` vs `hp`.** `cpl` says the error is "assuming higher speed always means higher pressure", while `hp` warns against the opposite shortcut.
- **3.3 `hp`, step 1.** It calls ½k(Δx)² "a change in potential energy". It is Uₛ relative to the natural length.
- **3.3 `core`.** It compares the change mgΔy with the value of the inverse-square form.
- **4.1 `core`.** "Equal momentum magnitudes" for carts moving left and right is missing "at the same speed".

Imprecise:
- Reference "Apparent weight": "differs" should be "can differ".
- 1.5 `pb`: "always ... graded separately".
- 5.4 `wsu`: "point objects" narrows the CED's "objects".
- 7.4 `core`/`am`: "spring potential energy is minimum" at equilibrium holds only for a horizontal spring.

Exam or scoring claims in student-facing fields. None were carried:
- 1.5 `core`: "a 2026 released FRQ".
- 3.4 `wsu`: "On a released FRQ, the single most common error...", "most students correctly understanding...".
- 3.2 `wsu`: "The most common way to lose points".

Data: 1.5 has the same hook in three rows.

CED fact pack (not a published field):
- 2.x loop note "3R instead of 4R (loop diameter)" is garbled.
- Friction is listed as a "non-force quantity".
- The "weightless" wording.
- The 5.5 hinge-force note says a horizontal hinge force "cannot balance torque about the hinge"; any force at the hinge has zero torque about it.

## NEW items (standard physics, not in the topic's published fields)
Listed per folder in `CHECKER_RESULTS.md` and the agents' reports. The main ones:
- K scaling rows (3.1);
- the work-angle table (3.2);
- U_g zero at infinite separation (3.3, 6.6);
- the slope/area rows of the rotational graphs (5.1);
- "as magnitudes" for v = rω (5.2);
- the parallel-axis wording (5.4);
- the angular-impulse Link (5.6);
- the level-curve static-friction Link (2.7);
- g independent of the test mass (2.6);
- density and pressure units (8.1, 8.2);
- Torricelli conditions and the symbolic Bernoulli step (8.4);
- the 4.4 angular-momentum analogue.

## Not done
- No human read.
- No render check (desktop and 375px; question-page modal and topic route), including subscripts.
- No Development or Production write.

Before any apply:
- the same app changes as Chemistry (one merged Score card; no recap when `quick_take` is null);
- the Reference clean-up;
- an approval record;
- a Development rehearsal guarded on the snapshot md5s;
- rollback snapshots;
- an independent read-back.


## Fixes applied (2026-12-16, APPROVAL-0308)
The worked-example and Reference defects in this subject that were still live were fixed in Development and Production; see `scripts/content-seed/source-defect-remediation-2026-12-16/README.md` for the per-subject list and what was left unchanged.

## Duplicate hook resolved (2026-12-16, APPROVAL-0311)

The Cosine and Tangent copies of "SOH-CAH-TOA" are retired in Development and Production; the Sine entry's copy is the one served. See `../physics-1-hook-dedupe-2026-12-16/`.
