# Checker results: AP Physics 2, Unit 13 (13.1 to 13.4), Cheat Sheet v3 drafts

Checkers: openai/gpt-6.1-sol and moonshotai/kimi-k3.1-pro. Run on 2026-12-16 with `check_unit.py` (`run`, then `recheck1` to `recheck3`). Gateway cost about $0.81 in total.

## Controls (plants.json)
| Topic | Field | Plant | GPT | Kimi |
|---|---|---|---|---|
| 13.1 | how_this_becomes_points | surface-to-normal conversion "90° minus" changed to "180° minus" | caught | caught |
| 13.2 | core_idea | focal point "about midway between the mirror and its center of curvature" changed to "at the center of curvature" | caught | caught |
| 13.3 | what_students_need_to_understand | lower n into higher n: "toward the normal" flipped to "away from the normal" | caught | caught |
| 13.4 | answer_move | lens arithmetic: 1/10 − 1/15 = 1/30, sᵢ = 30 cm, |M| = 2, replaced by 1/10 + 1/15 = 1/6, sᵢ = 6 cm, |M| = 0.4 | caught | caught |

Both models caught all four plants, so both clean passes are trusted for these areas. No plant needed repointing: the later fixes did not touch the planted text.

## Real defects found and fixed
- **13.2 steps, step 1** (GPT, raised in the planted run on text shared with the clean copy): it said principal rays go "through the focal point" and "through the center of curvature". For a convex mirror those points are behind the mirror, so the rays head toward them. Fixed to "through or toward".
- **13.2 core and steps** (Kimi, recheck1): "f" was used both for the focal length in 1/sᵢ + 1/sₒ = 1/f and for the focal point's location. Fixed: the location is now "the focal point" and f is kept for the equation.
- **13.2 Know table** (own read): the Plane row put an image-distance fact in the "Rays parallel to the axis" column. The column is now "Rays parallel to the axis, after reflecting" and the Plane row reads "stay parallel". The image distance is still shown in Full credit (3).

## Suggestions applied
- **13.4 Link** (Kimi): "rays no longer describe it" became "the ray model alone is insufficient", which follows the CED's 13.1 wording.
- **13.2 and 13.4 core** (GPT, recheck2): the equation now says "with signed distances" / "(signed distances)". The CED says sign conventions govern the equation, and the published 13.4 hp says "with the appropriate sign convention".

## Suggestions left
- **13.2 scope line** (GPT, every pass): GPT wants the verbatim CED sentence. The draft line "Scope: plane, convex spherical and concave spherical mirrors only." keeps the exact scope. The verbatim sentence would push core_idea over its 360-character cap.

## Checker mistakes rejected
- **13.4 Link** (Kimi, run): Kimi said diffraction is 14.8 and 14.7 is interference and standing waves. Production numbering has 14.6 Wave Interference and Standing Waves, 14.7 Diffraction, and 14.8 Double-Slit Interference and Diffraction Gratings. The Link to 14.7 stays.

## Source note (CED excerpt, not a published field)
- **13.4** (GPT, three times): the excerpt says a lens has a focal point on both sides, "each depending on the shape of the corresponding side". In standard thin-lens physics both surfaces and the indices set the focal length, and in one surrounding medium the two focal lengths have equal magnitude. The draft says only "A lens has a focal point on each side" and does not carry the clause.

## Final status per topic
| Topic | Final text rechecked clean by both models |
|---|---|
| 13.1 | yes (run; unchanged since) |
| 13.2 | yes (recheck3) |
| 13.3 | yes (run; unchanged since) |
| 13.4 | yes (recheck3; GPT's only note is the CED-source suggestion above) |

## What the checkers cannot show
- They treat the sources as true. Derived and standard facts (listed as NEW in the report) were judged on physics alone.
- Unit 13 has no Reference entries, so the formulas live in Know. There was no Reference duplication to check.

## Validator
WARN lines: none. PROBLEMS: 0. Words: 13.1 169 → 264, 13.2 171 → 273, 13.3 174 → 272, 13.4 181 → 310; total 695 → 1119 (+61%).
