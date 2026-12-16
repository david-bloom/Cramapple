do $mig$
declare n int; total int := 0;
begin
update app.topic_explainers set core_idea = $v3$- A wave or pulse transfers energy between locations without transferring matter; the medium oscillates about equilibrium.
- Mechanical waves need a medium; EM waves do not.
- Transverse: disturbance ⊥ propagation. Longitudinal: disturbance ∥ propagation (sound: compressions and rarefactions).
- Wave energy and loudness increase with amplitude.$v3$, what_students_need_to_understand = $v3$Speed is set by the wave type and the medium, not by how hard the source shakes (that changes amplitude):

| Wave | Speed depends on |
| String | tension and mass per length: v = √(F_T/(m/ℓ)) |
| Sound | the medium; in a given medium, faster at higher temperature |
| EM in vacuum | fixed: c = 3.00 × 10⁸ m/s |$v3$, how_this_becomes_points = $v3$1. Name the wave as mechanical or electromagnetic, and say whether it needs a medium.
2. Separate what travels (the disturbance and its energy) from what the medium does (oscillates about equilibrium and returns).$v3$, answer_move = $v3$Full credit: (1) A rope pulse is a mechanical pulse, and the rope is its medium. (2) No: the pulse carries energy to the right, but each bit of rope is displaced from equilibrium and then returns; the rope does not travel across the room with the pulse.$v3$, common_point_loss = $v3$Weak: “Yes, the rope material travels right because the pulse travels right.” It skips step 2: it treats the medium as moving with the pulse instead of energy moving through the medium.$v3$, practice_bridge = $v3$14.3: because the medium sets the speed, a wave crossing into a new medium may change speed and wavelength, while its frequency stays fixed.$v3$, quick_take = null where subject_key='ap_physics_2' and status='published' and topic_code='14.1' and md5(concat_ws('|',core_idea,what_students_need_to_understand,how_this_becomes_points,answer_move,common_point_loss,practice_bridge,quick_take)) = '1c3744c9f78200c022dbd849ce4c47cb';
get diagnostics n = row_count; if n <> 1 then raise exception 'guard failed for 14.1'; end if; total := total + n;
update app.topic_explainers set core_idea = $v3$- T = 1/f.
- Wavelength λ: distance between successive corresponding points (peak to peak); λ = v/f.
- Amplitude is independent of period and frequency.
- Wave energy increases with amplitude and with frequency; a sound's frequency sets its pitch.$v3$, what_students_need_to_understand = $v3$Same-looking curves, different axes:

| Graph | Peak-to-peak spacing is | Sinusoidal form |
| Displacement vs time, one point | period T | A cos(2πft) |
| Displacement vs position, one instant | wavelength λ | A cos(2πx/λ) |

Amplitude (peak height from equilibrium) reads from either graph.$v3$, how_this_becomes_points = $v3$1. Read the horizontal-axis label: time or position.
2. Read the peak-to-peak spacing as T (time axis) or λ (position axis).
3. Convert with f = 1/T, and use λ = v/f only when the speed is known.$v3$, answer_move = $v3$Full credit: (1) The horizontal axis is time, at one point on the string. (2) So 0.20 s between peaks is the period T. (3) f = 1/T = 1/(0.20 s) = 5 Hz. The wavelength would need a displacement-vs-position graph or the wave speed (λ = v/f).$v3$, common_point_loss = $v3$Weak: “It is the wavelength because it is the distance between peaks.” It skips step 1: on a time axis the peak spacing is a time, the period, not a distance.$v3$, practice_bridge = $v3$14.4: for EM waves in vacuum v = c, so λ = c/f makes wavelength and frequency opposite rankings across the spectrum.$v3$, quick_take = null where subject_key='ap_physics_2' and status='published' and topic_code='14.2' and md5(concat_ws('|',core_idea,what_students_need_to_understand,how_this_becomes_points,answer_move,common_point_loss,practice_bridge,quick_take)) = '827c4ce282fc3bfa7b97460bf3928987';
get diagnostics n = row_count; if n <> 1 then raise exception 'guard failed for 14.2'; end if; total := total + n;
update app.topic_explainers set core_idea = $v3$- At a boundary a wave may be transmitted, reflected, or both.
- Frequency does not change across a boundary; speed and wavelength may.
- Transverse waves can be polarized (by reflection, refraction or specific openings); longitudinal waves cannot.
- Polarization may reduce intensity (average power per unit area).$v3$, what_students_need_to_understand = $v3$| Transmitted wave enters a medium where speed | Reflected pulse | Transmitted λ = v/f |
| decreases (e.g. low-mass to high-mass string) | inverted | shorter |
| increases (e.g. high-mass to low-mass string) | not inverted | longer |

f is fixed by the source, so λ changes in the same direction as v.$v3$, how_this_becomes_points = $v3$1. Keep the frequency the same in the new medium (set by the source).
2. Decide whether the speed rises or falls there, then use λ = v/f with f fixed to get the wavelength change.$v3$, answer_move = $v3$Full credit: (1) The frequency stays the same, because the source sets it. (2) The light slows down in glass; with f unchanged, λ = v/f, so the wavelength decreases in the glass.$v3$, common_point_loss = $v3$Weak: “Both frequency and wavelength decrease because the light slows down.” It breaks step 1: the frequency is set by the source and does not change at the boundary.$v3$, practice_bridge = $v3$14.9 applies the inversion rule to light: reflection off a higher-index (slower) medium gives a 180° phase change, and the wavelength inside a film is shorter than in air.$v3$, quick_take = null where subject_key='ap_physics_2' and status='published' and topic_code='14.3' and md5(concat_ws('|',core_idea,what_students_need_to_understand,how_this_becomes_points,answer_move,common_point_loss,practice_bridge,quick_take)) = '6b76006f1fa2c4c2ebfb02772001dd48';
get diagnostics n = row_count; if n <> 1 then raise exception 'guard failed for 14.3'; end if; total := total + n;
update app.topic_explainers set core_idea = $v3$- Mutually perpendicular oscillating E and B fields; transverse; no medium needed.
- In vacuum all travel at c, so c = λf.
- Decreasing λ: radio, microwave, infrared, visible, ultraviolet, X-ray, gamma ray.
- Visible, decreasing λ: red, orange, yellow, green, blue, violet.
- Not expected: defining exact wavelength ranges (the ordering is expected).$v3$, what_students_need_to_understand = $v3$In vacuum c is fixed, so λ and f rank in opposite orders:

| Compare | Longer λ | Shorter λ |
| Frequency | lower | higher |
| Photon energy | lower | higher |
| Visible end | red | violet |
| Spectrum end | radio | gamma ray |$v3$, how_this_becomes_points = $v3$1. Place each wave in the spectrum order (or the visible color order).
2. Use c = λf with c fixed: longer wavelength means lower frequency, in vacuum.$v3$, answer_move = $v3$Full credit: (1) In the visible order red, orange, yellow, green, blue, violet, red is at the long-wavelength end. (2) In vacuum c = λf, so violet's higher frequency (and higher photon energy) means a shorter wavelength: red has the longer wavelength.$v3$, common_point_loss = $v3$Weak: “Violet, because it has more energy and should have a longer wavelength.” It breaks step 2: more energy goes with higher frequency, and with c fixed that means a shorter wavelength, not a longer one.$v3$, practice_bridge = $v3$14.8: a grating spreads white light by wavelength, and red, the longest visible wavelength, lands farthest from the central maximum.$v3$, quick_take = null where subject_key='ap_physics_2' and status='published' and topic_code='14.4' and md5(concat_ws('|',core_idea,what_students_need_to_understand,how_this_becomes_points,answer_move,common_point_loss,practice_bridge,quick_take)) = '84be2e27f507f6455a6e62020b28a9a2';
get diagnostics n = row_count; if n <> 1 then raise exception 'guard failed for 14.4'; end if; total := total + n;
update app.topic_explainers set core_idea = $v3$- Observed frequency differs from the rest frequency because of source-observer relative velocity.
- Source moving toward the observer: observed > rest. Away: observed < rest. Same velocity: equal.
- Greater relative speed gives a greater difference.
- Scope: “Only qualitative treatments of the Doppler effect are required for AP Physics 2.”$v3$, what_students_need_to_understand = $v3$Why the frequency shifts: the arrival rate of wavefronts changes.

| Relative motion | Wavefronts reach the observer | Observed f (pitch, for sound) |
| Toward each other | more often | higher than rest f |
| Away from each other | less often | lower than rest f |
| None | at the emitted rate | equal to rest f |$v3$, how_this_becomes_points = $v3$1. State the relative motion: toward, away, or none.
2. Say how often wavefronts now reach the observer compared with the emitted rate.
3. Compare the observed frequency with the rest frequency: higher, lower or equal.$v3$, answer_move = $v3$Full credit: (1) The siren moves toward the stationary observer. (2) Wavefronts arrive more frequently than if the siren were at rest. (3) So the observed frequency, and the pitch, is higher than the source's rest frequency.$v3$, common_point_loss = $v3$Weak: “The observed pitch is lower because the sound waves are left behind the ambulance.” It reverses steps 2 and 3: for a source approaching the observer, wavefronts arrive more often, so the pitch is higher.$v3$, practice_bridge = $v3$14.6 compares two frequencies another way: two tones of slightly different frequency overlap to give beats at |f₁ − f₂|.$v3$, quick_take = null where subject_key='ap_physics_2' and status='published' and topic_code='14.5' and md5(concat_ws('|',core_idea,what_students_need_to_understand,how_this_becomes_points,answer_move,common_point_loss,practice_bridge,quick_take)) = '5416f6aeec0a2071678366e4706d7ffc';
get diagnostics n = row_count; if n <> 1 then raise exception 'guard failed for 14.5'; end if; total := total + n;
update app.topic_explainers set core_idea = $v3$- Superposition: overlapping waves pass through each other; displacements add (same direction: constructive; opposite: destructive).
- Beats: two slightly different frequencies; beat frequency |f₁ − f₂|.
- Standing wave: two waves traveling in opposite directions in a confined region; nodes always zero amplitude, antinodes always maximum.$v3$, what_students_need_to_understand = $v3$The ends set which wavelengths fit; the fundamental (first harmonic) is the longest.

| Ends | Example | Harmonics allowed |
| Node at both ends | string fixed at both ends | 1st, 2nd, 3rd, ... |
| Node at one end, antinode at the other | pipe open at one end, closed at the other | odd only: 1st, 3rd, 5th, ... |$v3$, how_this_becomes_points = $v3$1. Label each end N or A from its boundary condition.
2. Keep only patterns that hold that node or antinode at each end.
3. Name the harmonics that survive.$v3$, answer_move = $v3$Full credit: (1) One end is a node and the other an antinode. (2) Every allowed pattern must keep a node at the first end and an antinode at the second. (3) That eliminates the even-harmonic patterns: only odd harmonics are allowed, so not all integer harmonics.$v3$, common_point_loss = $v3$Weak: “Yes. Every standing wave system can have first, second, third, and all higher harmonics.” It skips step 1: it never checks the end conditions, which remove the even harmonics in a node-antinode system.$v3$, practice_bridge = $v3$14.7 and 14.8 reuse superposition: bright and dark bands are constructive and destructive interference set by a path-length difference.$v3$, quick_take = null where subject_key='ap_physics_2' and status='published' and topic_code='14.6' and md5(concat_ws('|',core_idea,what_students_need_to_understand,how_this_becomes_points,answer_move,common_point_loss,practice_bridge,quick_take)) = '8d1419489a351a8194e1db70e1923fae';
get diagnostics n = row_count; if n <> 1 then raise exception 'guard failed for 14.6'; end if; total := total + n;
update app.topic_explainers set core_idea = $v3$- Diffraction: a wave spreads around an edge or through an opening; most pronounced when the opening is comparable to λ.
- Single opening of width a: path-length difference ΔD = a sin θ.
- Small angle (θ < 10°): a(y_min/L) ≈ mλ, with y_min from the central bright fringe to the mth minimum.
- The pattern's shape depends on the opening's shape.$v3$, what_students_need_to_understand = $v3$Read the trends from a(y_min/L) ≈ mλ (other things equal):

| Change | Spreading on the screen |
| Narrower opening (smaller a) | wider: y_min ∝ 1/a |
| Longer wavelength | wider: y_min ∝ λ |
| Screen farther (larger L) | pattern larger, same angles: y_min ∝ L |$v3$, how_this_becomes_points = $v3$1. Compare the opening width a with the wavelength λ.
2. Predict the spreading: a smaller a relative to λ, or a longer λ, gives wider spreading.
3. For positions, use a(y_min/L) ≈ mλ, with y_min measured from the central maximum.$v3$, answer_move = $v3$Full credit: (Illustrative numbers, chosen for this model answer: λ = 600 nm, L = 2.0 m.) (1) Narrowing the slit makes a smaller relative to λ. (2) So the spread widens. (3) First minimum, m = 1: y_min = mλL/a = (600 × 10⁻⁹ m)(2.0 m)/(0.20 × 10⁻³ m) = 6.0 mm; halving a to 0.10 mm doubles it to 12 mm.$v3$, common_point_loss = $v3$Weak: “Spreading decreases because less of the wave fits through the slit.” It breaks step 2: it judges by how much wave gets through, not by a compared with λ, and a smaller a relative to λ spreads the wave more.$v3$, practice_bridge = $v3$14.8: the double-slit maxima, d(y_max/L) ≈ mλ with slit spacing d, sit inside this single-slit envelope set by the width a.$v3$, quick_take = null where subject_key='ap_physics_2' and status='published' and topic_code='14.7' and md5(concat_ws('|',core_idea,what_students_need_to_understand,how_this_becomes_points,answer_move,common_point_loss,practice_bridge,quick_take)) = '37cccee4440acc8086168c3519876c7c';
get diagnostics n = row_count; if n <> 1 then raise exception 'guard failed for 14.7'; end if; total := total + n;
update app.topic_explainers set core_idea = $v3$- Two coherent, in-phase slits a distance d apart: path difference ΔD = d sin θ; bright fringe where ΔD = mλ.
- Small angle: d(y_max/L) ≈ mλ, y_max from the central maximum to the mth maximum.
- Grating: many evenly spaced slits; white light gives a white center and spectra, red farthest out.
- Double-slit patterns: historical evidence that light is a wave.$v3$, what_students_need_to_understand = $v3$Three lengths to keep apart:

| Length | What it is |
| d | spacing between the two slits |
| ΔD = d sin θ | path-length difference to one screen point; mλ at the mth bright fringe |
| y_max | central maximum to the mth maximum; the distance between two named fringes is a separate step |$v3$, how_this_becomes_points = $v3$1. Write the path-length difference ΔD = d sin θ on its own line.
2. Set ΔD = mλ for the mth bright fringe (small angle: d(y_max/L) ≈ mλ).
3. Measure y_max from the central maximum; get any fringe-to-fringe distance from it as a separate step.$v3$, answer_move = $v3$Full credit: (Illustrative numbers, chosen for this model answer: d = 0.25 mm, L = 1.5 m, λ = 500 nm.) (1) ΔD = d sin θ; d alone is not the path difference. (2) Bright fringe: d sin θ = mλ, so d(y_max/L) ≈ mλ. (3) For m = 2: y_max = mλL/d = 2 × (500 × 10⁻⁹ m)(1.5 m)/(0.25 × 10⁻³ m) = 6.0 mm from the center; the two m = 2 fringes are 12 mm apart.$v3$, common_point_loss = $v3$Weak: “Use d = mλ because slit spacing is the path-length difference.” It skips step 1: d is the distance between the slits; the path difference is d sin θ, set by the screen point's angle.$v3$, practice_bridge = $v3$14.9: thin films also turn a path difference into constructive or destructive interference, but reflection phase changes must be added.$v3$, quick_take = null where subject_key='ap_physics_2' and status='published' and topic_code='14.8' and md5(concat_ws('|',core_idea,what_students_need_to_understand,how_this_becomes_points,answer_move,common_point_loss,practice_bridge,quick_take)) = 'b648e9101c6a006c10919af4629a2931';
get diagnostics n = row_count; if n <> 1 then raise exception 'guard failed for 14.8'; end if; total := total + n;
update app.topic_explainers set core_idea = $v3$- Two reflected rays interfere: one off the film's top surface, one off its bottom surface.
- Reflection off a higher-index medium: 180° phase change; off a lower-index medium: none. Refraction never changes phase.
- The result depends on film thickness, wavelength, phase changes and incidence angle.
- Scope: quantitative analysis only at normal incidence.$v3$, what_students_need_to_understand = $v3$| Phase changes at the two reflections | Their net effect |
| both or neither | cancel: the extra path alone decides |
| exactly one | adds a half-wavelength offset to the path difference |

Antireflection coating: n(air) < n(coating) < n(surface), so both reflections flip; thickness ¼ of λ in the coating gives destructive interference at normal incidence.$v3$, how_this_becomes_points = $v3$1. Name the two reflected rays (top and bottom surfaces of the film).
2. Mark a 180° phase change for each reflection off a higher-index medium, and none off a lower-index one.
3. Combine those phase changes with the extra path through the film, measured in the film's wavelength.$v3$, answer_move = $v3$Full credit: (1) Ray 1 reflects off the top of the film; ray 2 reflects off its lower boundary. (2) Ray 1 goes from air to a higher-index film: 180° change. Ray 2 gains 180° only if the medium below has a higher index than the film. (3) At normal incidence ray 2 travels an extra 2t in the film (thickness t). If only ray 1 flips, 2t equal to whole film wavelengths gives destructive reflection; if both flip, the same 2t gives constructive.$v3$, common_point_loss = $v3$Weak: “Only the extra distance through the film matters; reflection never changes phase.” It skips step 2: the top reflection, from air off the higher-index film, gains a 180° phase change.$v3$, practice_bridge = $v3$15.1: interference patterns like these are the wave side of wave-particle duality, set against the photon model of light.$v3$, quick_take = null where subject_key='ap_physics_2' and status='published' and topic_code='14.9' and md5(concat_ws('|',core_idea,what_students_need_to_understand,how_this_becomes_points,answer_move,common_point_loss,practice_bridge,quick_take)) = 'c8a9c279ebc655119c9f7940e630315d';
get diagnostics n = row_count; if n <> 1 then raise exception 'guard failed for 14.9'; end if; total := total + n;
if total <> 9 then raise exception 'expected 9, got %', total; end if;
end
$mig$;
