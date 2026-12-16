# APPROVAL-0298 — Cheat Sheet v3: AP Calculus AB applied to Development and Production

- **Date:** 2026-12-16.
- **Authorization:** David, in chat: "I approve applying AP chemistry and calc AB to dev then production". This record covers AP Calculus AB; AP Chemistry is APPROVAL-0297. No other subject is covered.
- **What is written:** the 81 published rows of `app.topic_explainers` (`ap_calculus_ab`, Units 1-8), first in Development, then in Production: six fields set to the v3 drafts and `quick_take` set to null. No schema, title, worked example, Reference, hook, status or app change.
- **Guard:** both projects matched the snapshot md5s on all 81 rows before the write (Production rechecked just before its write). Nine atomic blocks, one per draft folder, each update guarded on its snapshot hash.
- **Evidence:** `scripts/content-seed/cheat-sheet-v3-apply-2026-12-16/` (README, `readback.json`, `ap_calculus_ab/`).
- **Rollback:** re-apply `ap_calculus_ab/current.json`.
- **Numbering check:** 0297 is the companion record in the same PR.

## Execution record (2026-12-16)
- Development: nine blocks, none raised; read-back aggregate equal to the drafts; `quick_take` null on 81/81; 0 other rows touched.
- Production: the same nine blocks, none raised; read-back aggregate equal to the drafts; `quick_take` null on 81/81; 603 published explainers; 0 rows outside the two approved subjects touched.
- Not verified: signed-in render and a human read of the v3 text.
