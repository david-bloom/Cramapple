# APPROVAL-0306 — Cheat Sheet v3: AP Physics C: E&M applied to Development and Production

- **Date:** 2026-12-16.
- **Authorization:** David, in chat: "I approve applying Physics 2 and Physics C to dev then production". This record covers AP Physics C: E&M; the three records APPROVAL-0304 (Physics 2), 0305 (Physics C: Mechanics) and 0306 (Physics C: E&M) share one approval.
- **What is written:** the 17 published rows of `app.topic_explainers` (`ap_physics_c_em`, Units 8, 9, 10, 12), first in Development, then in Production: six fields set to the v3 drafts (`scripts/content-seed/cheat-sheet-physics-c-em-v3-2026-12-16/`) and `quick_take` set to null (it was already null). No schema, title, worked example, Reference, hook, status or app change.
- **Guard:** both projects matched the snapshot aggregate `6e715cd9e0b61c19f2c3b31307a668ad` before the write (Production rechecked just before its write). 4 atomic blocks, one per draft folder, each update guarded on its snapshot hash.
- **Evidence:** `scripts/content-seed/cheat-sheet-v3-apply-2026-12-16/` (README, `readback.json`, `ap_physics_c_em/`).
- **Rollback:** re-apply `ap_physics_c_em/current.json`.

## Execution record (2026-12-16)
- Development: 4 blocks, none raised; read-back aggregate `aee19057e582f7cd6bb4375a1337d9ca`, equal to the drafts; `quick_take` null on 17/17.
- Production: the same 4 blocks, none raised; read-back aggregate `aee19057e582f7cd6bb4375a1337d9ca`, equal to the drafts; `quick_take` null on 17/17; 603 published explainers; rows of the other seven subjects untouched.
- Not verified: signed-in render and a human read of the v3 text. The draft SUMMARY's owner decisions (labelled illustrative numbers) went out as drafted.
