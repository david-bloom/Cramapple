# Worked examples for AB 1.4, AB 4.6, BC 2.7 and Precalculus 3.4, plus the BC 2.7 Score card (2026-12-16, APPROVAL-0310)

These four published worked examples had defects that needed new content, not a fix (see `../source-defect-remediation-2026-12-16/README.md`, "Not changed").

| Topic | Defect | New worked example |
|---|---|---|
| AB 1.4 | Table values given without their x-values | The v3 illustrative case, with the x-values (1.9, 1.99, 2.01, 2.1) |
| AB 4.6 | f(2) never given; the question was about rubric credit | The v3 case: f(2) = 4, f′(2) = 3, L(1.9) = 3.7 |
| BC 2.7 | e^(x²) is chain-rule content (3.1), not this topic | AB 2.7's published example, h(x) = 3 sin x − 2eˣ + 5 ln x |
| Precalculus 3.4 | Amplitude versus vertical shift belongs to 3.6 | The v3 case: where cos θ is smallest on 0 ≤ θ < 2π |

**BC 2.7 v3 Score card.** BC 2.7's `core_idea`, `how_this_becomes_points`, `answer_move` and `common_point_loss` also taught e^(x²) (the chain-rule step, the Weak answer and the Full-credit answer).
- They now carry AB 2.7's published v3 text, copied in SQL from the AB 2.7 row and guarded on its hash.
- BC 2.7's `what_students_need_to_understand` and `practice_bridge` already matched AB 2.7.
- After the apply, BC 2.7's v3 hash equals AB 2.7's (`2256f312…`).
- The BC v3 aggregate moves from `d973a144` to `96c7509f`.

**Check:** `check_we.py misc` (GPT and Kimi) passed all four, and both models caught both planted defects. Raw output is in `check_out/`. Cost was about $0.06.

## Applied (2026-12-16)
- **Development:** one guarded block (4 worked examples and 1 v3 update, each checked for exactly one row, with a v3 after-hash check) ran clean. Worked-example read-back `3ac32cbe…` equals the expected value. v3 aggregates: BC changed as intended; the other nine are unchanged.
- **Production:** the same block ran clean, with the same read-back and aggregates.
- **Rollback:** `rollback_snapshot_misc.json` holds the before text. It was verified against the before-hashes; restore it guarded on `fix_state_misc.json` `after`, and on hash `2256f312…` for the BC 2.7 v3 fields.
- **Not verified:** signed-in render.
