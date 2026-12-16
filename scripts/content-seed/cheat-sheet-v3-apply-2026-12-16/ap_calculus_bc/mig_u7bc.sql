do $mig$
declare n int; total int := 0;
begin
update app.topic_explainers set core_idea = $v3$- Repeated tangent-line approximation: from (x, y), new x = x + Δx and new y = y + (dy/dx at (x, y))·Δx.
- The CED sets no formula or notation; credit comes from using the current point's own slope at every step.
- n steps of size Δx from x₀ reach x₀ + nΔx.$v3$, what_students_need_to_understand = $v3$- Each step follows the tangent line at the current point, holding the slope fixed while the true slope may change; so the slope is recomputed every step.
- A step that starts on a solution curve is a 4.6 tangent-line approximation of it: concave up over the step, it lands below the curve (underestimate); concave down, above it.$v3$, how_this_becomes_points = $v3$1. At the current point, evaluate dy/dx using its x and y.
2. Δy = that slope × Δx; add Δy to y and Δx to x for the new point.
3. Repeat from the new point, skipping no step, until the target x.$v3$, answer_move = $v3$Full credit: dy/dx = x + y, Δx = 0.5, from (0, 1). (1) Slope at (0, 1): 0 + 1 = 1. (2) Δy = 1(0.5) = 0.5, new point (0.5, 1.5). (3) Slope at (0.5, 1.5): 0.5 + 1.5 = 2; Δy = 2(0.5) = 1, so y(1) ≈ 2.5.$v3$, common_point_loss = $v3$Weak: for dy/dx = x + y, the second step reuses the starting slope 1, "since the slope barely changes", giving y ≈ 1.5 + 0.5 = 2 at x = 1. It breaks step 3: the repeat must restart at step 1 at the new point (0.5, 1.5).$v3$, practice_bridge = $v3$10.11 estimates the same kind of solution value with a Taylor polynomial built from y′ and y″ at the initial point.$v3$, quick_take = null where subject_key='ap_calculus_bc' and status='published' and topic_code='7.5' and md5(concat_ws('|',core_idea,what_students_need_to_understand,how_this_becomes_points,answer_move,common_point_loss,practice_bridge,quick_take)) = '7d9e2d8c27593ca03bc2cdd3d52b902b';
get diagnostics n = row_count; if n <> 1 then raise exception 'guard failed for 7.5'; end if; total := total + n;
update app.topic_explainers set core_idea = $v3$- dP/dt = kP(1 − P/K), k > 0, K > 0: equilibria P = 0 and P = K, the carrying capacity.
- For P₀ > 0, lim t→∞ P(t) = K.
- Growth is fastest at P = K/2, halfway between the equilibria.$v3$, what_students_need_to_understand = $v3$dP/dt = kP − (k/K)P² is a downward parabola in P with zeros 0 and K, so it peaks at K/2:

| P | dP/dt | Graph of P(t) |
| 0 to K/2 | positive, rising | increasing, concave up |
| K/2 | largest | inflection point |
| K/2 to K | positive, falling | increasing, concave down |
| above K | negative | decreasing toward K |$v3$, how_this_becomes_points = $v3$1. Set the rate expression to 0 to find both equilibria.
2. Name the nonzero equilibrium as the carrying capacity K.
3. Place fastest growth at P = K/2, not at either equilibrium.$v3$, answer_move = $v3$Full credit: (1) 0.4P(1 − P/800) = 0 gives P = 0 and P = 800. (2) The carrying capacity is K = 800. (3) Fastest growth at P = 800/2 = 400, where dP/dt = 0.4(400)(1 − 1/2) = 80.$v3$, common_point_loss = $v3$Weak: for dP/dt = 0.4P(1 − P/800), "fastest at P = 800, since the model is heading there." It breaks step 3: at P = 800, dP/dt = 0, so growth has stopped, not peaked.$v3$, practice_bridge = $v3$Near P = 0, kP(1 − P/K) ≈ kP, so early growth looks like 7.8's exponential model; unlike it, P levels off at K.$v3$, quick_take = null where subject_key='ap_calculus_bc' and status='published' and topic_code='7.9' and md5(concat_ws('|',core_idea,what_students_need_to_understand,how_this_becomes_points,answer_move,common_point_loss,practice_bridge,quick_take)) = '8750dc77ce04e1fd1c9dccfe7c07eacb';
get diagnostics n = row_count; if n <> 1 then raise exception 'guard failed for 7.9'; end if; total := total + n;
if total <> 2 then raise exception 'expected 2, got %', total; end if;
end
$mig$;
