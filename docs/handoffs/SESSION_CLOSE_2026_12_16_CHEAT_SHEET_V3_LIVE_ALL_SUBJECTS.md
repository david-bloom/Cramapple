# Session close: Cheat Sheet v3 live in all ten subjects (2026-12-15 to 2026-12-16)

**Restart note:** everything from this session is live in Development and Production and recorded on `main`. The best next action is David's signed-in look at the seven pages in §4. **Next owner:** David.

## 1. Current task
Carry the Cheat Sheet v3 drafts (`SESSION_CLOSE_2026_12_14_CHEAT_SHEET_V3_GUIDELINES_AND_CHEM_DRAFTS.md`) into production for every subject, then clear the defects and open items that came up.

## 2. What changed (all applied to Development, then Production)
- **v3 Cheat Sheets, all 10 subjects, 603 topics:** APPROVAL-0295 to 0302 and 0304 to 0306. Fixes along the way: AB 1.12 (APPROVAL-0303).
- **App:** PR #67 in `ap-prep-blueprint` (one merged Score card labelled "Weak" / "Full credit", no derived recap), published in Lovable as commit `2356096`.
- **Source defects:** Physics (APPROVAL-0307), then seven subjects (APPROVAL-0308: 63 worked examples, 18 Reference entries).
- **Worked examples authored:** 62 placeholder topics in Biology Units 5–8 and Calculus AB Units 6–8 (APPROVAL-0309). Also AB 1.4, AB 4.6, BC 2.7 (plus its Score card) and Precalculus 3.4 (APPROVAL-0310).
- **Small fixes:** APPROVAL-0311 retires two of the three SOH-CAH-TOA hooks on Physics 1 1.5, which closes the APPROVAL-0154 follow-up to de-duplicate them. APPROVAL-0312 renames the Biology 1.1 water entry to "Cohesion, adhesion and surface tension of water". APPROVAL-0313 changes Bio 6.3 "5′ GTP cap" to "5′ cap".
- **PRs merged:** #720 to #728 and app PR #67.

## 3. Verified
- Every write was guarded on before-hashes, rehearsed in Development first, and read back independently in Production.
- Development and Production match. v3 aggregates per subject:

| Subject | Aggregate |
|---|---|
| ap_biology | `cee7766a` |
| ap_calculus_ab | `03581d9f` |
| ap_calculus_bc | `96c7509f` |
| ap_chemistry | `a425d835` |
| ap_physics_1 | `71c582f4` |
| ap_physics_2 | `db02c84f` |
| ap_physics_c_em | `aee19057` |
| ap_physics_c_mechanics | `a361f4b3` |
| ap_precalculus | `662fdff4` |
| ap_statistics | `830ef084` |

- Model checks (GPT 6.1 sol and Kimi K3.1 pro) caught every planted defect in every run.
- No placeholder worked examples remain. Production serves 11 published memory hooks.

## 4. Open
**Signed-in render: not verified.** This container can't do it. Its proxy adds the Development secret key to Development requests, and Supabase refuses browser requests that carry a secret key. Production hosts aren't allowed. David should check these pages, signed in at app.cramapple.com:
1. `/learn/ap-physics-1/1/1.5`: SOH-CAH-TOA appears once.
2. `/learn/biology/1/1.1`: the new water entry title.
3. `/learn/biology/6/6.3`: "5′ cap", and no "GTP cap" anywhere.
4. `/learn/ap-calculus-bc/2/2.7`: no e^(x²).
5. `/learn/ap-calculus-ab/1/1.4` and `/4/4.6`: the new worked examples.
6. `/learn/ap-precalculus/3/3.5` and `/2/2.12`: formulas render as math, not raw LaTeX.
7. A Course Mode "Worked example · doesn't count" screen.

**Stale loader risk.** `scripts/content-seed/ap-biology-reference-u1-u3-2026-10-10/out/load_ap_biology_u1.sql` uses the title as its key and holds pre-fix text, so re-running it would add a stale duplicate. CI doesn't run it. Don't replay it.

## 5. Blockers and risks
None blocking. Risk: content is model-checked and hash-verified, but no human has looked at it signed in.

## 6. Files
Each approval has its evidence under `scripts/content-seed/<topic>-2026-12-1*/`: apply SQL, rollback and snapshots. Records are in `docs/activity_log/APPROVAL-0295` to `0313`, `APPROVALS_LOG.md` and `ACTIVITY_LOG.md`.

## 7. Commands and results
- Writes went through Supabase `execute_sql` (Development `wmgjsdkphcyhngaffbqf`, Production `pcntajvbdfqhbeewmdry`) as guarded `DO` blocks that raise unless exactly the expected rows change.
- Checks ran through `check_we.py` and the per-subject `check_*.py`, via the Vercel AI Gateway.
- Render attempt, 2026-12-16:
  - Ran the published app commit locally against Development and created a throwaway Development student.
  - Sign-in was refused, as above.
  - The student, its 5 entitlements and its profile were deleted and confirmed gone.

## 8. Approval state
- Every write has a David approval in chat and an APPROVAL record (0295 to 0313).
- No approval is pending.
- The constraint stays: any new write needs per-subject approval, an APPROVAL record, a guarded Development rehearsal, rollback snapshots and an independent read-back.

## 9. Next step
David checks the seven pages in §4 and reports anything off. If they're clean, add "signed-in render verified" to APPROVAL-0309 to 0313.
