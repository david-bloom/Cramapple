# Authored worked examples for placeholder topics (2026-12-16) — applied (APPROVAL-0309)

**Scope:** 62 published topics whose worked example (`mini_example_question`, `weak_answer`, `point_attaining_answer`) was still the placeholder template:
- AP Biology, Units 5-8: 32 topics.
- AP Calculus AB, Units 6-8: 30 topics.

**Where students see these fields:** the Course Mode "Worked example" screen (`WorkedExample.tsx`) shows the question, the topic's steps, the full-credit answer, then `answer_move`. The repair panel uses the same three fields as a parallel item.

## Method
- **Source:** each topic's own published v3 text. That is `answer_move` (the labelled illustrative case, "Full credit: (1)(2)(3)"), `common_point_loss` (the quoted Weak answer) and `how_this_becomes_points`.
  - The worked example works the same case, which is how Units 1-4 already line up.
  - No new facts. Questions carry the case's "(Illustrative …)" label.
- **Drafting:** two drafting agents followed `BRIEF.md` (`build_bio.py`, `build_ab.py`).
- **Checking:** `check_we.py` ran two checker models (GPT 6.1 and Kimi K3.1) with planted-defect controls.
  - AB: both models caught all three plants and passed all 30 clean topics.
  - Biology: both models caught all three plants.
  - GPT flagged 7.11: the question didn't say A's allele is non-resistant. Fixed, and both models pass the recheck.
  - Raw output is in `check_out/`. Total cost was about $0.85.

## Edits after drafting
- **AB 7.3:** `common_point_loss` describes a sketch rather than quoting an answer. The weak answer is written as "At (1, −1), the segment rises to the right."
- **AB 7.3, 7.4, 7.8 and 8.2:** these `answer_move` cases have two steps, so one step is split across two lines. In 8.2, hp step 3 (add an initial position) isn't exercised.
- **Bio 5.3:** a trailing comma inside the quoted Weak text was dropped.

## For the owner
**Bio 6.3:** the full-credit answer says "a 5′ GTP cap", matching the v3 `answer_move` and the CED wording.
- GPT notes that the cap is strictly a modified guanine nucleotide (7-methylguanosine).
- Kept as the source says.

## Files
- **Drafts:** `DRAFTS.md` (readable), `out_bio.json` and `out_ab.json`.
- **Sources:** `src_bio.json` and `src_ab.json` (Production read, 2026-12-16).
- **Apply:** `apply_ap_biology.sql` and `apply_ap_calculus_ab.sql` are guarded DO blocks.
  - Each update is guarded on the row's before-md5, checks n = 1 and checks the block total.
  - Before-md5s: Development equals Production, combined `ca3f13eff4d3560ee4f882e96a10dbc6`.
  - Expected after read-back: `a56f58b6118a164570c334827a4dcc6c`.
- **Rollback:** `rollback.sql` restores the placeholder text from `rollback_snapshot.json` (Production, before the apply), guarded on each row's after-md5. `fix_state.json` lists before/after md5 per row.

## Applied (2026-12-16, APPROVAL-0309)
- **Development:** both blocks ran clean; the 62-row read-back equals `a56f58b6…`; v3 aggregates unchanged.
- **Production:** before-hashes re-checked; both blocks ran clean; the read-back equals `a56f58b6…`; v3 aggregates unchanged; no placeholder worked examples left.
- **Not verified:** signed-in render.
