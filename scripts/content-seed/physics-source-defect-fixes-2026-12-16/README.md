# Physics source-defect fixes (APPROVAL-0307), 2026-12-16

David approved in chat: "I approve fixing the physics source defects in dev and production".

## Scope
The three physics `SUMMARY.md` files list Production source defects. Most were in the six explainer fields (`core_idea` … `practice_bridge`), which the v3 apply (APPROVAL-0304 to 0306) already replaced. This fix covers the defects that were still live: 12 worked examples in `app.topic_explainers` (`mini_example_question`, `weak_answer`, `point_attaining_answer`) and 5 entries in `app.unit_reference_entries` (`body`, `items`). 17 rows, 21 text edits (`edits.py`). The six v3 fields, titles, status, hooks and schema are untouched.

| Subject | Row | Fix |
|---|---|---|
| Physics 2 | 9.4 question | "constant pressure" → "constant external pressure", so ΔU = +1350 J holds |
| Physics 2 | 9.5 strong | reason is the water's larger heat capacity m·c (1255.8 vs 225 J/°C), not its mass |
| Physics 2 | 9.6 strong | room's entropy gain is larger because the room is cooler; drops "concentrated within a smaller temperature range" |
| Physics 2 | 11.4 question, weak | "two identical 4.0 ohm bulbs, A and B, in separate circuits"; weak says "bulbs" |
| Physics 2 | 11.6 weak | one consistent sign-flipped equation (12 + 6.0I = 0) instead of the correct one followed by the flipped one |
| Physics 2 | Ref "Ohmic materials and the I–ΔV graph" | slope of I vs ΔV is 1/R; R is its reciprocal |
| Physics 2 | Ref "Total potential energy is a sum over pairs" | "(four or fewer point charges required)" → calculations expected only for four or fewer point charges (CED wording) |
| Physics C: Mechanics | 1.3 strong | midpoint shortcut fails because the average acceleration is 12 m/s², the midpoint value 9 m/s² |
| Physics C: Mechanics | 2.10 question | adds "at constant speed" |
| Physics C: Mechanics | 7.4 strong | doubling mass multiplies T by √2 and divides v_max by √2 |
| Physics C: Mechanics | Ref "Apparent weight" | differs from mg on a level floor when the system accelerates vertically |
| Physics C: Mechanics | Ref "Solving motion under a resistive force" items 5, 6 | position has a linear term and no asymptote; terminal velocity is the limiting speed |
| Physics C: Mechanics | Ref "Terminal velocity" | limiting speed; the maximum only for an object that starts slower |
| Physics C: E&M | 8.1 strong | perpendicular components combine by Pythagoras (replaces "work against combining") |
| Physics C: E&M | 10.1 strong | drops the lightning-rod / Faraday-cage clause (not in sources; wrong mechanism) |
| Physics C: E&M | 10.3 weak, strong | weak wording matches its formula (difference of the areas); strong: the field is not uniform, so the parallel-plate formula does not apply (drops the over-general "overestimates") |
| Physics C: E&M | 12.2 strong | states the direction: (+y) × (+x) = −z, into the page |

All numbers in the edited text were already in the published rows or follow from them (12 = 36/3; √2 from T = 2π√(m/k)).

## Not changed (reported only)
- E&M Reference "Potential from a charge distribution (integration)" and the two κ = E₀/E formula entries: formula-only (LaTeX) bodies; the missing conditions (zero at infinity fails for an infinite wire or cylinder; same free charge) are stated in the live v3 Know text.
- E&M duplicate U_E entries for 9.1 (known).
- CED excerpts in the fact packs: not published fields.

## Method and evidence
- Live rows were read on both projects; their hashes equalled the draft snapshots, and Development equalled Production. Reference rows are keyed by `subject_key` + `title` (the ids differ between projects).
- `apply.sql`: one atomic block; each update guarded on the row's before-hash (`md5(concat_ws('|',question,weak,strong))` or `md5(concat_ws('|',body,items::text))`), raising unless exactly one row changes; total must be 17.
- Development, then Production: no raise. Independent read-back on each: all 17 rows equal `fix_state.json` `after_md5`. v3 aggregates unchanged on both (Physics 1 `71c582f4…`, Physics 2 `db02c84f…`, E&M `aee19057…`, Mechanics `a361f4b3…`; `quick_take` null).
- Rollback: `fix_state.json` `before` holds each row's prior text; re-apply it guarded on `after_md5`.
