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

# Second round: Physics 1, Calculus BC, Precalculus and Biology (APPROVAL-0299 to 0302), and the AB 1.12 fix (APPROVAL-0303), 2026-12-16

Owner, in chat: "I approve applying Physics 1 and Calc BC to dev then production"; "I approve applying Precalculus and Biology to dev then production"; "I approve fixing the AB 1.12 row in dev and production."

| Subject | Rows | Blocks | Snapshot aggregate | Read-back aggregate (Dev and Prod) |
| --- | --- | --- | --- | --- |
| `ap_physics_1` | 43 | 8 | `b2360ac08d28e4ac78b141965efa2e31` | `71c582f49a8d781e4c0047e0d95bb515` |
| `ap_calculus_bc` | 111 | 15 | `fdd0384544f89fa66a3b9d106cc82198` | `d973a1443120dc60fad095c263951a1e` |
| `ap_precalculus` | 58 | 8 | `2ad5540c496b19874469d12feca70c8c` | `662fdff4fc4ad26b58b1143a755a6405` |
| `ap_biology` | 60 | 9 | `7dc5f77953481da622f56167e852ddc9` | `80772701c182266a60abb09c7e419d24` |

Same method as above: each project matched the snapshot before its write (Production rechecked just before), guarded blocks per draft folder (`<subject>/mig_*.sql`), none raised, then an independent aggregate read-back. `quick_take` is null on every published row of all eight applied subjects; 603 published explainers; Statistics, Physics 2 and Physics C untouched.

AB 1.12: the BC SUMMARY flagged the AB 1.12 table row "Piecewise boundary" as needing a fix before any AB apply; it went out with APPROVAL-0298. One guarded row (`ap_calculus_ab/fix_1_12.sql`, before `31010f5f62c4e5ec886938a0c90c9937`, after `c5c96ca6838276bb873e3378bd4c5171`) fixed it on both projects; AB's aggregate is now `03581d9fe8c98154bd26c897d0022ca6`. BC 1.12 already carried the fixed row.

Not done: signed-in render and a human read for any of these subjects. Physics 1 uses underscore subscripts (`F_N` and similar); check they read well when rendered.

# Third round: Physics 2, Physics C: Mechanics and Physics C: E&M (APPROVAL-0304 to 0306), 2026-12-16

Owner, in chat: "I approve applying Physics 2 and Physics C to dev then production"

| Subject | Rows | Blocks | Snapshot aggregate | Read-back aggregate (Dev and Prod) |
| --- | --- | --- | --- | --- |
| `ap_physics_2` | 46 | 7 | `cfe6d9b1a6478216c41df42b453ed402` | `db02c84f838115a3cebd1ce4cad91889` |
| `ap_physics_c_mechanics` | 41 | 7 | `e520e73d0fe6e321b6b2b6a2331336a1` | `a361f4b364ff4768faa096690cec1e6b` |
| `ap_physics_c_em` | 17 | 4 | `6e715cd9e0b61c19f2c3b31307a668ad` | `aee19057e582f7cd6bb4375a1337d9ca` |

Same method: snapshot match before each write (Production rechecked just before), guarded blocks per draft folder, none raised, independent aggregate read-back. `quick_take` was already null on all 104 rows. All ten published subjects now carry v3; 603 published explainers.

Not done: signed-in render and human read; underscore subscripts such as `F_f,s` (Mechanics Unit 2) need a look.
