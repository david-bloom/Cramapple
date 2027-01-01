# Cheat Sheet guidelines (v3, 2026-11-21, updated 2026-12-14)

Status: DRAFT guidelines, derived from the Chemistry 1.5 redraft review (David, 2026-11-21) and checked on `scripts/content-seed/cheat-sheet-redraft-chem-1-5-2026-11-21/`. Not yet ratified as a DECISION. Updated 2026-12-14 with the labelling ruling and the lessons from drafting all 91 AP Chemistry topics. They sit beside the digestibility rollout record (`handoffs/SESSION_CLOSE_2026_11_14_CHEAT_SHEET_DIGESTIBILITY.md`) and replace its "render once" test with a judgment test.

## 1. The test: one job per card, not a repeat count
A concept may appear in more than one card or topic when each appearance does a different job (state it, use it in a table, demonstrate it, apply it in another topic). It is redundant only when two places make the same claim, in the same situation, for the same purpose. Ask of every card: what can a student now do or recognise that the rest of the sheet did not give them? If nothing, merge or cut. Lexical overlap numbers are tripwires for review, never a gate (they miss reworded repeats).

## 2. Two layers, then a link
| Layer | Field (no schema change) | Job |
|---|---|---|
| Know | `core_idea` | What is true: terse bullets, symbols, notation strings; no definitions of basic terms |
| Know | `what_students_need_to_understand` | The mechanism: a small table or at most two bullets of relationship, never a restatement of the rule |
| Score | `how_this_becomes_points` | The procedure: at most three direction-neutral steps |
| Score | `common_point_loss` | Shown as "Weak": the losing answer, and which step it skips |
| Score | `answer_move` | Shown as "Full credit": a concrete model answer whose (1), (2), (3) match the steps |
| Link | `practice_bridge` | One line to where this is used next (another topic), never a restatement |
| Hook | memory hooks | Unchanged, shown as "Remember it" |

The three Score fields render as one card (steps, then Weak, then Full credit). The worked FRQ example is compact, as two short lines, not a side-by-side table.

## 3. No recap
"In 30 seconds" (`quick_take`) is retired for topics redrafted this way: the sheet is short enough to be its own recap. A null `quick_take` must show no recap (no derived fallback).

## 4. Content rules
- Formulas live in Reference (LaTeX) unless the formula is the whole Know content, in which case the Reference duplicate is hidden.
- Mechanics beat prose: a notation string, a table or a numbered step in place of a paragraph.
- Skip definitions of basic terms a student already knows; keep a definition only where the topic's reasoning needs it.
- No new fact that is not in the topic's published fields or the CED fact pack. A needed new fact is flagged NEW, judged as chemistry by the checkers, and decided by David.
- Never state a rule of thumb that contradicts the course (for example fixed electronegativity cutoffs that treat bonds as boxes).
- Weak and Full credit come from the topic's published worked example, shortened. The example is checked again while shortening it: published examples have held slips (see section 7).
- Unicode superscripts and subscripts (², ₗ) for notation; LaTeX stays in Reference until the equation rollout (DECISION-0119/0120) reaches prose.
- **Illustrative numbers are allowed only when labelled** (David, 2026-11-22). Where a published example is conceptual and a Full-credit answer adds figures, the answer opens with a label that says what was added: "(Illustrative numbers, chosen for this model answer.)", "(Standard data values, given as data in a real question.)", or for a constant "(F = 96,485 C per mole of electrons, a standard constant.)". The arithmetic is recomputed. This is the one exception to "no new fact"; it does not cover unlabelled values anywhere, including table cells.
- No exam statistics or scoring claims (for example a past FRQ mean).

## 5. Format limits
Field caps (characters): `core_idea` 360, `what_students_need_to_understand` 360, `how_this_becomes_points` 320. Every paragraph is all marker lines (`- `, `1. `, `| a | b |` with the first row as header) or all plain; a plain intro line is its own paragraph.

## 6. Defect patterns to check before the checkers do
Found repeatedly in the Chemistry run:
- A rule stated more absolutely than the source: use "generally", "tends to", "supports"; say "other things equal" in comparison tables; state the limits of a shortcut.
- An exclusion broadened: quote the CED exclusion's scope exactly.
- A ratio treated as a count, or an arithmetic or rounding slip carried over from a published example.
- Steps that the Full-credit answer does not demonstrate, or a Weak answer that does not break the step it names.
- Numbers in a table that are in no source (check every number in every card against the sources, not only the ones flagged NEW).

## 7. Process
Author in session, no hand-patching generated content. Two non-Claude checker families (openai/gpt-6.1-sol, moonshotai/kimi-k3.1-pro) with planted-defect controls; Claude arbitrates; fix real defects and recheck.
- **A second, independent pass over the final text is required.** In the Chemistry run it found about a dozen defects the authoring runs had passed.
- Any topic edited after its last check is rechecked, or named as unchecked.
- Planted controls must still match the text after fixes; the checker script asserts it, and a stale plant is repointed.
- A source defect found in a published field or worked example is reported, not silently inherited and not edited in place.

Tooling: `scripts/content-seed/cheat-sheet-v3-tools/` (any subject, 2026-12-14: per-subject config and CED excerpt, read-only snapshot fetch, validator, two-family checker with a plant report, agent brief with per-subject notes). How to run a subject end to end: that folder's `README.md` (runbook); prompt for a new session: `NEW_SESSION_PROMPT.md`. The Chemistry-only original is kept in `cheat-sheet-chem-v3-tools/` as the record of that run. Production writes only with explicit per-subject approval, an APPROVAL record, a Development rehearsal, per-row guards and an independent read-back. Rollback: save `current.json` first.

## 8. Reference clean-up that goes with this (shared pipeline, separate approval)
Hide Reference entries that repeat a Know bullet (same job); demote basic vocabulary to a glossary; keep entries that carry what Know does not (LaTeX formulas, qualitative definitions the topic needs).

## 9. Where it renders, and what is not decided
- The Cheat Sheet (formerly Deep Dive) opens as a modal from the question page (DECISION-0133) and also on the topic route. A render check covers both, at desktop and phone width.
- App changes needed before any apply: one merged Score card with "Weak" and "Full credit" labels, and no recap when `quick_take` is null.
- **Open:** where a hook that Production attaches to several topics should show; whether standard-chemistry facts beyond the published fields stay; whether short model answers are enough for conceptual topics; whether a unit-level roll-up sheet becomes a product (mock only).
- State of the drafts: AP Chemistry, all 91 published topics, drafted and checked, not rendered, not human-read, not applied. See `scripts/content-seed/cheat-sheet-chem-v3-tools/UNITS_2_TO_9_SUMMARY.md` (decisions and source defects). AP Calculus AB, all 81 published topics, drafted and checked on 2026-12-14, same status; Units 6 to 8 rest on labelled illustrative examples because their published worked examples are placeholders. See `scripts/content-seed/cheat-sheet-calc-ab-v3-2026-12-14/SUMMARY.md`. AP Statistics, all 55 published topics, drafted and checked on 2026-12-15, same status; no placeholders; the drafts restore the conditions step that many published Unit 3 and 4 answers skip. See `scripts/content-seed/cheat-sheet-statistics-v3-2026-12-15/SUMMARY.md`. AP Physics 1, all 43 published topics, drafted and checked on 2026-12-15, same status; no placeholders; underscore subscripts (`F_N`, `U_g`) need a render check. See `scripts/content-seed/cheat-sheet-physics-1-v3-2026-12-15/SUMMARY.md`. AP Calculus BC, all 111 published topics, drafted and checked on 2026-12-15, same status; the 81 topics shared with AB reuse the AB Learn text with Weak and Full credit rebuilt from BC's own worked examples; several BC worked examples carry errors the drafts correct. See `scripts/content-seed/cheat-sheet-calc-bc-v3-2026-12-15/SUMMARY.md`. AP Precalculus, all 58 published topics, drafted and checked on 2026-12-15, same status; no placeholders; Unit 4 is drafted although the AP Exam does not assess it (a decision for the owner), and several published fields state rules without their conditions (holes from cancellation, semi-log base, cotangent). See `scripts/content-seed/cheat-sheet-precalc-v3-2026-12-15/SUMMARY.md`. AP Biology, all 60 published topics, drafted and checked on 2026-12-15, same status; all 32 Units 5-8 topics are placeholders in Production (template worked example and boilerplate Link), so their Score cards are newly written on labelled illustrative cases (a decision for the owner), and several published fields carry science errors or exam-frequency claims. See `scripts/content-seed/cheat-sheet-bio-v3-2026-12-15/SUMMARY.md`. AP Physics 2 (46 topics, Units 9-15), AP Physics C: Mechanics (41 topics) and AP Physics C: E&M (17 topics; Units 11 and 13 are unpublished, so nothing links to them), drafted and checked on 2026-12-16, same status; no placeholders; several published fields carry physics errors (Physics 2 9.4 worked example, 11.3 slope as resistance, 15.1 photon λ = h/p; Mechanics 3.3 slope, 1.5 boundary; E&M 8.6 enclosed charge, with exam mean scores in its core), reported, not edited. See the `SUMMARY.md` in `scripts/content-seed/cheat-sheet-physics-2-v3-2026-12-16/`, `cheat-sheet-physics-c-mech-v3-2026-12-16/` and `cheat-sheet-physics-c-em-v3-2026-12-16/`. Every published subject now has v3 drafts. Applied since (each subject guarded on snapshot md5s and read back on Development and Production): AP Statistics (APPROVAL-0295, 0296), AP Chemistry (0297), AP Calculus AB (0298, with the 1.12 row fix 0303), AP Physics 1 (0299), AP Calculus BC (0300), AP Precalculus (0301), AP Biology (0302), AP Physics 2 (0304), AP Physics C: Mechanics (0305), AP Physics C: E&M (0306), so all ten published subjects now carry v3; still not rendered for a signed-in student or human-read. Evidence: `scripts/content-seed/cheat-sheet-v3-apply-2026-12-16/`. AP Physics C: E&M Units 11 and 13 (14 topics, never published before) drafted as new content and checked on 2027-01-01, each with its own worked example; not applied, not rendered, not human-read. See `scripts/content-seed/cheat-sheet-physics-c-em-u11-u13-v3-2027-01-01/SUMMARY.md`.
