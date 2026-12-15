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
    "ap_physics_2": dict(name="AP Physics 2", discipline="physics", pack="docs/product/AP_PHYSICS_2_CED_FACT_PACK.md"),
    "ap_physics_c_mechanics": dict(name="AP Physics C: Mechanics", discipline="physics", pack="docs/product/AP_PHYSICS_C_MECHANICS_CED_FACT_PACK.md"),
    "ap_physics_c_em": dict(name="AP Physics C: E&M", discipline="physics", pack="docs/product/AP_PHYSICS_C_EM_CED_FACT_PACK.md"),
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
