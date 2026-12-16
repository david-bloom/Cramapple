# AP Physics 2 Unit 14 (14.1 to 14.9): checker results (2026-12-16)

Checkers: openai/gpt-6.1-sol and moonshotai/kimi-k3.1-pro. Clean and planted copies were checked first, then clean rechecks of every changed topic. Raw output is in `check_out/`.

## Controls (plants.json)
| Topic | Field | Plant | gpt-6.1-sol | kimi-k3.1-pro |
| --- | --- | --- | --- | --- |
| 14.3 | mechanism table | speed-decreases row: reflected pulse "not inverted" | caught | caught |
| 14.6 | mechanism table | node-antinode row: "even only: 2nd, 4th, 6th" | caught | caught |
| 14.8 | answer_move | y_max halved: "3.0 mm ... 6.0 mm apart" instead of 6.0 and 12 mm | **missed** (the report counts it as caught, but gpt's only 14.8 defect in the planted copy was the coherence finding, also raised on the clean copy) | caught |
| 14.9 | core_idea | "Refraction into a higher-index medium also adds a 180° phase change" | caught | caught |

Kimi's first planted batch for 14.7 to 14.9 returned NO JSON, and `rerun1` runs clean copies only. So I ran kimi alone in `run` mode on "14.8,14.9" and caught both plants. I renamed the files so that the earlier batch-0 results were kept: the new planted output is `moonshotai_kimi-k3.1-pro_run_plant_2.json`; the clean half of that call returned NO JSON and is kept as `..._planted_rerun_clean_14.8-14.9.json`; the first failed outputs are kept as `..._nojson_first_run_*_2.txt`.

Caveat: gpt missed the 14.8 arithmetic plant, so its clean passes on arithmetic in 14.7 and 14.8 are not trustworthy on their own. Kimi caught that plant, and I recomputed every number myself: 1/0.20 = 5 Hz; 600 nm × 2.0 m / 0.20 mm = 6.0 mm, and 12 mm at 0.10 mm; 2 × 500 nm × 1.5 m / 0.25 mm = 6.0 mm, and 12 mm between the ±2 fringes.

## Real defects found and fixed
1. 14.1 Link (both models): the Link said a wave entering a new medium "changes speed (and wavelength)". The source and CED say "may change". Fixed to "may change speed and wavelength, while its frequency stays fixed."
2. 14.4 mechanism table (both models): the row "Wave energy" ranked by wavelength alone. Total EM wave energy also depends on amplitude and intensity. Renamed it "Photon energy", the term the published strong answer uses.
3. 14.7 Full credit (gpt): step (1) said the slit "stays comparable to λ", but the illustrative widths are 167λ to 333λ. Now: "(1) Narrowing the slit makes a smaller relative to λ. (2) So the spread widens."
4. 14.8 Know (gpt): the bright-fringe condition was stated without the source's "coherent" condition. Now "Two coherent, in-phase slits". "Coherent" is in the source; "in-phase" is NEW.
5. 14.9 mechanism (gpt): "a quarter of λ in the coating makes them cancel" implied complete cancellation. It now says the thickness "gives destructive interference at normal incidence", which is the CED's claim.
6. 14.9 Full credit (gpt): part (3) only said that both effects matter, so step 3 (combine the phase changes with the extra path) was not demonstrated. Now: "At normal incidence ray 2 travels an extra 2t in the film (thickness t). If only ray 1 flips, 2t equal to whole film wavelengths gives destructive reflection; if both flip, the same 2t gives constructive." The 2t path and these conditions are NEW (standard).

## Own strict read (before the recheck)
- 14.1 Know: "the medium only oscillates" was more absolute than the source ("mainly oscillate"). Changed to "the medium oscillates about equilibrium".
- 14.1 mechanism: "EM in vacuum | nothing: always c" read oddly. Changed to "fixed: c = 3.00 × 10⁸ m/s".
- 14.6 mechanism: the label "Same type (N-N)" implied A-A as well, with no example. Changed to "Node at both ends", which keeps the row inside the sources.
- Steps were cut to those the Full-credit answer demonstrates: 14.1 and 14.3 have two steps. In 14.5 the "larger relative speed gives a larger shift" clause stays in Know and not in the steps, because the published example does not demonstrate it.

## Suggestions left
- 14.3 (gpt): label the inversion table as applying to strings under the same tension. The table states the CED's speed rule and uses the CED's own string example. Left as written; this is a source-scope note.
- 14.4 and 14.9 (gpt): quote the boundary statements verbatim. Both paraphrases keep the exact scope. The verbatim sentences would push core_idea (350 and 358 of 360 characters) over its cap. Left.
- 14.6 (gpt): say that the standing-wave component waves have equal frequency and amplitude. The CED leaves this implicit. Left.

## Checker mistakes rejected
None.

## Final status per topic
| Topic | Final text rechecked clean by both models |
| --- | --- |
| 14.1 | yes (recheck1: both pass, no findings) |
| 14.2 | yes (run: both pass, no findings; unchanged since) |
| 14.3 | yes (run: both pass, gpt with the suggestion above only; unchanged since) |
| 14.4 | yes (recheck1: both pass) |
| 14.5 | yes (run: both pass, no findings; unchanged since) |
| 14.6 | yes (recheck1: both pass) |
| 14.7 | yes (recheck1: both pass) |
| 14.8 | yes (recheck1: both pass) |
| 14.9 | yes (recheck1: both pass) |

## What the checkers cannot show
The sources (published fields, worked examples and the CED excerpt) are treated as truth. Derived or standard facts are judged on physics only. These include the inverted-reflection examples on strings, the shorter wavelength in a film, the 2t path at normal incidence, the half-wavelength offset for one phase flip, in-phase slits, the y ∝ λ, 1/a and L trends, and the fringe-pair distance 2y_max. Unit 14 has no Reference entries, so Know carries the formulas.

## WARN lines left
There are 10 "^ or _ notation" WARNs, all accepted as subscripts with no reliable Unicode form: F_T (14.1), y_min (14.7, five fields) and y_max (14.7 Link, and four 14.8 fields).

## Word totals (validate.py)
14.1 164 → 236; 14.2 140 → 210; 14.3 150 → 215; 14.4 133 → 208; 14.5 156 → 224; 14.6 138 → 223; 14.7 145 → 262; 14.8 133 → 289; 14.9 150 → 283. TOTAL 1309 → 2149 (+64%). WARN: 10, PROBLEMS: 0.

## Gateway cost
run 0.614 + rerun1 0.287 + recheck1 0.372 + kimi planted rerun 0.119 ≈ $1.39. The NO JSON calls reported no cost.
