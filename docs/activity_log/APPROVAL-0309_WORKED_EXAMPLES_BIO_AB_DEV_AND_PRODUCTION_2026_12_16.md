# APPROVAL-0309: Authored worked examples, Biology Units 5-8 and Calculus AB Units 6-8, applied to Development and Production

**Date:** 2026-12-16.

**Authorization:** David, in chat:
- "I approve the drafts"
- then "I approve applying Biology and Calc AB to dev then production".

**What is written:** 62 published rows in `app.topic_explainers`, first in Development, then in Production.
- AP Biology Units 5-8: 32 rows.
- AP Calculus AB Units 6-8: 30 rows.
- Columns changed: `mini_example_question`, `weak_answer`, `point_attaining_answer`.
- These replace the placeholder template text.
- No v3 field, title, hook, status, schema or app change.

**Content:** each example works the same labelled illustrative case as the topic's published v3 `answer_move` and Weak line, so it adds no new facts. Two checker models were run with planted-defect controls; see the folder README.

**Guard:**
- Before-hashes in Development and Production were equal to the snapshot (combined `ca3f13ef…`).
- One atomic block per subject. Each update is guarded on its row's before-md5 and must touch exactly one row, and each block checks its total.

**Evidence:** `scripts/content-seed/worked-examples-bio-ab-2026-12-16/`:
- README;
- `DRAFTS.md`;
- `out_*.json`;
- `check_out/`;
- `apply_ap_biology.sql`, `apply_ap_calculus_ab.sql`;
- `fix_state.json`.

**Rollback:** `rollback.sql`, which restores the placeholder text from `rollback_snapshot.json`, guarded on each row's after-md5.

## Execution record (2026-12-16)

**Development:**
- Both blocks ran without raising.
- AB read-back equal to the expected value.
- 62-row read-back `a56f58b6…`, equal to the expected value.
- v3 aggregates of all ten subjects unchanged.

**Production:**
- Before-hashes re-checked equal.
- Both blocks ran without raising.
- 62-row read-back `a56f58b6…`, equal to the expected value and to Development.
- v3 aggregates unchanged.
- Placeholder worked examples left in Production: 0.

**Not verified:** signed-in render (Course Mode worked-example screen and repair panel).
