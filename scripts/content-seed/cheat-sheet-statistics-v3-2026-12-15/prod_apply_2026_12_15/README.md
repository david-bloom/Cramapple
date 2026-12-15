# AP Statistics Cheat Sheet v3: Production apply (APPROVAL-0296, 2026-12-15)

Production (project `pcntajvbdfqhbeewmdry`). Follows the Development pilot in `../dev_apply_2026_12_15/` (APPROVAL-0295).

## What was written
The same 55 published rows of `app.topic_explainers` (`ap_statistics`, topics 1.1-5.5) and the same text as the Development pilot: six fields set to the v3 text in `../dev_apply_2026_12_15/proposed_all.json`, and `quick_take` set to null. Nothing else changed.

## Guard
- Before the apply, all 55 Production rows hashed to the snapshot md5s (`before_md5.json`); the rows were saved as `current.json` and each saved row was re-hashed against them (55/55).
- The six SQL blocks are byte-identical to `../dev_apply_2026_12_15/mig_u*.sql` (each `UPDATE` guarded on its snapshot md5 and required to change exactly one row; each block required to change its full count). They were run in the order u5, u4, u2, u1, u3a, u3b through the Supabase connector. None raised. A mid-way read after u5 and u4 matched 15/15.

## Read-back (independent, after the writes)
- 55 of 55 rows hash to the v3 text (`expected_md5.json` = `readback_md5.json`). 55 of 55 have `quick_take` null.
- 603 published explainers in Production, unchanged. 0 rows outside `ap_statistics` updated in the window.

## Rollback
Re-apply `current.json`: the pre-apply Production values of the six fields and `quick_take`, per topic.
