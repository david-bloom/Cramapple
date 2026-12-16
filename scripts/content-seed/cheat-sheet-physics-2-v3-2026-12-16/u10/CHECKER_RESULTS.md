# AP Physics 2 Unit 10 (10.1 to 10.7): checker results

Checkers: openai/gpt-6.1-sol (GPT) and moonshotai/kimi-k3.1-pro (Kimi). Rounds: `run` (clean and planted copies), `recheck1` (10.1 to 10.6), `recheck2` (10.2).

## Controls (plants.json)
| Topic | Field | Plant | GPT | Kimi |
|---|---|---|---|---|
| 10.1 | answer_move | 0.60 N changed to 0.18 N (divided by r, not r²) | caught | caught |
| 10.4 | mechanism table | opposite-pair row swapped (U_E "decreases" when r increases) | caught | caught |
| 10.6 | mechanism table | ΔV at fixed Q "halves" instead of "doubles" when d doubles | caught | caught |
| 10.7 | core_idea | ΔK − ΔU_E = W instead of ΔK + ΔU_E = W | caught | caught |

Both models caught all 4 plants. Every plant target still matches the final text.

## Real defects found by the checkers, and the fixes
- 10.1 core and steps (GPT): Coulomb's law was stated with no point-charge condition. Fixed: "Point charges: ..." in Know and "the separation of the point charges" in step 2.
- 10.2 core (GPT): "Friction or contact: electrons transfer" was firmer than the source ("can move electrons"). Hedged to "can transfer electrons".
- 10.2 Link (GPT): "charge cannot pile up or vanish at a junction" was given as a general rule. Reworded to "at a circuit junction: charge does not build up there".
- 10.2 Full credit (GPT, recheck1): the answer did not restate that the sphere is a neutral metal sphere, and "the rod does not touch it" alone does not rule out grounding. Fixed: "System: the neutral metal sphere. Nothing touches or grounds it, so no charge crosses its boundary."
- 10.3 step 2 (GPT): k|q|/r² was given for every source. Fixed: "(k|q|/r² for a point source)".
- 10.4 core (GPT): the scope parenthesis excluded extended distributions entirely; the CED excludes the methods for calculating them. Fixed: "(methods for extended distributions exceed the course)".
- 10.5 core (GPT and Kimi): "closer equipotential lines mean a stronger field" needs equal potential steps between the lines. Fixed: "With equal ΔV steps between lines, closer equipotentials mean a stronger field."

## Suggestions
- Applied (GPT, 10.6): fixed ΔV is now "connected directly across a battery" (a capacitor charging through a resistor does not have a fixed ΔV).
- Left: GPT asked, in 10.1, 10.3, 10.4, 10.5 and 10.6, for the CED boundary statements quoted verbatim. The full quotations do not fit the 360-character Know cap. Each scope line keeps the exact scope: calculations only, four or fewer objects, systems, point charges or particles, and the high-symmetry clause only where the CED has it (10.1, 10.3, 10.5, not 10.4). It also keeps "fields inside insulators qualitative only" (10.3) and "only parallel-plate capacitors; edge effects ignored unless stated" (10.6). No scope is broadened.
- No-change notes (GPT): the 10.5 midpoint table and the 10.6 doubling table were confirmed correct.

## Checker mistakes rejected
None. The scope-quotation requests are a format choice (above), not a defect.

## Own strict read (after the checker round, before recheck1)
- 10.3 core: "a charge q placed there" had no antecedent after trimming. Restored to "set E at a point".
- 10.6 step 1 said "connected to a battery" while Know said "connected directly across a battery". Made them consistent.
- I recomputed every number again: 10.1 (9.0 × 10⁹)(2.0 × 10⁻⁶)(3.0 × 10⁻⁶)/0.09 = 0.60 N. 10.3 (9.0 × 10⁹)(4.0 × 10⁻⁹)/0.04 = 900 N/C. 10.7 (−2.0 × 10⁻⁶)(+4) = −8.0 × 10⁻⁶ J. 10.6 table: fixed Q gives C/2, 2ΔV, the same E and 2U_C; fixed ΔV gives C/2, Q/2, E/2 and U_C/2.
- I also checked the signs in the 10.4, 10.5 and 10.7 tables against U_E = kq₁q₂/r, V = Σkq/r and ΔU_E = qΔV.
These were edited before recheck1, so the recheck covers them.

## Final status per topic
| Topic | Final text checked clean by |
|---|---|
| 10.1 | GPT and Kimi (recheck1; GPT left only the verbatim-scope suggestion) |
| 10.2 | GPT and Kimi (recheck2) |
| 10.3 | GPT and Kimi (recheck1; verbatim-scope suggestion only) |
| 10.4 | GPT and Kimi (recheck1; verbatim-scope suggestion only) |
| 10.5 | GPT and Kimi (recheck1; verbatim-scope suggestion only) |
| 10.6 | GPT and Kimi (recheck1; verbatim-scope suggestion only) |
| 10.7 | GPT and Kimi (run; unchanged since) |

## What the checkers cannot show
They treat the published fields, the Reference entries and the CED excerpt as true. They judge derived or standard facts as physics only (see NEW in the parent report). They cannot judge how the text renders: the underscore subscripts U_E and F_E need a render check.

## WARN lines left (19)
All are `^ or _ notation`, from U_E and F_E. The brief accepts these subscripts as WARNs because they have no reliable Unicode form. No other WARN.

## Word totals (validate.py)
TOTAL words 1048 -> 1786 (+70%), WARN 19, PROBLEMS 0. The growth comes from the tables and the labelled illustrative Full-credit answers. Unit 10's published fields and worked examples are one-liners.

## Gateway cost
GPT about $0.211, Kimi about $0.826, total about $1.04 (run, recheck1, recheck2).

## Owner edit and recheck (2026-12-16)
The owner asked for the 10.2 near-side line to match the source ("attraction on the near side can dominate"). Know and Full credit step (3) now say the attraction "can dominate" and the object/sphere "can be attracted". `validate.py`: PROBLEMS 0. Recheck `recheck_hedge` on 10.2: gpt-6.1-sol clean, kimi-k3.1-pro clean (about $0.08).
