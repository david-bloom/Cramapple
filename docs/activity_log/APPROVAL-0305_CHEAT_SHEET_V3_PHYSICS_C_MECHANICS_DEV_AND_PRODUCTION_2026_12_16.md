# APPROVAL-0305 — Cheat Sheet v3: AP Physics C: Mechanics applied to Development and Production

- **Date:** 2026-12-16.
- **Authorization:** David, in chat: "I approve applying Physics 2 and Physics C to dev then production". This record covers AP Physics C: Mechanics; the three records APPROVAL-0304 (Physics 2), 0305 (Physics C: Mechanics) and 0306 (Physics C: E&M) share one approval.
- **What is written:** the 41 published rows of `app.topic_explainers` (`ap_physics_c_mechanics`, Units 1-7), first in Development, then in Production: six fields set to the v3 drafts (`scripts/content-seed/cheat-sheet-physics-c-mech-v3-2026-12-16/`) and `quick_take` set to null (it was already null). No schema, title, worked example, Reference, hook, status or app change.
- **Guard:** both projects matched the snapshot aggregate `e520e73d0fe6e321b6b2b6a2331336a1` before the write (Production rechecked just before its write). 7 atomic blocks, one per draft folder, each update guarded on its snapshot hash.
- **Evidence:** `scripts/content-seed/cheat-sheet-v3-apply-2026-12-16/` (README, `readback.json`, `ap_physics_c_mechanics/`).
- **Rollback:** re-apply `ap_physics_c_mechanics/current.json`.

## Execution record (2026-12-16)
- Development: 7 blocks, none raised; read-back aggregate `a361f4b364ff4768faa096690cec1e6b`, equal to the drafts; `quick_take` null on 41/41.
- Production: the same 7 blocks, none raised; read-back aggregate `a361f4b364ff4768faa096690cec1e6b`, equal to the drafts; `quick_take` null on 41/41; 603 published explainers; rows of the other seven subjects untouched.
- Not verified: signed-in render and a human read of the v3 text. The draft SUMMARY's owner decisions (labelled illustrative numbers) went out as drafted.
