# APPROVAL-0301 — Cheat Sheet v3: AP Precalculus applied to Development and Production

- **Date:** 2026-12-16.
- **Authorization:** David, in chat: "I approve applying Precalculus and Biology to dev then production". This record covers AP Precalculus; Biology is APPROVAL-0302. No other subject is covered.
- **What is written:** the 58 published rows of `app.topic_explainers` (`ap_precalculus`, Units 1-4), first in Development, then in Production: six fields set to the v3 drafts and `quick_take` set to null. No schema, title, worked example, Reference, hook, status or app change.
- **Guard:** both projects matched the snapshot aggregate `2ad5540c496b19874469d12feca70c8c` before the write (Production rechecked just before its write). 8 atomic blocks, one per draft folder, each update guarded on its snapshot hash.
- **Evidence:** `scripts/content-seed/cheat-sheet-v3-apply-2026-12-16/` (README, `readback.json`, `ap_precalculus/`).
- **Rollback:** re-apply `ap_precalculus/current.json`.

## Execution record (2026-12-16)
- Development: 8 blocks, none raised; read-back aggregate `662fdff4fc4ad26b58b1143a755a6405`, equal to the drafts; `quick_take` null on 58/58.
- Production: the same 8 blocks, none raised; read-back aggregate `662fdff4fc4ad26b58b1143a755a6405`, equal to the drafts; `quick_take` null on 58/58; 603 published explainers; 0 rows of Statistics, Physics 2 or Physics C touched.
- Not verified: signed-in render and a human read of the v3 text.
