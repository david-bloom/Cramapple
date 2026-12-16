# AP Biology 6.3: "5′ GTP cap" → "5′ cap" (2026-12-16, APPROVAL-0313)

**Problem.** Bio 6.3 said eukaryotic mRNA gets a "5′ GTP cap" in three student-visible fields: `core_idea`, `answer_move` (the point-earner) and `point_attaining_answer` (the worked example's full-credit answer). The CED uses "GTP cap", but the cap is a modified guanine nucleotide added with GTP, not GTP itself. A checker flagged it during APPROVAL-0309.

**Fix.** "5′ cap", the standard term. This adds no new fact; it drops the inaccurate word. No other field, row or topic contains "GTP cap" (all `app` text columns were searched in Production).

**Guard.** One row, matched on the three-field before-hash `9efadb6c…` (equal in both projects). Production also checks its after-hash equals Development's.

## Applied
- **Development:** clean. After-hash `167a4411…`; "GTP" no longer appears in the row.
- **Production:** clean. Same after-hash; 0 "GTP cap" left in `topic_explainers`.
- **Biology v3 aggregate:** `80772701` → `cee7766a` in both (intended; only 6.3 changed). 6.3 v3 row hash `2d9b5c28…` → `54cdb155…`; worked-example hash `beab46e9…` → `32c4b422…`.
- **Rollback:** `rollback.sql`.
- **Not verified:** signed-in render.
