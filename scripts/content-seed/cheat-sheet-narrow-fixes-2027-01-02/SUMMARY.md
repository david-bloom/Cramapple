# Cheat Sheet fixes and fact-pack corrections (2027-01-02)

**Drafts only. Nothing was written to Development or Production.** Read `FIXES.md` for every change, before and after.

## Sheet fixes: 43 topics, 85 fields
8 are A (wrong, or could cost a student points); the rest are B (misleading, incomplete or inconsistent).

| Subject | Topics | A |
|---|---|---|
| Biology | 17 | 7.2, 1.4, 1.7, 8.5 |
| Physics 1 | 8 | 2.4, 3.5 |
| Precalculus | 7 | 1.3 |
| Calculus BC | 5 | |
| Calculus AB | 2 | |
| Statistics | 2 | 3.13 |
| Physics C: Mechanics | 1 | |
| Physics C: E&M | 1 | |

Most come from the four narrow checks (`../cheat-sheet-narrow-checks-2027-01-02/SUMMARY.md`). The others were found while fixing: lines that had inherited a fact-pack error, the same slip in Calculus AB, and two table-only worked answers.

## Fact-pack corrections (`docs/product/*_CED_FACT_PACK.md`)
Every pack was compared with its CED. Found: 21 A and 78 B. All were corrected, each marked "corrected 2027-01-02". Findings and CED pages: `../cheat-sheet-narrow-checks-2027-01-02/fact-pack-audit/`.
The parent checked most A findings against the PDFs, and sampled the B findings. Released-exam claims (Chief Reader reports, scoring guidelines) could not be checked from the CEDs. Chemistry C1 and C2 need the 2025 exam documents to confirm their wording.

## How the fixes were checked
- Format validator: every topic passes.
- Two models (GPT and Kimi) read whole sheets without being told which were fixed. They also read the old versions, as a control.
- The control shows the limit: on the old text, neither model flagged every confirmed problem. A clean pass is not proof.
- The check caught three errors in the first draft of these fixes (Physics 1 2.4 and 6.2, Biology 1.4). They were rewritten and rechecked.
- Four small edits were made after the last model pass, three of them in answer to it: one phrase each in Statistics 3.13, Biology 3.4 and Physics 1 6.2, and the equation in the Calculus BC 7.4 question.

## Model objections not accepted
- Precalculus 1.3: "the exclusion is too broad". It follows the exam's scoring rule.
- Precalculus 1.3 (signs of sampled rates), 3.13 (points on the y-axis), 2.12 and 2.13 (Question 4 directions): already covered on the sheet, or the CED's own direction.
- Biology 3.1 (catalytic RNA), 2.4 (vesicles), 7.1 (balanced selection): beyond what the card is for; the CED describes enzymes as proteins.
- Physics 1 2.4 (other forces on the sled), 5.5 (choice of axis): the question's situation settles it.
- Calculus BC 4.3: the weak answer does lose the point, for the reason given.
- Objections to the course notes rather than the sheet are not listed.

## Before an apply
- It needs David's approval for each subject, an APPROVAL record, a Development rehearsal guarded on `live_md5`, rollback snapshots and an independent read-back.
- Biology 8.4: the wrong title is also in the taxonomy label seed (`supabase/migrations/20260804170000_taxonomy_label_layer.sql`), so that label needs its own change.

## Not checked
- **Questions, rubrics and topic tags written from the old packs.** Only live Precalculus rubrics were searched, for two errors. Most exposed: Statistics rubrics (the pack taught E/P/I scoring; the exam uses 0/1 points from May 2027) and Physics gravitation tags (the pack sent everything to 6.6).
- No human has read the fixes, and they have not been rendered in the app.

## Files
`author_fixes.py` (writes `fixes.json`), `reasons.json`, `fixes_md.py` (writes `FIXES.md`), `validate_fixes.py`, `check_fixes.py`, `report.py`, `check_out/`.
