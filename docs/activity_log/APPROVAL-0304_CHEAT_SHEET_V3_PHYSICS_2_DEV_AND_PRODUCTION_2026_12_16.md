# APPROVAL-0304 — Cheat Sheet v3: AP Physics 2 applied to Development and Production

- **Date:** 2026-12-16.
- **Authorization:** David, in chat: "I approve applying Physics 2 and Physics C to dev then production". This record covers AP Physics 2; the three records APPROVAL-0304 (Physics 2), 0305 (Physics C: Mechanics) and 0306 (Physics C: E&M) share one approval.
- **What is written:** the 46 published rows of `app.topic_explainers` (`ap_physics_2`, Units 9-15), first in Development, then in Production: six fields set to the v3 drafts (`scripts/content-seed/cheat-sheet-physics-2-v3-2026-12-16/`) and `quick_take` set to null (it was already null). No schema, title, worked example, Reference, hook, status or app change.
- **Guard:** both projects matched the snapshot aggregate `cfe6d9b1a6478216c41df42b453ed402` before the write (Production rechecked just before its write). 7 atomic blocks, one per draft folder, each update guarded on its snapshot hash.
- **Evidence:** `scripts/content-seed/cheat-sheet-v3-apply-2026-12-16/` (README, `readback.json`, `ap_physics_2/`).
- **Rollback:** re-apply `ap_physics_2/current.json`.

## Execution record (2026-12-16)
- Development: 7 blocks, none raised; read-back aggregate `db02c84f838115a3cebd1ce4cad91889`, equal to the drafts; `quick_take` null on 46/46.
- Production: the same 7 blocks, none raised; read-back aggregate `db02c84f838115a3cebd1ce4cad91889`, equal to the drafts; `quick_take` null on 46/46; 603 published explainers; rows of the other seven subjects untouched.
- Not verified: signed-in render and a human read of the v3 text. The draft SUMMARY's owner decisions (labelled illustrative numbers) went out as drafted.
