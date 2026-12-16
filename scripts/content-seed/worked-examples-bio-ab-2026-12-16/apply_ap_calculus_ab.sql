DO $do$
DECLARE n int; tot int := 0;
BEGIN
  update app.topic_explainers set mini_example_question=$fx$(Illustrative example.) Water enters at a rate of r(t) liters per minute, where r rises linearly from 2 at t = 0 to 6 at t = 4 minutes. Find how much water entered from t = 0 to t = 4 minutes.$fx$, weak_answer=$fx$r(4) = 6 L/min, so 6 L entered from t = 0 to t = 4.$fx$, point_attaining_answer=$fx$1. The rate is r(t), in L/min, over the interval [0, 4] minutes; r rises linearly from 2 at t = 0 to 6 at t = 4.
2. The area under r on [0, 4] is a trapezoid: 4 × (2 + 6)/2 = 16.
3. 16 liters of water entered from t = 0 to t = 4 minutes.$fx$, updated_at=now()
   where subject_key='ap_calculus_ab' and topic_code='6.1' and status='published' and md5(concat_ws('|',mini_example_question,weak_answer,point_attaining_answer))='829e1d82ed306791d21c459f8b1ef8a1';
  get diagnostics n = row_count; if n <> 1 then raise exception 'ap_calculus_ab 6.1: % rows', n; end if; tot := tot + n;
  update app.topic_explainers set mini_example_question=$fx$(Illustrative example.) Find ∫ (x² + 1)/(x + 1) dx.$fx$, weak_answer=$fx$∫ (x² + 1)/(x + 1) dx = (x³/3 + x)/(x²/2 + x) + C.$fx$, point_attaining_answer=$fx$1. The numerator has degree 2 ≥ degree 1 of the denominator, so divide.
2. (x² + 1)/(x + 1) = x − 1 + 2/(x + 1).
3. ∫ (x² + 1)/(x + 1) dx = x²/2 − x + 2 ln|x + 1| + C.$fx$, updated_at=now()
   where subject_key='ap_calculus_ab' and topic_code='6.10' and status='published' and md5(concat_ws('|',mini_example_question,weak_answer,point_attaining_answer))='3b107a939b9d1fafeb981502589dc268';
  get diagnostics n = row_count; if n <> 1 then raise exception 'ap_calculus_ab 6.10: % rows', n; end if; tot := tot + n;
  update app.topic_explainers set mini_example_question=$fx$(Illustrative example.) Find ∫ (x³ + 1)/x dx and check your answer.$fx$, weak_answer=$fx$Let u = x³ + 1, so ∫ (x³ + 1)/x dx = ∫ (u/x) dx = u²/(2x) + C.$fx$, point_attaining_answer=$fx$1. The numerator has degree 3 ≥ denominator degree 1, so divide.
2. (x³ + 1)/x = x² + x⁻¹, so the integral is x³/3 + ln|x| + C.
3. Check: d/dx (x³/3 + ln|x| + C) gives x² + 1/x, the integrand.$fx$, updated_at=now()
   where subject_key='ap_calculus_ab' and topic_code='6.14' and status='published' and md5(concat_ws('|',mini_example_question,weak_answer,point_attaining_answer))='311ced14f85015cf16821d70f49b03c2';
  get diagnostics n = row_count; if n <> 1 then raise exception 'ap_calculus_ab 6.14: % rows', n; end if; tot := tot + n;
  update app.topic_explainers set mini_example_question=$fx$(Illustrative example.) A rate r(t), in gallons per hour, has r(0) = 3, r(2) = 5, r(5) = 9 and r(6) = 12, with t in hours. Use a right Riemann sum with the subintervals given by these t-values to estimate ∫ from 0 to 6 of r(t) dt.$fx$, weak_answer=$fx$Right sum = 2(5 + 9 + 12) = 52 gallons.$fx$, point_attaining_answer=$fx$1. The subinterval widths are 2 − 0 = 2, 5 − 2 = 3 and 6 − 5 = 1.
2. The right-endpoint heights are r(2) = 5, r(5) = 9 and r(6) = 12.
3. 2 × 5 + 3 × 9 + 1 × 12 = 10 + 27 + 12 = 49, so the right-sum estimate is 49 gallons.$fx$, updated_at=now()
   where subject_key='ap_calculus_ab' and topic_code='6.2' and status='published' and md5(concat_ws('|',mini_example_question,weak_answer,point_attaining_answer))='953e76022a34445ddaf321b6741f4518';
  get diagnostics n = row_count; if n <> 1 then raise exception 'ap_calculus_ab 6.2: % rows', n; end if; tot := tot + n;
  update app.topic_explainers set mini_example_question=$fx$(Illustrative example.) Write lim n→∞ Σ (i = 1 to n) (1 + 2i/n)²(2/n) as a definite integral and evaluate it.$fx$, weak_answer=$fx$lim n→∞ Σ (i = 1 to n) (1 + 2i/n)²(2/n) = ∫ from 0 to 2 of x² dx.$fx$, point_attaining_answer=$fx$1. Δx = 2/n and xᵢ = 1 + iΔx, so a = 1 and b = 1 + 2 = 3.
2. f(xᵢ) = xᵢ², so f(x) = x².
3. The limit is ∫ from 1 to 3 of x² dx, which equals 26/3.$fx$, updated_at=now()
   where subject_key='ap_calculus_ab' and topic_code='6.3' and status='published' and md5(concat_ws('|',mini_example_question,weak_answer,point_attaining_answer))='3389738d3df5b38306cb0ab65994e896';
  get diagnostics n = row_count; if n <> 1 then raise exception 'ap_calculus_ab 6.3: % rows', n; end if; tot := tot + n;
  update app.topic_explainers set mini_example_question=$fx$(Illustrative example.) Let h(x) = ∫ from 0 to x² of cos t dt. Find h′(x) and h′(√π).$fx$, weak_answer=$fx$h(x) = ∫ from 0 to x² of cos t dt, so h′(x) = cos(x²) and h′(√π) = −1.$fx$, point_attaining_answer=$fx$1. For F(u) = ∫ from 0 to u of cos t dt, the Fundamental Theorem of Calculus gives F′(u) = cos u.
2. h(x) = F(x²), so by the chain rule h′(x) = cos(x²)·2x.
3. h′(√π) = cos(π)·2√π = −2√π.$fx$, updated_at=now()
   where subject_key='ap_calculus_ab' and topic_code='6.4' and status='published' and md5(concat_ws('|',mini_example_question,weak_answer,point_attaining_answer))='4597cbd679c04f63c63ee9956f141670';
  get diagnostics n = row_count; if n <> 1 then raise exception 'ap_calculus_ab 6.4: % rows', n; end if; tot := tot + n;
  update app.topic_explainers set mini_example_question=$fx$(Illustrative example.) The graph of f is positive on (0, 5) and decreasing on (3, 5). For the accumulation function F of f, determine whether F is increasing or decreasing on (3, 5) and whether it is concave up or down there. Justify your answer.$fx$, weak_answer=$fx$F is decreasing on (3, 5) because the graph of f is going down there.$fx$, point_attaining_answer=$fx$1. F′(x) = f(x).
2. On (3, 5), f(x) > 0 while f is decreasing.
3. F is increasing on (3, 5) because F′ = f > 0 there, and concave down there because F′ = f is decreasing.$fx$, updated_at=now()
   where subject_key='ap_calculus_ab' and topic_code='6.5' and status='published' and md5(concat_ws('|',mini_example_question,weak_answer,point_attaining_answer))='95bf6b6ae9a60bb083fbeba3d5879f6c';
  get diagnostics n = row_count; if n <> 1 then raise exception 'ap_calculus_ab 6.5: % rows', n; end if; tot := tot + n;
  update app.topic_explainers set mini_example_question=$fx$(Illustrative example.) On [0, 3], the graph of f is above the x-axis and bounds an area of 4; on [3, 5], it is below the x-axis and bounds an area of 2. Find ∫ from 5 to 0 of f(x) dx.$fx$, weak_answer=$fx$∫ from 5 to 0 of f(x) dx = 4 + 2 = 6.$fx$, point_attaining_answer=$fx$1. ∫ from 5 to 0 of f = −(∫ from 0 to 3 of f + ∫ from 3 to 5 of f).
2. The pieces are 4 and −2, since the area on [3, 5] is below the axis.
3. ∫ from 5 to 0 of f(x) dx = −(4 − 2) = −2.$fx$, updated_at=now()
   where subject_key='ap_calculus_ab' and topic_code='6.6' and status='published' and md5(concat_ws('|',mini_example_question,weak_answer,point_attaining_answer))='da4200f6868ea47a2f2d94ac832a2d4a';
  get diagnostics n = row_count; if n <> 1 then raise exception 'ap_calculus_ab 6.6: % rows', n; end if; tot := tot + n;
  update app.topic_explainers set mini_example_question=$fx$(Illustrative example.) Water in a tank changes at r(t) = 2t − 6 gallons per hour. Find ∫ from 1 to 3 of r(t) dt and interpret it in context.$fx$, weak_answer=$fx$F(1) − F(3) = 4, so 4 gallons were added.$fx$, point_attaining_answer=$fx$1. F(t) = t² − 6t is an antiderivative, since F′(t) = 2t − 6.
2. ∫ from 1 to 3 of r(t) dt = F(3) − F(1) = (−9) − (−5) = −4.
3. The water decreased by 4 gallons from t = 1 to t = 3 hours.$fx$, updated_at=now()
   where subject_key='ap_calculus_ab' and topic_code='6.7' and status='published' and md5(concat_ws('|',mini_example_question,weak_answer,point_attaining_answer))='db0fa98dc80c392bd1d4778eb243de02';
  get diagnostics n = row_count; if n <> 1 then raise exception 'ap_calculus_ab 6.7: % rows', n; end if; tot := tot + n;
  update app.topic_explainers set mini_example_question=$fx$(Illustrative example.) Find ∫ (3x² − 4/x³) dx and check your answer.$fx$, weak_answer=$fx$∫ (3x² − 4x⁻³) dx = 6x + 12x⁻⁴.$fx$, point_attaining_answer=$fx$1. Rewrite the integrand as 3x² − 4x⁻³.
2. Reverse the power rule term by term: 3·x³/3 − 4·x⁻²/(−2) = x³ + 2x⁻².
3. ∫ (3x² − 4/x³) dx = x³ + 2x⁻² + C; check: d/dx gives 3x² − 4x⁻³.$fx$, updated_at=now()
   where subject_key='ap_calculus_ab' and topic_code='6.8' and status='published' and md5(concat_ws('|',mini_example_question,weak_answer,point_attaining_answer))='60ee3d77129ff90e8896efbf6a4599b6';
  get diagnostics n = row_count; if n <> 1 then raise exception 'ap_calculus_ab 6.8: % rows', n; end if; tot := tot + n;
  update app.topic_explainers set mini_example_question=$fx$(Illustrative example.) Evaluate ∫ from 0 to 1 of 2x(x² + 1)³ dx.$fx$, weak_answer=$fx$u = x² + 1, so ∫ from 0 to 1 of 2x(x² + 1)³ dx = ∫ from 0 to 1 of u³ du = 1/4.$fx$, point_attaining_answer=$fx$1. Let u = x² + 1, so du = 2x dx.
2. x = 0 gives u = 1 and x = 1 gives u = 2, so the integral becomes ∫ from 1 to 2 of u³ du.
3. u⁴/4 from 1 to 2 = 16/4 − 1/4 = 15/4.$fx$, updated_at=now()
   where subject_key='ap_calculus_ab' and topic_code='6.9' and status='published' and md5(concat_ws('|',mini_example_question,weak_answer,point_attaining_answer))='1a15865638e89d903f51c65750ef5bfe';
  get diagnostics n = row_count; if n <> 1 then raise exception 'ap_calculus_ab 6.9: % rows', n; end if; tot := tot + n;
  update app.topic_explainers set mini_example_question=$fx$(Illustrative example.) Write a differential equation for this statement: "A population P grows at a rate proportional to P."$fx$, weak_answer=$fx$The population grows at a rate proportional to P, so P = kt.$fx$, point_attaining_answer=$fx$1. The quantity is the population P, changing with time t.
2. The rate depends on P, with constant of proportionality k.
3. dP/dt = kP.$fx$, updated_at=now()
   where subject_key='ap_calculus_ab' and topic_code='7.1' and status='published' and md5(concat_ws('|',mini_example_question,weak_answer,point_attaining_answer))='b7a1c66eb92c8b15ed1837b1977e31e0';
  get diagnostics n = row_count; if n <> 1 then raise exception 'ap_calculus_ab 7.1: % rows', n; end if; tot := tot + n;
  update app.topic_explainers set mini_example_question=$fx$(Illustrative example.) Verify that y = 3e²ˣ is a solution of dy/dx = 2y with y = 3 at x = 0.$fx$, weak_answer=$fx$y = 3e²ˣ gives y(0) = 3, so it solves dy/dx = 2y with y(0) = 3.$fx$, point_attaining_answer=$fx$1. For y = 3e²ˣ, dy/dx = 6e²ˣ.
2. The right-hand side is 2y = 2 · 3e²ˣ = 6e²ˣ.
3. Both sides equal 6e²ˣ for every x, and at x = 0, y = 3e⁰ = 3, so y = 3e²ˣ solves the equation and meets the initial condition.$fx$, updated_at=now()
   where subject_key='ap_calculus_ab' and topic_code='7.2' and status='published' and md5(concat_ws('|',mini_example_question,weak_answer,point_attaining_answer))='36093c80d14105f43e548ad93ffc0090';
  get diagnostics n = row_count; if n <> 1 then raise exception 'ap_calculus_ab 7.2: % rows', n; end if; tot := tot + n;
  update app.topic_explainers set mini_example_question=$fx$(Illustrative example.) For dy/dx = xy, find the slope at (0, 1), (1, 1), (1, −1) and (2, 1), and describe the segment you would draw at each point in a slope field.$fx$, weak_answer=$fx$At (1, −1), the segment rises to the right.$fx$, point_attaining_answer=$fx$1. dy/dx = xy gives slopes of 0 at (0, 1), 1 at (1, 1), −1 at (1, −1) and 2 at (2, 1).
2. At (0, 1) the segment is horizontal; at (1, 1) it rises with slope 1.
3. At (1, −1) it falls with slope −1; at (2, 1) it rises and is steeper.$fx$, updated_at=now()
   where subject_key='ap_calculus_ab' and topic_code='7.3' and status='published' and md5(concat_ws('|',mini_example_question,weak_answer,point_attaining_answer))='82ccf654241d843d6579a1a27c7db613';
  get diagnostics n = row_count; if n <> 1 then raise exception 'ap_calculus_ab 7.3: % rows', n; end if; tot := tot + n;
  update app.topic_explainers set mini_example_question=$fx$(Illustrative example.) For a slope field of dy/dx = 2 − y, describe the behavior of the solution through (0, 0) and justify your answer.$fx$, weak_answer=$fx$The solution increases at x = 2 because the segments there are above the x-axis.$fx$, point_attaining_answer=$fx$1. At (0, 0), dy/dx = 2 − 0 = 2 > 0.
2. Along y = 2, every segment is horizontal, since dy/dx = 2 − 2 = 0.
3. The solution increases because dy/dx = 2 − y > 0 while y < 2, rising more slowly as y nears 2, where the slopes shrink toward 0.$fx$, updated_at=now()
   where subject_key='ap_calculus_ab' and topic_code='7.4' and status='published' and md5(concat_ws('|',mini_example_question,weak_answer,point_attaining_answer))='6318819c0579b8a44b079cd313773c29';
  get diagnostics n = row_count; if n <> 1 then raise exception 'ap_calculus_ab 7.4: % rows', n; end if; tot := tot + n;
  update app.topic_explainers set mini_example_question=$fx$(Illustrative example.) Find the general solution of dy/dx = xe⁻ʸ.$fx$, weak_answer=$fx$eʸ = x²/2, so y = ln(x²/2).$fx$, point_attaining_answer=$fx$1. Separate the variables: eʸ dy = x dx.
2. ∫ eʸ dy = ∫ x dx gives eʸ = x²/2 + C.
3. y = ln(x²/2 + C).$fx$, updated_at=now()
   where subject_key='ap_calculus_ab' and topic_code='7.6' and status='published' and md5(concat_ws('|',mini_example_question,weak_answer,point_attaining_answer))='5c68a5ebda4558d13903f67d1846c266';
  get diagnostics n = row_count; if n <> 1 then raise exception 'ap_calculus_ab 7.6: % rows', n; end if; tot := tot + n;
  update app.topic_explainers set mini_example_question=$fx$(Illustrative example.) Find the particular solution of dy/dx = xy² with y = 1 at x = 0, and state its domain.$fx$, weak_answer=$fx$For dy/dx = xy² with y(0) = 1: dy/dx = 0 at (0, 1), so C = 0.$fx$, point_attaining_answer=$fx$1. Separate and integrate: (1/y²) dy = x dx, so −1/y = x²/2 + C.
2. At (0, 1): −1 = 0 + C, so C = −1.
3. −1/y = x²/2 − 1 gives y = 2/(2 − x²), for −√2 < x < √2 (the interval containing x = 0).$fx$, updated_at=now()
   where subject_key='ap_calculus_ab' and topic_code='7.7' and status='published' and md5(concat_ws('|',mini_example_question,weak_answer,point_attaining_answer))='5f7c1850e83cde567cc3b46dbd43d4b7';
  get diagnostics n = row_count; if n <> 1 then raise exception 'ap_calculus_ab 7.7: % rows', n; end if; tot := tot + n;
  update app.topic_explainers set mini_example_question=$fx$(Illustrative numbers.) An amount y satisfies dy/dt = ky, with y = 100 g at t = 0 and y = 80 g at t = 1 year. Find k and interpret its sign, then find y at t = 3 years.$fx$, weak_answer=$fx$It lost 20 g in the first year, so y = 100 − 20t, which gives 40 g at t = 3.$fx$, point_attaining_answer=$fx$1. A rate proportional to the amount gives y = 100eᵏᵗ.
2. 80 = 100eᵏ, so k = ln 0.8 ≈ −0.223 per year; k < 0, so the amount decays.
3. At t = 3: y = 100e³ᵏ = 100(0.8)³ = 51.2 g.$fx$, updated_at=now()
   where subject_key='ap_calculus_ab' and topic_code='7.8' and status='published' and md5(concat_ws('|',mini_example_question,weak_answer,point_attaining_answer))='7fa2a74f26c4aa9391eeb208f03b5df0';
  get diagnostics n = row_count; if n <> 1 then raise exception 'ap_calculus_ab 7.8: % rows', n; end if; tot := tot + n;
  update app.topic_explainers set mini_example_question=$fx$(Illustrative numbers.) Water flows in at r(t) = t² liters per hour for 0 ≤ t ≤ 2. Find the average value of r on 0 ≤ t ≤ 2 and interpret it in context.$fx$, weak_answer=$fx$Average value = (r(2) − r(0))/(2 − 0) = 2.$fx$, point_attaining_answer=$fx$1. Average value = (1/(2 − 0)) ∫ from 0 to 2 t² dt.
2. ∫ from 0 to 2 t² dt = 8/3, so the average value = (1/2)(8/3) = 4/3.
3. The average flow rate over the 2 hours is 4/3 ≈ 1.333 liters per hour.$fx$, updated_at=now()
   where subject_key='ap_calculus_ab' and topic_code='8.1' and status='published' and md5(concat_ws('|',mini_example_question,weak_answer,point_attaining_answer))='426d97de282d188608f203e483efdb03';
  get diagnostics n = row_count; if n <> 1 then raise exception 'ap_calculus_ab 8.1: % rows', n; end if; tot := tot + n;
  update app.topic_explainers set mini_example_question=$fx$(Illustrative numbers.) The region bounded by y = √x, y = 2 and x = 0 is revolved about the line y = 2. Find the volume of the resulting solid.$fx$, weak_answer=$fx$R = √x, so V = π ∫ from 0 to 4 x dx = 8π.$fx$, point_attaining_answer=$fx$1. The line y = 2 is above the curve, so R(x) = 2 − √x.
2. Slice area = π(2 − √x)².
3. V = ∫ from 0 to 4 π(4 − 4√x + x) dx = π(16 − 64/3 + 8) = 8π/3.$fx$, updated_at=now()
   where subject_key='ap_calculus_ab' and topic_code='8.10' and status='published' and md5(concat_ws('|',mini_example_question,weak_answer,point_attaining_answer))='bf5c71e45516f6279f1a7096781a89ae';
  get diagnostics n = row_count; if n <> 1 then raise exception 'ap_calculus_ab 8.10: % rows', n; end if; tot := tot + n;
  update app.topic_explainers set mini_example_question=$fx$(Illustrative numbers.) The region between y = x and y = x² is revolved about the x-axis. Find the volume of the resulting solid.$fx$, weak_answer=$fx$V = π ∫ from 0 to 1 (x − x²)² dx = π/30.$fx$, point_attaining_answer=$fx$1. x = x² gives x = 0 and x = 1; the outer radius is R = x and the inner radius is r = x².
2. Slice area = π(x² − x⁴).
3. V = π ∫ from 0 to 1 (x² − x⁴) dx = π(1/3 − 1/5) = 2π/15.$fx$, updated_at=now()
   where subject_key='ap_calculus_ab' and topic_code='8.11' and status='published' and md5(concat_ws('|',mini_example_question,weak_answer,point_attaining_answer))='9c1c9b64283e5b4136bfaef5439a1f24';
  get diagnostics n = row_count; if n <> 1 then raise exception 'ap_calculus_ab 8.11: % rows', n; end if; tot := tot + n;
  update app.topic_explainers set mini_example_question=$fx$(Illustrative numbers.) The region between y = x and y = x² for 0 ≤ x ≤ 1 is revolved about the line y = −1. Find the volume of the resulting solid.$fx$, weak_answer=$fx$V = π ∫ from 0 to 1 (x² − x⁴) dx.$fx$, point_attaining_answer=$fx$1. The line y = −1 is below the region, so y = x is the farther boundary and y = x² the nearer one.
2. R = x − (−1) = x + 1 and r = x² + 1.
3. V = π ∫ from 0 to 1 ((x + 1)² − (x² + 1)²) dx = π ∫ from 0 to 1 (2x − x² − x⁴) dx = π(1 − 1/3 − 1/5) = 7π/15.$fx$, updated_at=now()
   where subject_key='ap_calculus_ab' and topic_code='8.12' and status='published' and md5(concat_ws('|',mini_example_question,weak_answer,point_attaining_answer))='5a804f9092bcc29dded7c1f0ebe4d492';
  get diagnostics n = row_count; if n <> 1 then raise exception 'ap_calculus_ab 8.12: % rows', n; end if; tot := tot + n;
  update app.topic_explainers set mini_example_question=$fx$(Illustrative numbers.) An object moves with velocity v(t) = t − 2 m/s for 0 ≤ t ≤ 4. Find the total distance traveled over 0 ≤ t ≤ 4.$fx$, weak_answer=$fx$Distance = ∫ from 0 to 4 (t − 2) dt = 0 m.$fx$, point_attaining_answer=$fx$1. Total distance is asked, so integrate the speed |v(t)|.
2. v changes sign at t = 2: ∫ from 0 to 2 (2 − t) dt + ∫ from 2 to 4 (t − 2) dt = 2 + 2 = 4 m.
3. The total distance is 4 m. (The displacement is 0 m.)$fx$, updated_at=now()
   where subject_key='ap_calculus_ab' and topic_code='8.2' and status='published' and md5(concat_ws('|',mini_example_question,weak_answer,point_attaining_answer))='783d8f5d49f8c381ac1c4b16736d2cf9';
  get diagnostics n = row_count; if n <> 1 then raise exception 'ap_calculus_ab 8.2: % rows', n; end if; tot := tot + n;
  update app.topic_explainers set mini_example_question=$fx$(Illustrative numbers.) A tank holds 50 gallons at t = 0, and water enters at r(t) = 6t gallons per hour. Find the amount of water in the tank at t = 3 hours.$fx$, weak_answer=$fx$∫ from 0 to 3 6t dt = 27 gallons per hour.$fx$, point_attaining_answer=$fx$1. r(t) is the rate, in gallons per hour.
2. ∫ from 0 to 3 6t dt = 27 gallons.
3. Amount at t = 3 hours: 50 + 27 = 77 gallons.$fx$, updated_at=now()
   where subject_key='ap_calculus_ab' and topic_code='8.3' and status='published' and md5(concat_ws('|',mini_example_question,weak_answer,point_attaining_answer))='4892f402270be84a4a5228f916bf31a2';
  get diagnostics n = row_count; if n <> 1 then raise exception 'ap_calculus_ab 8.3: % rows', n; end if; tot := tot + n;
  update app.topic_explainers set mini_example_question=$fx$(Illustrative numbers.) Find the area of the region between y = x and y = x².$fx$, weak_answer=$fx$Area = ∫ from 0 to 1 (x² − x) dx = −1/6.$fx$, point_attaining_answer=$fx$1. x = x² gives x = 0 and x = 1.
2. At x = 1/2, x = 0.5 > x² = 0.25, so y = x is on top.
3. Area = ∫ from 0 to 1 (x − x²) dx = 1/2 − 1/3 = 1/6.$fx$, updated_at=now()
   where subject_key='ap_calculus_ab' and topic_code='8.4' and status='published' and md5(concat_ws('|',mini_example_question,weak_answer,point_attaining_answer))='4ec0ae793f276ab8a38f444442fc8542';
  get diagnostics n = row_count; if n <> 1 then raise exception 'ap_calculus_ab 8.4: % rows', n; end if; tot := tot + n;
  update app.topic_explainers set mini_example_question=$fx$(Illustrative numbers.) Find the area of the region between x = y² and x = y + 2.$fx$, weak_answer=$fx$The curves meet at (1, −1) and (4, 2), so Area = ∫ from 1 to 4 ((y + 2) − y²) dy.$fx$, point_attaining_answer=$fx$1. y² = y + 2 gives y = −1 and y = 2.
2. At y = 0, y + 2 = 2 > y² = 0, so x = y + 2 is on the right.
3. Area = ∫ from −1 to 2 (y + 2 − y²) dy = 10/3 − (−7/6) = 9/2.$fx$, updated_at=now()
   where subject_key='ap_calculus_ab' and topic_code='8.5' and status='published' and md5(concat_ws('|',mini_example_question,weak_answer,point_attaining_answer))='d303808ceff9c523cd727a45fc5a5a64';
  get diagnostics n = row_count; if n <> 1 then raise exception 'ap_calculus_ab 8.5: % rows', n; end if; tot := tot + n;
  update app.topic_explainers set mini_example_question=$fx$(Illustrative numbers.) Find the total area of the region between y = x³ and y = x.$fx$, weak_answer=$fx$Area = ∫ from −1 to 1 (x − x³) dx = 0.$fx$, point_attaining_answer=$fx$1. x³ = x gives x = −1, 0, 1.
2. At x = −1/2, x³ = −1/8 > −1/2, so x³ is on top on (−1, 0); at x = 1/2, x is on top on (0, 1).
3. Area = ∫ from −1 to 0 (x³ − x) dx + ∫ from 0 to 1 (x − x³) dx = 1/4 + 1/4 = 1/2.$fx$, updated_at=now()
   where subject_key='ap_calculus_ab' and topic_code='8.6' and status='published' and md5(concat_ws('|',mini_example_question,weak_answer,point_attaining_answer))='069d4b2b606cbb58e5a226f7a6ae8dce';
  get diagnostics n = row_count; if n <> 1 then raise exception 'ap_calculus_ab 8.6: % rows', n; end if; tot := tot + n;
  update app.topic_explainers set mini_example_question=$fx$(Illustrative numbers.) A solid's base is the region under y = √x for 0 ≤ x ≤ 4. Cross sections perpendicular to the x-axis are squares. Find the volume of the solid.$fx$, weak_answer=$fx$V = ∫ from 0 to 4 √x dx.$fx$, point_attaining_answer=$fx$1. The side of a slice is s = √x − 0 = √x.
2. A(x) = (√x)² = x.
3. V = ∫ from 0 to 4 x dx = 8.$fx$, updated_at=now()
   where subject_key='ap_calculus_ab' and topic_code='8.7' and status='published' and md5(concat_ws('|',mini_example_question,weak_answer,point_attaining_answer))='6f2fc7f9b55fc1c66cec88e7c5f03468';
  get diagnostics n = row_count; if n <> 1 then raise exception 'ap_calculus_ab 8.7: % rows', n; end if; tot := tot + n;
  update app.topic_explainers set mini_example_question=$fx$(Illustrative numbers.) A solid's base is the region under y = √x for 0 ≤ x ≤ 4. Cross sections perpendicular to the x-axis are semicircles with diameters in the base. Find the volume of the solid.$fx$, weak_answer=$fx$A(x) = (√x)² = x, so V = 8.$fx$, point_attaining_answer=$fx$1. The cross sections are semicircles with diameter s = √x.
2. A(x) = (1/2)π(√x/2)² = πx/8.
3. V = ∫ from 0 to 4 πx/8 dx = π.$fx$, updated_at=now()
   where subject_key='ap_calculus_ab' and topic_code='8.8' and status='published' and md5(concat_ws('|',mini_example_question,weak_answer,point_attaining_answer))='384a6db15e7f1b475c8d03be04d8d5e5';
  get diagnostics n = row_count; if n <> 1 then raise exception 'ap_calculus_ab 8.8: % rows', n; end if; tot := tot + n;
  update app.topic_explainers set mini_example_question=$fx$(Illustrative numbers.) The region under y = √x for 0 ≤ x ≤ 4 is revolved about the x-axis. Find the volume of the resulting solid.$fx$, weak_answer=$fx$The slice is 2√x across, so V = π ∫ from 0 to 4 (2√x)² dx = 32π.$fx$, point_attaining_answer=$fx$1. R(x) = √x − 0 = √x.
2. Slice area = π(√x)² = πx.
3. V = ∫ from 0 to 4 πx dx = 8π.$fx$, updated_at=now()
   where subject_key='ap_calculus_ab' and topic_code='8.9' and status='published' and md5(concat_ws('|',mini_example_question,weak_answer,point_attaining_answer))='8c54bd09584abca44942ee0cf08971ed';
  get diagnostics n = row_count; if n <> 1 then raise exception 'ap_calculus_ab 8.9: % rows', n; end if; tot := tot + n;
  if tot <> 30 then raise exception 'total %', tot; end if;
END
$do$;
