# Cheat Sheet v3: AP Chemistry and AP Calculus AB applied (APPROVAL-0297, APPROVAL-0298, 2026-12-16)

Development (`wmgjsdkphcyhngaffbqf`) first, then Production (`pcntajvbdfqhbeewmdry`). Owner, in chat: "I approve applying AP chemistry and calc AB to dev then production."

## What was written
All published `app.topic_explainers` rows for `ap_chemistry` (91, from `../cheat-sheet-unit1-v3-2026-11-21/` and `../cheat-sheet-chem-u*-v3-2026-11-21/`) and `ap_calculus_ab` (81, from `../cheat-sheet-calc-ab-v3-2026-12-14/u*/`). Six fields set to the v3 drafts (`<subject>/proposed_all.json`), `quick_take` set to null. Titles, worked examples, Reference entries, hooks, status and `published_at` unchanged.

## Guard
- Before each write, every row hashed to its snapshot md5 (`<subject>/before_md5.json`; Chemistry snapshots carry no md5, so it was computed from the snapshot text). Row hash: `md5(concat_ws('|', core_idea, what_students_need_to_understand, how_this_becomes_points, answer_move, common_point_loss, practice_bridge, quick_take))`.
- One atomic block per draft folder (`<subject>/mig_*.sql`, built by `gen_blocks.py`). Each `UPDATE` matches only while its row has its snapshot hash and must change exactly one row; each block must change its full count. `gen_blocks.py` reproduces the applied Statistics block `mig_u5.sql` byte for byte.
- `validate.py` on all 19 folders: 0 problems.
- The same blocks ran on Development, then Production. None raised.

## Read-back (independent, after each write)
See `readback.json`. On both projects the aggregate of per-row hashes equals the aggregate of `expected_md5.json` for both subjects; 0 rows keep a `quick_take`; 603 published explainers; 0 rows of other subjects updated in the window.

## Rollback
Re-apply `<subject>/current.json` (the pre-apply values of the six fields and `quick_take`, which hash to `before_md5.json`).

## Not done
- No signed-in render and no human read of the v3 text in either subject.
- Calculus BC reuses AB's Learn text for 81 shared topics; BC itself is not applied.
