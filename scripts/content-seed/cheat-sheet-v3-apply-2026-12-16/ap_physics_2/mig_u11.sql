do $mig$
declare n int; total int := 0;
begin
update app.topic_explainers set core_idea = $v3$- Current is the rate charge passes a cross-section: Δq = IΔt for a constant current, with Δt in seconds.
- Current has a direction but is not a vector: no components, no coordinate axes.
- Conventional current points the way positive charge would move; in a wire, electrons drift the opposite way.$v3$, what_students_need_to_understand = $v3$| Statement | What it means physically |
| Conventional current to the right | electrons drift to the left |
| I = 0 in a wire section | zero net motion; each carrier still moves |
| 5.0 A splits into two wires | the branch currents add as amounts of charge per second, not as components |$v3$, how_this_becomes_points = $v3$1. Convert Δt to seconds, then use Δq = IΔt (constant current).
2. Give the conventional current direction: the way positive charge would move.
3. Name the real carriers: in a wire, electrons drifting opposite the conventional current.$v3$, answer_move = $v3$Full credit: (1) 4.0 min = 240 s, so Δq = IΔt = (2.5 A)(240 s) = 600 C. (2) That charge flows in the conventional direction, the way positive charge would move. (3) Physically it is carried by electrons drifting opposite the conventional current.$v3$, common_point_loss = $v3$Weak: “Q = It = (2.5)(4.0) = 10 C, carried by positive charges moving with the current.” It skips step 1 (minutes never converted) and gets step 3 wrong: in a wire the carriers are electrons moving the other way.$v3$, practice_bridge = $v3$11.8 shows where Δq = IΔt fails: an RC branch current keeps changing, so one current reading times the elapsed time does not give the capacitor's charge.$v3$, quick_take = null where subject_key='ap_physics_2' and status='published' and topic_code='11.1' and md5(concat_ws('|',core_idea,what_students_need_to_understand,how_this_becomes_points,answer_move,common_point_loss,practice_bridge,quick_take)) = 'a49a4eaf499331b5890d1dc18fddc53b';
get diagnostics n = row_count; if n <> 1 then raise exception 'guard failed for 11.1'; end if; total := total + n;
update app.topic_explainers set core_idea = $v3$- A circuit is built from closed loops; one element can belong to more than one loop.
- A circuit's properties depend on how its elements are arranged, not only on which elements it has.
- Unless otherwise specified, schematics are drawn with conventional current.
- In a single loop with no other path, every element carries the same current.$v3$, what_students_need_to_understand = $v3$Classify by the path charge can take:

| Path for charge | Circuit | Current |
| complete loop through the elements | closed | can flow |
| the only loop broken anywhere (open switch) | open | zero everywhere on that loop |
| a zero-resistance path that bypasses elements, with no change in potential difference along it | short | flows along the bypass |$v3$, how_this_becomes_points = $v3$1. Trace every complete path charge could take from the battery back to it.
2. Classify: open if no complete path, closed if one exists, short if a path bypasses elements with no change in potential difference.
3. State each element's current: if the only path is broken, the current is zero in every element on it.$v3$, answer_move = $v3$Full credit: (1) Battery, resistor and switch form one loop with no other path, so all three share one current. (2) The open switch breaks that only path: an open circuit. (3) The current is zero everywhere in the loop, not just at the switch.$v3$, common_point_loss = $v3$Weak: “Opening the switch only stops current in that branch; the rest of the loop keeps flowing.” It skips step 1: the loop is the only path, so there is no other branch to carry current.$v3$, practice_bridge = $v3$11.5 uses the same path tracing to sort elements into series (one path, same current) and parallel (several paths, same potential difference).$v3$, quick_take = null where subject_key='ap_physics_2' and status='published' and topic_code='11.2' and md5(concat_ws('|',core_idea,what_students_need_to_understand,how_this_becomes_points,answer_move,common_point_loss,practice_bridge,quick_take)) = 'bd6e804bff227f4a0d4399501d3b06ca';
get diagnostics n = row_count; if n <> 1 then raise exception 'guard failed for 11.2'; end if; total := total + n;
update app.topic_explainers set core_idea = $v3$- Resistivity ρ (Ω·m) belongs to the material; resistance R (Ω) belongs to one object, material plus shape.
- R ∝ ℓ and R ∝ 1/A: doubling a round wire's diameter makes A 4 times larger, so R is ¼ as large.
- Resistivity typically rises with temperature; an ohmic resistor (the default) keeps R constant.
- Resistors convert electrical energy to thermal energy.$v3$, what_students_need_to_understand = $v3$Reading resistance from a graph:

| Graph | Feature | Gives |
| I vs ΔV, ohmic | slope of the straight line | 1/R |
| ΔV vs I, ohmic | slope of the straight line | R |
| I vs ΔV that curves | ratio ΔV/I changes | not ohmic: R is not constant |$v3$, how_this_becomes_points = $v3$1. Write R = ρℓ/A with SI units (Ω·m, m, m²).
2. Substitute: resistivity times length, divided by area; check that the size is sensible.
3. Use I = ΔV/R (or a graph slope) for the unknown current or potential difference.$v3$, answer_move = $v3$Full credit: (1) R = ρℓ/A. (2) R = (1.7 × 10⁻⁸ Ω·m)(2.0 m)/(4.0 × 10⁻⁷ m²) = 0.085 Ω. (3) I = ΔV/R = 6.0 V/0.085 Ω ≈ 71 A.$v3$, common_point_loss = $v3$Weak: “R = ρA/ℓ = (1.7 × 10⁻⁸)(4.0 × 10⁻⁷)/2.0 ≈ 3.4 × 10⁻¹⁵ Ω, so the current is enormous.” It breaks step 2: it multiplies by area and divides by length.$v3$, practice_bridge = $v3$11.4 turns resistance into power: P = I²R or (ΔV)²/R decides which resistor or bulb dissipates more.$v3$, quick_take = null where subject_key='ap_physics_2' and status='published' and topic_code='11.3' and md5(concat_ws('|',core_idea,what_students_need_to_understand,how_this_becomes_points,answer_move,common_point_loss,practice_bridge,quick_take)) = '69e753cf9a0c9318094a0a05b8cafd5b';
get diagnostics n = row_count; if n <> 1 then raise exception 'guard failed for 11.3'; end if; total := total + n;
update app.topic_explainers set core_idea = $v3$- Bulb brightness increases with the power the bulb dissipates: compare P, not current or potential difference alone.
- Equal resistance does not mean equal power: the arrangement sets each element's current and potential difference.$v3$, what_students_need_to_understand = $v3$Which power form compares two resistors fastest (other things equal):

| Shared by both | Compare with | More power in |
| current (series) | P = I²R | the larger R |
| potential difference (parallel) | P = (ΔV)²/R | the smaller R |
| neither | P = IΔV for each | compute both |$v3$, how_this_becomes_points = $v3$1. From the arrangement, find each bulb's current and potential difference.
2. Compute each power with the form that fits the known quantities.
3. Rank brightness by power.$v3$, answer_move = $v3$Full credit: (1) Bulb A, alone across 12 V: I = 12 V/4.0 Ω = 3.0 A. Bulb B: series total 8.0 Ω, so I = 12 V/8.0 Ω = 1.5 A and ΔV = (1.5 A)(4.0 Ω) = 6.0 V. (2) Bulb A: P = (3.0 A)²(4.0 Ω) = 36 W. Bulb B: P = (1.5 A)(6.0 V) = 9.0 W. (3) Bulb A is brighter.$v3$, common_point_loss = $v3$Weak: “Both bulbs are 4.0 Ω, so they dissipate the same power and are equally bright.” It skips step 1: bulb B shares the 12 V with a series resistor, so it gets less current and less potential difference.$v3$, practice_bridge = $v3$11.5 supplies the current and potential difference these comparisons need: reduce the network to one equivalent resistance, then split back to each element.$v3$, quick_take = null where subject_key='ap_physics_2' and status='published' and topic_code='11.4' and md5(concat_ws('|',core_idea,what_students_need_to_understand,how_this_becomes_points,answer_move,common_point_loss,practice_bridge,quick_take)) = '4e801ea56b90a11eebb9e6e29c4411a8';
get diagnostics n = row_count; if n <> 1 then raise exception 'guard failed for 11.4'; end if; total := total + n;
update app.topic_explainers set core_idea = $v3$- A nonideal battery's internal resistance r is in series with the rest of the circuit, so while it supplies current I its terminal potential difference is ℰ − Ir, below ℰ.
- Batteries, wires and meters are ideal unless stated; nonideal meter effects are qualitative only.
- Not tested: batteries of different potential differences connected in parallel.$v3$, what_students_need_to_understand = $v3$| | Series | Parallel |
| Same for each element | current | potential difference |
| Adding a resistor | equivalent R rises | equivalent R falls (more paths) |
| Equivalent R compared with each resistor | larger than the largest | smaller than the smallest |
| Ideal meter placed this way | ammeter (zero R) | voltmeter (infinite R) |$v3$, how_this_becomes_points = $v3$1. Reduce series and parallel groups to one equivalent resistance, with the internal resistance r in series.
2. Find the total current: ℰ divided by the total resistance.
3. Work back to each element's current or potential difference, and the terminal potential difference ℰ − Ir.$v3$, answer_move = $v3$Full credit: (1) Total resistance = 4.5 Ω + 0.50 Ω = 5.0 Ω. (2) I = 9.0 V/5.0 Ω = 1.8 A. (3) Terminal potential difference = ℰ − Ir = 9.0 V − (1.8 A)(0.50 Ω) = 8.1 V, less than the 9.0 V emf.$v3$, common_point_loss = $v3$Weak: “I = 9.0/4.5 = 2.0 A, and the terminal voltage equals the 9.0 V emf.” It skips step 1: r is left out of the total resistance, so the current is too large and the terminal potential difference never drops.$v3$, practice_bridge = $v3$11.8 reduces capacitor networks the same way, with the rules swapped: capacitors in parallel add directly, and in series combine by reciprocals.$v3$, quick_take = null where subject_key='ap_physics_2' and status='published' and topic_code='11.5' and md5(concat_ws('|',core_idea,what_students_need_to_understand,how_this_becomes_points,answer_move,common_point_loss,practice_bridge,quick_take)) = '723f5dbf8e16cf717bb5001c9281275f';
get diagnostics n = row_count; if n <> 1 then raise exception 'guard failed for 11.5'; end if; total := total + n;
update app.topic_explainers set core_idea = $v3$- ΣΔV = 0 around any closed loop follows from energy conservation: ΔU = qΔV, and a charge back at its starting point has no net change in electric potential energy.
- The walking direction is your choice and need not match the current; only consistent signs matter.
- A negative solved current means the real current runs opposite the assumed direction.$v3$, what_students_need_to_understand = $v3$Electric potential vs position around one loop:

| Element walked | Change in V |
| ideal battery, − to + terminal | rises by ℰ |
| resistor, with the current | drops by IR |
| resistor, against the current | rises by IR |
| ideal wire | no change |
| back at the start | net change 0 |$v3$, how_this_becomes_points = $v3$1. Choose a walking direction and an assumed current direction.
2. Write each element's ΔV with its sign: rises positive, drops negative, relative to the walk.
3. Set the sum to zero and solve for the unknown.$v3$, answer_move = $v3$Full credit: (1) Walk the loop in the direction of the assumed current. (2) Battery: +12 V; each resistor: −IR. (3) 12 V − I(2.0 Ω) − I(4.0 Ω) = 0, so I = 12 V/6.0 Ω = 2.0 A.$v3$, common_point_loss = $v3$Weak: “12 + I(2.0) + I(4.0) = 0, so I = −2.0 A.” It breaks step 2: walked with the current, each resistor is a drop (−IR), not a rise.$v3$, practice_bridge = $v3$11.7 adds junction equations: combine them with independent loop equations until there are as many equations as unknown currents.$v3$, quick_take = null where subject_key='ap_physics_2' and status='published' and topic_code='11.6' and md5(concat_ws('|',core_idea,what_students_need_to_understand,how_this_becomes_points,answer_move,common_point_loss,practice_bridge,quick_take)) = 'e84f71083970b4c3c1dab4ccc5b50061';
get diagnostics n = row_count; if n <> 1 then raise exception 'guard failed for 11.6'; end if; total := total + n;
update app.topic_explainers set core_idea = $v3$- Total current into a junction = total current out: charge is conserved, so it cannot pile up or vanish at a point.
- Elements do not use up current: the current leaving a resistor equals the current entering it.
- Currents at a junction add as amounts of charge per second, not as vector components.$v3$, what_students_need_to_understand = $v3$What changes as charge passes through a resistor:

| Quantity | Into vs out of the resistor |
| current (charge per second) | the same |
| electric potential | drops by IR, walking with the current |
| electrical energy | converted to thermal energy at the rate I²R |$v3$, how_this_becomes_points = $v3$1. Label every current at the junction as in or out.
2. Set the total in equal to the total out.
3. Solve for the unknown branch current and check that in and out balance.$v3$, answer_move = $v3$Full credit: (1) In: 5.0 A. Out: 3.0 A and the unknown current I. (2) 5.0 A = 3.0 A + I. (3) I = 2.0 A, so 5.0 A leaves, matching the 5.0 A that enters.$v3$, common_point_loss = $v3$Weak: “Current is used up as it splits, so the outgoing wires might carry 3.0 A and 1.0 A.” It breaks step 2: 4.0 A out against 5.0 A in would leave charge piling up at the junction.$v3$, practice_bridge = $v3$11.8 applies the same charge conservation to capacitors in series: each carries the same magnitude of charge on its plates.$v3$, quick_take = null where subject_key='ap_physics_2' and status='published' and topic_code='11.7' and md5(concat_ws('|',core_idea,what_students_need_to_understand,how_this_becomes_points,answer_move,common_point_loss,practice_bridge,quick_take)) = 'ecbc414f65d5a99bd450191734a2f5b8';
get diagnostics n = row_count; if n <> 1 then raise exception 'guard failed for 11.7'; end if; total := total + n;
update app.topic_explainers set core_idea = $v3$- τ = R_eq·C_eq for a circuit that reduces to one R_eq and one C_eq.
- After one τ: charging from zero, charge is about 63% of final; discharging, about 37% of initial.
- Branch current keeps changing: one reading × elapsed time is not the charge.
- Not expected: modelling RC behavior mathematically with respect to time; initial- and final-state math is.$v3$, what_students_need_to_understand = $v3$Charging an uncharged capacitor through a resistor:

| Moment | Capacitor acts like | Branch current | Capacitor ΔV |
| just after the switch closes | a wire | maximum, set by the resistance | 0 |
| while charging | neither: charge building up | decreasing | increasing |
| after a long time (t ≫ τ) | an open switch | 0 | maximum |$v3$, how_this_becomes_points = $v3$1. Reduce to one R_eq and one C_eq, then compute τ = R_eq·C_eq.
2. Just after the switch closes, treat the uncharged capacitor as a wire.
3. After a long time, treat it as an open switch: zero branch current, maximum charge and ΔV.$v3$, answer_move = $v3$Full credit: (1) τ = (2.0 Ω)(5.0 × 10⁻⁶ F) = 1.0 × 10⁻⁵ s. (2) Just after closing, the uncharged capacitor acts like a wire: the current is at its maximum, set by the resistor alone. (3) After many τ, the capacitor holds maximum charge and potential difference, and the branch current is zero: it acts like an open switch.$v3$, common_point_loss = $v3$Weak: “τ = R/C = 2.0/(5.0 × 10⁻⁶) = 4.0 × 10⁵ s; at first no current flows, and later current flows freely.” It breaks step 1 (divides instead of multiplying) and swaps the states in steps 2 and 3.$v3$, practice_bridge = $v3$10.6 sets the C in τ: for a parallel-plate capacitor, C = κε₀A/d, so a dielectric or closer plates raise C and lengthen τ for the same resistance.$v3$, quick_take = null where subject_key='ap_physics_2' and status='published' and topic_code='11.8' and md5(concat_ws('|',core_idea,what_students_need_to_understand,how_this_becomes_points,answer_move,common_point_loss,practice_bridge,quick_take)) = '3a2d181c111c8a8f6c80d99ca479c956';
get diagnostics n = row_count; if n <> 1 then raise exception 'guard failed for 11.8'; end if; total := total + n;
if total <> 8 then raise exception 'expected 8, got %', total; end if;
end
$mig$;
