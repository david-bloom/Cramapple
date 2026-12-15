# Agent brief: Cheat Sheet v3 drafts, any subject (one unit or half-unit per agent)

Generalized 2026-12-14 from `cheat-sheet-chem-v3-tools/AGENT_BRIEF.md` (the AP Chemistry run). You are drafting the new-format Cheat Sheet text for a set of published topics in ONE subject. This is DRAFT WORK ONLY: your output is files in your own folder. Read this whole brief first, including the section for your subject at the end.

## Hard rules
- Write ONLY inside your assigned folder (named in your prompt). Do not edit any other file.
- No git commands (no add, commit, branch, switch, push, stash). The parent session commits.
- No Supabase CLI, no database access of your own. All source data is in your folder's `source_snapshot.json` (`subject` says which subject).
- Never print, read aloud or copy the gateway key. The checker script reads it itself.
- Author the text yourself, in this session. Do not ask a model to write or "fix" the text for you. The checker models only check.
- No new facts: every fact and number comes from the topic's published fields, its published worked example, its reference entries or the CED excerpt the checker uses. If a card needs a fact that is not in those sources, keep it only if it is standard for the subject and certain, and list it in your report under NEW. Do not invent exam statistics or scoring claims (no reader-report means or percentages, even though the fact pack has some).
- Labelled numbers are the one exception: if a published example is conceptual and a Full-credit answer adds figures, open the answer with a label saying what was added ("(Illustrative numbers, chosen for this model answer.)") and recompute the arithmetic. Unlabelled added values are not allowed anywhere, table cells included.
- Touch only your subject and your topics.

## Read first
1. `docs/product/CHEAT_SHEET_GUIDELINES_2026_11_21.md` (the rules; sections 1 to 7 bind you).
2. An exemplar of the finished shape: `scripts/content-seed/cheat-sheet-unit1-v3-2026-11-21/UNIT_1_V3_DRAFTS.md` with `proposed.json` (AP Chemistry; study the shape of every card type, not the chemistry), and one later unit, `scripts/content-seed/cheat-sheet-chem-u5-v3-2026-11-21/DRAFTS.md`.
3. Your folder's `source_snapshot.json`: per topic the current fields (`ex`: core, wsu, hp, am, cpl, pb, qt), the published worked example (`w`: q, weak, strong), `hooks` and `ref` (reference entries; some units have none). `qt` is the old recap: it is retired, do not carry it over.
4. The CED excerpt the checkers will see: `python3 -I scripts/content-seed/cheat-sheet-v3-tools/subjects.py <subject_key> <unit> 20000`.

## What to produce, per topic: the `proposed.json` shape
`{ "<topic code>": { "title": "...", "core_idea": "...", "what_students_need_to_understand": "...", "how_this_becomes_points": "...", "common_point_loss": "Weak: ...", "answer_move": "Full credit: ...", "practice_bridge": "...", "hook": "..." (only if the snapshot has a published hook for that topic; copy it verbatim) } }`
Do NOT include `quick_take`. Fields and jobs (one job per card):
- `core_idea` (Know, at most 360 characters): terse bullets (`- `): what is true, notation strings, scope exclusions ("Not tested: ..." only where the CED excerpt states an exclusion, quoted to its exact scope). No definitions of basic terms a student already knows.
- `what_students_need_to_understand` (Know mechanism, at most 360 characters): a small table (`| a | b |` rows, first row is the header, no separator row) or at most two bullets of relationship. A plain intro line (its own paragraph, blank line after it) is fine. It must be NEW information (the mechanism, a decision table, a conversion map, a comparison), never a restatement of the rule or of the steps.
- `how_this_becomes_points` (Score steps, at most 320 characters): 2 or 3 numbered steps (`1. `), the procedure, direction-neutral where the rule is.
- `common_point_loss` (Score "Weak"): starts with `Weak:`. The losing answer in one or two lines (from the published weak answer, shortened), then which step it breaks ("It skips step 2: ..."). Not a restated rule.
- `answer_move` (Score "Full credit"): starts with `Full credit:`. A compact model answer whose `(1)`, `(2)`, `(3)` labels match the steps (label only steps the answer really demonstrates). From the published point-attaining answer, shortened. Recompute every number yourself. If the published answer has a slip, use the corrected value and report a SOURCE DEFECT.
- `practice_bridge` (Link): ONE line to where the same idea is used next (another topic or unit), or the one fact that makes this topic matter later. Never restate the rule.
- Unicode notation (superscripts, subscripts, ×, ≈, →, Δ, ≤, ∞, √, ∫) instead of `^` and `_` where it reads cleanly. LaTeX stays in Reference.
- Formulas: state them in Know only when the formula IS the recall content, or when the unit has no Reference entries to carry it.

Format rules (the validator enforces them): every paragraph is all marker lines (`- `, `1. `, `| a | b |`) or all plain, never mixed; separate paragraphs with a blank line; a structured paragraph in a capped field needs at least 2 lines.

## The test for every card
A concept may appear in several cards or topics only when each appearance does a different job (state it, use it in a table, demonstrate it, apply it elsewhere). It is redundant only when two places make the same claim, in the same situation, for the same purpose. For each card ask: what can the student do or recognise now that the rest of the sheet did not give them? If nothing, merge or cut.

## Defect patterns found in earlier runs (do not repeat them)
- A rule stated more absolutely than the source: hedge as the source hedges ("generally", "tends to", "supports"); say "other things equal" in comparison tables; state the limits and conditions of a shortcut.
- An exclusion broadened: quote the CED exclusion's scope exactly.
- A ratio treated as a count; an arithmetic or rounding slip carried over from a published example.
- Steps that the Full-credit answer does not demonstrate, or a Weak answer that does not break the step it names.
- Numbers in a table that are in no source: check every number in every card against the sources, not only the ones you think are new.
- A source field that is wrong (for example a lost character, or a field written for another topic): report it as a SOURCE DEFECT; never inherit it silently, never "fix" the Production row.

## Process
1. Author all topics in `proposed.json`. Keep a short list of anything uncertain.
2. `python3 -I scripts/content-seed/cheat-sheet-v3-tools/validate.py <folder>` until it prints `PROBLEMS: 0`. Look at every WARN line and either fix it or say why it stays.
3. Write `<folder>/plants.json`: 2 to 4 planted defects, `[{"t":"<topic>","k":"<field>","a":"<exact text now present>","b":"<wrong replacement>"}]`. Make them realistic and subject-typical (a sign flipped in a table, a wrong derivative or exponent, a dropped condition of a theorem, an arithmetic slip). Spread them across different topics.
4. Run the checkers once, from the repo root: `python3 -I scripts/content-seed/cheat-sheet-v3-tools/check_unit.py <folder> run` (two models, clean and planted copies, 3 topics per call; a few minutes; run it in the foreground with a long timeout). It prints one line per call and writes raw output to `<folder>/check_out/`. If a model prints `NO JSON` or `ERROR`, rerun just those topics: `... check_unit.py <folder> rerun1 "5.1;5.2"` (one call per `;` group).
5. `python3 -I scripts/content-seed/cheat-sheet-v3-tools/check_unit.py <folder> report` shows which plants each model caught. A plant a model missed means that model's clean pass is not trustworthy for that area: say so. Then read `check_out/*clean*.json` and arbitrate every finding against the sources yourself: a real defect (fix it), a style suggestion (apply if faithful to the source and cheap, otherwise leave and say so), a checker mistake (say why), or a source problem (report it). Do not accept or reject by severity label.
6. After fixes, recheck the changed topics (clean only): `check_unit.py <folder> recheck1 "<topic>;<topic>"`, then `recheck2`, and so on. Repeat until both models are clean on the final text of every topic you changed, or a remaining finding is a documented, reasoned disagreement. If a fix changes text a plant targets, repoint the plant (the script asserts it). A final text that was never rechecked must be named as such.
7. Before you finish, do your own independent read of the final text of every topic, top to bottom, as a strict reviewer (the Chemistry run found about a dozen defects this way that the checker passes had passed). Fix and recheck anything you find.
8. `python3 -I scripts/content-seed/cheat-sheet-v3-tools/drafts_md.py <folder>` to write `DRAFTS.md`, then write `CHECKER_RESULTS.md`.

## Output (all inside your folder)
- `proposed.json` (final text), `plants.json`, `check_out/` (raw, written by the script), `DRAFTS.md` (generated).
- `CHECKER_RESULTS.md`: controls (what was planted, whether each model caught it), the real defects found and how each was fixed, suggestions applied or left, checker mistakes rejected and why, the final status per topic (rechecked clean by both models or not), what the checkers cannot show (sources are treated as truth; derived facts judged on the subject only), WARN lines left and why, and the word totals printed by validate.py.
- Your final reply to the parent: (1) a 5-line summary, (2) topics NOT clean on both models at the end, (3) NEW items (facts not in the sources) with topic and exact line, (4) SOURCE DEFECTS in published fields or worked examples (topic, field, what is wrong, corrected value), (5) any topic where the format does not fit (say why), (6) labelled illustrative numbers you added (topic, what), (7) gateway cost from the script lines, (8) files written.

## Cost
About $0.10 per topic across the runs. Do not run more rounds than the process needs.

---

## Subject notes: AP Calculus AB (`ap_calculus_ab`)
- **Primes.** Write primes as Unicode `′` and `″` (f′, f″, y′, g″), never ASCII `'`. The validator fails ASCII primes. Reason: AB text once lost primes in storage (f'' stored as f'), and some live fields still read wrong. Read every prime in every source field: a source line that says f′ where the topic plainly needs f″ (or the reverse) is a SOURCE DEFECT (example already known: 5.6 `practice_bridge` reads "confirm the sign chart is built from f', not f'").
- **Justification is the point.** AP readers score justification: name the function and the derivative whose sign or value is used ("f′ changes from positive to negative at x = 2, so f has a relative maximum there"), and state theorem hypotheses with their exact conditions (IVT: continuous on the closed interval; MVT: continuous on [a, b] and differentiable on (a, b); EVT: continuous on a closed interval). Differentiable implies continuous, not the converse. Never drop a condition to save characters.
- **Scoring conventions** in the CED excerpt (for example decimal answers correct to three places, units in context, "global vs local" justification) are facts you may use; follow them in Full-credit answers.
- **Scope.** AB is Units 1 to 8. Topics 6.11, 6.12, 6.13, 7.5, 7.9 and 8.13 and Units 9 to 10 are BC-only (the fact pack line "Within Unit 6, Topics 6.12 and 6.13" is incomplete; its topic-alignment table and the live AB topic set agree on these six): never point a Link at them. The epsilon-delta definition of a limit is not assessed.
- **Notation.** Simple powers in Unicode (x², x⁻¹, x³); complicated exponents may stay as `e^(2x)` (an accepted WARN; say so). Use `→`, `∞`, `√`, `∫ from a to b`, `dy/dx`, `lim x→a`. A table may use plain-text math.
- **No Reference in Units 4 to 8.** Those units have no published Reference entries, so a formula that the topic needs (related-rates setups, linearization, the FTC forms, volume formulas) may live in Know.
- **Units 1 to 3 Reference entries** exist: a Know bullet that repeats a Reference entry for the same job is redundant (see guidelines section 8); prefer the mechanism or the decision.
