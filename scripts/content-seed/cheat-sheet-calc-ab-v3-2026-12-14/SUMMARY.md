# AP Calculus AB, Cheat Sheet v3 drafts: summary and decisions (2026-12-14)

Status: DRAFTS FOR REVIEW. Nothing written to Development or Production, nothing rendered, no human read. All 81 published AB topics drafted under `docs/product/CHEAT_SHEET_GUIDELINES_2026_11_21.md` by nine subagents (Unit 1 split into 1.1-1.8 and 1.9-1.16) from `../cheat-sheet-v3-tools/AGENT_BRIEF.md`. Each folder `u1a` ... `u8` holds `source_snapshot.json` (Production, read-only SELECT, 2026-12-14, with each row's `updated_at` and md5 for a later apply guard), `proposed.json`, `DRAFTS.md`, `CHECKER_RESULTS.md`, `plants.json`, `check_out/`.

## What was checked
- **Validator:** 0 problems in all nine folders. 13 WARN lines left on purpose: `^` in complicated exponents (`e^(x²)`, `x^(1/2)`, `e^(sin x)`) and the CED's own `x_H` notation in 2.2.
- **Controls:** 36 planted defects (4 per folder: dropped theorem hypotheses, sign flips, wrong derivatives, swapped radii, arithmetic slips). gpt-6.1-sol and kimi-k3.1-pro each caught all 36 (`check_unit.py <folder> report`).
- **Agents' own runs:** both models, clean and planted copies, arbitration, rechecks, then each agent's own strict read of the final text. Every agent ended with every topic clean on both models.
- **Parent's independent pass:** a fresh gpt-6.1-sol pass over the final text of all 81 topics. It found 3 defects the agents' passes had passed (4.5 an over-absolute Know line; 4.6 a "Full credit" card showing a partial-credit answer; 6.14 a Weak line naming the wrong error). All fixed and rechecked clean by both models. Everything else passed, with source-only suggestions.
- **Parent spot read:** 1.16, 4.7, 5.6, 5.7, 6.4, 7.7, 8.10 read in full; numbers recomputed in 6.3, 6.4, 6.8, 6.9, 8.10, 8.12; 4.7's "Not assessed" line matches the CED's boxed exclusion verbatim. No Link points at a BC-only topic (6.11, 6.12, 6.13, 7.5, 7.9, 8.13, Units 9-10); 6.14 names 6.11 and 6.12 only to exclude them.
- **Cost:** about $12.1 (agents, as reported) plus about $0.9 (parent pass and fixes), about $13.

## Length
| Folder | Topics | Now | Drafted | Change |
|---|---|---|---|---|
| 1.1-1.8 | 8 | 747 | 1,812 | +143% |
| 1.9-1.16 | 8 | 729 | 1,704 | +134% |
| 2 | 10 | 2,373 | 2,069 | -13% |
| 3 | 6 | 1,577 | 1,110 | -30% |
| 4 | 7 | 1,772 | 1,444 | -19% |
| 5 | 12 | 3,368 | 2,963 | -12% |
| 6 | 11 | 1,542 | 2,687 | +74% |
| 7 | 7 | 1,010 | 1,471 | +46% |
| 8 | 12 | 1,655 | 2,932 | +77% |
| All | 81 | 14,773 | 18,192 | +23% |

The same pattern as Chemistry: shorter where the live text was long (Units 2 to 5), longer where it was terse or placeholder (Unit 1, Units 6 to 8), because every topic now has a mechanism table and a worked model answer.

## The biggest finding: Units 6 to 8 have placeholder sources in Production
All 30 topics in Units 6, 7 and 8 have a generic worked example (question "A calculus prompt asks you to justify a conclusion involving <title>...", weak answer "I would write the final value or conclusion without showing why it follows", strong answer restating `answer_move`) and a boilerplate `practice_bridge` ("Practice this topic by doing one focused item..."). So these 30 drafts could not shorten a published example: every Full-credit and most Weak answers are **labelled illustrative examples** written by the agents (arithmetic recomputed and checked by both models), and every Link is new. This is the largest departure from "no new fact" in any subject so far; it needs David's yes. Not checked: whether students see the placeholder text anywhere today (the worked example was removed from the Cheat Sheet by app PR 62; the boilerplate `practice_bridge` may still render as the Link card).

## Decisions for David
1. **Accept labelled illustrative examples for the 30 placeholder topics** (Units 6 to 8), or hold those topics until real worked examples are authored.
2. **Hook placement:** "Times the derivative of what's inside" is carried on 3.1 to 3.5 (Production attaches it to 3.1-3.5 and, in a second row, to 3.2). Same open question as Chemistry.
3. **Reference duplicates:** 2.7 and 2.10 Know carries the derivative formulas because they are the topic's whole recall content; under guidelines section 4 the Reference entry would be hidden (the 2.7 entry is also attached to 2.10).
4. **2025-only scoring rules:** 4.5 and 4.6 say "Released scoring (2025): ..." for rubric details taken from one released rubric. Keep, or drop as too specific.
5. **4.6 format:** the published example asks whether a wrong-slope answer earns credit. Now: Weak = the wrong-slope answer (slope point lost, mechanics point earned); Full credit = the correct answer. Check this reads right.

## Source defects in Production (reported, none edited)
Primes:
- 5.6 `practice_bridge`: "built from f', not f'" should be "built from f″, not f′".
- 5.7 `practice_bridge`: "check whether f'(c) is nonzero ... Second Derivative Test" should be f″(c).

Wrong or garbled:
- 1.1 worked strong answer calls the limit of average velocities the "speed"; it is the velocity (speed is its absolute value).
- 2.5 worked weak answer describes its own errors wrongly (says terms were left as constants; the shown answer differentiates them wrongly).
- 2.6 worked weak note names only the constant 9; −7x is also left undifferentiated.
- 2.6 `core` gives the wrong reason the sum rule works (it is linearity, not d/dx c = 0).
- 3.3 `core`, `wsu`, `am`, `hp`: "never evaluate f′ at a" is false when f(a) = a; say "at b = f⁻¹(a), not automatically at a".
- 5.7 worked weak answer switches the function name from k to f.
- 5.11 worked strong answer argues an absolute maximum from a local test only.
- 5.12 worked weak answer "2x + 0 = 0 and dy/dx = −2x" does not follow.
- 6.14 `answer_move` and `quick_take` mention "product needing another technique", which points AB students at integration by parts (BC-only).
- 7.7 `answer_move` is garbled ("Do not wait until the end mentally: ...").

Overstated (the drafts hedge them): 2.1 `wsu` ("costs the whole answer"), 2.3 `core` (symmetric difference "always better"), 2.5 `wsu`/`hp` (rewriting as powers "required"), 5.1 `core`, 5.2 `core`/`wsu` (EVT without continuity), 5.4 `wsu` (sign change "required"), 5.6 `wsu` ("exactly where f″ > 0"), 5.9 (`f″ = 0` at peaks of f′), 5.11 `core`, 5.12 `wsu`.

Reference entries worded loosely: "Continuity of a piecewise function at a boundary" (compares piece expressions, should compare one-sided limits and f(c)); "Types of discontinuities" (jump and vertical-asymptote definitions).

Gaps: 1.4 worked question lists table values without their x-values; 4.6 worked example never gives f(2).

Fact pack (`docs/product/AP_CALCULUS_AB_BC_CED_FACT_PACK.md`): line 27 says only 6.12 and 6.13 are BC-only within Unit 6, and the topic map does not tag 6.11; the alignment table (line 138), line 327 and the live AB topic set agree that 6.11, 6.12, 6.13, 7.5, 7.9 and 8.13 are BC-only. Line 327 says "9 AB-eligible topics (6.1-6.10, 6.14)"; that range is 11.

## Not done
No human read, no render check (desktop and 375px, question-page modal and topic route), no Development or Production write. Before any apply: the same two app changes as Chemistry (one merged Score card with Weak and Full credit labels; no recap when `quick_take` is null), the Reference clean-up, an approval record, a Development rehearsal guarded on the snapshot md5s, rollback snapshots.


## Fixes applied (2026-12-16, APPROVAL-0308)
The worked-example and Reference defects in this subject that were still live were fixed in Development and Production; see `scripts/content-seed/source-defect-remediation-2026-12-16/README.md` for the per-subject list and what was left unchanged.

## Placeholder worked examples replaced (2026-12-16, APPROVAL-0309)
The placeholder worked examples reported above now carry authored worked examples, built from each topic's v3 illustrative case and applied to Development and Production. Evidence: `../worked-examples-bio-ab-2026-12-16/`.
