# Checker results: AP Physics C: Mechanics, Unit 2 (2.1 to 2.10)

Models: openai/gpt-6.1-sol (GPT) and moonshotai/kimi-k3.1-pro (Kimi). Raw output is in `check_out/`. The first-round output, on the first draft, is in `check_out/round1/`. The second full `run` (clean and planted copies) was on the text after the round-1 fixes. Later rechecks were clean-only.

## Controls (plants.json)
| Topic | Field | Plant | GPT | Kimi |
|---|---|---|---|---|
| 2.6 | mechanism | Upward elevator row: m(g + a), more than mg → m(g − a), less than mg | caught (both rounds) | caught (both rounds) |
| 2.8 | mechanism | Parallel/series k_eq comparison swapped (larger than the largest ↔ smaller than the smallest) | caught (both rounds) | caught (round 2; round-1 batch failed) |
| 2.9 | full credit | Exponent e^(−kt/m) → e^(−mt/k) | caught (both rounds) | caught (round 2; round-1 batch failed) |
| 2.10 | mechanism | Top of loop F_N + mg → F_N − mg | caught (both rounds) | caught (round 2; round-1 batch failed) |

Both models caught all four plants on the second full run. No area is untrusted on plant grounds. In round 1, Kimi's calls for the 2.4 to 2.6 clean batch and the 2.7 to 2.10 planted batches failed (a connection reset and empty replies). The full second run replaced them. Kimi also returned empty replies on 3-topic recheck batches, so its rechecks ran one topic per call (`recheck3`).

## Real defects found and fixed
- **2.1 mechanism (GPT, round 1).** "Discrete particles: nearer the larger masses" is not general: a small mass at the centre of two equal large masses can coincide with x_cm. Fixed: "Mass-weighted average; for two masses, nearer the larger".
- **2.2 Link (GPT, round 1).** "Each arrow becomes one term" is wrong for an oblique force, which adds a term to both axes. Fixed: "resolves each arrow into its components in ΣF_x = ma_x and ΣF_y = ma_y".
- **2.5 mechanism and full credit (GPT, round 1).** The string forces cancel, and the blocks share an acceleration, only for blocks joined directly. With a pulley the forces are not opposite vectors, and a movable pulley changes the constraint. Fixed: the table intro now says "joined directly by a light string (no pulley)". Full credit (3) now says "for motion along one straight line, the taut ideal string gives both blocks the same acceleration". The second wording also answers GPT's round-2 planted-copy comment about a string that could rotate.
- **2.6 core and steps (GPT, rounds 1 and 2).** The inverse-square form needs point masses or spherically symmetric bodies, with the point outside them. "For force or field, use mg or GMm/r²" gave force formulas for a field. Fixed: the core now says "for point masses or outside spherically symmetric bodies". Step 2 now separates force (mg or GMm/r²) from the field outside a spherically symmetric body (g = GM/r²).
- **2.6 mechanism (GPT, round 2 planted copy, valid for clean).** "a" was used both as a signed value (F_N − mg = ma) and as a magnitude in the rows. Fixed: the intro now reads "accelerating with magnitude a". The signed equation now appears only in Full credit, which sets up positive.
- **2.8 core and step 3 (GPT, round 1, a suggestion taken as real).** Δx in F_s = −kΔx is the change from the relaxed length (Reference "Ideal spring"), not from a loaded equilibrium. Fixed in core, step 3 and Full credit (3) ("opposite the stretch").
- **2.9 core (GPT, round 1).** "Constant-acceleration equations do not apply" was unconditional, but they do apply once at terminal velocity. Fixed: "while v changes, the net force and the acceleration change too".
- **2.10 mechanism and full credit (GPT, round 1).** Static friction equals mv²/r only at constant speed; if the speed changes, friction also has a tangential part. Fixed: the row is now "Flat curve, constant speed, no slipping", and Full credit opens with "Taking the speed as constant".
- **2.3 mechanism (GPT round 2, GPT recheck1, Kimi recheck3).** The balanced-forces row took three tries. "Only because acceleration is zero" ignored other forces on the line. "Only when they are the only forces" made a sufficient condition necessary. "Third-law pair: do not cancel" clashed with system-level cancellation. Final row: "In one object's net force | Never both: they act on different objects | They sum to zero along a line where the object does not accelerate". Both models were clean on it in recheck4.

## Suggestions applied or left
- Applied: 2.3 Full credit gained a (3) that demonstrates step 3 (GPT round 1).
- Left: GPT suggested quoting the 2.6 and 2.8 boundary statements word for word. "Not expected: to mathematically prove or derive Newton's shell theorem" already uses the CED's words. The 2.8 "Only expected" line keeps the exact scope (all series or all parallel, not both). The full quotations would not fit the 360-character cap.

## Checker remarks on sources (none changes the draft)
- 2.6 CED excerpt paraphrase: "weightlessness = zero net force". This is wrong, since a rider at rest has zero net force but a nonzero normal force. The Reference entry ("no forces, or gravity the only force") is correct, and the draft follows it. (GPT and Kimi.)
- 2.6 Reference "Apparent weight ... differs from the gravitational force when the system accelerates" overgeneralizes: horizontal acceleration on a level floor leaves F_N = mg. The draft limits itself to vertical elevator acceleration. (GPT.)
- 2.9 Reference list item 5 says position, velocity and acceleration are all exponential with asymptotes. For linear drag, x(t) has a linear term and no asymptote. The terminal-velocity entry's "maximum speed" assumes the object starts slower than v_T. The draft avoids both. (GPT.)
- 2.10 worked example: the question does not state constant speed, but the strong answer treats static friction as purely radial. (GPT.)
- 2.8 published core: "proportional to displacement from equilibrium" is imprecise against the Reference's "from its relaxed length". (GPT.)

## Checker mistakes rejected
None. Every defect finding was physically valid, though several (2.3, 2.5) were stricter than the source.

## Final status per topic (final text)
| Topic | Last checked by GPT | Last checked by Kimi | Status |
|---|---|---|---|
| 2.1, 2.2, 2.4, 2.7, 2.8, 2.9, 2.10 | run round 2 (clean; source-only suggestions on 2.8, 2.9) | run round 2 (clean) | clean on both |
| 2.3 | recheck4 (clean) | recheck4 (clean) | clean on both |
| 2.5 | recheck1 and recheck2 (clean) | recheck3 (clean) | clean on both |
| 2.6 | recheck2 (pass; source-only suggestions) | recheck3 (pass; source-only suggestion) | clean on both |

No topic was edited after its last check.

## Own strict read (before the rechecks)
- 2.6 Link: the first wording said 7.1 "uses" the inside-sphere result. The sources only say it sets up SHM, so it was reworded to state the link (F = −kr is a linear restoring force, the form that defines SHM). Rechecked by both models.
- 2.3 "Usually different interactions" was changed to "Different interactions", because two forces on one object always come from different interactions.
- Checked every number and expression: 2.1 (bL³/3) ÷ (bL²/2) = 2L/3. 2.6 m(g ± a). 2.8 k + k = 2k, and series k/2. 2.9 separation, v = (mg/k)(1 − e^(−kt/m)), v_T = mg/k. 2.10 mv²/r ≤ μₛmg gives v ≤ √(μₛgr). The loop-top equation is F_N + mg = mv²/r, with the normal force toward the centre on the inside of the track.

## What the checkers cannot show
The sources (published fields, worked examples, Reference entries, CED excerpt) are treated as true. Derived or standard facts are judged as physics only (listed under NEW in the report). The checkers do not judge rendering: underscore subscripts and the comma subscript in F_f,s need a render check.

## WARN lines left (29), all accepted
These are `_` subscripts with no reliable Unicode form: x_cm, F_N, F_g, F_f,s, k_eq, m_A, m_B, a_x, a_y, ΣF_x, ΣF_y, a_t, v_T, F_radial, F_tangential, F_net. There is also the exponent e^(−kt/m) in 2.9. All are accepted WARNs per the brief.

## Word totals (validate.py)
TOTAL words 1546 → 2480 (+60%), WARN: 29, PROBLEMS: 0. The rise comes from the tables and the completed Full-credit answers; the published `qt` recap is not carried.

## Gateway cost
About $2.21 from the script lines: round 1 $0.85, round 2 $1.06, rechecks $0.30. Failed calls reported no cost. This is over the ~$0.10/topic guide, because the round-1 Kimi failures (missing plant batches) were resolved by a second full run instead of piecemeal reruns.
