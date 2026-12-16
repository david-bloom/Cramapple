do $mig$
declare n int; total int := 0;
begin
update app.topic_explainers set core_idea = $v3$- Light can be modelled as a wave or as photons: a photon is massless and neutral, E = hf, λ = c/f, with c = 3.00 × 10⁸ m/s in free space.
- Matter waves: de Broglie λ = h/p, so λ grows as momentum falls.
- Quantum theory is needed when λ is comparable to the system's size.
- In a bound system, energy takes only discrete (quantized) values.$v3$, what_students_need_to_understand = $v3$| Comparison | Result |
| Photon of higher f | larger E = hf, shorter λ = c/f |
| Particles at the same speed, larger mass | larger p = mv, shorter λ = h/p |
| Particles with the same p | same de Broglie λ, whatever the mass |$v3$, how_this_becomes_points = $v3$1. Label the object: photon or massive particle.
2. Write its relation: E = hf with λ = c/f for a photon; λ = h/p for a matter wave.
3. Rank or compute from the proportionality: E ∝ f; λ ∝ 1/p.$v3$, answer_move = $v3$Full credit: (1) The electron and the proton are both massive particles, so each has a de Broglie wavelength. (2) λ = h/p with p = mv. (3) At the same speed the proton's larger mass gives it the larger momentum, so the proton has the shorter de Broglie wavelength.$v3$, common_point_loss = $v3$Weak: “They have the same wavelength because they move at the same speed.” It skips step 2: λ = h/p depends on momentum, not on speed alone.$v3$, practice_bridge = $v3$15.2 applies λ = h/p to the bound electron: a Bohr orbit is allowed only if its circumference is a whole number of de Broglie wavelengths.$v3$, quick_take = null where subject_key='ap_physics_2' and status='published' and topic_code='15.1' and md5(concat_ws('|',core_idea,what_students_need_to_understand,how_this_becomes_points,answer_move,common_point_loss,practice_bridge,quick_take)) = '9b0abaccafe05840aeb65a6d8f9c2100';
get diagnostics n = row_count; if n <> 1 then raise exception 'guard failed for 15.1'; end if; total := total + n;
update app.topic_explainers set core_idea = $v3$- Atom: small positive nucleus (protons + neutrons) with electrons around it; proton count sets the element, nucleon count the isotope.
- Bohr orbit: the electric force k|q₁q₂|/r² is the net force mv²/r.
- Allowed orbit: circumference = a whole number of electron de Broglie wavelengths.
- Not tested: orbitals, orbital shapes or probability functions.$v3$, what_students_need_to_understand = $v3$| Bohr link | Consequence |
| Electron wave must fit the orbit as a standing wave | only certain orbits are allowed |
| Only certain orbits | only discrete energy states |
| Transition between two states | photon energy = the level difference |$v3$, how_this_becomes_points = $v3$1. State the standing-wave condition: only orbits that fit a whole number of de Broglie wavelengths are allowed.
2. Conclude that the electron has only discrete energy states.
3. Tie each transition to a photon whose energy equals the level difference.$v3$, answer_move = $v3$Full credit: (1) Only orbits whose circumference fits a whole number of the electron's de Broglie wavelengths (a standing wave) are allowed. (2) So the electron in hydrogen has only discrete energy states. (3) A transition between two states absorbs or emits a photon whose energy equals the level difference.$v3$, common_point_loss = $v3$Weak: “The electron can choose only the path with the strongest electric force.” It skips step 1: nothing in it restricts the orbits, so nothing makes the energies discrete.$v3$, practice_bridge = $v3$15.3 draws these discrete states as an energy-level diagram and reads each spectral line as one level difference.$v3$, quick_take = null where subject_key='ap_physics_2' and status='published' and topic_code='15.2' and md5(concat_ws('|',core_idea,what_students_need_to_understand,how_this_becomes_points,answer_move,common_point_loss,practice_bridge,quick_take)) = 'c15b62d6f18b88f682a4ac84d6994ef6';
get diagnostics n = row_count; if n <> 1 then raise exception 'guard failed for 15.2'; end if; total := total + n;
update app.topic_explainers set core_idea = $v3$- Between two bound states, an atom absorbs or emits only a photon whose energy equals the level difference.
- Each element has its own levels, so its own line spectrum: emission lines identify a source, absorption lines an absorber.
- Ionization energy is largest from the ground state.
- Only single-electron-atom energy-level diagrams are considered.$v3$, what_students_need_to_understand = $v3$Bound levels are negative in eV; a more negative level is lower.

| Change of state | Photon |
| To a higher (less negative) level | absorbed, hf = energy gained |
| To a lower (more negative) level | emitted, hf = energy lost |
| Larger level gap | higher f, shorter λ = c/f |$v3$, how_this_becomes_points = $v3$1. Compare the final level with the initial one: higher means absorbed, lower means emitted.
2. Photon energy = the gap between the two levels = hf.
3. If asked, convert: f = E/h, then λ = c/f (or λ = hc/E).$v3$, answer_move = $v3$Full credit: (hc = 1240 eV·nm, a standard constant, added for this model answer.) (1) −3.4 eV is below −1.5 eV, so the atom drops and light is emitted. (2) Photon energy = −1.5 eV − (−3.4 eV) = 1.9 eV. (3) λ = hc/E = (1240 eV·nm)/(1.9 eV) ≈ 650 nm.$v3$, common_point_loss = $v3$Weak: “It absorbs light because the final energy number is more negative.” It skips step 1: a more negative final level is lower, so the atom loses energy and emits.$v3$, practice_bridge = $v3$14.4's spectrum order turns a gap ranking into a place in the spectrum: the larger level gap gives the shorter wavelength, toward the violet and ultraviolet end.$v3$, quick_take = null where subject_key='ap_physics_2' and status='published' and topic_code='15.3' and md5(concat_ws('|',core_idea,what_students_need_to_understand,how_this_becomes_points,answer_move,common_point_loss,practice_bridge,quick_take)) = '7c9cd99c77b9ce4bf522f86459275dcc';
get diagnostics n = row_count; if n <> 1 then raise exception 'guard failed for 15.3'; end if; total := total + n;
update app.topic_explainers set core_idea = $v3$- A blackbody absorbs all incident radiation; in equilibrium at constant temperature it emits at the same rate, as a continuous spectrum set only by T.
- Wien's law: λ_max = b/T.
- Stefan-Boltzmann law: P = AσT⁴.
- Classical physics cannot model the spectrum's shape; Planck's quantized light energy is required.$v3$, what_students_need_to_understand = $v3$Ratios need absolute temperature (kelvin).

| T multiplied by | λ_max multiplied by | P (same area) multiplied by |
| 2 | 1/2 | 16 |
| 3 | 1/3 | 81 |
| k | 1/k | k⁴ |$v3$, how_this_becomes_points = $v3$1. Put both temperatures in kelvin and form T₂/T₁.
2. Choose the law: λ_max ∝ 1/T (Wien) or P ∝ AT⁴ (Stefan-Boltzmann).
3. Scale: λ_max by T₁/T₂; P by (T₂/T₁)⁴ at fixed area.$v3$, answer_move = $v3$Full credit: (1) T₂/T₁ = 1000 K/500 K = 2. (2) Wien's law, λ_max = b/T, so λ_max ∝ 1/T. (3) λ_max is multiplied by 500/1000 = 1/2: the peak wavelength is cut in half (the spectrum stays continuous).$v3$, common_point_loss = $v3$Weak: “The peak wavelength doubles because the temperature doubles.” It skips step 2: Wien's law makes λ_max inversely proportional to T, not proportional to it.$v3$, practice_bridge = $v3$15.5 tests Planck's quantization directly: each photon carries E = hf, so frequency, not intensity, decides whether electrons are ejected.$v3$, quick_take = null where subject_key='ap_physics_2' and status='published' and topic_code='15.4' and md5(concat_ws('|',core_idea,what_students_need_to_understand,how_this_becomes_points,answer_move,common_point_loss,practice_bridge,quick_take)) = 'e01b2ed57a5a97054f09f9eb56f5937d';
get diagnostics n = row_count; if n <> 1 then raise exception 'guard failed for 15.4'; end if; total := total + n;
update app.topic_explainers set core_idea = $v3$- Emission needs at least the threshold frequency; at or above it, electrons are emitted regardless of photon count.
- K_max = hf − φ, with φ the work function (minimum energy to free an electron).
- Stopping potential (magnitude): eΔV_stop = K_max.
- Work functions are given; their values and what sets them are not expected.$v3$, what_students_need_to_understand = $v3$| Change | Effect on emitted electrons |
| f below threshold, any intensity | none emitted |
| Higher f, above threshold | larger K_max = hf − φ |
| Higher intensity at the same f, above threshold | more per second, same K_max |$v3$, how_this_becomes_points = $v3$1. Compare one photon's energy hf with φ (or f with the threshold frequency).
2. Below threshold: no emission. At or above: K_max = hf − φ.
3. At fixed f, link intensity only to the number of photons (electrons per second), not to each electron's energy.$v3$, answer_move = $v3$Full credit: (1) Each photon's energy hf is below the work function φ. (2) So no photoelectrons are emitted, however long the light shines. (3) Greater intensity only adds more photons of the same low energy; no single photon can supply φ.$v3$, common_point_loss = $v3$Weak: “Electrons eventually come out because more total energy reaches the metal.” It skips step 1: it compares total energy with φ, not one photon's hf.$v3$, practice_bridge = $v3$15.6 is the second photon-as-particle test: a photon scattering off a free electron obeys conservation of energy and of momentum.$v3$, quick_take = null where subject_key='ap_physics_2' and status='published' and topic_code='15.5' and md5(concat_ws('|',core_idea,what_students_need_to_understand,how_this_becomes_points,answer_move,common_point_loss,practice_bridge,quick_take)) = '4f2aaa55767b6c51b7d71173ead25e38';
get diagnostics n = row_count; if n <> 1 then raise exception 'guard failed for 15.5'; end if; total := total + n;
update app.topic_explainers set core_idea = $v3$- A photon scatters off a free electron (at rest); treat the photon as a particle and conserve energy and momentum.
- Scattered photon (θ > 0°): lower energy, lower f, longer λ, still speed c.
- Δλ = (h/(mₑc))(1 − cos θ), θ = the photon's scattering angle.
- Included: full quantitative and qualitative 2-D momentum conservation.$v3$, what_students_need_to_understand = $v3$| Scattering angle θ | 1 − cos θ | Δλ |
| 0° | 0 | 0 |
| 90° | 1 | h/(mₑc) |
| 180° | 2 | 2h/(mₑc), the largest |$v3$, how_this_becomes_points = $v3$1. Keep the photon's speed at c: compare λ, then f = c/λ, then E = hf.
2. Longer λ means lower f and lower photon energy; the electron gains that energy.
3. Conserve momentum as vectors (x and y components); use Δλ for the angle.$v3$, answer_move = $v3$Full credit: (1) The photon still travels at c, so the larger λ means a smaller f = c/λ. (2) E = hf, so the photon's energy decreased; the electron received that energy. (3) The electron also took momentum: the vector sum of the electron's and the scattered photon's momenta equals the incident photon's momentum.$v3$, common_point_loss = $v3$Weak: “The energy stayed the same because photons always move at the same speed.” It skips step 1: speed c is fixed, so λ and f, not speed, set the energy.$v3$, practice_bridge = $v3$15.7 keeps energy and momentum conservation for nuclear reactions and adds mass-energy equivalence, E = mc².$v3$, quick_take = null where subject_key='ap_physics_2' and status='published' and topic_code='15.6' and md5(concat_ws('|',core_idea,what_students_need_to_understand,how_this_becomes_points,answer_move,common_point_loss,practice_bridge,quick_take)) = '4042aee452ea5edc1d4cc128a956c3fe';
get diagnostics n = row_count; if n <> 1 then raise exception 'guard failed for 15.6'; end if; total := total + n;
update app.topic_explainers set core_idea = $v3$- Nuclear reactions conserve nucleon number, charge, energy and momentum; mass and energy exchange by E = mc².
- Fusion joins smaller nuclei; fission splits a nucleus. Energy released appears as product kinetic energy or photons.
- One nucleus decays at a random moment; a sample follows N = N₀e^(−λt), λ = ln2/t½ (λ: decay constant, not a wavelength).$v3$, what_students_need_to_understand = $v3$Whole numbers of half-lives: count halvings. Other times: use N = N₀e^(−λt).

| Time elapsed | Fraction left N/N₀ |
| 1 t½ | 1/2 |
| 2 t½ | 1/4 |
| 3 t½ | 1/8 |
| n t½ | (1/2)ⁿ |$v3$, how_this_becomes_points = $v3$1. Identify the decay data: the elapsed time t and t½ (or λ).
2. Find the number of half-lives, n = t/t½ (or λ = ln2/t½).
3. Fraction left = (1/2)ⁿ = e^(−λt).$v3$, answer_move = $v3$Full credit: (1) t = 18 days, t½ = 6 days. (2) n = 18 days/6 days = 3 half-lives. (3) N/N₀ = (1/2)³ = 1/8, so one eighth remains (the same as e^(−λt) with λt = 3 ln2).$v3$, common_point_loss = $v3$Weak: “One third remains because 18 days is three times the half-life.” It skips step 3: three half-lives means halving three times, (1/2)³, not dividing by 3.$v3$, practice_bridge = $v3$15.8 supplies the particles to balance: α, β⁻, β⁺ and γ each have a fixed effect on mass number A and atomic number Z (γ changes neither).$v3$, quick_take = null where subject_key='ap_physics_2' and status='published' and topic_code='15.7' and md5(concat_ws('|',core_idea,what_students_need_to_understand,how_this_becomes_points,answer_move,common_point_loss,practice_bridge,quick_take)) = '6893263e66ee0b52dd9a5dd39f46f18c';
get diagnostics n = row_count; if n <> 1 then raise exception 'guard failed for 15.7'; end if; total := total + n;
update app.topic_explainers set core_idea = $v3$- α: helium-4 nucleus (2p, 2n). γ: an excited nucleus drops to a lower level, emitting a photon.
- Every decay conserves nucleon number, charge and lepton number.
- Not expected: memorizing specific isotopes' decays or half-lives.
- Not included: neutron emission, electron capture, neutrino types, ν versus ν̄ traits, explaining or applying the weak force.$v3$, what_students_need_to_understand = $v3$| Decay | Inside the nucleus | Emitted | Change in A | Change in Z |
| α | loses 2p and 2n | ⁴₂He | −4 | −2 |
| β⁻ | n → p | e⁻ + ν̄ | 0 | +1 |
| β⁺ | p → n | e⁺ + ν | 0 | −1 |
| γ | excited → lower level | photon | 0 | 0 |$v3$, how_this_becomes_points = $v3$1. Write the emitted particle with its A and Z (α: 4 and 2; e⁻: 0 and −1; e⁺: 0 and +1; γ: 0 and 0).
2. Conserve A and Z across the arrow; for β decays, check lepton number.
3. Read the daughter: unchanged Z means the same element.$v3$, answer_move = $v3$Full credit: (1) The γ ray is a photon: A = 0, Z = 0. (2) Conserving A and Z, the nucleus keeps both, so neither changes. (3) Same Z and A: the same nucleus, now at a lower energy level.$v3$, common_point_loss = $v3$Weak: “Both decrease because energy leaves the nucleus.” It skips step 1: a γ photon carries A = 0 and Z = 0, so it removes no nucleons or charge.$v3$, practice_bridge = $v3$γ decay is 15.3's photon emission at nuclear scale: a nucleus, like an atom, drops to a lower energy level and emits one photon.$v3$, quick_take = null where subject_key='ap_physics_2' and status='published' and topic_code='15.8' and md5(concat_ws('|',core_idea,what_students_need_to_understand,how_this_becomes_points,answer_move,common_point_loss,practice_bridge,quick_take)) = '6c984a13c85c69c8c28de9d0c274b8eb';
get diagnostics n = row_count; if n <> 1 then raise exception 'guard failed for 15.8'; end if; total := total + n;
if total <> 8 then raise exception 'expected 8, got %', total; end if;
end
$mig$;
