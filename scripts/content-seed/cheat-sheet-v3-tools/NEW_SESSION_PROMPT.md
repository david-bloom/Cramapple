# Prompt: start a session that runs Cheat Sheet v3 for one subject

Copy everything below the line into a new Claude Code session started in `/Users/davidbloom/Documents/Cramapple.nosync`. Replace `<SUBJECT>` with one subject_key from the table in `README.md` (for example `ap_precalculus`). Run one subject per session.

Before you start: the tools reach `main` only after PR 710 (`claude/cheat-sheet-v3-calc-ab-2026-12-14`) is merged. If it is not merged yet, the session must cut its branch from that branch instead of `origin/main`. The prompt covers both cases.

---

Start a Cramapple session on Cheat Sheet digestibility (v3) for **`<SUBJECT>`**: draft and check the v3 text for every published topic of that subject. Drafts only. Do not write to Development or Production.

**Read first, in this order:**
1. `docs/product/CHEAT_SHEET_GUIDELINES_2026_11_21.md` (the rules; sections 1-7 bind the text, section 9 gives the current state).
2. `scripts/content-seed/cheat-sheet-v3-tools/README.md` (the runbook: follow its steps 1-6 in order).
3. `scripts/content-seed/cheat-sheet-v3-tools/AGENT_BRIEF.md` (what each drafting agent does; the AP Calculus AB notes at its end are the model for the subject notes you will write).
4. `scripts/content-seed/cheat-sheet-calc-ab-v3-2026-12-14/SUMMARY.md` (what a finished subject report looks like).

**Setup:**
1. Make a worktree at `.worktrees/cheat-sheet-v3-<subject>` on a new branch `claude/cheat-sheet-v3-<subject>-<today>`. Cut it from `origin/main` if `scripts/content-seed/cheat-sheet-v3-tools/` exists there. If it does not, cut it from `origin/claude/cheat-sheet-v3-calc-ab-2026-12-14` and say so in the PR.
2. Symlink `scripts/vercel-gateway-check/.env.local` from the main checkout into the worktree. Never print, copy or read out the key.

**Run the subject (README steps 1-6):**
1. **Prepare.**
   - Check the subject's row and note in `subjects.py`.
   - Print and read the CED excerpt for every unit, using the unit numbers Production stores (Physics 2 is 9-15 and Physics C: E&M is 8, 9, 10, 12). Note any excerpt cut at the 16,000-character cap.
   - Write the subject's notes section in `AGENT_BRIEF.md`: notation, what readers score, scope and exclusions, which units have Reference entries, and known traps.
   - Check every scope list against the fact pack's alignment or topic-map table and the live topic set, not against one summary line.
2. **Snapshot.** Run a read-only SELECT against Production with `fetch_snapshot.py` and `supabase db query --linked --workdir /Users/davidbloom`. That workdir is Production; confirm the ref with `--debug`, and run SELECT only. Split the output into folders of 6-12 topics.
3. **Look before drafting.**
   - Count the topics whose worked example or `practice_bridge` is a placeholder, and tell me the number.
   - If there are any, stop and ask me before drafting them: should they use labelled illustrative examples, as Calculus AB Units 6-8 did, or be held?
4. **Draft.** Start one subagent per folder, in parallel, with the agent prompt in README step 4. Author in session: the gateway models only check, they never write text.
5. **Parent checks.**
   - Every folder shows 0 validator problems, and both models caught every plant.
   - Run the independent `parent1` pass over all final text with gpt-6.1-sol. Arbitrate each finding, fix it, then recheck the fixed topics with both models (`parentfix1`).
   - Read some topics yourself and recompute their arithmetic.
   - Confirm there are no exam statistics and no Links to out-of-scope topics.
   - Write `SUMMARY.md`.
6. **Record.**
   - Update guidelines section 9, add an activity-log entry and add a project memory file.
   - Commit and open a PR. It contains scripts, so I merge it.

**Constraints (project rules):**
- No Development or Production write of any kind. An apply needs my per-subject approval, an APPROVAL record, a Development rehearsal guarded on the snapshot md5s, rollback snapshots and an independent read-back. That is a later session.
- Report source defects in published fields in `SUMMARY.md`. Never edit them in Production.
- No new facts beyond the sources, except labelled illustrative numbers. No exam statistics: no reader-report means or percentages, even where the fact pack has them.
- Every script call uses `python3 -I`.
- Expect about $0.10-0.15 per topic of gateway spend. Tell me before going far past that.
- Do not touch the untracked `Marketing Images/` or `scripts/grader-leniency-pilot-2026-11-22/` in the main checkout.

**Report back:**
- topics drafted;
- validator and plant results;
- what the parent pass found and fixed;
- the length change (word totals, current vs drafted);
- the placeholder count and how those topics were handled;
- source defects;
- decisions you need from me;
- gateway cost;
- the PR link.
