#!/usr/bin/env python3
"""Builds claims.json and RESULTS.md from live.json plus the hand-written judgements below. python3 -I build.py"""
import json, re, pathlib, collections
D = pathlib.Path(__file__).resolve().parent
T = json.load(open(D / "live.json")); BY = {t["topic"]: t for t in T}
CI, W, HP, AM, PB, PA = "core_idea", "what_students_need_to_understand", "how_this_becomes_points", "answer_move", "practice_bridge", "point_attaining_answer"
# id, severity, topic, [(field, quote)], counterexample, source, replacement
F = [
("A1", "A", "2.4", [(CI, "Zero net force means the forces balance, not that there are none."), (HP, "3. Conclude that the forces are balanced, not absent."), (PA, "- Constant velocity means balanced forces, not no forces.")],
 "A puck glides at constant velocity on frictionless ice (or: the horizontal motion of a projectile, topic 1.5). Horizontal acceleration is zero and there are no horizontal forces at all. Following step 3, the student must name balancing horizontal forces, so adds a forward force to the diagram: the standard 'motion needs a force' mistake, and an extra arrow loses the diagram point. The worked case (a pulled sled) is fine; the general rule drawn from it is not.",
 "CED p. 48, EK 2.4.A.2-3: equilibrium is zero net force; it does not say forces are present.",
 "Core idea: 'Zero net force does not mean there are no forces: any forces present balance. (A puck gliding on frictionless ice has no horizontal force, and needs none.)' Step 3: 'Conclude that any forces along that axis balance; never invent a force to explain constant velocity.' Worked answer, last bullet: 'Constant velocity means zero net force; here the pull and friction balance.'"),
("A2", "A", "3.5", [(CI, "The course gives no treatment of instantaneous power when force or velocity changes with time.")],
 "A motor lifts a 50 kg crate with constant upward acceleration 2 m/s²; find the power when v = 3 m/s. F = 50(10 + 2) = 600 N is constant, v is changing, and P = Fv = 1800 W. This is ordinary course material, but the card tells the student it is not covered. Power growing linearly with time under a constant net force is the same case. It also sits badly with step 3 of the same topic ('Newton's second law if needed').",
 "CED p. 73, EK 3.5.A.4 limits the equation to a constant force; it sets no limit on velocity, and 3.5 has no boundary statement. The wording comes from our fact pack (docs/product/AP_PHYSICS_1_CED_FACT_PACK.md, section 3.5, 'no treatment given ... under a time-varying force/velocity'), which should be corrected too.",
 "'The CED gives P = F∥v for a constant force; v may be changing, so use its value at that instant.'"),
("B1", "B", "2.5", [(CI, "The net external force on the chosen object or system equals its mass times its acceleration, axis by axis."), (HP, "3. Set each sum equal to the mass of that same object or system times its acceleration.")],
 "Atwood machine, 3 kg and 1 kg, g = 10 m/s². Each block accelerates at 5 m/s², but in opposite directions. Total mass × shared acceleration = 20 N, while the real net external force on the two blocks is 40 N − 2(15 N) = 10 N, because the center of mass accelerates at only 2.5 m/s². A cart on a table joined to a hanging block fails 'axis by axis' in the same way. The card never says whose acceleration it is for a system.",
 "CED p. 49, EK 2.5.A.2: the law is for the acceleration of the system's center of mass.",
 "Core idea: 'The net external force on the chosen object or system equals its mass times the acceleration of its center of mass, axis by axis.' Table footer, add: 'The two-block equation uses the shared acceleration only when both blocks accelerate in the same direction; over a pulley, write one equation per block.'"),
("B2", "B", "5.5", [(CI, "Rotational equilibrium: Στ = 0 about the axis, so ω is constant (an object that is not rotating stays not rotating).")],
 "A student spinning on a low-friction stool pulls two masses inward: net external torque is zero, yet ω increases. This is the worked example of topic 6.4, one unit later. 'Rigid' appears nowhere on the 5.5 core cards or table; table rows 1 and 3 carry the same gap.",
 "CED p. 99, EK 5.5.A.1.iii says constant ω 'only if' net torque is zero (a one-way statement); the card turns it round. EK 5.5.A.2 does say rigid system.",
 "'Rotational equilibrium: Στ = 0 about the axis, so the ω of a rigid object is constant (...).' Also 'Unbalanced torques mean a rigid object's ω must be changing.'"),
("B3", "B", "5.5", [(HP, "3. Write ΣF = 0 on a separate line only if translational equilibrium is also asked.")],
 "A uniform beam is held at rest by a hinge and a cable; the question asks for the cable tension and the force from the hinge. Torques about the hinge give the tension, but the hinge force needs ΣF = 0. The question does not 'ask' for translational equilibrium; the beam simply is in it. The step tells the student not to write the equation that earns the point. A ladder problem fails the same way.",
 "Physics; CED p. 99, EK 5.5.A.1 treats the two equilibria as separate conditions, not as something to use only on request.",
 "'3. If the object is also in translational equilibrium, ΣF = 0 is a separate equation; use it for forces the torque sum leaves out, such as the force at the axis.'"),
("B4", "B", "6.2", [(PB, "In the energy equations of 6.1 and 6.5, τΔθ is the work term through which a torque adds energy to, or removes it from, a rotating system."), (W, "| τ in the same sense as Δθ | W > 0: energy into the system |")],
 "A cylinder rolls without slipping down a fixed ramp (topic 6.5's own case). Static friction's torque about the center is in the same sense as the rotation, so the Link tells the student to add τΔθ to the energy equation. For a solid cylinder f = (mg sin θ)/3, so τΔθ = mgh/3 and the student gets K = (4/3)mgh instead of mgh. Static friction moves energy from translation to rotation; it adds none in total.",
 "CED p. 114, EK 6.5.B.2 (friction dissipates no energy in ideal rolling); CED p. 108, EK 6.2.A. The statement is right for rotation about a fixed axis.",
 "Link: 'For rotation about a fixed axis, τΔθ is the work term in the energy equation: it adds energy to, or removes it from, the rotating system. In rolling without slipping (6.5), static friction adds no net energy, so leave its τΔθ out.' Table situation: 'τ in the same sense as Δθ, fixed axis'."),
("B5", "B", "7.1", [(W, "| Spring-object | spring force opposite Δx, magnitude ∝ Δx |")],
 "A block hangs from a vertical spring and oscillates. Just above equilibrium the spring is still stretched, so the spring force points up, the same way as the displacement; and at equilibrium the spring force is mg, not zero. The core card defines Δx as displacement from equilibrium, so the row is wrong here: it is the net force (spring plus gravity) that is opposite and proportional to Δx. The card never says 'horizontal' (the worked cart is horizontal, which is fine).",
 "CED p. 124, EK 7.1.A.2: equilibrium is where the net force is zero. The CED's own sample questions include a mass hanging on an ideal spring (PDF p. 190, question 12).",
 "'| Spring-object | net force opposite Δx, magnitude k·Δx (the spring force alone if horizontal; spring and gravity together if hanging) |'"),
("B6", "B", "1.5", [(HP, "2. Solve the vertical axis for the time and the horizontal axis for the distance, sharing t.")],
 "A ball leaves a 20 m ledge horizontally at 10 m/s toward a wall 5 m away; how high does it hit? The vertical axis has two unknowns. The horizontal axis gives t = 0.5 s, and then the vertical axis gives 20 − 1.25 = 18.75 m. The table on the same topic hedges ('Usually gives'); the step a student follows does not.",
 "Physics; CED p. 34, EK 1.5.B (each component is analyzed separately, no fixed order).",
 "'2. Find t from whichever axis has enough information (often the vertical), then use the same t on the other axis.'"),
("B7", "B", "8.4", [(CI, "A pressure difference makes a fluid flow")],
 "Water at rest in a tank or a full vertical pipe: pressure at the bottom is higher by ρgh (topic 8.2), and nothing flows, because the pressure difference balances the weight. A student using the rule would predict upward flow.",
 "The card repeats the CED's own sentence (p. 137, EK 8.4.A.1), so it matches the source but is broader than the physics. Lowest priority of the B findings.",
 "'Along a level pipe, a pressure difference makes a fluid flow (in a fluid at rest, the extra pressure at depth just supports the weight above).'"),
]
C = [
("1.2", CI, None, AM, "unless the car moves at constant velocity throughout, it can differ from 5 m/s", "For constant acceleration the average does equal the velocity at the middle instant, t = 3 s. Literally true ('can differ'), but it marks down a 'midpoint' answer without saying when midpoint works. Optional: add 'or has constant acceleration, which makes the mid-time value equal the average'."),
("1.5", None, None, PB, "with the same sine and cosine", "The roles swap: launch uses cos θ along x, an incline uses sin θ along the ramp. Optional: 'with sine and cosine again (now sin θ goes with the along-ramp part)'."),
("6.1", None, None, HP, "with I about the correct axis", "For a rod swinging on a fixed pivot, ½Iω² about the pivot is already the total; adding ½mv_cm² counts twice. The core card does say 'about the center of mass'. Optional: add a fixed-pivot row."),
("6.5", None, None, W, "| Friction | Static; dissipates no energy (ideal case) | Kinetic; dissipates energy |", "On level ground at constant speed the static friction is zero. Optional: 'Static (can be zero)'."),
("7.3", None, None, AM, "The larger-amplitude motion has greater total energy and can have greater maximum speed", "Too weak rather than too strong: for the same spring and object it must have greater maximum speed. Optional: 'has'."),
]
REJ = [
("2.2 single dot loses lever arms", "Topic 2.2 is the translational free-body diagram and the CED requires arrows from the dot; 5.3 step 1 marks where each force acts."),
("2.6 gravity toward centers of mass fails for odd shapes", "The CED states it this way; non-spherical bodies are not used."),
("3.4 ramp inside a moving elevator", "Contrived; a ramp is at rest unless stated."),
("4.4 spring-loaded 'superelastic' collision", "The CED defines inelastic as kinetic energy decreasing; energy release is 4.1's explosion model."),
("4.4 clay sticks to a free disk and it spins", "The CED defines perfectly inelastic as sticking and moving together; an unpivoted spin after impact is beyond the topic."),
("5.2 speeds are equal when ω = 0", "Trivial; the disk is stated to rotate."),
("5.5 torque about an arbitrary point for a falling rod (three flags)", "The cards use a physical axis or pivot; free bodies about arbitrary points are not in this course."),
("5.6 pivot fixed to an accelerating elevator", "Outside the course (non-inertial pivot)."),
("5.6 movable pulley with a fixed rope end", "Outside the usual fixed-axle pulley; the row says 'e.g.' and names a constraint."),
("6.3 spinning puck", "The card says 'object', meaning the point-object model; spin plus orbital is not combined here."),
("6.4 platform with zero angular momentum", "Trivial; the lead-in is about changing ω."),
("6.5 rolling on a moving conveyor", "The surface is at rest unless stated; not a course case."),
("7.1 pendulum has nonzero net force at its lowest point", "True physics, but the card uses the CED definition word for word (p. 124), and the table already gives the pendulum a restoring torque."),
("7.3 graph starting at x = A/2", "The CED gives only the cosine and sine forms; no phase constant."),
("7.4 E = ½kA² with other zeros of potential energy", "CED equation (7.4); holds for a hanging spring when U is measured from equilibrium."),
("8.2 pressurized sealed tank", "CED equation for gauge pressure; the table says 'the fluid column's part only'."),
("8.4 pump between the two Bernoulli points", "Step 1 already says to check the assumptions; pumps are not in the course."),
]
# condition each claim needs and where the card gives it (claims whose condition was checked explicitly and is met)
COND = [
("1.2", "very close to the average", "very small interval", "stated"), ("1.3", "hold only for constant acceleration", "constant acceleration", "stated"), ("1.3", "distance = vt", "constant speed", "stated"),
("1.4", "acceleration is the same", "inertial frames", "stated"), ("1.4", "Sum of the two speeds", "one line", "stated"), ("1.5", "zero at the peak", "vertical component only", "stated by column"), ("1.5", "same launch and landing height", "level ground", "stated"), ("1.5", "v_y0 = v₀ sin θ", "angle from horizontal", "stated"),
("2.1", "Plain average", "equal masses", "stated"), ("2.1", "On a line of symmetry", "mass symmetric, not only shape", "set by 'mass arrangement'"), ("2.2", "one axis along the acceleration", "nonzero acceleration", "set by topic"), ("2.3", "Cancels; drops out", "both objects inside the system", "stated"),
("2.4", "velocity stays constant", "inertial frame", "stated"), ("2.5", "shared acceleration links", "moving together", "stated in lead-in"), ("2.6", "more M at the same r", "same r", "stated"), ("2.6", "g = 10 N/kg", "near Earth's surface", "stated"), ("2.6", "can differ from mg", "accelerating system", "stated"),
("2.7", "μₛ is typically greater", "typical, not always", "hedged"), ("2.7", "takes whatever value prevents slipping", "below the maximum", "stated"), ("2.7", "opposite the relative motion", "relative, not absolute, motion", "stated"), ("2.8", "Points left", "horizontal ideal spring, no other force", "stated in lead-in"), ("2.9", "Gravity alone", "minimum speed at the top", "stated"), ("2.9", "A component of the normal force", "no friction needed", "stated"), ("2.9", "both downward", "inside the track", "stated"),
("3.1", "K × 4", "same mass", "set by row"), ("3.2", "W = F∥d", "constant force", "stated"), ("3.2", "−Fd (kinetic friction", "surface at rest", "stated"), ("3.2", "zero (normal force", "level floor", "stated"), ("3.3", "approximately mgΔy", "near the surface", "stated"), ("3.3", "−Gm₁m₂/r", "spherical masses", "stated"), ("3.3", "compression and stretch both", "ideal spring", "set by topic"), ("3.4", "K + U constant", "no external work, no nonconservative force inside", "stated"), ("3.5", "P = F∥v = Fv", "constant force", "stated"), ("3.5", "average power = mgΔy/Δt", "constant speed", "stated"),
("4.1", "much larger than the net external force", "collision model", "stated"), ("4.2", "J = FΔt", "average net force", "stated"), ("4.2", "mΔv/Δt", "constant mass", "stated"), ("4.3", "center-of-mass velocity", "zero net external force", "stated"), ("4.3", "total constant", "negligible external impulse", "stated"), ("4.4", "same in elastic and inelastic", "isolated collision", "stated"), ("4.4", "only if the collision is elastic", "elastic", "stated"),
("5.1", "ω = ω₀ + αt", "constant α", "stated"), ("5.2", "Δs = rΔθ", "radians", "stated"), ("5.2", "shares the same ω", "rigid", "stated"), ("5.3", "exerts zero torque", "line of action through the axis", "stated"), ("5.4", "I is smallest", "parallel axes", "stated"), ("5.4", "Hoop is larger", "same mass, radius and axis", "stated"), ("5.6", "larger net torque", "same I", "stated"), ("5.6", "α = Στ/I, with", "same axis, rigid", "stated"), ("5.6", "a_T = rα", "no slipping", "stated"),
("6.1", "½mv_cm² (center of mass)", "I about the center of mass", "stated"), ("6.2", "W = τΔθ", "constant torque", "stated"), ("6.3", "τ_netΔt = ΔL", "constant net torque", "stated"), ("6.3", "perpendicular distance from P", "straight-line motion", "stated"), ("6.4", "total L constant", "zero net external torque", "stated"), ("6.4", "I₀ω₀ = Iω", "one shared ω", "stated"), ("6.5", "v_cm = rω", "no slipping", "stated"), ("6.5", "dissipates no energy", "ideal case", "stated"), ("6.6", "the central object's motion is negligible", "negligible satellite mass", "stated"), ("6.6", "v_esc", "total mechanical energy zero", "stated"), ("6.6", "| U_g, K and speed |", "circular orbit", "stated"),
("7.1", "restoring torque", "small angle", "stated"), ("7.2", "Tₚ = 2π√(ℓ/g)", "small angle, simple pendulum", "stated"), ("7.2", "1/√k", "other variables fixed", "stated"), ("7.3", "Changing the amplitude", "SHM", "set by topic"), ("7.4", "stays constant", "ideal oscillator", "stated"), ("7.4", "horizontal spring-object", "horizontal", "stated"), ("7.4", "E ∝ A²", "same spring", "stated in question"),
("8.1", "the same for any sample size", "uniform material", "stated"), ("8.2", "P₀ + ρgh", "fluid at rest", "stated"), ("8.2", "rises linearly", "incompressible", "stated"), ("8.2", "F⊥ = PA", "uniform pressure over the surface", "stated"), ("8.3", "F_b equals mg only if", "at rest with a string", "stated"), ("8.4", "v = √(2gΔy)", "equal pressures, negligible surface speed", "stated"), ("8.4", "faster means lower pressure", "equal heights", "stated"), ("8.4", "Horizontal, so", "horizontal pipe", "stated"),
]
EXCL = re.compile(r"Not tested|Not required|Not expected|not expected|only expects|expects the diagram|expected only|qualitative(ly)? only|only qualitatively|limited to|Scope:|course never uses|no treatment|CW or CCW about a given axis only|provided on the exam|is not penalized|never a dot product")
def units(t):
    for k in (CI, W, HP, "common_point_loss", AM, PB, PA):
        v = t[k]
        if k == "common_point_loss":
            m = re.search(r"It (breaks|skips) .*", v, re.S); v = m.group(0) if m else v
        rows = v.split("\n")
        for i, l in enumerate(rows):
            l = l.strip()
            if not l: continue
            if l.startswith("|"):
                prev = rows[i - 1].strip() if i else ""
                if not prev.startswith("|"): continue  # header row
                yield k, "table row", l
            elif k in (HP,): yield k, "procedure step", l
            elif k in (AM, PA, "common_point_loss"): yield k, "worked-case statement", l
            elif k == PB: yield k, "link", l
            elif re.search(r":$", l): yield k, "lead-in", l
            else: yield k, "rule", l
out, cnt = [], collections.OrderedDict(); used = set()
for t in T:
    n = 0
    for k, kind, txt in units(t):
        if EXCL.search(txt): kind = "exclusion or scope"
        fid = [f[0] for f in F if f[2] == t["topic"] and any(q in txt and fk == k for fk, q in f[3])]
        cf = [c for c in C if c[0] == t["topic"] and c[3] == k and c[4] in txt]
        conds = []
        for i, (tp, sub, cond, st) in enumerate(COND):
            if tp == t["topic"] and sub in txt: conds.append({"condition": cond, "on_card": st}); used.add(i)
        n += 1
        out.append({"id": f"{t['topic']}-{n:02d}", "topic": t["topic"], "field": k, "kind": kind, "claim": txt, "conditions_checked": conds, "verdict": ("finding " + "+".join(fid)) if fid else ("wording note C" if cf else "holds")})
    cnt[t["topic"]] = n
for i, c in enumerate(COND):
    if i not in used: print("UNMATCHED COND", c)
for f in F:
    for k, q in f[3]: assert q in BY[f[2]][k], (f[0], q)
for c in C: assert c[4] in BY[c[0]][c[3]], c
assert {x for o in out if o["verdict"].startswith("finding") for x in o["verdict"][8:].split("+")} == {f[0] for f in F}
json.dump(out, open(D / "claims.json", "w"), ensure_ascii=False, indent=1)
kinds = collections.Counter(o["kind"] for o in out)
ncond = sum(1 for o in out if o["conditions_checked"])
cost = sum(float(json.load(open(p)).get("market_cost") or 0) for p in D.glob("gpt_out/usage_*.json"))
gf = sum(len(t["findings"]) for p in D.glob("gpt_out/batch_*.json") for t in json.load(open(p))["topics"])
esc = lambda s: s.replace("|", "\\|")
md = [f"""# AP Physics 1 cheat sheets: overclaim check (2027-01-02)

Report only; nothing was changed. Text checked: live.json, 43 topics, every text field.

**Result: {len(out)} claim units examined; {sum(f[1]=='A' for f in F)} A, {sum(f[1]=='B' for f in F)} B, {len(C)} C.** All exclusions match the CED boundary statements except the 3.5 line (A2).

## Method
1. A script (build.py) split the live text into claim units: each core-idea bullet, table row, procedure step, Link, and worked-case line ({', '.join(f'{v} {k}' for k, v in kinds.items())}). A unit can hold more than one claim. Deliberately wrong student quotes and question stems were left out.
2. Claude read every unit in full and looked for a counterexample that could appear in an AP Physics 1 problem, then checked whether the needed condition is on the card or set by the topic. claims.json names the condition explicitly for {ncond} units; the rest carry only the verdict.
3. Every scope line was compared with the CED boundary statements (pdftotext copy, kept outside the repo).
4. openai/gpt-6.1-sol got the cards and the one question (gpt_pass.py), without being shown any finding. It raised {gf} flags; each was arbitrated by Claude. Raw output: gpt_out/. Cost ${cost:.2f}.

Severity: A = false as written in a case students meet; B = needs an unstated condition a student could get wrong; C = wording.

## Claim units per topic
""" + ", ".join(f"{k}: {v}" for k, v in cnt.items()) + "\n\n## Findings A and B\n\n| ID | Topic | Field and exact quote | Counterexample | Source | Suggested replacement |\n|---|---|---|---|---|---|"]
for f in F:
    md.append(f"| {f[0]} | {f[2]} | " + "<br>".join(f"{k}: \"{esc(q)}\"" for k, q in f[3]) + f" | {esc(f[4])} | {esc(f[5])} | {esc(f[6])} |")
md.append("\n## C: wording only\n\n| Topic | Field and quote | Note |\n|---|---|---|")
for c in C: md.append(f"| {c[0]} | {c[3]}: \"{esc(c[4])}\" | {esc(c[5])} |")
md.append("\n## GPT flags rejected\n\n| Flag | Why |\n|---|---|")
for a, b in REJ: md.append(f"| {a} | {b} |")
md.append("""
GPT also found A1, A2, B1, B2, B3, B4 (the table row; the Link is Claude's addition), B5, B6 and B7. Claude had noted A1, A2, B2, B3, B6 and B7 before reading GPT's output; B1, B4 and B5 were accepted from GPT after checking.

## Not checked
- Arithmetic, style and overlap between cards (not this check's question).
- reference_and_hooks.json: read only for context (it covers topics 1.1 to 3.5); not in scope.
- Whether the same wording appears in other places (coaching text, questions, the fact pack apart from section 3.5).
- No planted-error control was run, so this check's own miss rate is unknown.
""")
(D / "RESULTS.md").write_text("\n".join(md))
print(len(out), kinds, ncond, round(cost, 4), gf, len(REJ)); print(cnt)
