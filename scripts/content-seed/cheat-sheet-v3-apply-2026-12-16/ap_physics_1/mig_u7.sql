do $mig$
declare n int; total int := 0;
begin
update app.topic_explainers set core_idea = $v3$- SHM is a special case of periodic motion: repeating back and forth is not enough.
- Equilibrium: the position where the net force is zero.
- SHM condition: the restoring force points opposite the displacement from equilibrium, with magnitude proportional to it: ma_x = −kΔx.$v3$, what_students_need_to_understand = $v3$Which restoring interaction to name:

| Oscillator | Restoring interaction |
| Spring-object | spring force opposite Δx, magnitude ∝ Δx |
| Pendulum, small angle | restoring torque ∝ angular displacement |

The minus sign means acceleration points opposite the displacement, whichever way the object is moving.$v3$, how_this_becomes_points = $v3$1. Mark equilibrium, where the net force is zero.
2. Give the displacement from equilibrium and show the restoring force points the opposite way.
3. State that the force's magnitude is proportional to the displacement.$v3$, answer_move = $v3$Full credit: (1) Equilibrium is where the net force on the cart is zero. (2) With the cart to the right of equilibrium, the spring force points left, toward equilibrium. (3) Its magnitude is proportional to the displacement from equilibrium, so the motion is SHM.$v3$, common_point_loss = $v3$Weak: “The spring force has to make the cart move back and forth, so any changing force works.” It skips steps 2 and 3: back-and-forth motion alone does not show a restoring force proportional to displacement.$v3$, practice_bridge = $v3$7.2: once this condition holds, the same k sets the period, Tₛ = 2π√(m/k).$v3$, quick_take = null where subject_key='ap_physics_1' and status='published' and topic_code='7.1' and md5(concat_ws('|',core_idea,what_students_need_to_understand,how_this_becomes_points,answer_move,common_point_loss,practice_bridge,quick_take)) = '757abd8b433ddebbbaf47319cb891e71';
get diagnostics n = row_count; if n <> 1 then raise exception 'guard failed for 7.1'; end if; total := total + n;
update app.topic_explainers set core_idea = $v3$- T = 1/f: period and frequency are reciprocals.
- Spring-object oscillator: Tₛ = 2π√(m/k).
- Simple pendulum, small angle: Tₚ = 2π√(ℓ/g).
- Amplitude appears in neither period equation.$v3$, what_students_need_to_understand = $v3$Read the dependence from the square root (other variables fixed):

| Oscillator | T ∝ | Not in T |
| Spring-object | √m and 1/√k | amplitude |
| Small-angle pendulum | √ℓ and 1/√g | amplitude, mass |

f = 1/T, so f changes by the inverse factor.$v3$, how_this_becomes_points = $v3$1. Identify the oscillator type and its period equation.
2. Find the factor change in the whole quantity inside the root (m/k or ℓ/g); T changes by the square root of that factor.
3. Use f = 1/T if frequency is asked.$v3$, answer_move = $v3$Full credit: (1) Mass on a spring: Tₛ = 2π√(m/k). (2) m → 4m with k unchanged, so m/k grows by 4: 2π√(4m/k) = 2 × 2π√(m/k), so the period doubles to 2T, not 4T. (3) f = 1/(2T): the frequency halves.$v3$, common_point_loss = $v3$Weak: “The period becomes four times as large because the mass is four times as large.” It breaks step 2: T ∝ √m, so the period changes by √4, not 4.$v3$, practice_bridge = $v3$2.6 Gravitational Force sets g on another planet; Tₚ = 2π√(ℓ/g) turns that into a period change.$v3$, quick_take = null where subject_key='ap_physics_1' and status='published' and topic_code='7.2' and md5(concat_ws('|',core_idea,what_students_need_to_understand,how_this_becomes_points,answer_move,common_point_loss,practice_bridge,quick_take)) = 'e1a6c417b86b6d91ae4b168e16c07d6b';
get diagnostics n = row_count; if n <> 1 then raise exception 'guard failed for 7.2'; end if; total := total + n;
update app.topic_explainers set core_idea = $v3$- x = A cos(2πft) or x = A sin(2πft).
- On an x–t graph, amplitude A is read vertically (maximum displacement from equilibrium) and period horizontally (one full cycle, back to the same point moving the same way).
- Changing the amplitude does not change the period.$v3$, what_students_need_to_understand = $v3$Where the zeros and extremes fall:

| Point in the cycle | x | v | a |
| Turning point (x = ±A) | maximum magnitude | 0 | maximum magnitude, toward equilibrium |
| Equilibrium (x = 0) | 0 | maximum magnitude | 0 |$v3$, how_this_becomes_points = $v3$1. Read the period horizontally (one full cycle) and the amplitude vertically.
2. Map each zero and extreme of x to a physical state (turning point or equilibrium) and give v and a there.$v3$, answer_move = $v3$Full credit: (1) Both graphs have the same horizontal spacing between peaks, so the periods are equal; doubling the amplitude only doubles the peak height. (2) At each peak or trough v = 0 and a has maximum magnitude toward equilibrium; at each equilibrium crossing a = 0 and speed is maximum. The larger-amplitude motion has greater total energy and can have greater maximum speed, but the cycle time is unchanged.$v3$, common_point_loss = $v3$Weak: “The larger-amplitude graph has the larger period because the object travels farther.” It breaks step 1: it reads the vertical size as time, but the period is the horizontal spacing of one cycle.$v3$, practice_bridge = $v3$1.3 explains the table: velocity is the slope of the x–t graph, zero at each peak and trough and steepest where the graph crosses equilibrium.$v3$, quick_take = null where subject_key='ap_physics_1' and status='published' and topic_code='7.3' and md5(concat_ws('|',core_idea,what_students_need_to_understand,how_this_becomes_points,answer_move,common_point_loss,practice_bridge,quick_take)) = '59bce1b520bd22657f480da8531117e4';
get diagnostics n = row_count; if n <> 1 then raise exception 'guard failed for 7.3'; end if; total := total + n;
update app.topic_explainers set core_idea = $v3$- Total energy E = U + K stays constant for an ideal oscillator.
- Spring-object system: E = ½kA².
- Changing the amplitude changes the maximum U, and therefore the total energy.$v3$, what_students_need_to_understand = $v3$Energy trades between K and U while the total stays fixed:

| Position | K | U |
| Turning point (x = ±A) | 0 | maximum (= E) |
| Equilibrium (x = 0) | maximum | minimum |

Momentary rest at a turning point is not energy loss: the energy is stored as U.$v3$, how_this_becomes_points = $v3$1. Treat the oscillator's total energy E = U + K as constant through the cycle.
2. Locate the extremes: K = 0 and U maximum at turning points; K maximum at equilibrium.
3. For amplitude comparisons, use E = ½kA², so E ∝ A².$v3$, answer_move = $v3$Full credit: (1) The spring-object system's total energy is constant, so compare at a turning point. (2) There K = 0, so E = U = ½kA². (3) A → 2A: E = ½k(2A)² = 4(½kA²), so the total energy quadruples.$v3$, common_point_loss = $v3$Weak: “The energy doubles because the object moves twice as far from equilibrium.” It breaks step 3: E ∝ A², so doubling A multiplies E by 4, not 2.$v3$, practice_bridge = $v3$3.3 gives spring U = ½k(Δx)² at any position, so for a horizontal spring-object system E = U + K also finds the speed between the turning points.$v3$, quick_take = null where subject_key='ap_physics_1' and status='published' and topic_code='7.4' and md5(concat_ws('|',core_idea,what_students_need_to_understand,how_this_becomes_points,answer_move,common_point_loss,practice_bridge,quick_take)) = '3ce47e824a3c5daa94565a0f237fd2c5';
get diagnostics n = row_count; if n <> 1 then raise exception 'guard failed for 7.4'; end if; total := total + n;
if total <> 4 then raise exception 'expected 4, got %', total; end if;
end
$mig$;
