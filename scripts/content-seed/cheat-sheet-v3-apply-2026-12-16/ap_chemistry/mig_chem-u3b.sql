do $mig$
declare n int; total int := 0;
begin
update app.topic_explainers set core_idea = $v3$- A particulate diagram shows relative particle numbers and the solute-solvent interactions drawn.
- Compare two diagrams' concentrations only after allowing for box size.
- Not tested: colligative properties; molality or percent-by-mass/volume calculations.$v3$, what_students_need_to_understand = $v3$Concentration is particles per unit volume:

| Boxes drawn | Compare by |
| Equal volume | Particle counts directly |
| Unequal volume | Particles ÷ box size (area, in 2-D) |$v3$, how_this_becomes_points = $v3$1. Check whether the boxes represent equal volumes; if not, divide each particle count by its box size.
2. Compare particles per unit volume.
3. State the conclusion as concentration, not raw count.$v3$, answer_move = $v3$Full credit: (1) A: 8 particles in area A; B: 12 particles in area 2A, so the boxes are unequal. (2) A: 8/A; B: 12/(2A) = 6/A. (3) 8/A > 6/A, so Diagram A is more concentrated despite fewer particles.$v3$, common_point_loss = $v3$Weak: “Diagram B has more particles (12 vs 8), so Diagram B is more concentrated.” It skips step 1: B's box has twice the area, so the counts were never normalized.$v3$, practice_bridge = $v3$Molarity in topic 3.7 is the same per-volume idea with numbers; topic 3.10 explains solubility from the solute-solvent interactions drawn here.$v3$, quick_take = null where subject_key='ap_chemistry' and status='published' and topic_code='3.8' and md5(concat_ws('|',core_idea,what_students_need_to_understand,how_this_becomes_points,answer_move,common_point_loss,practice_bridge,quick_take)) = '47606ccde4a9adc1b78080e5ef976cc2';
get diagnostics n = row_count; if n <> 1 then raise exception 'guard failed for 3.8'; end if; total := total + n;
update app.topic_explainers set core_idea = $v3$- Filtration separates a solid suspended in a liquid; dissolved solute passes through with the solvent.
- Components of a liquid solution can be separated by exploiting differences in intermolecular interactions.
- Chromatography: stationary phase (surface) and mobile phase (solution).$v3$, what_students_need_to_understand = $v3$Distance travelled follows interaction strength:

| Component interacts more strongly with | Travels |
| Mobile phase | Farther |
| Stationary phase | Less far |$v3$, how_this_becomes_points = $v3$1. Decide the mixture type: a solid suspended in liquid (filtration works) or a dissolved solution (it does not).
2. For chromatography, name both phases and which component interacts more strongly with each.
3. Explain distance by interaction strength and infer relative polarity; never by size or mass.$v3$, answer_move = $v3$Full credit: (1) Both dyes are dissolved in one liquid phase, so filtration cannot separate them. (2) The paper is polar and the solvent nonpolar; Dye A partitions more into the nonpolar solvent, Dye B interacts more with the polar paper. (3) A travels farther because of differential interaction strength, so A is less polar and B more polar.$v3$, common_point_loss = $v3$Weak: “Dye A must have a smaller molar mass than Dye B, since it can travel farther and faster.” It breaks step 3: distance reflects interaction strength with the phases, not mass.$v3$, practice_bridge = $v3$Topic 3.1's force strengths and 3.7's solution versus heterogeneous mixture decide the method; topic 3.10 uses the same force-matching logic for solubility.$v3$, quick_take = null where subject_key='ap_chemistry' and status='published' and topic_code='3.9' and md5(concat_ws('|',core_idea,what_students_need_to_understand,how_this_becomes_points,answer_move,common_point_loss,practice_bridge,quick_take)) = '5e5e41af9bfe9e0d3a1ff1780678ebc2';
get diagnostics n = row_count; if n <> 1 then raise exception 'guard failed for 3.9'; end if; total := total + n;
update app.topic_explainers set core_idea = $v3$- Substances with similar dominant intermolecular forces tend to be soluble or miscible in one another.
- Forces to name: London dispersion, dipole-dipole, hydrogen bonding, ion-dipole.$v3$, what_students_need_to_understand = $v3$Why a match or mismatch matters:

| Forces | Effect |
| Match | Solvent particles can replace the solute's own interactions |
| Mismatch | Solvent–solute attractions replace the disrupted interactions poorly |$v3$, how_this_becomes_points = $v3$1. Name the dominant force in the solute and in the solvent.
2. State whether they match.
3. Predict solubility or miscibility from the match; do not cite “like dissolves like” alone.$v3$, answer_move = $v3$Full credit: (1) I₂ is nonpolar, so London dispersion only; hexane: London dispersion; water: hydrogen bonding. (2) I₂ and hexane match; I₂ and water mismatch, since I₂–water attractions would replace water's hydrogen bonds poorly. (3) So iodine dissolves readily in hexane and is only slightly soluble in water.$v3$, common_point_loss = $v3$Weak: “Like dissolves like, so iodine dissolves better in hexane than in water.” It skips steps 1 and 2: no force is named and no match is stated.$v3$, practice_bridge = $v3$Topic 3.9's chromatography uses the same match-or-mismatch logic between each component and each phase.$v3$, quick_take = null where subject_key='ap_chemistry' and status='published' and topic_code='3.10' and md5(concat_ws('|',core_idea,what_students_need_to_understand,how_this_becomes_points,answer_move,common_point_loss,practice_bridge,quick_take)) = 'bcce9ca95eee5bd144e16a7ef5e2be13';
get diagnostics n = row_count; if n <> 1 then raise exception 'guard failed for 3.10'; end if; total := total + n;
update app.topic_explainers set core_idea = $v3$- Energy order: microwave < infrared < UV/visible.
- A band shows only its own region's transition type; it does not by itself show the others.$v3$, what_students_need_to_understand = $v3$| Region | Transition | A band shows |
| Microwave | Rotational | Molecular rotation |
| Infrared | Vibrational | Bond stretching or bending |
| UV/visible | Electronic | An electron changing energy level |$v3$, how_this_becomes_points = $v3$1. Read the spectral region the prompt gives.
2. Match it to its one transition type.
3. Draw only conclusions of that type; claims about electronic energy levels need UV/visible.$v3$, answer_move = $v3$Full credit: (1) The band is infrared, from a C=O stretch. (2) Infrared photons excite vibrational transitions; they lack the energy for electronic ones. (3) The band shows a carbonyl vibration, so the claim is incorrect; an electronic claim needs a UV/visible spectrum.$v3$, common_point_loss = $v3$Weak: “The classmate is right: any absorption band shows electrons moving to higher energy levels.” It breaks step 3: an infrared band shows vibration, not an electronic transition.$v3$, practice_bridge = $v3$Topic 3.13 applies Beer-Lambert to absorbance, typically in the UV/visible region.$v3$, quick_take = null where subject_key='ap_chemistry' and status='published' and topic_code='3.11' and md5(concat_ws('|',core_idea,what_students_need_to_understand,how_this_becomes_points,answer_move,common_point_loss,practice_bridge,quick_take)) = '545e3ada768c8af57ab8ca8060f31c05';
get diagnostics n = row_count; if n <> 1 then raise exception 'guard failed for 3.11'; end if; total := total + n;
update app.topic_explainers set core_idea = $v3$- c = λν: shorter wavelength, higher frequency.
- E = hν: higher frequency, greater photon energy.
- So shorter wavelength means greater photon energy.$v3$, what_students_need_to_understand = $v3$What a photon does to the species:

| Process | Species' energy |
| Absorbs a photon | Rises by the photon energy |
| Emits a photon | Falls by the photon energy |$v3$, how_this_becomes_points = $v3$1. Identify whether wavelength, frequency or energy is given; convert wavelength to metres before calculating.
2. Chain c = λν into E = hν, using only as much as needed.
3. Say which energy change the result stands for.$v3$, answer_move = $v3$Full credit: (1) Wavelengths are given: 400 nm is shorter than 700 nm. (2) Shorter wavelength gives higher frequency (ν = c/λ), so more energy (E = hν). (3) The 400 nm photon carries more energy, so if absorbed it raises the species' energy by more; compare frequency and energy, not the size of the wavelength number.$v3$, common_point_loss = $v3$Weak: “The 700 nm photon has more energy because the wavelength number is larger.” It breaks step 2: a longer wavelength means a lower frequency, and energy follows frequency.$v3$, practice_bridge = $v3$Topic 3.11 orders the spectral regions by this energy, and topic 1.6 uses E = hν in photoelectron spectra.$v3$, quick_take = null where subject_key='ap_chemistry' and status='published' and topic_code='3.12' and md5(concat_ws('|',core_idea,what_students_need_to_understand,how_this_becomes_points,answer_move,common_point_loss,practice_bridge,quick_take)) = '78b0aa88c45d382f24e230dbe1837ae0';
get diagnostics n = row_count; if n <> 1 then raise exception 'guard failed for 3.12'; end if; total := total + n;
update app.topic_explainers set core_idea = $v3$- A = εbc: absorbance = molar absorptivity × path length × concentration.
- With wavelength and path length fixed, A is proportional to concentration.$v3$, what_students_need_to_understand = $v3$What changes absorbance:

| Change | Effect on A |
| Concentration ×2 | ×2 (ε and b fixed) |
| Path length ×2 | ×2 (ε and c fixed) |
| Wavelength | ε changes, so do not compare directly |$v3$, how_this_becomes_points = $v3$1. Note what is held constant: the compound and wavelength (ε) and the path length (b).
2. If both are constant, compare concentrations by comparing absorbances.
3. Read higher absorbance as more absorber in the light path, not as a higher photon energy.$v3$, answer_move = $v3$Full credit: (1) Same compound, wavelength and 1.00 cm path, so ε and b are constant. (2) A ∝ c, so 0.80 ÷ 0.40 = 2: the concentration doubled. (3) Photon energy is unchanged; more absorbing species lies in the path.$v3$, common_point_loss = $v3$Weak: “The second solution absorbed twice as much light, so its photons must have twice the energy.” It breaks step 3: absorbance tracks the amount of absorber; the wavelength, and so the photon energy, did not change.$v3$, practice_bridge = $v3$Concentration here is the molarity of topic 3.7, and topic 3.11's UV/visible region is where this measurement is typically made.$v3$, quick_take = null where subject_key='ap_chemistry' and status='published' and topic_code='3.13' and md5(concat_ws('|',core_idea,what_students_need_to_understand,how_this_becomes_points,answer_move,common_point_loss,practice_bridge,quick_take)) = '2e3cffba9c909b544e6405ddbbf7c43d';
get diagnostics n = row_count; if n <> 1 then raise exception 'guard failed for 3.13'; end if; total := total + n;
if total <> 6 then raise exception 'expected 6, got %', total; end if;
end
$mig$;
