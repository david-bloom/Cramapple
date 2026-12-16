# AP Physics C: Electricity and Magnetism, Cheat Sheet v3 drafts: summary and decisions (2026-12-16)

Status: DRAFTS FOR REVIEW. Nothing has been written to Development or Production. Nothing has been rendered, and no human has read the drafts.

All 17 published E&M topics were drafted under `docs/product/CHEAT_SHEET_GUIDELINES_2026_11_21.md`. Four subagents did the drafting, one per published unit (`u8`, `u9`, `u10`, `u12`; Production continues Mechanics' numbering), working from `../cheat-sheet-v3-tools/AGENT_BRIEF.md` (E&M notes).

**Units 11 and 13 are not published in Production** (14 CED topics). They have no drafts, and no draft Links to them.

Each folder holds `source_snapshot.json` (Production, read-only SELECT on 2026-12-16), `proposed.json`, `DRAFTS.md`, `CHECKER_RESULTS.md`, `plants.json` and `check_out/`.

**Snapshot check.** The parent recomputed every row md5 from the snapshot text: all 17 match, and the subject aggregate equals Production's (`6e715cd9e0b61c19f2c3b31307a668ad`). 17 worked examples, 69 Reference entries (Unit 12 has none). Topics per unit: 6, 3, 4, 4. No published topic has a `quick_take` or hook.

## What was checked
- **Validator:** 0 problems in all four folders. 42 WARN lines are left on purpose: subscripts with no reliable Unicode form (`Φ_E`, `q_enc`, `I_enc`, `F_A`, `F_B`, `U_E`, `U_C`, `V_b`, `V_f`, `V_i`, `E_x`, `Q_A`, `Q_B`, `R_A`, `R_B`) and `^(3/2)` in 8.4. The E&M subject note accepts these.
- **Controls:** 16 planted defects, 4 per folder. gpt-6.1-sol and kimi-k3.1-pro each caught all 16. Kimi flagged nothing in any clean pass of Unit 8, so for that unit GPT was the strict reviewer.
- **Agents' own runs:** both models on clean and planted copies, arbitration, rechecks, then a strict read. No topic was edited after its last check.
- **Parent's independent pass:** a fresh gpt-6.1-sol pass on a sample of 4 topics (8.6, 9.2, 10.3, 12.4). 10.3 and 12.4: pass with suggestions. 9.2 and 8.6: "fail" only on the documented disagreements below; the parent read both topics and found the scope and physics right.
- **Parent's own checks:**
  - recomputed 8.6 (150.7 N/C; the weak 452 N/C) and 10.3 (4.17 × 10⁻¹¹ F and 3.01 × 10⁻¹¹ F);
  - every Link points to a published topic;
  - no exam statistics in any draft (8.6's published mean scores are not carried).

**Documented disagreements (GPT only; Kimi clean).**
- *Verbatim boundary quotes* (8.4, 8.6, 9.2, 12.3, 12.4): GPT wants the full CED sentence. Each full sentence runs 376-470 characters, over the 360-character Know cap. The drafts quote the scope-bearing words exactly (8.6: "point charges and charge distributions that have spherical, cylindrical, or planar symmetry"; 9.2 lists all four geometries with their location qualifiers) or shorten without changing scope.
- *Equality chains* (8.5, 8.6): GPT wants substitution and evaluation on separate lines. Each stage is visible in the chain; arithmetic and units are right.

## Length
Words 4,272 → 4,635 (+8%). By unit: u8 −9%, u9 +34%, u10 −11%, u12 +61%. Units 8 and 10 shrank because their published fields repeat themselves; Unit 12 grew because it has no Reference entries, so its formulas sit in Know.

## The biggest finding: limits turned into bans, and rules stated without their conditions
- The published text often restates a CED "only expects" calculation limit as a ban on a method (8.1 "stopping at four charges", 8.4 "this integral is not the intended tool") or narrows it (8.1 "point charges" where the CED says "charged objects or systems"). The drafts use the CED's scope.
- Several published rules lack the condition that makes them true. The drafts state it: Ampère's law needs steady currents and symmetry; κ = E₀/E holds at the same free charge; charge concentrates at sharp points on an isolated conductor; V = ∫k dq/r with zero at infinity fails for an infinite wire or cylinder; 8.6's q_enc rule holds only outside a shell.

## Decisions for David
None beyond the usual: approve the drafts as written, or ask for changes. No illustrative numbers were added; every Full-credit answer uses the published numbers or is symbolic.

## Source defects in Production (reported, none edited)
**Wrong statements**
- **8.6 wsu, hp, am, cpl, pb:** "q_enc uses the object's own radius, never the Gaussian surface's variable radius" is right only outside a shell. Inside a uniform volume charge, q_enc = ρπr²l (cylinder) or ρ(4πr³/3) (sphere).
- **8.6 core:** contains exam statistics ("single lowest-scoring real exam setup … mean scores 0.40 and 0.34 … against 0.80") and leaves "point charges" out of the CED scope.
- **10.1 core:** calls charge concentration at sharp points "the same mechanism" as Faraday-cage shielding. Shielding follows from the zero interior field of a closed conducting shell.
- **10.3 strong answer:** "the parallel-plate formula overestimates capacitance for this converging-field geometry" is over-general. The weak answer's "unrolled plates" formula reduces to 2πκε₀L (4.17 × 10⁻¹¹ F here), independent of the radii; the exact 2πκε₀L/ln(R₂/R₁) is smaller only when R₂/R₁ > e. Here R₂/R₁ = 4, so the numbers (3.01 × 10⁻¹¹ F vs 4.17 × 10⁻¹¹ F) are right. The weak answer's wording ("the outer cylinder's curved surface area") does not match its formula (the difference of the two areas).
- **9.3 core:** "if no external/nonconservative work is doing the accounting" is garbled; the condition is that no other force does net work.
- **8.1 strong answer:** "the two forces partially work against combining in a single direction" is misleading for perpendicular forces. Not carried.

**Missing conditions or over-broad**
- 8.1 core, hp, am: "point charges" and "stopping at four charges" (limit read as a ban); 8.1 "four or fewer" boundary over-broadened.
- 8.2 core: "never read off directly"; for a uniform density, Q = σA directly.
- 8.4 core and am: drop "or part of a semicircular arc" from the CED list; am states the limit as a prohibition.
- 8.5 core: "an angle from the plane and an angle from the normal are complementary" needs E on the normal's side.
- 10.1 pb: "always highest" at the sharpest regions needs "isolated conductor".
- 10.3 hp: "earns no credit" over-states the sources; "does not earn the capacitance points" would match.
- 10.4 core and the Reference κ = E₀/E: need "at the same free charge"; for a capacitor kept connected to a battery, E does not change.
- 12.2 strong answer never states the force direction (into the page, with right = +x, up = +y).
- Reference "Potential from a charge distribution (integration)": no note that it fails, with zero at infinity, for the infinite wire or cylinder in the 9.2 list. Duplicate U_E entries for 9.1 (known).

**Exam claims and boilerplate (not carried)**
- Exam-evidence, frequency or ranking claims: 8.1, 8.3 wsu ("the single most common way …"); 8.6 core (mean scores); 9.1 pb ("prevents most …"); 9.1 hp (FRQ scoring); 10.2 wsu; 10.3 core ("single most costly documented error"); 12.2 wsu (2025 scoring notes); 12.4 hp ("the fact pack flags real scoring errors"); 12.4 pb ("catches most …").
- 10.1 strong answer adds a lightning rod, which is in no source.
- All 17 `practice_bridge` fields are habit lines, not links. Every draft has a new Link.
- Unit 10 `am` fields all open with the "First name the quantity, structure, condition …" template.

## NEW items (standard physics, not in the topic's published fields)
Each agent's `CHECKER_RESULTS.md` lists them in full. The main ones:
- Derived tables: 8.1 vector combination (perpendicular, opposite); 8.3 scaling with r; 8.4 surviving field component per geometry; 8.6 Gaussian surface per symmetry; 9.3 sign table from ΔU_E = qΔV; 10.3 concentric-sphere ΔV = kQ(1/R₁ − 1/R₂), coaxial field λ/(2πε₀r); 10.4 "connected (ΔV fixed)" column (Q → κQ₀, U → κU₀).
- Derived results: 10.2 σ ∝ 1/R for connected spheres; 12.2 force direction into the page; 12.3 B = μ₀I/2R at a loop's center; 12.4 B = (μ₀/r)∫₀^r J(r′)r′dr′ for a general J(r) (J = Cr avoided as a released-exam context).
- Standard facts: compass aligns with B; F_B ⊥ v changes direction, not speed; field lines begin and end at charges or at infinity.

## Gateway cost
About $4.67 for the subject: agents $4.58 (u8 1.79, u9 0.82, u10 0.94, u12 1.03) and the parent's sample pass about $0.04.

## Not done
- No signed-in render and no human read.
- No Development or Production apply; that needs a per-subject approval.
- The Production source defects above are reported only.

## Fixes applied (2026-12-16, APPROVAL-0307)
The defects above that sat in the six explainer fields were replaced by the v3 apply. The worked-example and Reference defects still live were fixed in Development and Production; see `scripts/content-seed/physics-source-defect-fixes-2026-12-16/README.md` for the per-row list and what was left unchanged.
