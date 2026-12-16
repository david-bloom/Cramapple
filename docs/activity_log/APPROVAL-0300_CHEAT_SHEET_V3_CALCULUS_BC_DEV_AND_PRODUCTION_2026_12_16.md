# APPROVAL-0300 — Cheat Sheet v3: AP Calculus BC applied to Development and Production

- **Date:** 2026-12-16.
- **Authorization:** David, in chat: "I approve applying Physics 1 and Calc BC to dev then production". This record covers AP Calculus BC; Physics 1 is APPROVAL-0299. No other subject is covered.
- **What is written:** the 111 published rows of `app.topic_explainers` (`ap_calculus_bc`, Units 1-10), first in Development, then in Production: six fields set to the v3 drafts and `quick_take` set to null. No schema, title, worked example, Reference, hook, status or app change.
- **Guard:** both projects matched the snapshot aggregate `fdd0384544f89fa66a3b9d106cc82198` before the write (Production rechecked just before its write). 15 atomic blocks, one per draft folder, each update guarded on its snapshot hash.
- **Evidence:** `scripts/content-seed/cheat-sheet-v3-apply-2026-12-16/` (README, `readback.json`, `ap_calculus_bc/`).
- **Rollback:** re-apply `ap_calculus_bc/current.json`.

## Execution record (2026-12-16)
- Development: 15 blocks, none raised; read-back aggregate `d973a1443120dc60fad095c263951a1e`, equal to the drafts; `quick_take` null on 111/111.
- Production: the same 15 blocks, none raised; read-back aggregate `d973a1443120dc60fad095c263951a1e`, equal to the drafts; `quick_take` null on 111/111; 603 published explainers; 0 rows of Statistics, Physics 2 or Physics C touched.
- Not verified: signed-in render and a human read of the v3 text.
