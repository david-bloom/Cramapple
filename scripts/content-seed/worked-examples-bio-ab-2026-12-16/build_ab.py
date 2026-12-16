import json, re
src = json.load(open('src_ab.json'))
def weak(c):
    m = re.search(r'[“"](.*?)[”"]', c)
    return m.group(1) if m else None
Q = {}; P = {}
L = lambda *a: "\n".join(f"{i+1}. {s}" for i, s in enumerate(a))
Q['6.1'] = "(Illustrative example.) Water enters at a rate of r(t) liters per minute, where r rises linearly from 2 at t = 0 to 6 at t = 4 minutes. Find how much water entered from t = 0 to t = 4 minutes."
P['6.1'] = L("The rate is r(t), in L/min, over the interval [0, 4] minutes; r rises linearly from 2 at t = 0 to 6 at t = 4.",
 "The area under r on [0, 4] is a trapezoid: 4 × (2 + 6)/2 = 16.",
 "16 liters of water entered from t = 0 to t = 4 minutes.")
Q['6.10'] = "(Illustrative example.) Find ∫ (x² + 1)/(x + 1) dx."
P['6.10'] = L("The numerator has degree 2 ≥ degree 1 of the denominator, so divide.",
 "(x² + 1)/(x + 1) = x − 1 + 2/(x + 1).",
 "∫ (x² + 1)/(x + 1) dx = x²/2 − x + 2 ln|x + 1| + C.")
Q['6.14'] = "(Illustrative example.) Find ∫ (x³ + 1)/x dx and check your answer."
P['6.14'] = L("The numerator has degree 3 ≥ denominator degree 1, so divide.",
 "(x³ + 1)/x = x² + x⁻¹, so the integral is x³/3 + ln|x| + C.",
 "Check: d/dx (x³/3 + ln|x| + C) gives x² + 1/x, the integrand.")
Q['6.2'] = "(Illustrative example.) A rate r(t), in gallons per hour, has r(0) = 3, r(2) = 5, r(5) = 9 and r(6) = 12, with t in hours. Use a right Riemann sum with the subintervals given by these t-values to estimate ∫ from 0 to 6 of r(t) dt."
P['6.2'] = L("The subinterval widths are 2 − 0 = 2, 5 − 2 = 3 and 6 − 5 = 1.",
 "The right-endpoint heights are r(2) = 5, r(5) = 9 and r(6) = 12.",
 "2 × 5 + 3 × 9 + 1 × 12 = 10 + 27 + 12 = 49, so the right-sum estimate is 49 gallons.")
Q['6.3'] = "(Illustrative example.) Write lim n→∞ Σ (i = 1 to n) (1 + 2i/n)²(2/n) as a definite integral and evaluate it."
P['6.3'] = L("Δx = 2/n and xᵢ = 1 + iΔx, so a = 1 and b = 1 + 2 = 3.",
 "f(xᵢ) = xᵢ², so f(x) = x².",
 "The limit is ∫ from 1 to 3 of x² dx, which equals 26/3.")
Q['6.4'] = "(Illustrative example.) Let h(x) = ∫ from 0 to x² of cos t dt. Find h′(x) and h′(√π)."
P['6.4'] = L("For F(u) = ∫ from 0 to u of cos t dt, the Fundamental Theorem of Calculus gives F′(u) = cos u.",
 "h(x) = F(x²), so by the chain rule h′(x) = cos(x²)·2x.",
 "h′(√π) = cos(π)·2√π = −2√π.")
Q['6.5'] = "(Illustrative example.) The graph of f is positive on (0, 5) and decreasing on (3, 5). For the accumulation function F of f, determine whether F is increasing or decreasing on (3, 5) and whether it is concave up or down there. Justify your answer."
P['6.5'] = L("F′(x) = f(x).",
 "On (3, 5), f(x) > 0 while f is decreasing.",
 "F is increasing on (3, 5) because F′ = f > 0 there, and concave down there because F′ = f is decreasing.")
Q['6.6'] = "(Illustrative example.) On [0, 3], the graph of f is above the x-axis and bounds an area of 4; on [3, 5], it is below the x-axis and bounds an area of 2. Find ∫ from 5 to 0 of f(x) dx."
P['6.6'] = L("∫ from 5 to 0 of f = −(∫ from 0 to 3 of f + ∫ from 3 to 5 of f).",
 "The pieces are 4 and −2, since the area on [3, 5] is below the axis.",
 "∫ from 5 to 0 of f(x) dx = −(4 − 2) = −2.")
Q['6.7'] = "(Illustrative example.) Water in a tank changes at r(t) = 2t − 6 gallons per hour. Find ∫ from 1 to 3 of r(t) dt and interpret it in context."
P['6.7'] = L("F(t) = t² − 6t is an antiderivative, since F′(t) = 2t − 6.",
 "∫ from 1 to 3 of r(t) dt = F(3) − F(1) = (−9) − (−5) = −4.",
 "The water decreased by 4 gallons from t = 1 to t = 3 hours.")
Q['6.8'] = "(Illustrative example.) Find ∫ (3x² − 4/x³) dx and check your answer."
P['6.8'] = L("Rewrite the integrand as 3x² − 4x⁻³.",
 "Reverse the power rule term by term: 3·x³/3 − 4·x⁻²/(−2) = x³ + 2x⁻².",
 "∫ (3x² − 4/x³) dx = x³ + 2x⁻² + C; check: d/dx gives 3x² − 4x⁻³.")
Q['6.9'] = "(Illustrative example.) Evaluate ∫ from 0 to 1 of 2x(x² + 1)³ dx."
P['6.9'] = L("Let u = x² + 1, so du = 2x dx.",
 "x = 0 gives u = 1 and x = 1 gives u = 2, so the integral becomes ∫ from 1 to 2 of u³ du.",
 "u⁴/4 from 1 to 2 = 16/4 − 1/4 = 15/4.")
Q['7.1'] = "(Illustrative example.) Write a differential equation for this statement: \"A population P grows at a rate proportional to P.\""
P['7.1'] = L("The quantity is the population P, changing with time t.",
 "The rate depends on P, with constant of proportionality k.",
 "dP/dt = kP.")
Q['7.2'] = "(Illustrative example.) Verify that y = 3e²ˣ is a solution of dy/dx = 2y with y = 3 at x = 0."
P['7.2'] = L("For y = 3e²ˣ, dy/dx = 6e²ˣ.",
 "The right-hand side is 2y = 2 · 3e²ˣ = 6e²ˣ.",
 "Both sides equal 6e²ˣ for every x, and at x = 0, y = 3e⁰ = 3, so y = 3e²ˣ solves the equation and meets the initial condition.")
Q['7.3'] = "(Illustrative example.) For dy/dx = xy, find the slope at (0, 1), (1, 1), (1, −1) and (2, 1), and describe the segment you would draw at each point in a slope field."
P['7.3'] = L("dy/dx = xy gives slopes of 0 at (0, 1), 1 at (1, 1), −1 at (1, −1) and 2 at (2, 1).",
 "At (0, 1) the segment is horizontal; at (1, 1) it rises with slope 1.",
 "At (1, −1) it falls with slope −1; at (2, 1) it rises and is steeper.")
Q['7.4'] = "(Illustrative example.) For a slope field of dy/dx = 2 − y, describe the behavior of the solution through (0, 0) and justify your answer."
P['7.4'] = L("At (0, 0), dy/dx = 2 − 0 = 2 > 0.",
 "Along y = 2, every segment is horizontal, since dy/dx = 2 − 2 = 0.",
 "The solution increases because dy/dx = 2 − y > 0 while y < 2, rising more slowly as y nears 2, where the slopes shrink toward 0.")
Q['7.6'] = "(Illustrative example.) Find the general solution of dy/dx = xe⁻ʸ."
P['7.6'] = L("Separate the variables: eʸ dy = x dx.",
 "∫ eʸ dy = ∫ x dx gives eʸ = x²/2 + C.",
 "y = ln(x²/2 + C).")
Q['7.7'] = "(Illustrative example.) Find the particular solution of dy/dx = xy² with y = 1 at x = 0, and state its domain."
P['7.7'] = L("Separate and integrate: (1/y²) dy = x dx, so −1/y = x²/2 + C.",
 "At (0, 1): −1 = 0 + C, so C = −1.",
 "−1/y = x²/2 − 1 gives y = 2/(2 − x²), for −√2 < x < √2 (the interval containing x = 0).")
Q['7.8'] = "(Illustrative numbers.) An amount y satisfies dy/dt = ky, with y = 100 g at t = 0 and y = 80 g at t = 1 year. Find k and interpret its sign, then find y at t = 3 years."
P['7.8'] = L("A rate proportional to the amount gives y = 100eᵏᵗ.",
 "80 = 100eᵏ, so k = ln 0.8 ≈ −0.223 per year; k < 0, so the amount decays.",
 "At t = 3: y = 100e³ᵏ = 100(0.8)³ = 51.2 g.")
Q['8.1'] = "(Illustrative numbers.) Water flows in at r(t) = t² liters per hour for 0 ≤ t ≤ 2. Find the average value of r on 0 ≤ t ≤ 2 and interpret it in context."
P['8.1'] = L("Average value = (1/(2 − 0)) ∫ from 0 to 2 t² dt.",
 "∫ from 0 to 2 t² dt = 8/3, so the average value = (1/2)(8/3) = 4/3.",
 "The average flow rate over the 2 hours is 4/3 ≈ 1.333 liters per hour.")
Q['8.10'] = "(Illustrative numbers.) The region bounded by y = √x, y = 2 and x = 0 is revolved about the line y = 2. Find the volume of the resulting solid."
P['8.10'] = L("The line y = 2 is above the curve, so R(x) = 2 − √x.",
 "Slice area = π(2 − √x)².",
 "V = ∫ from 0 to 4 π(4 − 4√x + x) dx = π(16 − 64/3 + 8) = 8π/3.")
Q['8.11'] = "(Illustrative numbers.) The region between y = x and y = x² is revolved about the x-axis. Find the volume of the resulting solid."
P['8.11'] = L("x = x² gives x = 0 and x = 1; the outer radius is R = x and the inner radius is r = x².",
 "Slice area = π(x² − x⁴).",
 "V = π ∫ from 0 to 1 (x² − x⁴) dx = π(1/3 − 1/5) = 2π/15.")
Q['8.12'] = "(Illustrative numbers.) The region between y = x and y = x² for 0 ≤ x ≤ 1 is revolved about the line y = −1. Find the volume of the resulting solid."
P['8.12'] = L("The line y = −1 is below the region, so y = x is the farther boundary and y = x² the nearer one.",
 "R = x − (−1) = x + 1 and r = x² + 1.",
 "V = π ∫ from 0 to 1 ((x + 1)² − (x² + 1)²) dx = π ∫ from 0 to 1 (2x − x² − x⁴) dx = π(1 − 1/3 − 1/5) = 7π/15.")
Q['8.2'] = "(Illustrative numbers.) An object moves with velocity v(t) = t − 2 m/s for 0 ≤ t ≤ 4. Find the total distance traveled over 0 ≤ t ≤ 4."
P['8.2'] = L("Total distance is asked, so integrate the speed |v(t)|.",
 "v changes sign at t = 2: ∫ from 0 to 2 (2 − t) dt + ∫ from 2 to 4 (t − 2) dt = 2 + 2 = 4 m.",
 "The total distance is 4 m. (The displacement is 0 m.)")
Q['8.3'] = "(Illustrative numbers.) A tank holds 50 gallons at t = 0, and water enters at r(t) = 6t gallons per hour. Find the amount of water in the tank at t = 3 hours."
P['8.3'] = L("r(t) is the rate, in gallons per hour.",
 "∫ from 0 to 3 6t dt = 27 gallons.",
 "Amount at t = 3 hours: 50 + 27 = 77 gallons.")
Q['8.4'] = "(Illustrative numbers.) Find the area of the region between y = x and y = x²."
P['8.4'] = L("x = x² gives x = 0 and x = 1.",
 "At x = 1/2, x = 0.5 > x² = 0.25, so y = x is on top.",
 "Area = ∫ from 0 to 1 (x − x²) dx = 1/2 − 1/3 = 1/6.")
Q['8.5'] = "(Illustrative numbers.) Find the area of the region between x = y² and x = y + 2."
P['8.5'] = L("y² = y + 2 gives y = −1 and y = 2.",
 "At y = 0, y + 2 = 2 > y² = 0, so x = y + 2 is on the right.",
 "Area = ∫ from −1 to 2 (y + 2 − y²) dy = 10/3 − (−7/6) = 9/2.")
Q['8.6'] = "(Illustrative numbers.) Find the total area of the region between y = x³ and y = x."
P['8.6'] = L("x³ = x gives x = −1, 0, 1.",
 "At x = −1/2, x³ = −1/8 > −1/2, so x³ is on top on (−1, 0); at x = 1/2, x is on top on (0, 1).",
 "Area = ∫ from −1 to 0 (x³ − x) dx + ∫ from 0 to 1 (x − x³) dx = 1/4 + 1/4 = 1/2.")
Q['8.7'] = "(Illustrative numbers.) A solid's base is the region under y = √x for 0 ≤ x ≤ 4. Cross sections perpendicular to the x-axis are squares. Find the volume of the solid."
P['8.7'] = L("The side of a slice is s = √x − 0 = √x.",
 "A(x) = (√x)² = x.",
 "V = ∫ from 0 to 4 x dx = 8.")
Q['8.8'] = "(Illustrative numbers.) A solid's base is the region under y = √x for 0 ≤ x ≤ 4. Cross sections perpendicular to the x-axis are semicircles with diameters in the base. Find the volume of the solid."
P['8.8'] = L("The cross sections are semicircles with diameter s = √x.",
 "A(x) = (1/2)π(√x/2)² = πx/8.",
 "V = ∫ from 0 to 4 πx/8 dx = π.")
Q['8.9'] = "(Illustrative numbers.) The region under y = √x for 0 ≤ x ≤ 4 is revolved about the x-axis. Find the volume of the resulting solid."
P['8.9'] = L("R(x) = √x − 0 = √x.",
 "Slice area = π(√x)² = πx.",
 "V = ∫ from 0 to 4 πx dx = 8π.")

items = {}; issues = []
for t in src:
    c = t['t']; w = weak(t['cpl'])
    if w is None:
        w = "For dy/dx = xy, a segment rising to the right at (1, −1)."
        issues.append({"t": c, "note": "cpl has no quoted Weak answer (describes a sketch: 'a segment rising to the right at (1, −1)'); w was paraphrased from that description."})
    items[c] = {"q": Q[c], "w": w, "p": P[c]}
issues += [
 {"t": "7.3", "note": "am has only (1)(2) (hp has 2 steps); p splits am's step (2) across lines 2 and 3."},
 {"t": "7.4", "note": "am has only (1)(2) (hp has 2 steps); p splits am's step (1) across lines 1 and 2 (slope at (0, 0); horizontal segments along y = 2) and puts am's (2) on line 3."},
 {"t": "7.8", "note": "am has only (1)(2) (hp has 2 steps); p splits am's step (2) into line 2 (k ≈ −0.223, decay) and line 3 (y(3) = 51.2 g)."},
 {"t": "8.2", "note": "am has only (1)(2) plus a parenthetical; line 3 states the distance 4 m with am's '(The displacement is 0 m.)'. hp step 3 (add initial position) is not exercised by am."},
]
json.dump({"items": items, "issues": issues}, open('out_ab.json', 'w'), ensure_ascii=False, indent=1)
d = json.load(open('out_ab.json'))
assert set(d['items']) == {t['t'] for t in src}
for k, v in d['items'].items():
    ls = v['p'].split("\n"); assert len(ls) == 3 and all(l.startswith(f"{i+1}. ") for i, l in enumerate(ls)), k
    assert v['w'] and v['q']
print(len(d['items']), 'ok'); print(json.dumps(d['issues'], ensure_ascii=False, indent=1))
for k in ['6.4', '8.4']: print(k, json.dumps(d['items'][k], ensure_ascii=False, indent=1))
