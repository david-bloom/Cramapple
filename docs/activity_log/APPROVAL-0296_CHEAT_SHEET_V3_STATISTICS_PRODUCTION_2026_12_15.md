# APPROVAL-0296 — Cheat Sheet v3: AP Statistics applied to Production

- **Date:** 2026-12-15.
- **Authorization:** David, in chat: "I approve Statistics for Production". Scope: AP Statistics only, Production. No other subject is covered.
- **What is written (Production, project `pcntajvbdfqhbeewmdry`):** 55 published rows of `app.topic_explainers` (`ap_statistics`, 1.1-5.5), the same text as the Development pilot (APPROVAL-0295): six fields set to the v3 drafts and `quick_take` set to null. No schema, title, worked example, Reference, hook, status or app change.
- **Guard:** before the apply, Production matched the snapshot md5s on all 55 rows, and its current values were saved as the rollback copy. The SQL blocks are byte-identical to the Development rehearsal; each update matched only while its row still had its snapshot hash.
- **Evidence:** `scripts/content-seed/cheat-sheet-statistics-v3-2026-12-15/prod_apply_2026_12_15/` (README, `current.json`, before, expected and read-back hashes); SQL blocks and drafts in `../dev_apply_2026_12_15/`.
- **Rollback:** re-apply `prod_apply_2026_12_15/current.json`.
- **Numbering check:** highest APPROVAL on `main` was 0295; no open PRs.

## Execution record (2026-12-15)
- Six atomic blocks (Units 5, 4, 2, 1, then 3 in two halves); none raised.
- Independent read after the writes: 55 of 55 rows hash to the v3 text; 55 of 55 have `quick_take` null; 603 published explainers; 0 rows outside Statistics touched.
- Not verified: no signed-in render in the app and no human read of the v3 text, on Development or Production. Whether ap-prep-blueprint PR #67 (one "How to earn the point" card, no derived "In 30 seconds") has been published through Lovable is unknown; until it is, students see the v3 text in the old separate sections.
