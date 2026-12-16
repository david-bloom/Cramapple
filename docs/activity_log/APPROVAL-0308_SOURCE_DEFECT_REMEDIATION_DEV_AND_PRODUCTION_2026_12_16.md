# APPROVAL-0308 — Source-defect remediation (seven subjects) applied to Development and Production

- **Date:** 2026-12-16.
- **Authorization:** David, in chat: "I approve executing source defect remediation".
- **What is written:** 81 published rows, first in Development, then in Production: 63 worked examples in `app.topic_explainers` and 18 entries in `app.unit_reference_entries`, across AP Statistics (12), Physics 1 (3), Calculus AB (8), Calculus BC (23), Precalculus (17), Biology (10) and Chemistry (8). 94 text edits. No v3 field, title, hook, status, schema or app change.
- **Guard:** live rows matched the draft snapshots on both projects; one atomic block per subject, each update guarded on its before-hash, exactly one row each, with a per-block total.
- **Evidence:** `scripts/content-seed/source-defect-remediation-2026-12-16/` (README with the per-subject table and the not-changed list, `edits/`, `gen.py`, `apply.sql`, `fix_state.json`, `readback.sql`).
- **Rollback:** re-apply `fix_state.json` `before`, guarded on `after_md5`.

## Execution record (2026-12-16)
- Development: seven blocks ran without raising; read-back of all 81 rows equal to the expected hashes; v3 aggregates of all ten subjects unchanged.
- Production: the same seven blocks, without raising; read-back of all 81 rows equal to the expected hashes (combined `efff22d7…`, same as Development); v3 aggregates unchanged.
- Not changed: placeholder worked examples (Biology Units 5-8, 32 topics; Calculus AB Units 6-8, 30 topics), AB 1.4 and 4.6, BC 2.7, Precalculus 3.4, the Physics 1 duplicate 1.5 hook, the Biology water entry title. Not verified: signed-in render.
