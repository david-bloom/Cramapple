# APPROVAL-0310: Worked examples for AB 1.4, AB 4.6, BC 2.7 and Precalculus 3.4, and the BC 2.7 Score card, applied to Development and Production

**Date:** 2026-12-16.

**Authorization:** David, in chat: "I approve applying all four, including the BC 2.7 Score card replacement".

**What is written** (in Development, then Production):
- **Four worked examples:** `mini_example_question`, `weak_answer` and `point_attaining_answer` in `app.topic_explainers`, for AP Calculus AB 1.4 and 4.6, AP Calculus BC 2.7 and AP Precalculus 3.4.
- **BC 2.7 v3 fields:** `core_idea`, `how_this_becomes_points`, `answer_move` and `common_point_loss` are replaced with AB 2.7's published v3 text, which drops the chain-rule (e^(x²)) content.
- No other row, field, status, schema or app change.

**Guard:**
- Before-hashes were equal in both projects.
- One atomic block. Each update is guarded on its before-hash and must touch exactly one row. The BC 2.7 v3 update is also guarded on AB 2.7's hash, and the block checks BC 2.7's after-hash.

**Evidence:** `scripts/content-seed/worked-examples-ab-bc-precalc-2026-12-16/`.

**Rollback:** restore from `rollback_snapshot_misc.json`, which was verified against the before-hashes.

## Execution record (2026-12-16)

**Development:**
- Ran clean.
- Worked-example read-back `3ac32cbe…` equals the expected value.
- BC v3 aggregate `d973a144` → `96c7509f`; the other nine subjects are unchanged.

**Production:**
- Ran clean.
- Same read-back and aggregates as Development.

**Not verified:** signed-in render.
