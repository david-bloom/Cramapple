do $mig$
declare n int; total int := 0;
begin
update app.topic_explainers set core_idea = $v3$- A differential equation states a rate: dy/dt = an expression in t, y or both.
- The model is the rate equation, not a formula for y.
- "Proportional to" means a constant k multiplies the named quantity.$v3$, what_students_need_to_understand = $v3$Translate the verbal rate into the right-hand side:

| The rate of change of y is | Equation |
| proportional to y | dy/dt = ky |
| proportional to the square of y | dy/dt = ky² |
| proportional to the difference between y and 20 | dy/dt = k(y − 20) |
| inversely proportional to √y | dy/dt = k/√y |$v3$, how_this_becomes_points = $v3$1. Name the quantity (y) and the variable it changes with (often t).
2. Identify what the rate depends on (y, t or both) and the constant k.
3. Write dy/dt = that expression.$v3$, answer_move = $v3$Full credit: A snowball's radius r decreases at a rate proportional to its current radius. (1) Quantity r, changing with time t. (2) The rate depends on r, with constant k > 0; the minus sign records the decrease. (3) dr/dt = −kr.$v3$, common_point_loss = $v3$Weak: “The radius decreases at a rate proportional to r, so r(t) = r₀e^(−kt).” It breaks step 3: it gives a solved formula for r, not an equation for the rate dr/dt.$v3$, practice_bridge = $v3$7.8 solves the proportional model dy/dt = ky written here; 7.6 solves other separable rate equations.$v3$, quick_take = null where subject_key='ap_calculus_bc' and status='published' and topic_code='7.1' and md5(concat_ws('|',core_idea,what_students_need_to_understand,how_this_becomes_points,answer_move,common_point_loss,practice_bridge,quick_take)) = '07d946a930962b8199191471f904b50b';
get diagnostics n = row_count; if n <> 1 then raise exception 'guard failed for 7.1'; end if; total := total + n;
update app.topic_explainers set core_idea = $v3$- y = f(x) solves a differential equation if substituting y and dy/dx makes both sides equal for every x in the interval.
- An initial condition is a separate check: y(x₀) = y₀.$v3$, what_students_need_to_understand = $v3$Two checks answer two different questions:

| Check | What it shows |
| dy/dx of the proposed y equals the right-hand side with y substituted | y satisfies the differential equation |
| The proposed y at x₀ equals y₀ | it passes through (x₀, y₀); with the first check, it solves the initial-value problem |$v3$, how_this_becomes_points = $v3$1. Differentiate the proposed solution.
2. Substitute y (and x) into the right-hand side and simplify.
3. Show the two sides match; if an initial condition is given, check it too.$v3$, answer_move = $v3$Full credit: Verify y = 3e²ˣ − 1 solves dy/dx = 2y + 2 with y(0) = 2. (1) dy/dx = 6e²ˣ. (2) 2y + 2 = 2(3e²ˣ − 1) + 2 = 6e²ˣ. (3) Both sides equal 6e²ˣ for every x, and y(0) = 3e⁰ − 1 = 2, so the initial condition holds too.$v3$, common_point_loss = $v3$Weak: “dy/dx = 6e²ˣ = 2(3e²ˣ − 1) + 2, so y = 3e²ˣ − 1 is the particular solution.” It breaks step 3: the initial condition y(0) = 2 is never checked.$v3$, practice_bridge = $v3$A particular solution found in 7.7 can be checked this way: substitute it into the equation, then confirm it passes through the given point.$v3$, quick_take = null where subject_key='ap_calculus_bc' and status='published' and topic_code='7.2' and md5(concat_ws('|',core_idea,what_students_need_to_understand,how_this_becomes_points,answer_move,common_point_loss,practice_bridge,quick_take)) = '4ac365f416daa952f3a92ba24ba05fa4';
get diagnostics n = row_count; if n <> 1 then raise exception 'guard failed for 7.2'; end if; total := total + n;
update app.topic_explainers set core_idea = $v3$- At each given point (x, y), draw a short segment whose slope is dy/dx evaluated there.
- dy/dx = 0 gives a horizontal segment.
- Draw segments only when segments are asked, not solution curves.$v3$, what_students_need_to_understand = $v3$Patterns that speed up sketching:

| dy/dx depends on | Segments are identical along |
| x only | each vertical line (fixed x) |
| y only | each horizontal line (fixed y) |
| x and y | each curve where the expression is constant |$v3$, how_this_becomes_points = $v3$1. Evaluate dy/dx at each given point.
2. Draw a short, separate segment at that point with that sign and relative steepness (0 means horizontal); do not join segments into a curve.$v3$, answer_move = $v3$Full credit: dy/dx = x − y at (0, 0), (1, 0), (2, 0). (1) Slopes: 0 − 0 = 0, 1 − 0 = 1, 2 − 0 = 2. (2) A short horizontal segment at (0, 0), a short segment of slope 1 at (1, 0), and a steeper one of slope 2 at (2, 0), each drawn on its own.$v3$, common_point_loss = $v3$Weak: for dy/dx = x − y, segments at (0, 0), (1, 0), (2, 0) joined into one smooth curve. It breaks step 2: each segment shows only the slope at its own point, so they are drawn separately.$v3$, practice_bridge = $v3$7.4 reads a finished field to describe where solution curves rise, fall or level off.$v3$, quick_take = null where subject_key='ap_calculus_bc' and status='published' and topic_code='7.3' and md5(concat_ws('|',core_idea,what_students_need_to_understand,how_this_becomes_points,answer_move,common_point_loss,practice_bridge,quick_take)) = '655244321925cf0646a77033064bd063';
get diagnostics n = row_count; if n <> 1 then raise exception 'guard failed for 7.3'; end if; total := total + n;
update app.topic_explainers set core_idea = $v3$- A slope field shows the direction of solution curves, not y-values.
- A solution curve through a point follows the segments, tangent to each one it passes.$v3$, what_students_need_to_understand = $v3$Read the segments along the curve, conclude about the solution:

| Segments along the curve | The solution there |
| positive slope | increasing |
| negative slope | decreasing |
| zero slope all along y = c | constant: y = c |
| slope sign changes | turns (relative max or min) |$v3$, how_this_becomes_points = $v3$1. Start at the given point and read the slopes of the segments along the path.
2. State the behaviour (increasing, decreasing, leveling off, turning) and give the sign of dy/dx, or its approach to 0, as the reason.$v3$, answer_move = $v3$Full credit: (Assumed for this model answer, beyond what the question states: the slopes depend only on y, are positive below y = 5, and are 0 along y = 5.) The segments flatten toward slope 0 as y approaches 5 from below. (1) From a start below y = 5, the segments point upward and flatten as y nears 5. (2) The solution increases toward y = 5 and levels off as it nears it, since dy/dx > 0 below 5 and approaches 0 there; this is read from the field's directions, not from a graph of y.$v3$, common_point_loss = $v3$Weak: “The graph has a horizontal asymptote at y = 5.” It skips step 1: it reads the field as a graph of y, not as slopes followed from a starting point.$v3$, practice_bridge = $v3$7.7 finds the exact solution through a point; the field's shape is a check on that answer.$v3$, quick_take = null where subject_key='ap_calculus_bc' and status='published' and topic_code='7.4' and md5(concat_ws('|',core_idea,what_students_need_to_understand,how_this_becomes_points,answer_move,common_point_loss,practice_bridge,quick_take)) = '0a1d4d6de844589533452ced66f1177a';
get diagnostics n = row_count; if n <> 1 then raise exception 'guard failed for 7.4'; end if; total := total + n;
update app.topic_explainers set core_idea = $v3$- Separable: dy/dx = g(x)h(y) becomes (1/h(y)) dy = g(x) dx where h(y) ≠ 0; any y = c with h(c) = 0 is a separate constant solution.
- Integrate both sides; one +C covers both.
- Not separating, or omitting +C, severely limits the points a student can earn (CED).$v3$, what_students_need_to_understand = $v3$Not every fraction integrates to a logarithm (a CED-flagged error):

| Separated y side | Antiderivative |
| (1/y) dy | ln|y| |
| (1/y²) dy | −1/y |
| y dy | y²/2 |
| eʸ dy | eʸ |$v3$, how_this_becomes_points = $v3$1. Separate: every y term with dy, every x term with dx.
2. Antidifferentiate both sides, adding +C now.
3. Solve for y if asked.$v3$, answer_move = $v3$Full credit: dy/dx = x/y². (1) y² dy = x dx. (2) ∫ y² dy = ∫ x dx gives y³/3 = x²/2 + C. (3) y³ = 3x²/2 + 3C, so y = ∛(3x²/2 + K), with K = 3C, on an interval where y ≠ 0.$v3$, common_point_loss = $v3$Weak: for dy/dx = x/y², “y² dy = x dx, so ln|y| = x²/2 + C.” It breaks step 2: y² dy is a power of y, not 1/y, so it integrates to y³/3, not a logarithm.$v3$, practice_bridge = $v3$7.7 uses an initial condition to fix the C found here.$v3$, quick_take = null where subject_key='ap_calculus_bc' and status='published' and topic_code='7.6' and md5(concat_ws('|',core_idea,what_students_need_to_understand,how_this_becomes_points,answer_move,common_point_loss,practice_bridge,quick_take)) = '214a4f2aa05840ce69dc84c8dba813e7';
get diagnostics n = row_count; if n <> 1 then raise exception 'guard failed for 7.6'; end if; total := total + n;
update app.topic_explainers set core_idea = $v3$- An initial condition y(x₀) = y₀ determines the constant C in the general solution.
- Substitute the point into the solution containing C, never into dy/dx.
- Solutions may be subject to domain restrictions (CED).$v3$, what_students_need_to_understand = $v3$Where the initial point goes, and what it gives:

| Substitute (x₀, y₀) into | Result |
| the equation right after integrating (with C) | C, often with the simplest algebra |
| the form already solved for y | C, often with harder algebra |
| dy/dx | the slope at the point, not C |$v3$, how_this_becomes_points = $v3$1. Separate, integrate both sides and include +C.
2. Substitute the initial condition into that equation and solve for C.
3. Solve for y and state the particular solution, with its domain if it is restricted.$v3$, answer_move = $v3$Full credit: dy/dx = −x/y, with y(0) = 2. (1) y dy = −x dx, so y²/2 = −x²/2 + C₁, or x² + y² = C. (2) At (0, 2): 0 + 4 = C, so C = 4. (3) y(0) = 2 > 0, so y = √(4 − x²), for −2 < x < 2 (dy/dx = −x/y is undefined where y = 0).$v3$, common_point_loss = $v3$Weak: “x² + y² = 4, valid for all real x.” It breaks step 3: y(0) = 2 picks the upper branch, and the solution holds only where it is defined and differentiable.$v3$, practice_bridge = $v3$7.8 applies the same steps to dy/dt = ky; once the solution is written as y = Aeᵏᵗ, A = y(0), the amount at t = 0.$v3$, quick_take = null where subject_key='ap_calculus_bc' and status='published' and topic_code='7.7' and md5(concat_ws('|',core_idea,what_students_need_to_understand,how_this_becomes_points,answer_move,common_point_loss,practice_bridge,quick_take)) = '5153dec1a6de2569c55e013486f80c46';
get diagnostics n = row_count; if n <> 1 then raise exception 'guard failed for 7.7'; end if; total := total + n;
update app.topic_explainers set core_idea = $v3$- dy/dt = ky (rate proportional to the amount) has solution y = y₀eᵏᵗ, where y₀ = y(0).
- The solution may be used or interpreted without deriving it (CED).$v3$, what_students_need_to_understand = $v3$k = (dy/dt)/y (y ≠ 0), the rate per unit of the current amount:

| k | Behaviour (y₀ > 0) |
| k > 0 | exponential growth |
| k < 0 | exponential decay toward 0 |$v3$, how_this_becomes_points = $v3$1. Recognize dy/dt = ky (rate proportional to the amount) and write y = y₀eᵏᵗ directly; it need not be derived.
2. Put in y₀ and k from the data (find k from a second data point if it is not given).
3. Interpret the sign of k in context (growth or decay), and evaluate y if a value is asked.$v3$, answer_move = $v3$Full credit: A quantity decays at a rate proportional to its amount, with k = −0.3 and y₀ = 50. (1) dy/dt = ky, so y = y₀eᵏᵗ, used directly. (2) y = 50e^(−0.3t). (3) k = −0.3 < 0, so the model is exponential decay toward 0.$v3$, common_point_loss = $v3$Weak: Re-derives y = y₀eᵏᵗ by separation before using it, treating that as required. It misreads step 1: once dy/dt = ky is recognized, the CED lets the solution be used or interpreted without the derivation.$v3$, practice_bridge = $v3$7.6's separation derives y = y₀eᵏᵗ from dy/dt = ky when a question asks you to show it: ∫ (1/y) dy = ∫ k dt, for y ≠ 0.$v3$, quick_take = null where subject_key='ap_calculus_bc' and status='published' and topic_code='7.8' and md5(concat_ws('|',core_idea,what_students_need_to_understand,how_this_becomes_points,answer_move,common_point_loss,practice_bridge,quick_take)) = 'a929a5f544992b2e968a073bc49ea432';
get diagnostics n = row_count; if n <> 1 then raise exception 'guard failed for 7.8'; end if; total := total + n;
if total <> 7 then raise exception 'expected 7, got %', total; end if;
end
$mig$;
