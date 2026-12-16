# Source-defect remediation, seven subjects (APPROVAL-0308), 2026-12-16

David approved in chat: "I approve executing source defect remediation".

## Scope
The published worked examples (`app.topic_explainers`: `mini_example_question`, `weak_answer`, `point_attaining_answer`) and Reference entries (`app.unit_reference_entries`: `body`, `items`) of AP Statistics, Physics 1, Calculus AB, Calculus BC, Precalculus, Biology and Chemistry. Physics 2 and Physics C were fixed under APPROVAL-0307. 81 rows (63 worked examples, 18 Reference entries), 94 text edits (`edits/*.py`, tuples `(subject_key, kind, key, field, old, new)`). The six v3 fields, titles, hooks, status and schema are untouched.

| Subject | Rows | Fixes |
|---|---|---|
| Statistics | 12 | 1.6 question: median closer to Q1 (matches right skew); 1.7: two medians don't, in general, determine the combined median; 2.11: "100 times too large"; 3.12: population is "at this school"; 3.13: pooled SE 0.0941; 3.15: 10-count rule is for proportions only; 4.3: "no convincing evidence against"; 4.5: p ≈ 0.49 two-sided (question and answer); 4.8: "We are 90% confident…"; 5.5: drops "adult"; Ref Boxplot whiskers (25% only with no outliers; whisker ends with outliers); Ref power factors ("in the direction of the alternative hypothesis") |
| Physics 1 | 3 | Ref "Direction of spring force" (toward relaxed length); Ref "Apparent weight" ("can differ"); 7.2 "key detail" (drops scoring claim) |
| Calculus AB | 8 | 1.1 velocity vs speed; 2.5 and 2.6 weak notes match their formulas; 5.7 k''; 5.11 only critical point justifies the absolute max; 5.12 weak; Ref piecewise continuity (one-sided limits); Ref discontinuity types (jump, vertical asymptote) |
| Calculus BC | 23 | 1.3 open circle; 1.5 zero-denominator limit; 2.6 derivative 4t − 4; 3.5 weak and strong (chain rule); 4.4 point (2, 1) on the curve; 4.5 constant 12 + e²; 5.5 absolute-max justification; 5.8 inflection evidence; 6.3 G(7) − G(2); 6.4; 6.5 F′ = f decreasing gives concave down; 6.6 sign reversal; 6.10 −(3/2)arctan(x/2); 6.12 A = 1/3, B = −1/3; 7.4 question; 7.7 domain −2 < x < 2; 8.4 question; 8.7 area vs volume; 8.10 washer with inner radius 3; 7.6, 8.1, 8.3, 8.12 drop "documented / real AP scoring" claims |
| Precalculus | 17 | 1.3, 1.13, 2.2, 2.13, 3.7 drop scoring claims; 1.4 equally spaced inputs, "least degree that fits"; 2.6 three-decimal ratios and quadratic pattern; 2.15 semi-log base n > 1; 3.2 tangent undefined where sine is ±1; 3.5 weak; 3.6 period uses \|b\|; Ref conjugate pairs (real coefficients); Ref hole condition; Ref log/exp inverses (x > 0); Ref additive-transformation converse; Ref cot θ definition; Ref arcsin/arccos (0 ≤ x ≤ 1) |
| Biology | 10 | 1.6 antiparallel reasoning; Ref water properties (body and Adhesion item); 3.3 coupled ATP hydrolysis; 4.6 checkpoint (two edits); 3.4 light reactions; 2.10 endosymbiosis table; Ref embedded protein orientation; Ref facilitated diffusion (electrochemical gradient); Ref osmosis (equal pressure potentials); Ref denaturation (smaller shifts reduce efficiency) |
| Chemistry | 8 | 1.2 product 18.946; 2.4 weak and strong (alloys; steel conducts); 3.3 ideal-gas molar volume at STP labelled as such; 3.4 two significant figures (1.7 atm, 1.2 atm); 3.6 "generally"; 3.7 two edits (final-solution volume); 3.10 drops "much stronger"; Ref "Ksp and the solubility rules" ("As a rough guide") |

No new facts beyond the sources; illustrative numbers were already in the rows or follow from them. No exam statistics.

## Not changed (reported only)
- Placeholder worked examples: Biology Units 5-8 (32 topics) and Calculus AB Units 6-8 (30 topics, including the AB 6.14 and 7.7 defects). These need authoring, not a fix.
- AB 1.4 and 4.6: the gap needs a source value that the sources don't give.
- BC 2.7: needs new content.
- Precalculus 3.4: the example was written for 3.6; needs a new example.
- Physics 1: duplicate 1.5 hook (a v3 field, outside this scope).
- Biology Reference entry title "Properties from hydrogen bonds between adjacent water molecules" still covers adhesion, which isn't a water-water bond; the body now says so, the title is unchanged.
- Precalculus LaTeX Reference bodies: correct in text; whether they render needs a signed-in check.
- Fact-pack excerpts: not published fields.

## Method and evidence
- `gen.py` read the draft snapshots, applied each edit (each `old` must occur exactly once), and wrote `apply.sql`, `fix_state.json` (per row: before text, after text, `before_md5`, `after_md5`; keys `subject|w|code` or `subject|ref|title`) and `readback.sql`. Reference rows are keyed by `subject_key` + `title` (ids differ between projects).
- Before: Production's 81 row hashes equalled `before_md5`; Development matched.
- `apply.sql`: one atomic block per subject; each update guarded on the row's before-hash (`md5(concat_ws('|',question,weak,strong))` or `md5(concat_ws('|',body,items::text))`), raising unless exactly one row changes, plus a per-block total.
- Development, then Production: all seven blocks ran without raising.
- Read-back on each project with `readback.sql`: all 81 rows equal `after_md5` (combined hash `efff22d7817a04b2f2fa721066da5b59` on both). v3 aggregates unchanged on both for all ten subjects (Statistics `830ef084`, Chemistry `a425d835`, AB `03581d9f`, BC `d973a144`, Precalculus `662fdff4`, Biology `80772701`, Physics 1 `71c582f4`, Physics 2 `db02c84f`, E&M `aee19057`, Mechanics `a361f4b3`).
- Rollback: `fix_state.json` `before` holds each row's prior text; re-apply it guarded on `after_md5`.
- Not verified: signed-in render.
