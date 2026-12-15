# Cheat Sheet v3 tools (any subject)

Generalized 2026-12-14 from `../cheat-sheet-chem-v3-tools/` (AP Chemistry only, kept as the record of that run). Rules: `docs/product/CHEAT_SHEET_GUIDELINES_2026_11_21.md`. Brief for drafting agents: `AGENT_BRIEF.md` (generic rules plus a notes section per subject; add one before drafting a new subject).

| File | Job |
|---|---|
| `subjects.py` | Subject table (name, discipline, CED fact pack, checker note) and the CED excerpt builder: the pack's `Unit N` sections, Chemistry-style topic bullets, and the convention/boundary sections that cover the unit. `python3 -I subjects.py <subject_key> <unit> [chars]` prints it. |
| `fetch_snapshot.py` | `sql <subject>` prints a read-only SELECT of published explainers, worked examples, reference entries and hooks; `split <subject> <cli output> <prefix> [groups]` writes one `source_snapshot.json` per unit or topic range, with each row's `updated_at` and an md5 of its fields for a later apply guard. |
| `validate.py` | Caps, marker rules, 2-3 steps, Weak / Full credit labels and (n) matching, no `quick_take`, hooks verbatim, ASCII primes fail in math subjects, `^`/`_` warn, word totals (sign bug from the Chemistry copy fixed). |
| `check_unit.py` | Two non-Claude checker families with planted controls; `run`, `recheckN`, `report` (plants caught per model), `CHECK_DRY=<chars>` to inspect the prompt without spending. Subject comes from the snapshot. |
| `drafts_md.py` | Writes `DRAFTS.md` from `proposed.json`. |

Snapshots made before 2026-12-14 have no `subject` key and are read as AP Chemistry, so the Chemistry folders still validate and check with these tools.

Adding a subject: confirm its row in `subjects.py`, look at `python3 -I subjects.py <key> <unit>` for each unit (a fact pack without `### Unit N` headings needs a parser change), write its notes section in `AGENT_BRIEF.md`, then fetch and split.
