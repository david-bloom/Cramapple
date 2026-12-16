# AP Physics 2, Cheat Sheet v3 drafts: summary and decisions (2026-12-16)

Status: DRAFTS FOR REVIEW. Nothing has been written to Development or Production. Nothing has been rendered, and no human has read the drafts.

All 46 published AP Physics 2 topics were drafted under `docs/product/CHEAT_SHEET_GUIDELINES_2026_11_21.md`. Seven subagents did the drafting, one per unit (`u9` to `u15`; Production continues Physics 1's numbering), working from `../cheat-sheet-v3-tools/AGENT_BRIEF.md` (AP Physics 2 notes).

Each folder holds `source_snapshot.json` (Production, read-only SELECT on 2026-12-16), `proposed.json`, `DRAFTS.md`, `CHECKER_RESULTS.md`, `plants.json` and `check_out/`.

**Snapshot check.** The parent recomputed every row md5 from the snapshot text: all 46 match, and the subject aggregate equals Production's (`cfe6d9b1a6478216c41df42b453ed402`). 46 worked examples, 102 Reference entries. Topics per unit: 6, 7, 8, 4, 4, 9, 8. No published topic has a `quick_take` or hook.

## What was checked
- **Validator:** 0 problems in all seven folders. 56 WARN lines are left on purpose: subscripts with no reliable Unicode form (`U_E`, `F_E`, `R_eq`, `C_eq`, `F_B`, `Φ_B`, `F_max`, `K_avg`, `v_rms`, `k_B`, `V_f`, `V_i`, `F_T`, `y_min`, `y_max`, `λ_max`, `K_max`, `ΔV_stop`, `e^(−λt)`). The Physics 2 subject note accepts these.
- **Controls:** 27 planted defects (3 or 4 per folder). kimi-k3.1-pro caught all 27. gpt-6.1-sol caught 26: it missed the 14.8 arithmetic plant (the report script counted 14.8 as caught because GPT raised an unrelated finding there). So GPT's arithmetic checks on 14.7 and 14.8 are not trusted on their own; the agent and the parent recomputed every number in both.
- **Agents' own runs:** both models on clean and planted copies, arbitration, rechecks, then a strict read. Every agent ended with every topic clean on both models on its final text.
- **Rejected checker claims (Production titles win):** Kimi placed Diffraction at 14.8 (it is 14.7) and called 15.4 wave-particle duality (it is Blackbody Radiation).
- **Parent's independent pass:** a fresh gpt-6.1-sol pass on a sample of 9 topics (9.4, 10.2 after the owner edit, 10.6, 11.3, 12.4, 13.4, 14.9, 15.3, 15.6) found no defects; suggestions only. The sample covers every unit and the topics with the most new content; the owner asked for a sample, not all 46.
- **Parent's own checks:**
  - recomputed every labelled illustrative number (list below);
  - recomputed the 9.4 worked example (source defect below);
  - every Link points to a published topic; no Link leaves the subject;
  - no exam statistics: the only `%` hits are physics (RC charge "about 63% / 37%").
  - CED excerpt cap: Units 14 and 15 excerpts run to about 16,000 characters even with a 40,000 limit, so the cap cuts little or nothing; every scope statement ("only expects", "not expected") sits in the first 10,300 characters, and the tail is exam-scoring evidence the drafts do not carry.
- **Owner edit:** David asked for the 10.2 near-side line to match the source. Know and Full credit (3) now say attraction on the near side "can dominate" and the object "can be attracted". Rechecked clean on both models.

## Length
Words 8,221 → 11,426 (+39%). By unit: u9 +0%, u10 +71%, u11 +13%, u12 +48%, u13 +61%, u14 +64%, u15 +57%. The growth is mostly Score cards that now carry concrete model answers, and Know tables (Unit 14 has no Reference entries, so its formulas sit in Know).

## The biggest finding: published physics with wrong statements or dropped conditions
Most real defects the checkers found in first drafts were conditions the published text leaves out: point charges for Coulomb's law, constant external pressure for W = −PΔV, insulated and no phase change for mixing, ideal blackbody for P = AσT⁴, a straight wire in a uniform field for F = IℓB sin θ, the rod-on-rails geometry for ℰ = Bℓv, "charging from zero" for 63%, coherent in-phase slits. The drafts state each condition. Four published statements are wrong outright (listed first below).

## Decisions for David
1. **Illustrative numbers.** Labelled examples were added where the published example has none or is conceptual. All recomputed by the parent:
   - 10.1: +2.0 μC and −3.0 μC, 0.30 m apart → 0.60 N.
   - 10.3: −4.0 nC source, 0.20 m → 900 N/C.
   - 10.7: q = −2.0 × 10⁻⁶ C, 2 V → 6 V → ΔU_E = −8.0 × 10⁻⁶ J, ΔK = +8.0 × 10⁻⁶ J.
   - 13.3: n₁ = 1.50, n₂ = 1.00, θ₁ = 50° → θc ≈ 41.8°, total internal reflection.
   - 13.4: f = 10 cm, sₒ = 15 cm → sᵢ = 30 cm, |M| = 2.
   - 14.7: λ = 600 nm, L = 2.0 m, a = 0.20 mm → y_min = 6.0 mm; a halved → 12 mm.
   - 14.8: d = 0.25 mm, L = 1.5 m, λ = 500 nm, m = 2 → y_max = 6.0 mm; 12 mm between the two m = 2 fringes.
   - 15.3: hc = 1240 eV·nm (labelled standard constant) → 1.9 eV ≈ 650 nm.
   Keep, or cut back to the published examples only.
2. **9.4 worked example** (source defect below). The draft says "constant external pressure" so its first-law arithmetic holds. A Production fix to the worked example is a separate approval.
3. **14.5 Link** points to 14.6 beats as another frequency comparison. Valid but weak; Doppler has no natural next topic in the unit.

## Source defects in Production (reported, none edited)
**Wrong statements**
- **9.4 worked example:** an ideal gas "compressed at a constant pressure of 1.5×10⁵ Pa … releasing 900 J" with ΔU = +1350 J. At constant gas pressure, nRΔT = PΔV = −2250 J, so the temperature falls; a monatomic gas would have ΔU = −3375 J and Q = −5625 J. The published numbers only work if 1.5×10⁵ Pa is a constant external pressure. Fix: say "constant external pressure", or change the data.
- **11.3 core:** "read resistance directly from the slope of a current-vs-potential-difference graph". That slope is 1/R. (11.3 hp, "slope (or its reciprocal)", is right; the Reference "resistance … found from the slope" is ambiguous.)
- **15.1 cpl:** calls "using λ = h/p for a photon" an error. λ = h/p holds for photons (the CED uses it in 15.6); the error is p = mv for a photon.
- **11.8 pb:** "only asks you to describe initial and final RC states qualitatively". The CED expects students to describe them mathematically (11.8 wsu agrees with the CED).

**Wrong reasons in strong answers**
- **9.5:** credits "the water's much larger mass". The water's mass is smaller; its heat capacity mc is larger (1255.8 vs 225 J/°C). T = 30.6 °C is right.
- **9.6:** says the room's entropy gain is larger because the room is bigger, and that the coffee's energy "becomes concentrated within a smaller temperature range". The standard reason: the room is cooler.
- **11.4 question:** "Two identical 4.0 ohm resistors" but it describes bulb A, bulb B and a third resistor. Numbers (36 W, 9.0 W) are right.
- **11.6 weak answer:** writes the correct loop equation, then the sign-flipped one.

**Imprecise**
- 9.1 core: "average (root-mean-square) kinetic energy" (rms describes speed); reads the collisions limit as an inclusion.
- 12.2 core: qvB sin θ without |q| (the CED writes the same).
- 14.7 wsu: y_min/L ≈ mλ drops the slit width; a(y_min/L) ≈ mλ.
- 10.1 hp: "no more than four charges unless the problem gives symmetry" loosens the CED's "high symmetry"; 10.4 Reference "(four or fewer point charges required)" reads as a requirement.
- CED excerpts (fact pack, not published fields): 12.1 "produced by magnetic dipoles" is broad; 13.4 "each focal point depends on the shape of the corresponding side" is misleading; 15.1 "energy/momentum values are discrete" (energy only); 15.2 signed charges in F = kq₁q₂/r².

**Exam claims and boilerplate (not carried)**
- Exam-frequency or exam-evidence claims: 9.1, 9.4, 9.5 wsu; 11.6 pb ("the single most common way to lose this point"); 14.8 wsu (2025 FRQ evidence). 15.4 wsu "emissivity" is not in the CED.
- All 46 `practice_bridge` fields are habit lines ("Back in practice…", "In practice…"), not links. Every draft has a new Link.
- Unit 11 `am` fields all open with the "First name the quantity, structure, condition, or representation…" template.
- Titles: 9.1 and 10.2 Production titles differ from the fact pack's topic map; Production titles kept.

## NEW items (standard physics, not in the topic's published fields)
Each agent's `CHECKER_RESULTS.md` lists them in full. The main ones:
- Conditions added to published formulas (listed under "The biggest finding").
- Derived tables: 9.2 gas-law rows and isotherm; 9.4 isothermal row (ΔU = 0, Q = −W); 10.1 Coulomb scaling; 10.6 d-doubled table; 11.3 diameter doubling (R × ¼); 11.4 power decision rows; 11.5 series larger than the largest, parallel smaller than the smallest; 14.7 y_min scaling; 14.9 thin-film 2t rule and phase-flip table; 15.6 Δλ values; 15.8 A and Z changes by decay type.
- Derived results: 9.5 mixing formula T = (m₁c₁T₁ + m₂c₂T₂)/(m₁c₁ + m₂c₂); 12.4 clockwise induced current; 13.2 |M| = 1 for a plane mirror; 15.5 eΔV_stop = K_max.
- Cross-unit facts used in Links: 9.5 P = AσT⁴ (from 15.4); 10.2 junction rule (Unit 11); 12.4 I = ℰ/R.

## Gateway cost
About $8.40 for the subject: agents $8.22 (u9 1.52, u10 1.04, u11 1.42, u12 0.77, u13 0.81, u14 1.39, u15 1.27), the 10.2 owner-edit recheck $0.08, and the parent's sample pass about $0.10.

## Not done
- No signed-in render and no human read.
- No Development or Production apply; that needs a per-subject approval.
- The Production source defects above are reported only.

## Fixes applied (2026-12-16, APPROVAL-0307)
The defects above that sat in the six explainer fields were replaced by the v3 apply. The worked-example and Reference defects still live were fixed in Development and Production; see `scripts/content-seed/physics-source-defect-fixes-2026-12-16/README.md` for the per-row list and what was left unchanged.
