do $mig$
declare n int; total int := 0;
begin
update app.topic_explainers set core_idea = $v3$- Period: input length per cycle (seconds per cycle, radians per cycle). Frequency: cycles per unit of input.
- frequency = 1/period, so using one as the other inverts the value; it is not a rounding difference.$v3$, what_students_need_to_understand = $v3$The units of the given number decide which one it is:

| Context says | It is | The other one |
| One rotation every 4 seconds | Period: 4 s per rotation | Frequency: 1/4 rotation per second |
| n cycles per second | Frequency: n per second | Period: 1/n s per cycle |$v3$, how_this_becomes_points = $v3$1. Read the units of the given number: input per cycle is a period; cycles per unit of input is a frequency.
2. If the question asks for the other quantity, take the reciprocal and state its units.$v3$, answer_move = $v3$Full credit: (1) “5 times per second” is a frequency of 5 cycles per second. (2) Period = 1/5 = 0.2 seconds per cycle.$v3$, common_point_loss = $v3$Weak: “The signal repeats 5 times per second, so its period is 5 seconds.” It skips step 1: 5 is in cycles per second, a frequency, so the reciprocal in step 2 is never taken.$v3$, practice_bridge = $v3$In 3.7 this decision comes first: a period P gives |b| = 2π/P, while a frequency f gives |b| = 2πf.$v3$, quick_take = null where subject_key='ap_precalculus' and status='published' and topic_code='3.1' and md5(concat_ws('|',core_idea,what_students_need_to_understand,how_this_becomes_points,answer_move,common_point_loss,practice_bridge,quick_take)) = '754214ba23ba2a97f8ef41f5f343ec01';
get diagnostics n = row_count; if n <> 1 then raise exception 'guard failed for 3.1'; end if; total := total + n;
update app.topic_explainers set core_idea = $v3$- On the unit circle, cos θ is the x-coordinate and sin θ the y-coordinate of the point where the terminal ray meets the circle; both are defined for every angle.
- tan θ = sin θ/cos θ is undefined exactly where cos θ = 0: θ = π/2 + kπ, k an integer.$v3$, what_students_need_to_understand = $v3$On a circle of radius r, each function is a ratio, so it is undefined only where its denominator is 0:

| Function | Ratio | Undefined when |
| sin θ | y/r | never (r > 0) |
| cos θ | x/r | never (r > 0) |
| tan θ | y/x, the terminal ray's slope | x = 0: the ray is vertical |$v3$, how_this_becomes_points = $v3$1. Read cos θ as the x-coordinate and sin θ as the y-coordinate of the unit-circle point.
2. Before computing tan θ, check whether cos θ = 0; tan θ is undefined exactly there.$v3$, answer_move = $v3$Full credit: (1) sin θ (y) and cos θ (x) are defined for every angle. (2) tan θ = sin θ/cos θ divides by cos θ, which is 0 at θ = π/2 + kπ for any integer k, so tan θ is undefined exactly there.$v3$, common_point_loss = $v3$Weak: “tan θ is undefined at the same angles as sin θ, since both are trig functions.” It skips step 2: sine is never undefined, and the zeros of cos θ are never located.$v3$, practice_bridge = $v3$In 3.8 these angles, θ = π/2 + kπ, become the vertical asymptotes of the graph of y = tan θ.$v3$, quick_take = null where subject_key='ap_precalculus' and status='published' and topic_code='3.2' and md5(concat_ws('|',core_idea,what_students_need_to_understand,how_this_becomes_points,answer_move,common_point_loss,practice_bridge,quick_take)) = '06592d59256f93d0f178b6707536c921';
get diagnostics n = row_count; if n <> 1 then raise exception 'guard failed for 3.2'; end if; total := total + n;
update app.topic_explainers set core_idea = $v3$- For an angle whose terminal ray is not on an axis, the magnitude of sin θ or cos θ comes from the reference angle (the acute angle between the terminal ray and the x-axis); the sign comes from its quadrant. Axis angles: read the unit-circle point directly.
- These are two separate steps: a correct reference angle with the wrong sign is a wrong value.$v3$, what_students_need_to_understand = $v3$Reference angle for 0 < θ < 2π, by the quadrant of the terminal ray:

| Quadrant of θ | Reference angle |
| I | θ |
| II | π − θ |
| III | θ − π |
| IV | 2π − θ |$v3$, how_this_becomes_points = $v3$1. Find the reference angle and its exact value for the magnitude.
2. Find the quadrant of the original angle and apply its sign (cosine is x, sine is y) as a separate step.$v3$, answer_move = $v3$Full credit: (1) Reference angle π − 2π/3 = π/3, and cos(π/3) = 1/2. (2) 2π/3 is in Quadrant II, where x (cosine) is negative, so cos(2π/3) = −1/2.$v3$, common_point_loss = $v3$Weak: “The reference angle of 2π/3 is π/3, so cos(2π/3) = 1/2.” It skips step 2: the magnitude is right, but Quadrant II's sign is never applied.$v3$, practice_bridge = $v3$3.10 runs this in reverse: cos θ = −1/2 has reference angle π/3 and a negative x, so on [0, 2π) θ = 2π/3 or 4π/3.$v3$, quick_take = null where subject_key='ap_precalculus' and status='published' and topic_code='3.3' and md5(concat_ws('|',core_idea,what_students_need_to_understand,how_this_becomes_points,answer_move,common_point_loss,practice_bridge,quick_take)) = '3b70d784d6ea833bb876263a89c26420';
get diagnostics n = row_count; if n <> 1 then raise exception 'guard failed for 3.3'; end if; total := total + n;
update app.topic_explainers set core_idea = $v3$- y = sin θ graphs the unit-circle point's vertical coordinate and y = cos θ its horizontal coordinate, as θ runs over all real numbers.
- Both have range [−1, 1], and each output repeats every 2π as the point goes around again.$v3$, what_students_need_to_understand = $v3$One revolution read off the unit circle gives each graph's key points:

| θ | 0 | π/2 | π | 3π/2 | 2π |
| sin θ (y) | 0 | 1 | 0 | −1 | 0 |
| cos θ (x) | 1 | 0 | −1 | 0 | 1 |$v3$, how_this_becomes_points = $v3$1. Name the coordinate the function tracks: cos θ is x, sin θ is y.
2. Find the unit-circle point where that coordinate has the asked value or extreme.
3. Read the angle θ at that point, within the interval asked.$v3$, answer_move = $v3$Full credit: (Illustrative question, chosen for this model answer.) (1) cos θ is the x-coordinate of the unit-circle point. (2) x is smallest, −1, at the point (−1, 0). (3) That point is at θ = π, so on 0 ≤ θ < 2π the minimum is cos π = −1.$v3$, common_point_loss = $v3$Weak: (Illustrative question: on 0 ≤ θ < 2π, where is cos θ smallest?) “At θ = 3π/2, the lowest point of the circle.” It breaks step 1: the lowest point minimizes y = sin θ, not x = cos θ.$v3$, practice_bridge = $v3$3.6 transforms these base graphs: in y = 3 sin θ + 5 the range [−1, 1] becomes [2, 8], so the midline is y = 5 and the amplitude is 3.$v3$, quick_take = null where subject_key='ap_precalculus' and status='published' and topic_code='3.4' and md5(concat_ws('|',core_idea,what_students_need_to_understand,how_this_becomes_points,answer_move,common_point_loss,practice_bridge,quick_take)) = 'c5164bc10e455285f9f8d0cc833f4b6e';
get diagnostics n = row_count; if n <> 1 then raise exception 'guard failed for 3.4'; end if; total := total + n;
update app.topic_explainers set core_idea = $v3$- Either sine or cosine can model the same sinusoidal data once a phase shift is allowed, since cos θ = sin(θ + π/2); neither is the default.
- The data's starting value and direction decide which one needs no phase shift.$v3$, what_students_need_to_understand = $v3$Match the data's start (a > 0, b > 0):

| Data start | Model with no phase shift |
| Midline, increasing | a sin(bt) + d |
| Maximum | a cos(bt) + d |
| Midline, decreasing | −a sin(bt) + d |
| Minimum | −a cos(bt) + d |$v3$, how_this_becomes_points = $v3$1. Read the data's starting value (midline, maximum or minimum) and direction (increasing or decreasing).
2. Choose the function whose own start matches it, so no phase shift is needed; otherwise include the shift.$v3$, answer_move = $v3$Full credit: (1) The data start at the midline and are increasing. (2) That is sine's own start, so model with y = a sin(bt) + d (a > 0, b > 0) and no phase shift; a cosine model would need a phase shift to match.$v3$, common_point_loss = $v3$Weak: “Use y = a cos(bt) + d, since cosine is the usual default.” It skips step 1: the data start at the midline and increase, but this cosine model starts at its maximum.$v3$, practice_bridge = $v3$3.7 builds the full model from data: after choosing sine or cosine here, read the period, amplitude and midline from the data.$v3$, quick_take = null where subject_key='ap_precalculus' and status='published' and topic_code='3.5' and md5(concat_ws('|',core_idea,what_students_need_to_understand,how_this_becomes_points,answer_move,common_point_loss,practice_bridge,quick_take)) = '40fcdee3e6f8d4912e3b3c85725d0fbe';
get diagnostics n = row_count; if n <> 1 then raise exception 'guard failed for 3.5'; end if; total := total + n;
update app.topic_explainers set core_idea = $v3$- In y = a sin(b(θ + c)) + d (a ≠ 0, b ≠ 0), b sets a horizontal dilation by the factor 1/|b|; b is not a length, and the period is 2π/|b|.
- Factor b out before reading c: sin(2θ + π) = sin(2(θ + π/2)), so the phase shift is −π/2, not −π.$v3$, what_students_need_to_understand = $v3$A larger absolute value of b packs more cycles into 2π, so the period shrinks:

| b | Period | Graph compared with sin θ |
| 1/2 | 4π | stretched horizontally |
| 1 | 2π | same period |
| 4 | π/2 | compressed horizontally |
| −4 | π/2 | compressed horizontally; the sign of b does not change the period |$v3$, how_this_becomes_points = $v3$1. Write the function as a sin(b(θ + c)) + d and read b, factoring it out if needed.
2. Compute the period as 2π/|b|, as its own step; never report b itself as the period.$v3$, answer_move = $v3$Full credit: (1) y = sin(4θ) has b = 4. (2) Period = 2π/|4| = π/2, shorter than 2π because a larger |b| compresses the graph.$v3$, common_point_loss = $v3$Weak: “y = sin(4θ) has period 4, since b = 4.” It skips step 2: b sets the period through 2π/|b|; it is not the period.$v3$, practice_bridge = $v3$3.7 runs this backwards from data: a period measured between consecutive maxima gives |b| = 2π/period.$v3$, quick_take = null where subject_key='ap_precalculus' and status='published' and topic_code='3.6' and md5(concat_ws('|',core_idea,what_students_need_to_understand,how_this_becomes_points,answer_move,common_point_loss,practice_bridge,quick_take)) = '5fab3280d995241d5818a28bf2064f00';
get diagnostics n = row_count; if n <> 1 then raise exception 'guard failed for 3.6'; end if; total := total + n;
update app.topic_explainers set core_idea = $v3$- |b| = 2π × frequency: frequency counts cycles per unit of input, and b is not the frequency.
- Describe a model's behavior as increasing or decreasing and concave up or down; “the rate is increasing at an increasing rate” requires calculus and is not credited.$v3$, what_students_need_to_understand = $v3$Frequency, period and b are three different quantities for one repetition (input in seconds):

| Quantity | Units | From frequency f |
| Frequency | cycles per second | f |
| Period | seconds per cycle | 1/f |
| b (up to sign) | radians per second | 2πf |$v3$, how_this_becomes_points = $v3$1. Identify the given rate as a frequency (cycles per unit of input) or a period.
2. Convert: |b| = 2π × frequency (= 2π/period), as its own shown step.
3. Use that b in the sinusoidal model.$v3$, answer_move = $v3$Full credit: (1) 200 cycles per second is a frequency. (2) b = 2π × 200 = 400π (period 1/200 s). (3) The model is y = a sin(400π(t + c)) + d, with a, c and d from the context.$v3$, common_point_loss = $v3$Weak: “The frequency is 200 cycles per second, so b = 200.” It skips step 2: b = 200 gives a period of 2π/200 = π/100 s, not 1/200 s.$v3$, practice_bridge = $v3$3.10 solves equations built on these models, and the contextual domain (the inputs the model applies to) limits how many solutions count.$v3$, quick_take = null where subject_key='ap_precalculus' and status='published' and topic_code='3.7' and md5(concat_ws('|',core_idea,what_students_need_to_understand,how_this_becomes_points,answer_move,common_point_loss,practice_bridge,quick_take)) = '8e2d6ae8063b5b0c4e82b848c3dd3b44';
get diagnostics n = row_count; if n <> 1 then raise exception 'guard failed for 3.7'; end if; total := total + n;
update app.topic_explainers set core_idea = $v3$- tan θ is the slope of the terminal ray; rotating the ray by π keeps its slope, so tan(θ + π) = tan θ and the base period is π, not 2π.
- y = a tan(b(θ + c)) + d (a ≠ 0, b ≠ 0) has period π/|b|, half of the sine and cosine period 2π/|b|.$v3$, what_students_need_to_understand = $v3$Tangent compared with sine and cosine:

| Feature | sin θ, cos θ | tan θ |
| Base period | 2π | π |
| Range | [−1, 1] | all real numbers |
| Vertical asymptotes | none | θ = π/2 + kπ, where cos θ = 0 |$v3$, how_this_becomes_points = $v3$1. Read b from y = a tan(b(θ + c)) + d.
2. Use tangent's base period π, not 2π.
3. Compute the period as π/|b|.$v3$, answer_move = $v3$Full credit: (1) y = tan(2θ) has b = 2. (2) Tangent's base period is π. (3) Period = π/|2| = π/2.$v3$, common_point_loss = $v3$Weak: “y = tan(2θ) has period 2π/2 = π.” It breaks step 2: it uses the sine and cosine base period 2π, which doubles tangent's period.$v3$, practice_bridge = $v3$3.9 inverts one branch of this graph: between the asymptotes θ = −π/2 and θ = π/2 tangent takes every value once, so arctan's range is (−π/2, π/2).$v3$, quick_take = null where subject_key='ap_precalculus' and status='published' and topic_code='3.8' and md5(concat_ws('|',core_idea,what_students_need_to_understand,how_this_becomes_points,answer_move,common_point_loss,practice_bridge,quick_take)) = 'd0942db5202d0e56907c0e1728e0cba2';
get diagnostics n = row_count; if n <> 1 then raise exception 'guard failed for 3.8'; end if; total := total + n;
if total <> 8 then raise exception 'expected 8, got %', total; end if;
end
$mig$;
