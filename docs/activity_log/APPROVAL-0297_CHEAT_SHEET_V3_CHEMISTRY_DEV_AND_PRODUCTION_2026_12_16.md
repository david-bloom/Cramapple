# APPROVAL-0297 — Cheat Sheet v3: AP Chemistry applied to Development and Production

- **Date:** 2026-12-16.
- **Authorization:** David, in chat: "I approve applying AP chemistry and calc AB to dev then production". This record covers AP Chemistry; AP Calculus AB is APPROVAL-0298. No other subject is covered.
- **What is written:** the 91 published rows of `app.topic_explainers` (`ap_chemistry`, 1.1-9.11), first in Development, then in Production: six fields set to the v3 drafts and `quick_take` set to null. No schema, title, worked example, Reference, hook, status or app change.
- **Guard:** both projects matched the snapshot md5s on all 91 rows before the write (Production rechecked just before its write). Ten atomic blocks, one per draft folder, each update guarded on its snapshot hash.
- **Evidence:** `scripts/content-seed/cheat-sheet-v3-apply-2026-12-16/` (README, `readback.json`, `ap_chemistry/`).
- **Rollback:** re-apply `ap_chemistry/current.json`.
- **Numbering check:** highest APPROVAL on `main` was 0296; no open PRs.

## Execution record (2026-12-16)
- Development: ten blocks, none raised; read-back aggregate equal to the drafts; `quick_take` null on 91/91; 0 other rows touched.
- Production: the same ten blocks, none raised; read-back aggregate equal to the drafts; `quick_take` null on 91/91; 603 published explainers; 0 rows outside the two approved subjects touched.
- Not verified: signed-in render and a human read of the v3 text.
