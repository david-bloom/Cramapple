# APPROVAL-0299 — Cheat Sheet v3: AP Physics 1 applied to Development and Production

- **Date:** 2026-12-16.
- **Authorization:** David, in chat: "I approve applying Physics 1 and Calc BC to dev then production". This record covers AP Physics 1; Calculus BC is APPROVAL-0300. No other subject is covered.
- **What is written:** the 43 published rows of `app.topic_explainers` (`ap_physics_1`, Units 1-8), first in Development, then in Production: six fields set to the v3 drafts and `quick_take` set to null. No schema, title, worked example, Reference, hook, status or app change.
- **Guard:** both projects matched the snapshot aggregate `b2360ac08d28e4ac78b141965efa2e31` before the write (Production rechecked just before its write). 8 atomic blocks, one per draft folder, each update guarded on its snapshot hash.
- **Evidence:** `scripts/content-seed/cheat-sheet-v3-apply-2026-12-16/` (README, `readback.json`, `ap_physics_1/`).
- **Rollback:** re-apply `ap_physics_1/current.json`.

## Execution record (2026-12-16)
- Development: 8 blocks, none raised; read-back aggregate `71c582f49a8d781e4c0047e0d95bb515`, equal to the drafts; `quick_take` null on 43/43.
- Production: the same 8 blocks, none raised; read-back aggregate `71c582f49a8d781e4c0047e0d95bb515`, equal to the drafts; `quick_take` null on 43/43; 603 published explainers; 0 rows of Statistics, Physics 2 or Physics C touched.
- Not verified: signed-in render and a human read of the v3 text.
