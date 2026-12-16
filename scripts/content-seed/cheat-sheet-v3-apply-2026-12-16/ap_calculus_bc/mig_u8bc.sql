do $mig$
declare n int; total int := 0;
begin
update app.topic_explainers set core_idea = $v3$- y = f(x) with f′ continuous on [a, b]: L = ∫ from a to b √(1 + (f′(x))²) dx.
- x = g(y) with g′ continuous on [c, d]: L = ∫ from c to d √(1 + (g′(y))²) dy.
- Only the derivative enters the integrand, never the function's own values.$v3$, what_students_need_to_understand = $v3$A short piece of curve is close to its chord, a hypotenuse with legs Δx and Δy: √(Δx² + Δy²) = √(1 + (Δy/Δx)²)·Δx. Summing chords as Δx → 0 gives L.

| Quantity | Integrand for y = f(x) | Built from |
| Area under the curve (f ≥ 0) | f(x) | the height |
| Arc length | √(1 + (f′(x))²) | the slope |$v3$, how_this_becomes_points = $v3$1. Find the derivative explicitly.
2. Square it inside √(1 + (dy/dx)²) and integrate over the given interval.
3. Evaluate, with a calculator if there is no simple antiderivative.$v3$, answer_move = $v3$Full credit: y = x² on [0, 2]. (1) dy/dx = 2x. (2) L = ∫ from 0 to 2 √(1 + (2x)²) dx = ∫ from 0 to 2 √(1 + 4x²) dx. (3) By calculator, L ≈ 4.647.$v3$, common_point_loss = $v3$Weak: for y = x² on [0, 2], "L = ∫ from 0 to 2 √(1 + (x²)²) dx." It skips step 1: it squares the function x², not its derivative.$v3$, practice_bridge = $v3$9.3 measures a parametric curve the same way: L = ∫ √((dx/dt)² + (dy/dt)²) dt over the t-interval.$v3$, quick_take = null where subject_key='ap_calculus_bc' and status='published' and topic_code='8.13' and md5(concat_ws('|',core_idea,what_students_need_to_understand,how_this_becomes_points,answer_move,common_point_loss,practice_bridge,quick_take)) = '6318610cfe87ac4c0a1d351c43fa8897';
get diagnostics n = row_count; if n <> 1 then raise exception 'guard failed for 8.13'; end if; total := total + n;
if total <> 1 then raise exception 'expected 1, got %', total; end if;
end
$mig$;
