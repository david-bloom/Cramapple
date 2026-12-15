# APPROVAL-0295 — Cheat Sheet v3 pilot: AP Statistics applied to Development

- **Date:** 2026-12-15.
- **Authorization:** David, in chat: "Yes. I approve the statistic pilot", answering "Want me to start the Statistics pilot by applying the 55 Statistics topics to Development, with nothing written to Production?" Scope: AP Statistics, Development only. Production is NOT covered.
- **What is written (Development, project `wmgjsdkphcyhngaffbqf`):** 55 published rows of `app.topic_explainers` (`ap_statistics`, 1.1-5.5). Six text fields per row are set to the v3 drafts (`core_idea`, `what_students_need_to_understand`, `how_this_becomes_points`, `answer_move`, `common_point_loss`, `practice_bridge`) and `quick_take` is set to null. No schema, title, worked example, Reference, hook, status or app change.
- **Guard:** before the apply, Development matched the Production snapshot md5s on all 55 rows. Each update matched only while its row still had its snapshot hash, and raised unless exactly one row changed; each per-unit block raised unless its full count changed.
- **App:** ap-prep-blueprint PR #67 (merged 2026-12-15) renders the three Score fields as one "How to earn the point" card when the text starts "Weak:" and "Full credit:", and drops the derived "In 30 seconds" recap.
- **Evidence:** `scripts/content-seed/cheat-sheet-statistics-v3-2026-12-15/dev_apply_2026_12_15/` (README, the six SQL blocks, `proposed_all.json`, `current.json`, before, expected and read-back hashes). Drafts and checks: `../SUMMARY.md`.
- **Rollback:** re-apply `current.json` (the pre-apply values of the six fields and `quick_take`).
- **Numbering check:** highest APPROVAL on `main` was 0294; no open PRs.

## Execution record (2026-12-15)
- Applied through the Supabase connector in six atomic blocks (Units 5, 4, 2, 1, then 3 in two halves). Every block completed without raising.
- Independent read after the writes: 55 of 55 rows hash to the v3 text; 55 of 55 have `quick_take` null; 603 published explainers in Development; 0 rows outside Statistics touched.
- Production, read only: the 55 Statistics rows still hash to the snapshot (aggregate `dfc1fa9b2c2d1026f3a9109b51ba2382`) and keep their `quick_take`.
- Not verified: no signed-in render on Development (preview address with `?backend=dev`), no human read. Production apply is a separate approval.
