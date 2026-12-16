# APPROVAL-0307 — Physics source-defect fixes applied to Development and Production

- **Date:** 2026-12-16.
- **Authorization:** David, in chat: "I approve fixing the physics source defects in dev and production".
- **What is written:** 17 published rows, first in Development, then in Production: 12 worked examples in `app.topic_explainers` (Physics 2 9.4, 9.5, 9.6, 11.4, 11.6; Physics C: Mechanics 1.3, 2.10, 7.4; Physics C: E&M 8.1, 10.1, 10.3, 12.2) and 5 Physics 2 / Mechanics entries in `app.unit_reference_entries`. The other defects listed in the three physics `SUMMARY.md` files were in the six explainer fields, already replaced by the v3 apply (APPROVAL-0304 to 0306). No v3 field, title, hook, status, schema or app change.
- **Guard:** live rows matched the draft snapshots on both projects; one atomic block, each update guarded on its before-hash, exactly one row each, 17 in total.
- **Evidence:** `scripts/content-seed/physics-source-defect-fixes-2026-12-16/` (README with the per-row table, `edits.py`, `apply.sql`, `fix_state.json`).
- **Rollback:** re-apply `fix_state.json` `before`, guarded on `after_md5`.

## Execution record (2026-12-16)
- Development: block ran without raising; read-back of all 17 rows equal to the expected hashes; v3 aggregates of the four physics subjects unchanged.
- Production: the same block, without raising; read-back of all 17 rows equal to the expected hashes; v3 aggregates unchanged.
- Not changed: E&M formula-only Reference entries (potential integral, κ = E₀/E) and the known duplicate U_E entries; their conditions are in the v3 text. Not verified: signed-in render.
