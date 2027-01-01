"""Per-subject configuration for the Cheat Sheet v3 tools, and the CED excerpt builder.

A unit folder's source_snapshot.json carries "subject" (a subject_key from app.topic_explainers).
Folders made before this file existed (AP Chemistry, 2026-11-21) have no "subject" and default to ap_chemistry.
"""
import pathlib, re

ROOT = pathlib.Path(__file__).resolve().parents[3]

SUBJECTS = {
    "ap_chemistry": dict(name="AP Chemistry", discipline="chemistry", pack="docs/product/AP_CHEMISTRY_CED_FACT_PACK.md"),
    "ap_biology": dict(name="AP Biology", discipline="biology", pack="docs/product/AP_BIOLOGY_CED_FACT_PACK.md",
                       note="Fall 2025 CED, Units 1-8, all assessed. Exam-wide rules (fact pack sections 1, 5 and 6, not in the unit excerpts): a calculator is allowed on both sections and an Equations and Formulas sheet is provided; task verbs matter: 'Identify' needs no justification, while 'Explain', 'Justify' and 'Support a claim' need reasoning that connects evidence to a claim; 'Make a claim', 'Support a claim' and 'Evaluate' are separate verbs; chi-square hypothesis testing (chi-square = sum of (o - e)^2 / e, degrees of freedom = number of categories - 1, compare with the critical value, reject or fail to reject the null hypothesis) is IN scope for AP Biology (science practice 5.C), as are means, rates, ratios, percent change, error bars and confidence intervals; never 'prove' or 'accept' a null hypothesis. Topics that do not exist in this CED and must not appear as topics: Fitness (old 3.7), Changes in Signal Transduction Pathways (old 4.4), Chromosomal Inheritance (old 5.6), Extinction (old 7.11). The unit excerpts mark exclusions as 'beyond exam scope'; they are authoritative: no Gibbs free energy equation (3.3), no Calvin-cycle steps, intermediates or enzyme names beyond ATP synthase (3.4), no memorized glycolysis or Krebs steps or electron-carrier names (3.5), no specific cyclin-CDK pairs or growth factors (4.6), no replication enzymes beyond helicase, topoisomerase, DNA polymerase, ligase and RNA polymerase (6.2), no genetic-code memorization beyond the start codon AUG (6.4), no specific mutation, disorder or technique-detail knowledge (6.7, 6.8), no specific behavioral or physiological mechanisms (8.1). Illustrative numbers in worked examples are allowed when labelled; recompute every calculation. No exam statistics or exam-frequency claims ('heavily tested', 'high-yield', 'lowest-scoring', means, percentages)."),
    "ap_calculus_ab": dict(name="AP Calculus AB", discipline="calculus", pack="docs/product/AP_CALCULUS_AB_BC_CED_FACT_PACK.md",
                           note="AB covers Units 1-8 only; Units 9-10 and Topics 6.11, 6.12, 6.13, 7.5, 7.9 and 8.13 are BC-only. Notation matters: f′ and f″ are different (a lost prime is a defect)."),
    "ap_calculus_bc": dict(name="AP Calculus BC", discipline="calculus", pack="docs/product/AP_CALCULUS_AB_BC_CED_FACT_PACK.md",
                           note="BC covers Units 1-10: every AB topic plus 6.11-6.13, 7.5, 7.9, 8.13 and Units 9-10. Only six convergence tests are assessed (10.8, boxed): nth-term test for divergence, integral, comparison, limit comparison, alternating series and ratio tests; other methods are not assessed. The epsilon-delta definition and indeterminate forms other than 0/0 and ∞/∞ are not assessed. Polar curves use r = f(θ). Notation matters: f′ and f″ are different (a lost prime is a defect)."),
    "ap_precalculus": dict(name="AP Precalculus", discipline="precalculus", pack="docs/product/AP_PRECALCULUS_CED_FACT_PACK.md",
                           note="No calculus: no derivatives, integrals or instantaneous rates; rates are average rates of change (difference quotients), and concavity is described as concave up/down or as average rates increasing/decreasing, never as a 'rate of a rate' (readers do not credit that; it requires calculus). Limit notation for end behavior and asymptotes is CED usage and allowed. Only boxed exclusion (1.1): distinguishing open from closed intervals of increase/decrease is out of scope. Exam-wide FRQ rules (not in the unit excerpts): calculator answers to three decimal places, the first decimal-presentation error in a question is not penalized but later ones are; no-calculator answers exact, with terms combined using rules of exponents and logarithms; domain is all reals where f(x) is real unless stated. CED gives the Pythagorean and sine/cosine sum identities; difference and double-angle forms are derived from them. Inverse trig ranges: arcsin [−π/2, π/2], arccos [0, π], arctan (−π/2, π/2). Polar r = f(θ) uses signed r; conversion θ = arctan(y/x) for x > 0, plus π for x < 0. Unit 4 (parameters, vectors, matrices) is course content not assessed on the AP Exam; the fact pack has no Unit 4 detail, so judge Unit 4 facts on standard precalculus."),
    "ap_statistics": dict(name="AP Statistics", discipline="statistics", pack="docs/product/AP_STATISTICS_2027_CED_FACT_PACK.md",
                          note="2026-27 CED, Units 1-5. Removed from the course (fact pack section 8, not in the unit excerpts): chi-square goodness-of-fit, combining random variables, the geometric distribution, the 'departures from linearity' framing (residual-plot curvature in 5.4 is retained), and inference for slopes (old Unit 9); Statistics topic pages carry no other exclusion statements. Conclusions are scored in context, about the parameter and population, in terms of Ha, in non-definitive language ('convincing evidence', never 'proves' or 'accept H0'). Large-counts checks use p-hat for intervals, p0 for one-sample tests and the pooled p-hat for two-sample tests (all at least 10); chi-square needs every expected count greater than 5. Means use t, proportions use z; two-sample t df comes from technology, not n1 + n2 - 2."),
    "ap_physics_1": dict(name="AP Physics 1", discipline="physics", pack="docs/product/AP_PHYSICS_1_CED_FACT_PACK.md",
                         note="Algebra-based: no calculus or derivative notation. g = 10 m/s² in numeric work (9.8 or 9.81 not penalized). Each unit's CED boundary statements are in the excerpt; quote their scope exactly (for example 1-D only for relative velocity, magnitude-only torque and angular momentum with CW/CCW, quantitative nonuniform acceleration not expected). Kepler's first and second laws are not expected (filed under 2.9; this also bounds 6.6). Unit 7 has no boundary statements. Forces are drawn as whole vectors starting on the object's dot; gravity labels such as F_g or mg, never g alone."),
    "ap_physics_2": dict(name="AP Physics 2", discipline="physics", pack="docs/product/AP_PHYSICS_2_CED_FACT_PACK.md",
        note="Fall 2024 CED, Units 9-15 (continuing AP Physics 1's numbering), 46 topics; algebra-based: no calculus or derivative notation. Fluids is not in this course (moved to AP Physics 1 Unit 8). g = 9.8 m/s² (the reference sheet gives only 9.8; not Physics 1's 10). Defaults unless stated: ideal batteries, wires and meters; ohmic resistors; monatomic ideal gases; V = 0 at infinity; conventional current; κ = 1; small-angle approximation for slits. Each unit's boundary statements are in the excerpt; quote their scope exactly (for example four or fewer charges for force, field, potential energy and potential; parallel-plate capacitors only; RC time behavior qualitative except initial and final states; qvB sin θ quantitative only at 0, 90 and 180 degrees; Doppler qualitative only with no equation; thin films quantitative only at normal incidence; single-electron energy-level diagrams; no neutron emission or electron capture). 15.6 is an inclusion: full 2-D momentum conservation. Sign conventions: ΔU = Q + W with W = −PΔV the work done ON the gas; field direction is the force on a positive test charge; Lenz's law opposes the change in flux. λ is also the decay constant in 15.7. Single slit is a(y_min/L) ≈ mλ for minima, double slit d(y_max/L) ≈ mλ for maxima, with y measured from the central maximum. The CED gives magnification only as |M| and no numeric sign convention for mirrors and lenses. Scoring: derivations start from a fundamental principle; a correct isolated final expression earns the intermediate points; follow-through credit; functional dependence is credited without simplified coefficients; scientific notation must carry through slope calculations; each force is a separate arrow from the dot, labelled as a force, not a pressure. No exam statistics (FRQ means, percentages, question numbers, years) or exam-frequency claims."),
    "ap_physics_c_mechanics": dict(name="AP Physics C: Mechanics", discipline="physics", pack="docs/product/AP_PHYSICS_C_MECHANICS_CED_FACT_PACK.md",
        note="Calculus-based (Fall 2024 CED, Units 1-7, 41 topics): derivative and integral notation (dx/dt, F = -dU/dx, J = ∫F dt, I = ∫r² dm, d²x/dt² = -ω²x) is expected. No Gravitation unit: universal gravitation and the shell theorem are 2.6, orbits 6.6; Kepler's first and second laws are not expected (2.10). Physics 1 limits do NOT apply here: 2-D relative velocity, continuous center of mass, varying tension in a massive string, quantitative banked curves with friction, variable mass (4.2), 2-D collisions with simultaneous equations (only 3-D collisions are qualitative, 4.3), torque and angular momentum as cross-product vectors with right-hand-rule direction (5.3, 6.3), quantitative rolling with slipping (6.5); only rotational-kinematics directions are limited to CW/CCW (5.1, 5.2). Quote each boundary statement's scope exactly (5.4 limits calculus derivations of I to rods, cylindrical shells, disks and coaxial rings; 1.5 limits Mechanics to quantitative 2-D motion). Static friction is at most μs·FN, not equal to it. g ≈ 10 m/s² (9.8 or 9.81 not penalized). Free-body diagrams show whole forces, not components, as arrows from the dot. No exam statistics, means, percentages or question numbers."),
    "ap_physics_c_em": dict(name="AP Physics C: E&M", discipline="physics", pack="docs/product/AP_PHYSICS_C_EM_CED_FACT_PACK.md",
        note="Calculus-based (Effective Fall 2024 CED, Units 8-13): derivative and integral notation (dV/dx, ∫, ∮) is expected. Production publishes only Units 8, 9, 10 and 12. Units 11 (circuits, including series/parallel capacitors and RC) and 13 (induction, inductance, LR/LC) are drafted (2027-01-01) but unpublished: no Link from Units 8, 9, 10 or 12 may point at them; Units 11 and 13 may link to each other and to the published units. 11.1, 11.3, 11.6, 11.7, 11.8, 13.1, 13.3, 13.4, 13.5 and 13.6 have no boundary statements. In drafts ε alone is emf and ε₀ is the vacuum permittivity. Boundary statements are 'only expects ...' scopes; quote them exactly and do not broaden them into bans: 8.1 force calculations for four or fewer interacting charged objects or systems (more charges allowed with high symmetry); 8.4 and 9.2 five calculus geometries (including part of a semicircular arc); 8.6 Gauss's law for point charges and spherical, cylindrical or planar symmetry; 10.3 parallel-plate, concentric spherical and coaxial cylindrical capacitors only; 12.3 three Biot-Savart cases; 12.4 symmetric Ampère's-law cases, and Maxwell's fourth equation with a changing electric field is not expected (but a changing E field generates B). 12.1 and 12.2 have no boundary statements. Readers score equation, substitution and evaluation as separate visible steps, give follow-through credit, do not require vector notation at setup, and require units on final numerical answers. Signs: U and V are signed scalars, fields and forces are vectors, E_x = −dV/dx, ΔU = qΔV, and F_B = q(v × B) is reversed for negative q. No exam statistics, point means, rankings ('lowest-scoring', 'most common'), question numbers or MC weightings."),
}

def subject(snapshot):
    key = snapshot.get("subject", "ap_chemistry")
    if key not in SUBJECTS:
        raise SystemExit(f"unknown subject {key!r}; add it to subjects.py")
    return key, SUBJECTS[key]

def _sections(lines):
    """Yield (level, heading, body_lines) for every markdown heading."""
    cur = None
    for l in lines:
        m = re.match(r"(#{1,6}) (.*)", l)
        if m:
            if cur: yield cur
            cur = (len(m.group(1)), m.group(2), [])
        elif cur:
            cur[2].append(l)
    if cur: yield cur

def _exam_wide(heading):
    """'General exam-wide conventions (apply to every FRQ, not just Units 1-3)', '(apply beyond Units 1-3)': not unit-limited."""
    return bool(re.search(r"exam-wide|not just|beyond|every", heading, re.I))

def _range_covers(heading, unit):
    m = re.search(r"Units? (\d+)\s*[-–]\s*(\d+)", heading)
    return bool(m) and int(m.group(1)) <= unit <= int(m.group(2))

def ced_excerpt(subject_key, unit, cap=16000):
    """CED fact-pack text for one unit: unit sections first, then topic bullets (Chemistry layout),
    then cross-unit scoring conventions and authoring boundaries that cover the unit."""
    text = (ROOT / SUBJECTS[subject_key]["pack"]).read_text()
    lines = text.splitlines()
    unit_re = re.compile(rf"\bUnit {unit}(?!\d)")
    parts, conv = [], []
    for lvl, head, body in _sections(lines):
        if unit_re.search(head) and not head.lower().startswith("units"):
            parts.append(f"## {head}\n" + "\n".join(body).strip())
        elif re.search(r"convention|boundar", head, re.I) and (_exam_wide(head) or not re.search(r"Units? \d", head) or _range_covers(head, unit)):
            conv.append(f"## {head}\n" + "\n".join(body).strip())
    bullets, on = [], False  # Chemistry-style per-topic bullets: "- **3.1 ..."
    for l in lines:
        if re.match(rf"- \*\*{unit}\.\d", l): on = True
        elif re.match(r"- \*\*\d+\.\d", l) or l.startswith("#") or l.startswith("**Documented"): on = False
        if on: bullets.append(l)
    seen = set("\n".join(parts).splitlines())
    bullets = [l for l in bullets if l not in seen]  # Chemistry's unit section already holds most of them
    # Budget order: unit sections, then conventions/boundaries (exam rules), then any remaining topic bullets.
    out = "\n\n".join(parts + conv + (["\n".join(bullets)] if bullets else []))
    return out[:cap] if out else "(no CED excerpt found for this unit)"

if __name__ == "__main__":
    import sys
    s = ced_excerpt(sys.argv[1], int(sys.argv[2]))
    print(len(s)); print(s[:int(sys.argv[3]) if len(sys.argv) > 3 else 3000])
