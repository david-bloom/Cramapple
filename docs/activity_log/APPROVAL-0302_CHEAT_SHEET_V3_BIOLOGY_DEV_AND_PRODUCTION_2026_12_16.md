# APPROVAL-0302 — Cheat Sheet v3: AP Biology applied to Development and Production

- **Date:** 2026-12-16.
- **Authorization:** David, in chat: "I approve applying Precalculus and Biology to dev then production". This record covers AP Biology; Precalculus is APPROVAL-0301. No other subject is covered.
- **What is written:** the 60 published rows of `app.topic_explainers` (`ap_biology`, Units 1-8), first in Development, then in Production: six fields set to the v3 drafts and `quick_take` set to null. No schema, title, worked example, Reference, hook, status or app change.
- **Guard:** both projects matched the snapshot aggregate `7dc5f77953481da622f56167e852ddc9` before the write (Production rechecked just before its write). 9 atomic blocks, one per draft folder, each update guarded on its snapshot hash.
- **Evidence:** `scripts/content-seed/cheat-sheet-v3-apply-2026-12-16/` (README, `readback.json`, `ap_biology/`).
- **Rollback:** re-apply `ap_biology/current.json`.

## Execution record (2026-12-16)
- Development: 9 blocks, none raised; read-back aggregate `80772701c182266a60abb09c7e419d24`, equal to the drafts; `quick_take` null on 60/60.
- Production: the same 9 blocks, none raised; read-back aggregate `80772701c182266a60abb09c7e419d24`, equal to the drafts; `quick_take` null on 60/60; 603 published explainers; 0 rows of Statistics, Physics 2 or Physics C touched.
- Not verified: signed-in render and a human read of the v3 text.
