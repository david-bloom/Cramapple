# AP Physics C: E&M Units 11 and 13, Cheat Sheet v3 drafts: summary and decisions (2027-01-01)

Status: DRAFTS FOR REVIEW. Nothing has been written to Development or Production. Nothing has been rendered, and no human has read the drafts.

These 14 topics were the only 2026-27 course topics, in any of the ten subjects, with no cheat sheet (read-only Production check, 2027-01-01: 603 published topics, all v3; every other subject matches its full topic list). Production holds no explainer, Reference entry or topic brief for either unit.

| Folder | Topics |
|---|---|
| `u11` | 11.1-11.8 Electric Circuits |
| `u13` | 13.1-13.6 Electromagnetic Induction |

## How this differs from the other subjects
There was no published text to shorten, so **this is new writing**, not a rewrite. The sources are the CED PDF (pages 72-86 and 108-116) and the fact pack's Unit 11 and 13 sections. Each topic also carries a worked example (question, weak answer, full-credit answer), because a new row needs one. It repeats the Score case, as in the other subjects.

The checker tools were extended for this: see "New topics" in `../cheat-sheet-v3-tools/README.md`.

## What was checked
- **Validator:** 0 problems. 31 WARN lines are left on purpose (subscripts and exponents with no clean Unicode form, such as Φ_B, R_eq and e^(−t/τ)).
- **Controls:** 8 planted errors, 4 per unit. gpt-6.1-sol and kimi-k3.1-pro each caught all 8.
- **First check, then 15 fixes.** Most were conditions missing from rules: uniform area in R = ∫ρ dx/A; the rotation axis in BA cos(ωt); a fixed loop in ∮E · dℓ = −dΦ_B/dt; an LC Link that had left the battery connected.
- **Independent reviewer** (a fresh Claude agent that did not see the checker output): no wrong answers, signs or directions. Two missing conditions (one already fixed) and seven suggestions, all applied or adapted. The main one: 11.8 needed I = −dq/dt when discharging.
- **Two finishing agents,** one per unit: strict read, two-model rechecks, more fixes (listed in each `CHECKER_RESULTS.md`).
- **Parent pass:** gpt-6.1-sol over the final text of all 14 topics, plus a full read. Two more fixes, both rechecked clean by both models: the 11.2 Link (sharing a loop does not make elements series) and the 13.2 substitution step.
- **Arithmetic:** numerical answers were recomputed by script, and the 11.1 integral was checked numerically.
- No exam statistics or released-exam references.

**Left as documented disagreements (GPT only; Kimi passes all 14):**
- 13.3: state that self-inductance is neglected. The CED introduces inductance one topic later.
- 13.4: add finite-current and finite-emf conditions to "cannot jump". Impulsive currents are outside the course.
- 11.7: GPT flagged "steady state" in the Link in an agent recheck, then passed the topic in the parent pass.
- Quoting boundary statements in full: the 360-character cap does not allow it. The scope-bearing words are quoted or paraphrased closely.

## Length
3,999 words by the validator's count (Unit 11: 2,250; Unit 13: 1,749), about 286 a topic.

## Decisions for David
1. **Accept the labelled illustrative numbers** in 11.3, 11.4, 11.5, 11.6, 11.7, 13.4, 13.5 and 13.6. The other six topics are symbolic or conceptual.
2. **Accept standard physics that the CED does not write out.** The main items: the solved exponentials for RC and LR circuits, q = Q cos(ωt), the Lenz direction table, the loop-through-a-field table, the loop-rule sign table and the bulb tables. Full lists are in each `CHECKER_RESULTS.md`.
3. **Publish both units together.** Their Links point at each other (11.4 → 13.2, 11.6 → 13.5, 11.8 → 13.5, 13.3 → 11.4).

## Source notes (CED, not our content)
- 11.3.B.1.ii says an ohmic material's resistivity is constant regardless of temperature. GPT calls this over-general; the draft says "is modeled with constant ρ".
- 13.5.A.4.ii calls the stored energy exponential. During growth it is proportional to (1 − e^(−t/τ))². Not repeated in the draft.

## Gateway cost
About $3.60, or $0.26 a topic: first run $1.52, agents' rechecks $1.76, parent pass and fixes $0.32. One Kimi call returned no JSON and printed no cost, so it is not included.

## Not done
- No human read and no render check.
- No Reference entries or topic point briefs for these units. Unit 12 also has no Reference entries; Units 8, 9, 10 and 12 do have briefs.
- No apply. This would insert new rows, not update existing ones, so the guard is "no row exists yet" instead of an md5. It needs David's approval, an APPROVAL record, a Development rehearsal, a rollback and an independent read-back. Whether the app shows these units with no other content behind them was not checked.
