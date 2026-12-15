# AP Statistics Cheat Sheet v3: Development apply (APPROVAL-0295, 2026-12-15)

Development only (project `wmgjsdkphcyhngaffbqf`). Production was not written.

## What was written
55 published rows of `app.topic_explainers` (`ap_statistics`, topics 1.1-5.5). In each row these six fields were set to the v3 text in `proposed_all.json` (the merged drafts from `../u*/proposed.json`): `core_idea`, `what_students_need_to_understand`, `how_this_becomes_points`, `answer_move`, `common_point_loss`, `practice_bridge`. `quick_take` was set to null. Titles, worked examples, Reference entries, hooks, `status` and `published_at` were not changed. The `updated_at` trigger set new timestamps.

## Guard
- Before the apply, all 55 Development rows hashed to the Production snapshot md5s in `../u*/source_snapshot.json` (`before_md5.json`). The hash is `md5(concat_ws('|', core_idea, what_students_need_to_understand, how_this_becomes_points, answer_move, common_point_loss, practice_bridge, quick_take))`, as in `fetch_snapshot.py`.
- Each `UPDATE` matched only while its row still had its snapshot hash, and raised unless exactly one row changed. Each block (`mig_u1`, `mig_u2`, `mig_u3a`, `mig_u3b`, `mig_u4`, `mig_u5`) raised unless its full count changed. Blocks were run in the order u5, u4, u2, u1, u3a, u3b through the Supabase connector. Each block is atomic; the set of six is not.

## Read-back (independent, after the writes)
- 55 of 55 rows hash to the v3 text (`expected_md5.json` = `readback_md5.json`). 55 of 55 have `quick_take` null.
- 603 published explainers in Development, unchanged. 0 rows outside `ap_statistics` updated in the window.
- Production (read only): the aggregate hash over the 55 Statistics rows equals the snapshot (`dfc1fa9b2c2d1026f3a9109b51ba2382`), and all 55 still have their `quick_take`.

## Rollback
Re-apply `current.json`: the pre-apply Development values of the six fields and `quick_take`, per topic (hashes verified against `before_md5.json`).

## Not done
- No signed-in render on Development. To see it: open a Lovable **preview** address of the app with `?backend=dev`, sign in with a Development account, and open AP Statistics 4.6.
- No Production write. That needs a separate approval after the render and read.
