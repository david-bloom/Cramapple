# Session close — Cheat Sheet v3 guidelines and AP Chemistry drafts (2026-11-21 to 2026-12-14)

**Restart note:** nothing from this session is live. The single best next action is David's read of the Chemistry drafts and answers to the open decisions in §4. **Next owner:** David, then a content session.

## 1. Current task
Make Cheat Sheets shorter in shape and less repetitive, starting from a spot check of Chemistry 1.5. Follows `SESSION_CLOSE_2026_11_14_CHEAT_SHEET_DIGESTIBILITY.md`, whose open items (no human read, no render check, source-field mismatches) are still open.

## 2. What changed (documents and draft files only)
- **Guidelines v3, DRAFT, not a DECISION:** `docs/product/CHEAT_SHEET_GUIDELINES_2026_11_21.md`. One job per card (not a repeat count); Know / Score / Link layers; steps, Weak and Full credit as one card; `quick_take` retired for redrafted topics. PR 704 added David's ruling that illustrative numbers may stay if labelled (2026-11-22), the defect patterns found, the independent final-text pass, and linked the doc from `TOPIC_BRIEFS_AND_LEARN_MORE_PRODUCTION_PROTOCOL.md`.
- **Chemistry 1.5 redrafts and a Unit 1 roll-up mock:** `scripts/content-seed/cheat-sheet-redraft-chem-1-5-2026-11-21/` (PRs 673, 674, 675).
- **All 91 published AP Chemistry topics drafted:** Unit 1 in `cheat-sheet-unit1-v3-2026-11-21/`, Units 2 to 9 in `cheat-sheet-chem-u*-v3-2026-11-21/`, tooling in `cheat-sheet-chem-v3-tools/` (PR 676).
- **Recovered at close (PR 706):** commit `91d380d1`, which labels the illustrative and standard-data numbers in 5.3, 6.4, 6.6 to 6.9 and 9.11, was made after PR 676 had merged and so was missing from `main` until this close. Its recheck outputs (`*_label_clean_*`) show no defects.
- **PR 672** (Dependabot, playwright): conflict resolved by merging `main` into its branch; merged.

## 3. Verified
- `openai/gpt-6.1-sol` and `moonshotai/kimi-k3.1-pro`, with planted-defect controls: both caught every plant in every unit. A separate gpt pass over the final text of Units 2 to 9 found defects the drafting passes had missed; they were fixed and rechecked clean.
- Length against current Production fields, 91 topics: about 6% longer overall (Units 1 to 3 shorter, Units 4 to 9 longer). The format buys structure, not brevity.
- Gateway spend about $14.

## 4. Open
- **Not done:** no human read, no render check (desktop or 375px, app modal and topic route), no Development or Production write. The `plants.json` controls were not re-run through the gateway after their last refresh.
- **Needed before any apply:** two app changes (one merged Score card with "Weak" and "Full credit" labels; no derived recap when `quick_take` is null), the Reference clean-up, an approval record, a Development rehearsal, rollback snapshots.
- **Decisions for David:** hook placement where one hook is attached to several topics (4.7/4.9, 9.8/9.9/9.11); whether standard-chemistry facts beyond the published fields stay; whether short model answers are enough for conceptual topics; whether a unit roll-up sheet becomes a product.
- **Source-field defects** in Production (7.10, 2.4, 1.2 and others) are listed in `cheat-sheet-chem-v3-tools/UNITS_2_TO_9_SUMMARY.md`; none edited.
- **Other subjects** have not been redrafted. The tooling uses the Chemistry CED fact pack and needs adapting.
- `validate.py` prints "-26% less" for a 26% increase (cosmetic sign bug).

## 5. Blockers and risks
No blocker. Risk: the drafts read as finished but rest on model checks only. One gpt pass missed real defects.

## 6. Files
Listed in §2. This close adds this handoff, one activity-log index line, one `docs/INDEX.md` row and the recovered commit.

## 7. Commands and results
Production reads only: `supabase db query --linked --workdir /Users/davidbloom` (ref confirmed with `--debug`), SELECT only. Last one counted published explainers: 70 unit/subject pairs, 603 topics, across 10 subjects. Checks ran through `check_unit.py` and `check_v3.py`; raw output is in each folder's `check_out/`.

## 8. Approval state
No Production or Development write, so no approval record was needed or created. David approved the docs PR merges in chat. No approval is pending from this session. Any apply needs a new, per-subject approval.

## 9. Next step
David reads a sample of drafts (suggested: 1.5, 3.1, 6.4, 7.10, 9.11) and answers the decisions in §4. Then a content session requests the two app changes and rehearses one unit on Development.

## 10. Do not touch
The shared checkout's untracked `Marketing Images/` and `scripts/grader-leniency-pilot-2026-11-22/` belong to other work. PRs 703 and 705 (coaching) belong to another session and claim `APPROVAL-0292` and `0293`. No content write for Chemistry from these drafts without David's instruction.
