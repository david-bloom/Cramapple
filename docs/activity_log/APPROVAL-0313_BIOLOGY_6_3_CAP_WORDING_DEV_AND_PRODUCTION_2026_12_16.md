# APPROVAL-0313: AP Biology 6.3 "5′ GTP cap" wording corrected, Development and Production

**Date:** 2026-12-16.

**Authorization:** David, in chat: "Fix the Bio 6.3 GTP cap wording".

**What is written** (in Development, then Production): in `app.topic_explainers` for AP Biology 6.3, "5′ GTP cap" → "5′ cap" in `core_idea`, `answer_move` and `point_attaining_answer`. No other text, row, schema or app change.

**Why:** the cap is a modified guanine added using GTP, not GTP itself; "5′ cap" is the standard term and adds no new fact.

**Guard:** matched on the three-field before-hash (equal in both projects); exactly one row; Production's after-hash checked against Development's.

**Evidence:** `scripts/content-seed/biology-6-3-cap-wording-2026-12-16/`.

**Rollback:** `rollback.sql`.

## Execution record (2026-12-16)
- **Development:** ran clean; after-hash `167a4411…`.
- **Production:** ran clean; same after-hash; no "GTP cap" left.
- **Biology v3 aggregate:** `80772701` → `cee7766a` in both.
- **Not verified:** signed-in render.
