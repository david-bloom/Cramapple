# Cheat Sheet v3 tools (any subject): runbook

Generalized 2026-12-14 from `../cheat-sheet-chem-v3-tools/` (AP Chemistry only, kept as the record of that run) and used for all 81 AP Calculus AB topics (`../cheat-sheet-calc-ab-v3-2026-12-14/`). The rules the text must follow are in `docs/product/CHEAT_SHEET_GUIDELINES_2026_11_21.md`. This file says how to run a subject end to end. A ready-to-paste prompt for a new session is in `NEW_SESSION_PROMPT.md`.

These tools make **drafts only**. Nothing here writes to Development or Production. An apply is a separate, approved step (see "After the drafts").

## Files

| File | Job |
|---|---|
| `subjects.py` | Subject table (name, discipline, CED fact pack, one-line checker note) and the CED excerpt builder. `python3 -I subjects.py <subject_key> <unit> [chars]` prints the excerpt's length and its first `chars` characters. |
| `fetch_snapshot.py` | `sql <subject>` prints a read-only SELECT. `split <subject> <cli output> <prefix> [groups]` writes one `source_snapshot.json` per unit or topic range. |
| `validate.py` | Format and content-rule check for one folder. Prints problems, WARN lines and word totals. |
| `check_unit.py` | Two non-Claude checker models, with planted-defect controls. Modes `run`, `recheckN`, any other label, and `report`. |
| `drafts_md.py` | Writes a readable `DRAFTS.md` from `proposed.json`. |
| `AGENT_BRIEF.md` | The brief every drafting agent follows: generic rules, then one notes section per subject. |
| `NEW_SESSION_PROMPT.md` | Prompt to start a session that runs one subject. |

Every script call uses `python3 -I` (isolated mode). The scripts add their own folder to the import path, so they run from any directory. The checker reads the AI Gateway key from the gitignored `scripts/vercel-gateway-check/.env.local` and never prints it. In a worktree, symlink that file in from the main checkout; never copy or print it.

## Subjects and what is left (Production, 2026-12-16)

| subject_key | Published topics | Units in Production | Drafted and checked | Applied (Development, then Production) |
|---|---|---|---|---|
| `ap_statistics` | 55 | 1-5 | 2026-12-15 | 2026-12-15 (APPROVAL-0295, 0296) |
| `ap_chemistry` | 91 | 1-9 | 2026-11-21 to 12-14 | 2026-12-16 (APPROVAL-0297) |
| `ap_calculus_ab` | 81 | 1-8 | 2026-12-14 | 2026-12-16 (APPROVAL-0298; 1.12 row fixed, APPROVAL-0303) |
| `ap_physics_1` | 43 | 1-8 | 2026-12-15 | 2026-12-16 (APPROVAL-0299) |
| `ap_calculus_bc` | 111 | 1-10 | 2026-12-15 (AB Learn text reused for 81 shared topics) | 2026-12-16 (APPROVAL-0300) |
| `ap_precalculus` | 58 | 1-4 | 2026-12-15 | 2026-12-16 (APPROVAL-0301) |
| `ap_biology` | 60 | 1-8 | 2026-12-15 | 2026-12-16 (APPROVAL-0302) |
| `ap_physics_2` | 46 | 9-15 | 2026-12-16 | 2026-12-16 (APPROVAL-0304) |
| `ap_physics_c_mechanics` | 41 | 1-7 | 2026-12-16 | 2026-12-16 (APPROVAL-0305) |
| `ap_physics_c_em` | 17 | 8, 9, 10, 12 (11 and 13 unpublished) | 2026-12-16 | 2026-12-16 (APPROVAL-0306) |

Physics C: E&M Units 11 and 13 (14 topics, never published) were drafted as new content on 2027-01-01: `../cheat-sheet-physics-c-em-u11-u13-v3-2027-01-01/`. Not applied.

Every published subject has v3 drafts; each draft folder's `SUMMARY.md` holds the owner decisions and the Production source defects (reported, not edited). Apply evidence: `../cheat-sheet-v3-apply-2026-12-16/` (Statistics: `../cheat-sheet-statistics-v3-2026-12-15/`).

Not done for any subject: a signed-in render and a human read of the v3 text (check underscore subscripts such as `F_N` and `F_f,s`), and confirmation that ap-prep-blueprint PR #67 is published through Lovable.

Unit numbers are the ones Production stores. Physics 2 continues Physics 1's numbering (Units 9-15), and Physics C: E&M continues Physics C: Mechanics' numbering (Units 8-13). Use those numbers, not 1-n.

CED excerpt check (2026-12-15): every unit above produces an excerpt. Physics 2 Units 14 and 15 come close to the 16,000-character cap; checked 2026-12-16 with a 40,000 limit, the cap cuts little or nothing, and every scope statement sits in the first 10,300 characters. A fact pack without `### Unit N`-style headings needs a parser change in `ced_excerpt`.

## Running one subject

Work in a worktree on a branch cut from `origin/main`, for example `claude/cheat-sheet-v3-<subject>-<date>`. Put the output in `scripts/content-seed/cheat-sheet-<subject>-v3-<date>/`, one folder per agent.

### 1. Prepare the subject (parent session)
1. Check the subject's row in `subjects.py`. Add a `note` for anything a checker must know that the CED excerpt does not make obvious: scope limits, notation traps, units numbered differently.
2. Print the excerpt for each unit: `python3 -I scripts/content-seed/cheat-sheet-v3-tools/subjects.py <key> <unit> 20000`. Confirm it is that unit's content, includes the exam-wide conventions and is not cut short.
3. Read the subject's CED fact pack (`docs/product/*_CED_FACT_PACK.md`) for scope, exclusions, notation and scoring conventions. Then write the subject's notes section at the end of `AGENT_BRIEF.md`, using the AP Calculus AB section as the model: notation, what readers score, scope (which topics or units are out), which units have Reference entries, and any known source traps.

### 2. Snapshot the sources (read-only Production)
```bash
python3 -I scripts/content-seed/cheat-sheet-v3-tools/fetch_snapshot.py sql <key> > <scratch>/fetch.sql
```
```bash
cd /Users/davidbloom && supabase db query --linked --workdir /Users/davidbloom -f <scratch>/fetch.sql > <scratch>/fetch.out
```
```bash
python3 -I scripts/content-seed/cheat-sheet-v3-tools/fetch_snapshot.py split <key> <scratch>/fetch.out scripts/content-seed/cheat-sheet-<subject>-v3-<date>/u "1a=1.1-1.8;1b=1.9-1.16;2;3"
```
- `--workdir /Users/davidbloom` resolves to **Production** (ref `pcntajvbdfqhbeewmdry`; confirm with `--debug` once per session). The repo's own workdir points at Development. Run **SELECT only** there.
- Groups: a unit with more than about 10 topics is split into topic ranges, so that one agent drafts 6 to 12 topics. Without the groups argument, the split makes one folder per unit.
- Each snapshot holds `subject`, `unit`, and for each topic: the published fields (`ex`), the worked example (`w`), Reference entries (`ref`) and hooks (`hooks`). Each row keeps its `updated_at` and an md5 of its fields, so a later apply can refuse to overwrite a row that changed since the snapshot.

### 3. Look at the sources before drafting
- Look for placeholder sources. In Calculus AB, Units 6-8 had a generic worked example ("A calculus prompt asks you to justify a conclusion involving ...") and a boilerplate `practice_bridge` ("Practice this topic by doing one focused item ..."). Drafts for such topics must use **labelled illustrative examples**, and this needs the owner's decision. Count them first, for example by grepping the snapshots for repeated `q` or `pb` text, and report the count.
- Note units with no Reference entries (Calculus AB Units 4-8). There, Know may carry the formulas the topic needs.

### 4. Draft: one subagent per folder, run in parallel
Use this prompt, one per folder (the AP Calculus AB run used it unchanged):

> You are drafting Cheat Sheet v3 text for `<Subject>` topics `<a>` to `<b>` (Unit `<n>`). Repo root (run every command from here, use absolute paths): `<worktree>`
> Your folder (write ONLY here): `<worktree>/scripts/content-seed/<run folder>/<uN>`
> Subject key `<key>`, unit `<n>`. `<If the unit is split: another agent drafts <c> to <d> in sibling folder <uNb>: do not touch it, but avoid Links that only restate what those topics hold.>`
> Follow `scripts/content-seed/cheat-sheet-v3-tools/AGENT_BRIEF.md` exactly (read it first, including the `<Subject>` notes at its end). It tells you what to read, the output shape, the process (validate, plants, two-model check, arbitrate, recheck, your own final strict read) and what your final reply must contain. No git, no database, no edits outside your folder. Note: `python3 -I` is required for every script call.

The brief makes each agent:
- author `proposed.json`;
- run `validate.py` until it reports 0 problems;
- plant 2-4 defects in `plants.json`;
- run `check_unit.py <folder> run`, then `report`;
- arbitrate every finding;
- run `recheckN` until both models are clean;
- do its own strict read;
- write `DRAFTS.md` and `CHECKER_RESULTS.md`.

The run costs about $0.10-0.15 per topic in gateway spend (Calculus AB: about $13 for 81 topics).

If you find a rule error while agents are running (for example a wrong scope list), fix `subjects.py` and the brief, then message every running agent.

### 5. Parent checks after the agents return (required)
1. In every folder: `validate.py` reports 0 problems, and `check_unit.py <folder> report` shows **both models caught every plant**. A plant a model missed means that model's clean pass is not trustworthy for that area; rerun or arbitrate it yourself.
2. **Independent second pass over the final text** (guidelines section 7). Run one model over every topic of every folder under a new label, so the agents' files are not overwritten:
   ```bash
   CHECK_MODELS=openai/gpt-6.1-sol python3 -I scripts/content-seed/cheat-sheet-v3-tools/check_unit.py <folder> parent1
   ```
   With no topic list, this checks every topic, three per call. In Calculus AB this pass found 3 defects that all nine agents' passes had missed. Arbitrate each finding against the sources yourself. Fix it in `proposed.json`. Recheck the fixed topics with both models under another label (`... <folder> parentfix1 "4.5;4.6"`). Append the fixes to that folder's `CHECKER_RESULTS.md`, then rerun `validate.py` and `drafts_md.py`.
3. **Read some topics in full yourself**, and recompute every number in the ones with the most arithmetic. Check that no Link points at an out-of-scope topic. Check that no exam statistics are quoted (reader-report means and percentages are not allowed).
4. Collect the agents' **SOURCE DEFECTS** and **NEW** items into the subject's `SUMMARY.md`. Use `../cheat-sheet-calc-ab-v3-2026-12-14/SUMMARY.md` as the model: what was checked, a length table, the biggest finding, decisions for the owner, source defects (reported, never edited in Production), and what is not done.

### 6. Record and hand off
- Update guidelines section 9 (state of the drafts), add a `docs/INDEX.md` row if you add a new doc, add an activity-log entry (index line, then an entry after `<!-- INDEX_END -->`), and add a project memory file.
- Commit (tools, snapshots, drafts, docs) and open a PR. It contains scripts, so **the owner merges it**.

## Tool details

**`validate.py <folder>`**
- Problems:
  - caps: 360 characters for `core_idea` and `what_students_need_to_understand`, 320 for `how_this_becomes_points`;
  - a paragraph that mixes marker lines and plain lines;
  - a one-line structured paragraph in a capped field;
  - `Weak:` and `Full credit:` prefixes;
  - 2-3 numbered steps;
  - `(n)` labels in the Full-credit answer that do not match the steps;
  - any `quick_take`;
  - a hook that is not copied verbatim (only when the snapshot has hooks);
  - ASCII primes (`f'`, `y''`) in calculus, precalculus, statistics and physics.
- Step labels are matched by `(?<![\w′″)\]])\((\d)\)`, so `f(4)` and `g′(2)` are not read as labels.
- WARN lines: `^` or `_` (accept them in complicated exponents and say so), and a published hook that is not carried.
- The last line gives word totals now and drafted, with a signed percentage.

**`check_unit.py <folder> <mode> ["a,b;c"]`**
- Each call sends 3 topics, with these sources: every topic's published fields, its worked example, its Reference entries and hooks, plus the unit's CED excerpt.
- Defects are factual errors, meaning lost or changed against the sources, wrong or unverifiable additions, and rules stated more absolutely than the source states them. Overlap is reported separately.
- Modes:
  - `run`: clean copies and planted copies for every topic.
  - Any other label, such as `recheck1`, `parent1` or `parentfix1`: clean only, written as `<model>_<label>_clean_<i>.json`.
  - A `;`-separated list picks the batches (one call each), and `,` joins topics in one batch.
  - `report`: plants caught per model, then the flags in every clean file.
- A stale plant (target text no longer present) stops the run with an assert; repoint it.
- `CHECK_DRY=<chars>` prints the system prompt and the start of the first prompt without spending.
- `CHECK_MODELS` overrides the models. The default is `openai/gpt-6.1-sol,moonshotai/kimi-k3.1-pro`; keep two families that are not Claude.
- If a model returns `NO JSON` or `ERROR`, rerun only those topics under a new label.

**`fetch_snapshot.py`**
- Published rows only, read from these tables:
  - `app.topic_explainers`: the six fields, the worked example and `quick_take`;
  - `app.unit_reference_entries`: Reference entries, matched by `topic_codes`;
  - `app.topic_memory_hooks`: hooks, joined to their Reference entry.
- A Reference entry or hook goes into every folder that holds one of its topics.

**`subjects.py`: how the excerpt is built**, in this order, then cut at 16,000 characters:
1. Sections whose heading names `Unit N`.
2. Convention and boundary sections that are exam-wide, name no unit, or cover N in a unit range.
3. Any Chemistry-style `- **N.x` topic bullets not already included.
- Snapshots made before 2026-12-14 have no `subject` key and are read as AP Chemistry.

**New topics (nothing published yet)**
- In `source_snapshot.json`, set `"new": true` and `"ced_pages": [PDF page numbers]` on each `ex` entry, leave the published fields empty, and set `ced_pdf` to the CED's repo path. `check_unit.py` reads those pages with `pdftotext` at run time and gives them to the checkers as the source. Most equations are images that do not extract, so the fact pack must carry them.
- `proposed.json` also needs `mini_example_question`, `weak_answer` and `point_attaining_answer`; `validate.py` requires them and `drafts_md.py` prints them.

## Lessons from the two runs
- Primes were lost in Production storage (`f''` stored as `f'`). Write Unicode `′` and `″`. Read every prime in the source, and report a wrong one as a source defect.
- A scope list copied from one line of a fact pack was incomplete. AB's BC-only topics are 6.11, 6.12, 6.13, 7.5, 7.9 and 8.13, not only "6.12 and 6.13". Check a scope list against the fact pack's alignment table and the live topic set before you put it in the brief.
- The agents' own passes miss things. The parent's fresh pass and a human read find defects that rechecks do not: an over-absolute Know line, a "Full credit" card that shows a partial-credit answer, a Weak line that names the wrong error.
- Never edit a Production field to fix a source defect found while drafting. Report it in `SUMMARY.md`.

## After the drafts (not done by these tools)
These have to happen before any apply:
- **App changes:**
  - one merged Score card with "Weak" and "Full credit" labels;
  - no recap when `quick_take` is null.
- **Render check:** at desktop and 375 px width, both in the question-page modal and on the topic route.
- **Reference clean-up** (guidelines section 8).
- **The owner's per-subject approval and an APPROVAL record.**
- **Development rehearsal,** guarded on the snapshot md5s, with rollback snapshots and an independent read-back.
