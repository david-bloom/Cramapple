#!/usr/bin/env python3
"""Builds fixes.json from the live copy. Each edit is an exact replacement (must occur once) or a full-field value ("*")."""
import json, pathlib
H = pathlib.Path(__file__).resolve().parent
LIVE = H.parent / "cheat-sheet-narrow-checks-2027-01-02" / "live"
C, W, S, WK, AM, Q, WA, PA, PB = ("core_idea", "what_students_need_to_understand", "how_this_becomes_points", "common_point_loss", "answer_move",
    "mini_example_question", "weak_answer", "point_attaining_answer", "practice_bridge")
E = []
def e(subj, t, k, old, new): E.append((subj, t, k, old, new))
p = "ap_precalculus"
e(p,"1.3",C,'- Not credited: describing a rate of change of a rate of change ("increasing at an increasing rate"); that language requires calculus.',
  '- "The function is increasing at an increasing rate" is fine: it means increasing and concave up.\n- Not credited: saying its rate of change is increasing at an increasing rate. That needs calculus.')
e(p,"1.3",S,"3. State the result in that vocabulary, never as a rate of a rate.","3. State the result for the function; do not say how fast its rate of change is itself changing.")
e(p,"1.3",WK,"a rate of a rate is calculus language and does not earn the point.","concave up shows that the rate of change is increasing, not that it increases faster and faster. That claim needs calculus.")
e(p,"1.3",AM,"its average rates of change increase over consecutive equal-length intervals.","its average rates of change increase over consecutive equal-length intervals. They rise by a steady 2, so they do not increase at an increasing rate.")
e(p,"1.3",PA,"*","- This phrasing does not earn credit.\n- Concave up shows that the rate of change is increasing. Saying that the rate of change increases at an increasing rate is a further claim, and it needs calculus.\n- Correct: the section is concave up, or the average rates of change increase over consecutive equal-length intervals. If the function is also rising, \"the function is increasing at an increasing rate\" is correct too.")
e(p,"2.14",C,"*","- Increasing data, equal input steps: increases that shrink (a fast rise that slows) point to a logarithmic model; outputs multiplied by a constant ratio mean exponential growth.\n- Growing increases alone do not prove exponential: a quadratic's can too.\n- “Increasing quickly” does not separate the families.\n- Read outputs in the context's units and domain.")
e(p,"2.14",S,"*","1. Over equal input steps, compute the successive increases and the ratios of consecutive outputs.\n2. Name the pattern as the reason: a constant ratio means exponential growth; shrinking increases point to a logarithmic model. Growing increases alone prove neither.")
e(p,"2.14",WK,"no increases are computed,","no increases or ratios are computed,")
e(p,"2.14",AM,"*","Full credit: (1) Over equal time steps, the increases are 90, 900 and 9000, and each output is 10 times the last. (2) The constant ratio of 10 means exponential growth. It is not logarithmic: the increases grow, and an increasing model y = a + b ln x has increases that shrink.")
e(p,"2.14",PA,"*","1. Over equal time steps, each output is 10 times the last: 100/10 = 1000/100 = 10000/1000 = 10. A constant ratio means the data is exponential.\n2. The increases are 90, 900 and 9000. They grow, but an increasing model y = a + b ln x has increases that shrink over equal steps.\n3. 'Increasing quickly' alone doesn't distinguish the two families, since both can increase quickly in the short term.")
e(p,"3.13",Q,"*","A student converts the point (-3,3) to polar coordinates and reports θ = arctan(3/-3) = arctan(-1) = -π/4. Is the angle correct? Explain, and give polar coordinates for the point with r > 0.")
e(p,"3.13",PA,"*","1. r = √((-3)² + 3²) = √18 = 3√2.\n2. arctan(3/(-3)) = -π/4, but x = -3 is negative, so the reported angle is wrong: add π to get θ = -π/4 + π = 3π/4.\n3. Check: with r positive, 3π/4 points into the second quadrant, where (-3, 3) lies; -π/4 points the opposite way. Polar coordinates: (3√2, 3π/4).")
e(p,"4.2",Q,"*","A drone has x(t) in meters east and y(t) in meters north of its launch point, t seconds after launch. What does (x(5),y(5)) represent?")
e(p,"4.2",AM,"*","Full credit: (1) t is seconds since launch. (2) Both coordinates use t = 5: (x(5), y(5)). (3) It is the drone's position 5 seconds after launch: x(5) meters east and y(5) meters north of its launch point.")
e(p,"4.2",PA,"*","It gives the drone's position 5 seconds after launch: x(5) meters east and y(5) meters north of its launch point.")
e(p,"4.7",Q,"*","How can you check whether x=3cos(t), y=3sin(t), for 0 ≤ t ≤ 2π, parametrizes the whole circle x^2+y^2=9?")
e(p,"4.7",AM,"(2) Taking 0 ≤ t ≤ 2π traces the whole circle once.","(2) As t goes from 0 to 2π, the point makes one full turn, so the whole circle is traced once.")
e(p,"4.7",PA,"2. So every generated point satisfies the circle equation.","2. So every generated point lies on the circle.\n3. As t goes from 0 to 2π, the point makes one full turn, so the whole circle is traced once.")
b = "ap_biology"
sand = "on light sand, dark mice stand out, are caught more often and leave fewer offspring, so the allele becomes less common there."
for k in (AM, PA): e(b,"7.2",k,"on light sand the same allele lowers fitness and tends to stay rare.", sand)
e(b,"1.4",AM,"*","Full credit: (1) Starch and cellulose are both polysaccharides built from glucose. (2) The glucose monomers are joined and arranged differently. Enzymes that digest starch cannot break cellulose's bonds, and cellulose's straight chains pack side by side into strong fibers. (3) So starch is readily broken down to glucose for energy, while cellulose resists breakdown and stiffens the plant cell wall.")
e(b,"1.4",PA,"*","1. Both are polysaccharides built from glucose, but the monomers are joined and arranged differently.\n2. Starch: common digestive enzymes can break its bonds, so it is readily broken down to release glucose for energy.\n3. Cellulose: the enzymes that digest starch cannot break its bonds, and its straight chains pack side by side into strong fibers, so it resists breakdown and stiffens the plant cell wall.\n\nThe exam does not require naming the specific bond geometry, only how organization determines function.")
e(b,"1.7",AM,"(1) Tertiary structure of one chain is disrupted; primary is unaffected (no peptide bonds broke); secondary may be disrupted if hydrogen-bonded regions are pulled apart. (2) Disulfide bridges are R-group interactions holding that chain's 3D shape.","(1) Tertiary structure of one chain is disrupted. Primary is intact, secondary is not directly disrupted, and the quaternary association remains. (2) Disulfide bridges are R-group interactions holding that chain's 3D shape; no peptide bonds broke, and backbone hydrogen bonds hold secondary structure.")
e(b,"1.7",PA,"*","1. Tertiary structure of one chain is disrupted: disulfide bridges are R-group interactions that hold its 3D shape.\n2. Primary structure is intact, because no peptide bonds were broken. Secondary structure is not directly disrupted, because backbone hydrogen bonds hold it, not disulfide bridges.\n3. The quaternary association remains, because the two chains stay together. The complex still loses function, because one chain has the wrong shape.")
for k in (AM, PA):
    e(b,"7.1",k,"Alleles for deep beaks become more common in later generations; if","Alleles for deep beaks become more common, so average beak depth increases over generations; if")
    e(b,"7.1",k,"remain, so birds compete for scarce food.","remain, so food is scarce for birds that cannot crack them.")
    e(b,"8.5",k,"Predation was + for birds and − for caterpillars; without it, more caterpillars survive and their population grows, so the shrubs lose more leaves.",
      "Predation fed the birds, supporting their population, and held the caterpillar population down. Herbivory feeds the caterpillars and can limit shrub growth and reproduction. Without the birds, more caterpillars survive and their population grows, so the shrubs lose more leaves.")
e(b,"2.3",WK,"It skips step 1: it never says which regions are polar or nonpolar, so it cannot predict orientation.","It skips steps 2 and 3: it never says that the nonpolar middle sits among the tails and the ends face water, or why.")
e(b,"2.3",PA,"*","1. The middle stretch is nonpolar, so it is hydrophobic; the ends are polar or charged, so they are hydrophilic.\n2. The middle spans the hydrophobic interior of the bilayer, among the fatty-acid tails. The ends face the watery cytoplasm and the extracellular fluid.\n3. The middle is stabilized by hydrophobic interactions with the tails, and the ends by contact with water.")
e(b,"2.4",PA,"*","1. CO2 is small and nonpolar, while glucose is large and polar.\n2. CO2 dissolves through the hydrophobic fatty-acid tails and diffuses across, so it needs no protein.\n3. Glucose is repelled by the hydrophobic interior and cannot pass the tails alone, so it needs a specific transport protein.")
e(b,"4.2",PA,"*","1. The steroid hormone is lipid-soluble, so it diffuses across the phospholipid bilayer. Its receptor can be inside the cell, in the cytoplasm or nucleus, and the hormone-receptor complex directly affects gene expression.\n2. The peptide hormone is hydrophilic and cannot cross the membrane, so its receptor (here a GPCR) must be on the cell surface.\n3. The GPCR triggers an intracellular cascade, often with a second messenger like cAMP, without the hormone itself entering.")
w61 = "T is 30%, so G and C are 30% each too. DNA is copied accurately because it stores genetic information."
e(b,"6.1",WK,"*",f"Weak: “{w61}” It breaks step 2: G + C must be 40%, so each is 20%. It also skips step 3: it never says that each strand is a template for the other.")
e(b,"6.1",WA,"*",w61)
w62 = "The new strand is ATGCCT, and without ligase replication stops."
e(b,"6.2",WK,"*",f"Weak: “{w62}” It breaks step 2: the 5′ and 3′ ends are not labeled. It also breaks step 3: lagging-strand fragments are still made, but they stay unjoined.")
e(b,"6.2",WA,"*",w62)
w83 = "dN/dt is 50 per day at N = 500, so it is still 50 per day at N = 1,000."
e(b,"8.3",WK,"*",f"Weak: “{w83}” It breaks step 3: in exponential growth the per capita rate (0.1 per day) stays constant, so dN/dt doubles to 100 per day when N doubles.")
e(b,"8.3",WA,"*",w83)
e(b,"2.1",PA,"the ER folds the growing polypeptide into the ER lumen.","the growing polypeptide enters the ER lumen, where it folds.")
e(b,"3.1",PA,"*","1. Sucrase's active site is complementary in shape and charge distribution to sucrose. Lactose has a different shape and charge arrangement.\n2. Sucrose binds and forms an enzyme-substrate complex. Lactose cannot bind, so no complex forms.\n3. Binding lowers the activation energy for breaking down sucrose, so that reaction is catalyzed; lactose's is not.")
for k in (AM, PA): e(b,"3.5",k,"so glycolysis keeps producing its smaller amount of ATP.","so glycolysis keeps making its small amount of ATP. Total ATP output falls sharply, because reduced electron flow cannot maintain the proton gradient that drives ATP synthase.")
e(b,"8.6",S,"2. Explain the mechanism: how more or less diversity changes the response to the change.","2. Explain the mechanism: why the change raised or lowered diversity.")
names = "the full names of electron-transport-chain carriers"
e(b,"3.5",C,"*","- Respiration and fermentation make ATP from organic molecules in all life forms.\n- O₂ is the terminal electron acceptor in aerobic respiration (anaerobic prokaryotes use others).\n- Not tested: "+names+"; specific steps, intermediates and enzyme names (ATP synthase is required). Know NADH and FADH₂.")
e(b,"3.4",C,"*","- CO₂ + H₂O + light → carbohydrates + O₂.\n- First evolved in prokaryotes; evidence supports that cyanobacteria oxygenated Earth's atmosphere.\n- Light reactions (thylakoids) yield ATP and NADPH; the Calvin cycle (stroma) uses them.\n- Not tested: Calvin-cycle steps; molecule structures; enzymes other than ATP synthase; carriers' full names.")
e(b,"2.1",C,"specific Golgi roles in lysosome, peroxisome or secretory-vesicle enzyme synthesis.","the Golgi's role in making specific phospholipids or packaging specific enzymes.")
e(b,"8.6",C,"Less diverse ecosystems are less resilient to change.","Less diverse ecosystems are often less resilient to change.")
e(b,"8.4","title","*","Effect of Density on Populations")
m = "ap_physics_c_mechanics"
e(m,"5.5",C,"- Rotational equilibrium: Στ = 0, so ω is constant (possibly zero); unbalanced torques mean ω is changing.","- Rotational equilibrium: Στ = 0, so a rigid body's ω is constant (possibly zero); unbalanced torques on a rigid body mean its ω is changing.")
e("ap_physics_c_em","10.1",C,"- Tested in words; no formula is given.","- No formula is given.")
f = "ap_physics_1"
e(f,"2.4",C,"- Zero net force means the forces balance, not that there are none.","- Zero net force does not mean no forces: any forces present balance. It does not require forces either: a puck gliding on frictionless ice has no horizontal force.")
e(f,"2.4",S,"and name the forces that balance.\n3. Conclude that the forces are balanced, not absent.","and name any forces that balance.\n3. Conclude that the net force along that axis is zero; never invent a force to explain constant velocity.")
e(f,"2.4",WK,"It breaks steps 2 and 3: the pull and friction disappear instead of balancing.","It breaks step 2: the sled is being pulled, so friction must balance the pull. Zero net force is not the same as no forces.")
e(f,"2.4",AM,"(3) The forces are balanced, not absent, so the velocity stays constant.","(3) The net force is zero, so the velocity stays constant; no extra forward force is needed.")
e(f,"2.4",PA,"*","- The net horizontal force is zero.\n- The sled is being pulled, so the pull's horizontal part is balanced by friction.\n- Constant velocity means zero net force; it does not mean that there are no forces.")
e(f,"3.5",C,"- The course gives no treatment of instantaneous power when force or velocity changes with time.","- If v is changing, P = F∥v gives the power at one instant: use the value of v at that instant.")
e(f,"2.5",C,"equals its mass times its acceleration, axis by axis.","equals its mass times the acceleration of its center of mass, axis by axis.")
e(f,"2.5",W,"*","Connected blocks A and B, same acceleration in the same direction: two valid equations, never a mix:\n\n| Equation for | Forces in it | Mass |\n| Block A alone | Only forces on A | m(A) |\n| A and B together | Only external forces | m(A) + m(B) |\n\nOver a pulley, the blocks accelerate in different directions: write one equation per block.")
e(f,"5.5",C,"*","- Rotational equilibrium: Στ = 0 about the axis, so a rigid object's ω is constant (if it is not rotating, it stays that way).\n- Unbalanced torques on a rigid object mean its ω is changing.\n- Rotational and translational equilibrium are separate conditions: either can hold without the other.")
e(f,"5.5",S,"3. Write ΣF = 0 on a separate line only if translational equilibrium is also asked.","3. If the object is also in translational equilibrium, write ΣF = 0 separately; use it for forces the torque sum leaves out, such as the force at the axis.")
e(f,"6.2",W,"*","Read the axes and the sense of rotation before using a number:\n\n| Situation | What it gives |\n| Area under τ vs angular position | Work (energy transfer) |\n| Area under τ vs time | Angular impulse, not work |\n| Fixed axis, τ in the same sense as Δθ | W > 0: energy into the system |\n| Fixed axis, τ opposite to Δθ | W < 0: energy out |")
e(f,"6.2",PB,"*","For rotation about a fixed axis, τΔθ is the work term in the energy equation of 6.1. In ideal rolling without slipping on a fixed surface (6.5), static friction does zero total work: what its torque adds to the rotation, the force takes from the translation, or the reverse.")
e(f,"7.1",W,"| Spring-object | spring force opposite Δx, magnitude ∝ Δx |","| Spring-object | net force opposite Δx, magnitude ∝ Δx (if hanging, spring plus gravity) |")
e(f,"1.5",S,"2. Solve the vertical axis for the time and the horizontal axis for the distance, sharing t.","2. Find t from the axis with enough information (often the vertical), then use the same t on the other axis.")
c = "ap_calculus_bc"
e(c,"4.5",AM,"(Constant corrected to 12 + e², so that the point (1, 2) is on the curve.) ","")
e(c,"7.4",AM,"(Assumed for this model answer, beyond what the question states: the slopes","(Given: the slopes")
e(c,"10.12",AM,"*","Full credit: (Illustrative numbers, chosen for this model answer.) For P₂ centered at x = 0, with |f‴(x)| ≤ 7.5 for x between 0 and 0.2: (1) n = 2, so use f‴ with M = 7.5. (2) 7.5/3! · |0.2 − 0|³ = 1.25 × 0.008 = 0.01. (3) |f(0.2) − P₂(0.2)| ≤ 0.01: the error is at most 0.01.")
e(c,"4.1",PA,"at about 3.2","at 3.2"); e(c,"4.3",PA,"at about 15","at 15")
a = "ap_calculus_ab"
e(a,"4.1",PA,"at about 0.4","at 0.4"); e(a,"4.3",PA,"at about 12","at 12")

# Added after the fact-pack audits (2027-01-02)
st = "ap_statistics"
e(st,"3.13",C,"- The interval's unpooled SE gives a different, generally incorrect z.","- Use the pooled SE for the test; the interval's unpooled SE can give a different z.")
q313 = "“z ≈ 2.12 and the p-value ≈ 0.034, so the proportions are different.”"
e(st,"3.13",WK,"*","Weak: "+q313+" It breaks step 3: it never compares the p-value with α, and it states the conclusion as certain.")
e(st,"3.13",WA,"*","z ≈ 2.12 and the p-value ≈ 0.034, so the proportions are different.")
e(st,"3.13",Q,"*","Independent random samples, each less than 10% of its population, give 30 successes out of 60 in sample 1 and 15 out of 50 in sample 2. Test H₀: p₁ = p₂ against Hₐ: p₁ ≠ p₂ at α = 0.05.")
e(st,"3.13",AM,"(Illustrative α = 0.05, chosen for this model answer.) ","")
e(st,"3.13",AM,"Assuming independent random samples, each under 10% of its population: pooled counts","The samples are random and each is under 10% of its population; pooled counts")
e(st,"3.13",PA,"*","1. H₀ says p₁ = p₂, so pool: p̂c = (30 + 15)/110 ≈ 0.409.\n2. The samples are random and each is under 10% of its population. The pooled counts are about 24.5, 35.5, 20.5 and 29.5, all at least 10.\n3. SE = √(0.409 × 0.591 × (1/60 + 1/50)) ≈ 0.0941, so z = (0.50 − 0.30)/SE ≈ 2.12 (unrounded SE) and the two-sided p-value ≈ 0.034.\n4. Because 0.034 ≤ 0.05, reject H₀. There is convincing evidence that the two population proportions differ.")
e(st,"5.4",W,"| Clear curvature | A linear model is not appropriate, however large r is |","| Clear curvature | Suggests a linear model is not the most appropriate, however large r is |")
e(p,"2.12",C,"- No-calculator answers combine logs:","- On FRQ 4 (no calculator), combine logs in the answer:")
e(p,"2.13",C,"- No-calculator solutions must be real numbers.","- On FRQ 4 (no calculator), solutions must be real numbers.")
e(f,"2.6",C,"g = 10 N/kg","g ≈ 10 N/kg")
e(f,"5.5",W,"Force balance and torque balance control different motions:","For a rigid object, force balance and torque balance control different motions:")
e(c,"7.4",Q,"A student says 'the graph has a horizontal asymptote at y=5.'","A student says 'the graph has a horizontal asymptote at y=5.' Evaluate the statement: explain what the field shows about a solution that starts below y = 5.")
e(c,"7.4",Q,"A slope field, whose slopes depend only on y,","The slope field of dy/dx = 5 − y, whose slopes depend only on y,")
e(c,"7.4",WA,"*","The statement is right: the field has a horizontal asymptote at y = 5.")
e(c,"7.4",WK,"*","Weak: “The statement is right: the field has a horizontal asymptote at y = 5.” It skips step 1: it reads the field as a graph of y and follows no solution from a starting point. It also skips step 2: it gives no reason from dy/dx.")

out = {}
live = {s: {t["topic"]: t for t in json.load(open(LIVE / f"{s}.json"))} for s in {x[0] for x in E}}
for s, t, k, old, new in E:
    d = out.setdefault(s, {}).setdefault(t, {"title": live[s][t]["title"], "live_md5": live[s][t]["live_md5"], "fields": {}})
    cur = d["fields"].get(k, {}).get("new", live[s][t][k])
    if old == "*": val = new
    else:
        assert cur.count(old) == 1, (s, t, k, cur.count(old), old[:60]); val = cur.replace(old, new)
    assert val != live[s][t][k], (s, t, k)
    d["fields"][k] = {"old": live[s][t][k], "new": val}
CAP = {C: 360, W: 360, S: 320}
for s in out:
    for t in out[s]:
        for k, v in out[s][t]["fields"].items():
            n = len(v["new"])
            if k in CAP and n > CAP[k]: print("OVER CAP", s, t, k, n)
(H / "fixes.json").write_text(json.dumps(out, ensure_ascii=False, indent=1) + "\n")
print({s: (len(out[s]), sum(len(x["fields"]) for x in out[s].values())) for s in out})
