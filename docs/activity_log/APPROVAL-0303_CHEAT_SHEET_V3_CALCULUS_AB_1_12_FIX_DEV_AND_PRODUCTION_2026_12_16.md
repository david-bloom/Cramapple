# APPROVAL-0303 — Cheat Sheet v3: AP Calculus AB 1.12 row fixed in Development and Production

- **Date:** 2026-12-16.
- **Authorization:** David, in chat: "I approve fixing the AB 1.12 row in dev and production".
- **Why:** the Calculus BC drafting SUMMARY flagged the AB 1.12 table row "Piecewise boundary" as needing a fix before any AB apply; the AB apply (APPROVAL-0298) went out without it. The row now reads "Interior piecewise boundary". The draft `scripts/content-seed/cheat-sheet-calc-ab-v3-2026-12-14/u1b/proposed.json` carries the same one-line change.
- **What is written:** one row, `ap_calculus_ab` 1.12, Development then Production. Guarded on before md5 `31010f5f62c4e5ec886938a0c90c9937`; must change exactly one row.
- **Evidence:** `scripts/content-seed/cheat-sheet-v3-apply-2026-12-16/ap_calculus_ab/fix_1_12.sql`, `fix_1_12_md5.json`.
- **Rollback:** re-apply the 1.12 row from `scripts/content-seed/cheat-sheet-v3-apply-2026-12-16/ap_calculus_ab/proposed_all.json` (the pre-fix v3 text).

## Execution record (2026-12-16)
- Development and Production: one row changed each; read-back row md5 `c5c96ca6838276bb873e3378bd4c5171` on both.
