do $do$ declare n int; t int:=0; begin
update app.topic_explainers set mini_example_question=$fx$Given only a boxplot of delivery times with a longer right whisker and a median line closer to Q1 than to Q3, a student describes the distribution as approximately normal.$fx$ where subject_key='ap_statistics' and topic_code='1.6' and status='published' and md5(concat_ws('|',mini_example_question,weak_answer,point_attaining_answer))='61c2dac505e3211b4dd7e9b9a4d53bcb';
get diagnostics n=row_count; if n<>1 then raise exception 'guard failed: %', $fx$ap_statistics|w|1.6$fx$; end if; t:=t+n;
update app.topic_explainers set point_attaining_answer=$fx$Averaging the two group medians is not a valid way to find the combined dataset's median.

Re-sort all 10 values into one ordered list and take the mean of the 5th and 6th values. That will only coincidentally equal 16: the two separate medians don't, in general, determine the combined median.$fx$ where subject_key='ap_statistics' and topic_code='1.7' and status='published' and md5(concat_ws('|',mini_example_question,weak_answer,point_attaining_answer))='9d09c6ebfc246aeb695b3fd9b437ca2c';
get diagnostics n=row_count; if n<>1 then raise exception 'guard failed: %', $fx$ap_statistics|w|1.7$fx$; end if; t:=t+n;
update app.topic_explainers set point_attaining_answer=$fx$220 grams is 2 SD above the mean: z = (220-180)/20 = 2.0.

The empirical rule puts 95% within 2 SD, leaving 5% split evenly between both tails, so 2.5% is above 220 grams. As a proportion that is 0.025, not 2.5.

Reporting '2.5' without converting to the 0-to-1 scale (or explicitly labeling it 2.5%) gives an answer 100 times too large.$fx$ where subject_key='ap_statistics' and topic_code='2.11' and status='published' and md5(concat_ws('|',mini_example_question,weak_answer,point_attaining_answer))='9f772b6700692eac4a5440bedfb9f20e';
get diagnostics n=row_count; if n<>1 then raise exception 'guard failed: %', $fx$ap_statistics|w|2.11$fx$; end if; t:=t+n;
update app.topic_explainers set point_attaining_answer=$fx$Let p1 = the true proportion of all grade 9 students at this school who use the study app, and p2 = the true proportion of all grade 12 students at this school who use it.

H0: p1=p2 (equivalently, p1-p2=0); Ha: p1≠p2, two-sided since no direction was specified.

H0 assumes equal proportions, so the test's SE uses one pooled estimate phat_c=(n1phat1+n2phat2)/(n1+n2) from both samples combined, unlike the interval in 3.10, which never pools because it doesn't assume p1=p2.$fx$ where subject_key='ap_statistics' and topic_code='3.12' and status='published' and md5(concat_ws('|',mini_example_question,weak_answer,point_attaining_answer))='62d3817624bd71a0466681e6bcfafa12';
get diagnostics n=row_count; if n<>1 then raise exception 'guard failed: %', $fx$ap_statistics|w|3.12$fx$; end if; t:=t+n;
update app.topic_explainers set point_attaining_answer=$fx$H0 assumes p1=p2, so the SE uses the pooled proportion: phat_c=(30+15)/110≈0.409.

SE=sqrt(0.409×0.591×(1/60+1/50))≈0.0941, giving z=(0.50-0.30)/0.0941≈2.12.

| SE used | z |
| Pooled (correct for a test) | 2.12 |
| Each sample's own unpooled phat_i (interval formula) | 2.19 |

The unpooled SE is the wrong one for a test and gives a different, inflated z-value here.$fx$ where subject_key='ap_statistics' and topic_code='3.13' and status='published' and md5(concat_ws('|',mini_example_question,weak_answer,point_attaining_answer))='72bde210f318f95df96ce954cab6f72a';
get diagnostics n=row_count; if n<>1 then raise exception 'guard failed: %', $fx$ap_statistics|w|3.13$fx$; end if; t:=t+n;
update app.topic_explainers set point_attaining_answer=$fx$The expected-counts condition requires all expected counts to exceed 5, not 10; the 10-count threshold is the large-counts condition for proportions, a different procedure.

All four expected counts (6, 24, 14, 56) exceed 5, so the condition is satisfied and the test may proceed.

chi-square = (8-6)^2/6 + (22-24)^2/24 + (12-14)^2/14 + (58-56)^2/56 ≈ 1.19, with df=(2-1)(2-1)=1.$fx$ where subject_key='ap_statistics' and topic_code='3.15' and status='published' and md5(concat_ws('|',mini_example_question,weak_answer,point_attaining_answer))='ada8dfd407ffa0fd52f381731130119d';
get diagnostics n=row_count; if n<>1 then raise exception 'guard failed: %', $fx$ap_statistics|w|3.15$fx$; end if; t:=t+n;
update app.topic_explainers set point_attaining_answer=$fx$85 mg falls inside the interval (78, 94), so the interval is consistent with, not proof of, the claimed mean.

There is no convincing evidence against a true mean caffeine content of 85 mg for this brand.$fx$ where subject_key='ap_statistics' and topic_code='4.3' and status='published' and md5(concat_ws('|',mini_example_question,weak_answer,point_attaining_answer))='adf15e6737af8cd7b9cdc38ee5fa1d10';
get diagnostics n=row_count; if n<>1 then raise exception 'guard failed: %', $fx$ap_statistics|w|4.3$fx$; end if; t:=t+n;
update app.topic_explainers set mini_example_question=$fx$A sample of 40 batteries has a mean life of 502 hours (s = 18) against a claimed mean of 500 hours, tested at alpha = 0.05. The resulting two-sided p-value is about 0.49. State the conclusion.$fx$,point_attaining_answer=$fx$Since p ≈ 0.49 > alpha = 0.05, we fail to reject H0.

There is not convincing evidence that the true mean battery life differs from 500 hours.$fx$ where subject_key='ap_statistics' and topic_code='4.5' and status='published' and md5(concat_ws('|',mini_example_question,weak_answer,point_attaining_answer))='09bc8926c7865e92581819bc29aeeb9e';
get diagnostics n=row_count; if n<>1 then raise exception 'guard failed: %', $fx$ap_statistics|w|4.5$fx$; end if; t:=t+n;
update app.topic_explainers set point_attaining_answer=$fx$Because the interval (2.1, 8.4) does not contain zero, there is convincing evidence that the true mean time for Method A is greater than for Method B.

We are 90% confident that the true difference in mean times (Method A minus Method B) is between 2.1 and 8.4 minutes.$fx$ where subject_key='ap_statistics' and topic_code='4.8' and status='published' and md5(concat_ws('|',mini_example_question,weak_answer,point_attaining_answer))='30df719f540c03c8326d8b895d52a53d';
get diagnostics n=row_count; if n<>1 then raise exception 'guard failed: %', $fx$ap_statistics|w|4.8$fx$; end if; t:=t+n;
update app.topic_explainers set mini_example_question=$fx$A least-squares regression predicts height from age in months for ages 24 to 60 months, with y-intercept a = 45 cm. Should this y-intercept be interpreted in context?$fx$ where subject_key='ap_statistics' and topic_code='5.5' and status='published' and md5(concat_ws('|',mini_example_question,weak_answer,point_attaining_answer))='ca0941020e48654c81720d09d16adf40';
get diagnostics n=row_count; if n<>1 then raise exception 'guard failed: %', $fx$ap_statistics|w|5.5$fx$; end if; t:=t+n;
update app.unit_reference_entries set items=$fx$[{"label": "Box", "meaning": "Represents the middle 50% of the data, with ends at Q1 and Q3"}, {"label": "Median line", "meaning": "Line inside the box at the median"}, {"label": "Whiskers", "meaning": "Lines extending from Q1 to the minimum and from Q3 to the maximum; when there are no outliers, each covers about 25% of the data"}, {"label": "Whisker ends when outliers exist", "meaning": "The whiskers extend to the most extreme data values that are not outliers"}, {"label": "Outliers", "meaning": "Usually denoted with an asterisk or other symbol"}]$fx$::jsonb where subject_key='ap_statistics' and title=$fx$Boxplot$fx$ and status='published' and md5(concat_ws('|',body,items::text))='cb92f5f03f28abbdb61298fa309a5927';
get diagnostics n=row_count; if n<>1 then raise exception 'guard failed: %', $fx$ap_statistics|ref|Boxplot$fx$; end if; t:=t+n;
update app.unit_reference_entries set items=$fx$[{"label": "Sample size", "meaning": "Sample size(s) increase."}, {"label": "Standard error", "meaning": "Standard error decreases."}, {"label": "True parameter", "meaning": "True parameter value is farther from the null value, in the direction of the alternative hypothesis."}, {"label": "Significance level", "meaning": "\\alpha of the test increases."}]$fx$::jsonb where subject_key='ap_statistics' and title=$fx$Factors that decrease P(Type II) and increase power$fx$ and status='published' and md5(concat_ws('|',body,items::text))='bff2529178f2214a1031e08a7709631b';
get diagnostics n=row_count; if n<>1 then raise exception 'guard failed: %', $fx$ap_statistics|ref|Factors that decrease P(Type II) and increase power$fx$; end if; t:=t+n;
update app.unit_reference_entries set body=$fx$The force a spring exerts on an object is always directed so as to return the spring toward its relaxed length.$fx$ where subject_key='ap_physics_1' and title=$fx$Direction of spring force$fx$ and status='published' and md5(concat_ws('|',body,items::text))='a1b40565f85aff3601a31e73db6b9cb3';
get diagnostics n=row_count; if n<>1 then raise exception 'guard failed: %', $fx$ap_physics_1|ref|Direction of spring force$fx$; end if; t:=t+n;
update app.unit_reference_entries set body=$fx$The magnitude of a system's apparent weight is the magnitude of the normal force exerted on it, which can differ from the gravitational force when the system is accelerating.$fx$ where subject_key='ap_physics_1' and title=$fx$Apparent weight$fx$ and status='published' and md5(concat_ws('|',body,items::text))='2e860b53142cfba56f3293ad5a329fa0';
get diagnostics n=row_count; if n<>1 then raise exception 'guard failed: %', $fx$ap_physics_1|ref|Apparent weight$fx$; end if; t:=t+n;
update app.topic_explainers set point_attaining_answer=$fx$1. For a spring-object oscillator, T_s = 2 pi sqrt(m/k).
2. If m becomes 4m and k is unchanged, the square-root factor becomes sqrt(4m/k) = 2 sqrt(m/k).
3. The period doubles, not quadruples.

The square root in the period formula is the key detail.$fx$ where subject_key='ap_physics_1' and topic_code='7.2' and status='published' and md5(concat_ws('|',mini_example_question,weak_answer,point_attaining_answer))='3d067328884e4244ca167cd1c12daa32';
get diagnostics n=row_count; if n<>1 then raise exception 'guard failed: %', $fx$ap_physics_1|w|7.2$fx$; end if; t:=t+n;
update app.topic_explainers set point_attaining_answer=$fx$The velocity at t = 4 is the limit of average velocities over intervals containing t = 4 as the interval width approaches 0; the speed at t = 4 is its absolute value.$fx$ where subject_key='ap_calculus_ab' and topic_code='1.1' and status='published' and md5(concat_ws('|',mini_example_question,weak_answer,point_attaining_answer))='f0220c80367b88e14e8c1635c43acabb';
get diagnostics n=row_count; if n<>1 then raise exception 'guard failed: %', $fx$ap_calculus_ab|w|1.1$fx$; end if; t:=t+n;
update app.topic_explainers set weak_answer=$fx$f'(x) = 12x^2 - 1/x + 1, differentiating the reciprocal and radical terms without first rewriting them as powers.$fx$ where subject_key='ap_calculus_ab' and topic_code='2.5' and status='published' and md5(concat_ws('|',mini_example_question,weak_answer,point_attaining_answer))='b7bc022563e3a40d11490a18d169080e';
get diagnostics n=row_count; if n<>1 then raise exception 'guard failed: %', $fx$ap_calculus_ab|w|2.5$fx$; end if; t:=t+n;
update app.topic_explainers set weak_answer=$fx$g'(x) = 20x^3 - 7x + 9, leaving -7x and the constant 9 unchanged instead of differentiating them to -7 and 0.$fx$ where subject_key='ap_calculus_ab' and topic_code='2.6' and status='published' and md5(concat_ws('|',mini_example_question,weak_answer,point_attaining_answer))='e4c98340ff79e44543c51b6ee6189baa';
get diagnostics n=row_count; if n<>1 then raise exception 'guard failed: %', $fx$ap_calculus_ab|w|2.6$fx$; end if; t:=t+n;
update app.topic_explainers set weak_answer=$fx$k''(0)=12(0)^2=0, and the response states that since k''(0) is not negative, x=0 must be a local minimum, treating the inconclusive result as if it still supported a conclusion.$fx$ where subject_key='ap_calculus_ab' and topic_code='5.7' and status='published' and md5(concat_ws('|',mini_example_question,weak_answer,point_attaining_answer))='b1fd15db3856ecd5e1c143b4d5084757';
get diagnostics n=row_count; if n<>1 then raise exception 'guard failed: %', $fx$ap_calculus_ab|w|5.7$fx$; end if; t:=t+n;
update app.topic_explainers set point_attaining_answer=$fx$1. A'(x)=40-4x=0 gives x=10.
2. A''(x)=-4<0, and x=10 is the only critical point on 0<x<20, so A has its absolute maximum at x=10 (or comparing A(0)=0, A(20)=0, A(10)=200 confirms it directly).
3. With x=10, y=40-2(10)=20, so the maximum possible area is 200 square feet, achieved when the fenced sides are 10 ft and 20 ft.$fx$ where subject_key='ap_calculus_ab' and topic_code='5.11' and status='published' and md5(concat_ws('|',mini_example_question,weak_answer,point_attaining_answer))='61f7a9fe3e6e0ea6d45f09e328600330';
get diagnostics n=row_count; if n<>1 then raise exception 'guard failed: %', $fx$ap_calculus_ab|w|5.11$fx$; end if; t:=t+n;
update app.topic_explainers set weak_answer=$fx$Differentiating term by term, the response writes d/dx(y^2)=0 (treating y as a constant), giving 2x+0=0, which has no dy/dx in it to solve for, because no dy/dx factor ever appears from the y^2 term.$fx$ where subject_key='ap_calculus_ab' and topic_code='5.12' and status='published' and md5(concat_ws('|',mini_example_question,weak_answer,point_attaining_answer))='8df187e6b1bdf284ef011ab136f3667f';
get diagnostics n=row_count; if n<>1 then raise exception 'guard failed: %', $fx$ap_calculus_ab|w|5.12$fx$; end if; t:=t+n;
update app.unit_reference_entries set body=$fx$For a piecewise-defined function to be continuous at a boundary of its partition, the limit from the left, the limit from the right, and the function's value at the boundary must all be equal.$fx$ where subject_key='ap_calculus_ab' and title=$fx$Continuity of a piecewise function at a boundary$fx$ and status='published' and md5(concat_ws('|',body,items::text))='0215fb6f1e2593e53cfd21b00282592d';
get diagnostics n=row_count; if n<>1 then raise exception 'guard failed: %', $fx$ap_calculus_ab|ref|Continuity of a piecewise function at a boundary$fx$; end if; t:=t+n;
update app.unit_reference_entries set items=$fx$[{"label": "Removable discontinuity", "meaning": "The limit exists at the discontinuity, so the discontinuity can be removed by defining or redefining the function value there to equal the limit."}, {"label": "Jump discontinuity", "meaning": "The limits from the left and from the right are both finite but not equal, so the two-sided limit does not exist."}, {"label": "Discontinuity due to a vertical asymptote", "meaning": "At least one one-sided limit is infinite (the function increases or decreases without bound), so the limit does not exist as a real number."}]$fx$::jsonb where subject_key='ap_calculus_ab' and title=$fx$Types of discontinuities$fx$ and status='published' and md5(concat_ws('|',body,items::text))='c544e577a40655481582a25553b785eb';
get diagnostics n=row_count; if n<>1 then raise exception 'guard failed: %', $fx$ap_calculus_ab|ref|Types of discontinuities$fx$; end if; t:=t+n;
update app.topic_explainers set point_attaining_answer=$fx$- No, the limit does not exist.
- The left-hand limit (2) and right-hand limit (6) disagree.
- The open circle at (5, 2) is irrelevant to the limit and does not give f(5) either, since an open circle marks a height the graph does not take at x = 5.$fx$ where subject_key='ap_calculus_bc' and topic_code='1.3' and status='published' and md5(concat_ws('|',mini_example_question,weak_answer,point_attaining_answer))='fba93fe715c7d0a4e176f581be2fac2c';
get diagnostics n=row_count; if n<>1 then raise exception 'guard failed: %', $fx$ap_calculus_bc|w|1.3$fx$; end if; t:=t+n;
update app.topic_explainers set point_attaining_answer=$fx$- This is not a valid use of the quotient property, since that property requires the denominator's limit to be nonzero.
- With g's limit equal to 0 and f's limit equal to 5, f/g has no finite limit at x = 2; more information about g's behavior near x = 2 is needed to say whether it is infinity, negative infinity or neither.$fx$ where subject_key='ap_calculus_bc' and topic_code='1.5' and status='published' and md5(concat_ws('|',mini_example_question,weak_answer,point_attaining_answer))='043101d2065e2d10fa3f06a8fcea9fe4';
get diagnostics n=row_count; if n<>1 then raise exception 'guard failed: %', $fx$ap_calculus_bc|w|1.5$fx$; end if; t:=t+n;
update app.topic_explainers set mini_example_question=$fx$A student differentiates g(t) = (2t^2 - 4t) times e^t using the product rule and writes the derivative as 4t - 4 times e^t + (2t^2-4t) times e^t. Evaluate the notation.$fx$ where subject_key='ap_calculus_bc' and topic_code='2.6' and status='published' and md5(concat_ws('|',mini_example_question,weak_answer,point_attaining_answer))='ef2f779df7ac25456cf01f195d2d2a4d';
get diagnostics n=row_count; if n<>1 then raise exception 'guard failed: %', $fx$ap_calculus_bc|w|2.6$fx$; end if; t:=t+n;
update app.topic_explainers set weak_answer=$fx$Use the product rule, treating (3x+1) and itself raised to the 4th power as two factors, then stopping without differentiating (3x+1)^4.$fx$,point_attaining_answer=$fx$- This is a single composed function, so the chain rule applies directly (the product rule on (3x+1)(3x+1)^4 is valid but still needs the chain rule for (3x+1)^4).
- h'(x) = 5(3x+1)^4 times 3.
- That is the derivative of the outer power function times the derivative of the inner expression.$fx$ where subject_key='ap_calculus_bc' and topic_code='3.5' and status='published' and md5(concat_ws('|',mini_example_question,weak_answer,point_attaining_answer))='c49fea43415295608dfbf2ef3ce1a671';
get diagnostics n=row_count; if n<>1 then raise exception 'guard failed: %', $fx$ap_calculus_bc|w|3.5$fx$; end if; t:=t+n;
update app.topic_explainers set mini_example_question=$fx$Given the curve x^3 + 2xy = 12, with dy/dt = -3 at the point (2, 1), a student writes 'dx/dt = dx/dy times dy/dt' and stops. Does this earn the differentiation point?$fx$ where subject_key='ap_calculus_bc' and topic_code='4.4' and status='published' and md5(concat_ws('|',mini_example_question,weak_answer,point_attaining_answer))='53aefeed9f3138123500da1631c83dc9';
get diagnostics n=row_count; if n<>1 then raise exception 'guard failed: %', $fx$ap_calculus_bc|w|4.4$fx$; end if; t:=t+n;
update app.topic_explainers set mini_example_question=$fx$Given the curve 3xy^2 + e^y = 12 + e^2, at a moment where x = 1, y = 2, and dx/dt = 5, set up the differentiated equation to solve for dy/dt.$fx$ where subject_key='ap_calculus_bc' and topic_code='4.5' and status='published' and md5(concat_ws('|',mini_example_question,weak_answer,point_attaining_answer))='7bec8366dd78bcbb211c68cac73ae013';
get diagnostics n=row_count; if n<>1 then raise exception 'guard failed: %', $fx$ap_calculus_bc|w|4.5$fx$; end if; t:=t+n;
update app.topic_explainers set point_attaining_answer=$fx$- The final value may be correct, but the justification is not.
- A sign change of f' at x=4 alone shows only a local maximum, not an absolute one.
- The justification needs f-values compared at every critical point and both endpoints, or a sign argument for f' across the whole interval (for example, x=4 as the only critical point).
- The answer-value point can still be earned separately.$fx$ where subject_key='ap_calculus_bc' and topic_code='5.5' and status='published' and md5(concat_ws('|',mini_example_question,weak_answer,point_attaining_answer))='d284bc51722e8ede932f0c6106dfe95b';
get diagnostics n=row_count; if n<>1 then raise exception 'guard failed: %', $fx$ap_calculus_bc|w|5.5$fx$; end if; t:=t+n;
update app.topic_explainers set point_attaining_answer=$fx$- This is not supported -- an inflection point requires evidence that concavity changes (from f'', or from where f' increases or decreases), which was never given.
- The sign change in f' alone only supports a local maximum at x=2, not an inflection point.$fx$ where subject_key='ap_calculus_bc' and topic_code='5.8' and status='published' and md5(concat_ws('|',mini_example_question,weak_answer,point_attaining_answer))='5511d9724574dfc475e5e28772d1632d';
get diagnostics n=row_count; if n<>1 then raise exception 'guard failed: %', $fx$ap_calculus_bc|w|5.8$fx$; end if; t:=t+n;
update app.topic_explainers set point_attaining_answer=$fx$- g(7) minus g(2) uses g itself; the justified evaluation, once an antiderivative is available, is G(7) minus G(2), where G' = g.
- As written, the notation itself claims the limit of Riemann sums of g(x) from x=2 to x=7, the total accumulation of g over that interval.
- Writing g(7) minus g(2) skips past what the notation is actually defining and substitutes a different quantity in its place.$fx$ where subject_key='ap_calculus_bc' and topic_code='6.3' and status='published' and md5(concat_ws('|',mini_example_question,weak_answer,point_attaining_answer))='c792cf89abf68cb0b0c1cf6772d5df76';
get diagnostics n=row_count; if n<>1 then raise exception 'guard failed: %', $fx$ap_calculus_bc|w|6.3$fx$; end if; t:=t+n;
update app.topic_explainers set point_attaining_answer=$fx$- The final value may be numerically fine, but this earns only the answer point, not the FTC-statement point.
- The FTC's actual claim is g'(x) = f(x), so the correct approach states that general rule before substituting: g'(8) = f(8).
- Writing f(8) - f(6) confuses the derivative of an accumulation function with a difference of f-values and never states the theorem being used.$fx$ where subject_key='ap_calculus_bc' and topic_code='6.4' and status='published' and md5(concat_ws('|',mini_example_question,weak_answer,point_attaining_answer))='ab48b4101875e30ee22f11e49032af4d';
get diagnostics n=row_count; if n<>1 then raise exception 'guard failed: %', $fx$ap_calculus_bc|w|6.4$fx$; end if; t:=t+n;
update app.topic_explainers set point_attaining_answer=$fx$- Incorrect -- F's increasing/decreasing behavior depends on the sign of f, not on whether f itself is increasing or decreasing.
- Since f(x) > 0 on (2,5), F is increasing there.
- That f is decreasing on (2,5) instead tells you something about F's concavity: F is concave down on (2,5), since F' = f is decreasing there.$fx$ where subject_key='ap_calculus_bc' and topic_code='6.5' and status='published' and md5(concat_ws('|',mini_example_question,weak_answer,point_attaining_answer))='8d547fb62189f245fcf1371f0eb7e8b9';
get diagnostics n=row_count; if n<>1 then raise exception 'guard failed: %', $fx$ap_calculus_bc|w|6.5$fx$; end if; t:=t+n;
update app.topic_explainers set point_attaining_answer=$fx$- The subtraction correctly finds the integral from 4 to 6 (which is 8 - 3 = 5), but the question asked for the integral from 4 to 1, not 4 to 6.
- Reversing the bounds requires the sign-reversal property, so the integral from 4 to 1 of f(x)dx equals negative the integral from 1 to 4, which is -3, not 5.
- Only the sign-reversal property was needed, and additivity was applied instead.$fx$ where subject_key='ap_calculus_bc' and topic_code='6.6' and status='published' and md5(concat_ws('|',mini_example_question,weak_answer,point_attaining_answer))='66d5cd91eba9c7b9fea64dba351a9349';
get diagnostics n=row_count; if n<>1 then raise exception 'guard failed: %', $fx$ap_calculus_bc|w|6.6$fx$; end if; t:=t+n;
update app.topic_explainers set point_attaining_answer=$fx$- Substitution is the wrong first move here -- the numerator's degree equals the denominator's degree, so long division applies first: (x^2+1)/(x^2+4) = 1 - 3/(x^2+4).
- This splits into a constant term (integrates to x) and a recognizable arctangent-form term (-3/(x^2+4) integrates to -(3/2)arctan(x/2)), so the antiderivative is x - (3/2)arctan(x/2) + C.
- The rewrite must happen before any antiderivative rule is chosen, not as a fallback after substitution fails.$fx$ where subject_key='ap_calculus_bc' and topic_code='6.10' and status='published' and md5(concat_ws('|',mini_example_question,weak_answer,point_attaining_answer))='4fefa36dee27b0cb2f7878180ef2829a';
get diagnostics n=row_count; if n<>1 then raise exception 'guard failed: %', $fx$ap_calculus_bc|w|6.10$fx$; end if; t:=t+n;
update app.topic_explainers set point_attaining_answer=$fx$- This denominator is out of scope for this technique -- (x+2)^2 is a repeated linear factor, and the CED restricts linear partial fractions to nonrepeating linear factors only.
- A properly scoped example instead has two distinct linear factors, such as 1/((x-1)(x+2)) = A/(x-1) + B/(x+2).
- Clear denominators to get 1 = A(x+2) + B(x-1); x=1 gives A = 1/3 and x=-2 gives B = -1/3, so that in-scope integral is (1/3)ln|x-1| - (1/3)ln|x+2| + C.$fx$ where subject_key='ap_calculus_bc' and topic_code='6.12' and status='published' and md5(concat_ws('|',mini_example_question,weak_answer,point_attaining_answer))='39b944a67df71c42649b4d0a41da7833';
get diagnostics n=row_count; if n<>1 then raise exception 'guard failed: %', $fx$ap_calculus_bc|w|6.12$fx$; end if; t:=t+n;
update app.topic_explainers set mini_example_question=$fx$A slope field, whose slopes depend only on y, shows positive-slope segments that flatten toward zero slope as y approaches 5 from below, for all starting points with y less than 5, and horizontal segments along y = 5. A student says 'the graph has a horizontal asymptote at y=5.'$fx$ where subject_key='ap_calculus_bc' and topic_code='7.4' and status='published' and md5(concat_ws('|',mini_example_question,weak_answer,point_attaining_answer))='b43709bade8bb6ac11e8483aee6d1558';
get diagnostics n=row_count; if n<>1 then raise exception 'guard failed: %', $fx$ap_calculus_bc|w|7.4$fx$; end if; t:=t+n;
update app.topic_explainers set point_attaining_answer=$fx$- The equation x^2 + y^2 = 4 is correct, but presenting it as valid for all real x ignores the domain restriction the initial condition implies.
- Since y(0)=2 is positive, the particular solution must be restricted to y = sqrt(4 - x^2), the upper semicircle, valid only for -2 < x < 2 (dy/dx = -x/y is undefined where y = 0), not the full implicit relation or an unrestricted domain.
- The initial condition determines which branch and which domain are actually valid, not just the value of C.$fx$ where subject_key='ap_calculus_bc' and topic_code='7.7' and status='published' and md5(concat_ws('|',mini_example_question,weak_answer,point_attaining_answer))='448a68a681fc6387ef98eaf90a3e2285';
get diagnostics n=row_count; if n<>1 then raise exception 'guard failed: %', $fx$ap_calculus_bc|w|7.7$fx$; end if; t:=t+n;
update app.topic_explainers set mini_example_question=$fx$For the region enclosed by f(x) = x^2 and g(x) = 2x, with both graphs shown on [0,3], a student assumes the bounds are x=0 and x=3 from the given interval, without checking where the curves actually intersect.$fx$ where subject_key='ap_calculus_bc' and topic_code='8.4' and status='published' and md5(concat_ws('|',mini_example_question,weak_answer,point_attaining_answer))='fffec1c9c6973e9b6917c12c7756c55c';
get diagnostics n=row_count; if n<>1 then raise exception 'guard failed: %', $fx$ap_calculus_bc|w|8.4$fx$; end if; t:=t+n;
update app.topic_explainers set point_attaining_answer=$fx$- A square cross section's area is the base length squared, not the base length itself.
- The base length here is (4 - x^2), so the area of the square cross section is (4 - x^2)^2.
- This squared expression is what gets integrated over the base's x-bounds, not the unsquared base-length expression, which would compute an area, not a volume.$fx$ where subject_key='ap_calculus_bc' and topic_code='8.7' and status='published' and md5(concat_ws('|',mini_example_question,weak_answer,point_attaining_answer))='6f03dbcb0263d2723c86933feae82bd5';
get diagnostics n=row_count; if n<>1 then raise exception 'guard failed: %', $fx$ap_calculus_bc|w|8.7$fx$; end if; t:=t+n;
update app.topic_explainers set point_attaining_answer=$fx$- The radius must be the distance to the actual rotation line, y = -3, not just the function value.
- Every point on the curve is now f(x) - (-3) = f(x) + 3 units from the line y=-3, so the correct outer radius is f(x) + 3, not f(x) alone.
- The region stops at y = 0, which is 3 units from the line, so each slice is a washer with inner radius 3: V = pi times the integral of ((f(x) + 3)^2 - 3^2) dx.
- Using f(x) directly silently assumes the axis of rotation is y=0, which is not the case here.$fx$ where subject_key='ap_calculus_bc' and topic_code='8.10' and status='published' and md5(concat_ws('|',mini_example_question,weak_answer,point_attaining_answer))='f51ae54f9461282d6d90a5d4afa4eeae';
get diagnostics n=row_count; if n<>1 then raise exception 'guard failed: %', $fx$ap_calculus_bc|w|8.10$fx$; end if; t:=t+n;
update app.topic_explainers set point_attaining_answer=$fx$- Not every fraction-form differential equation has a logarithmic solution.
- y^2 dy integrates by the power rule to y^3/3 + C, not a logarithmic expression, since the separated left side is a simple power of y, not 1/y.
- The antiderivative rule must match the actual separated expression's structure, not a default assumption based on the equation merely containing a fraction.$fx$ where subject_key='ap_calculus_bc' and topic_code='7.6' and status='published' and md5(concat_ws('|',mini_example_question,weak_answer,point_attaining_answer))='5e937d7ac667dda8ed49b032dd821904';
get diagnostics n=row_count; if n<>1 then raise exception 'guard failed: %', $fx$ap_calculus_bc|w|7.6$fx$; end if; t:=t+n;
update app.topic_explainers set point_attaining_answer=$fx$- This computes the average rate of change, not the average value.
- The average depth requires (1/4) times the integral from 0 to 4 of C(t) dt, which needs the accumulated depth across the whole interval, not just the two endpoint depths C(0) and C(4).
- This response would score 0 on an average-value part even with correct arithmetic, because it answers a different, related question.$fx$ where subject_key='ap_calculus_bc' and topic_code='8.1' and status='published' and md5(concat_ws('|',mini_example_question,weak_answer,point_attaining_answer))='03154c7fd556f659ba3c286e031c3dc3';
get diagnostics n=row_count; if n<>1 then raise exception 'guard failed: %', $fx$ap_calculus_bc|w|8.1$fx$; end if; t:=t+n;
update app.topic_explainers set point_attaining_answer=$fx$- Part (c) can still earn full credit.
- A later part is permitted to import a value from an earlier part, even a wrong one, and receive credit for using it consistently.
- 20 + 12 correctly applies the final-amount-equals-initial-plus-accumulated-change logic to the (wrong) value carried in from part (b), so the error in part (b) does not have to cost points again in part (c).$fx$ where subject_key='ap_calculus_bc' and topic_code='8.3' and status='published' and md5(concat_ws('|',mini_example_question,weak_answer,point_attaining_answer))='f48644948ed2e1d21a6ebd3099f55c31';
get diagnostics n=row_count; if n<>1 then raise exception 'guard failed: %', $fx$ap_calculus_bc|w|8.3$fx$; end if; t:=t+n;
update app.topic_explainers set point_attaining_answer=$fx$- Omitting the required shift breaks the washer integrand's recognized form entirely, not just the final value.
- Since the axis is y=-2, both radii must be adjusted by that shift: the correct integrand is (f(x)+2)^2 - (g(x)+2)^2, not f(x)^2 - g(x)^2.
- Every point's actual distance to the line y=-2 includes that +2 shift, and omitting it for even one of the two radii breaks the pattern the setup point is scored on.$fx$ where subject_key='ap_calculus_bc' and topic_code='8.12' and status='published' and md5(concat_ws('|',mini_example_question,weak_answer,point_attaining_answer))='c5f46a4210dd950c8d85ec0719efe40f';
get diagnostics n=row_count; if n<>1 then raise exception 'guard failed: %', $fx$ap_calculus_bc|w|8.12$fx$; end if; t:=t+n;
update app.topic_explainers set point_attaining_answer=$fx$- This phrasing does not earn credit.
- Language describing a rate of change of a rate of change requires calculus and is not accepted in this course.
- The correct description states the section is concave up, or that the average rate of change is increasing across consecutive intervals, without ever describing a rate of a rate.$fx$ where subject_key='ap_precalculus' and topic_code='1.3' and status='published' and md5(concat_ws('|',mini_example_question,weak_answer,point_attaining_answer))='02b45dff4f448527b3205afa66052860';
get diagnostics n=row_count; if n<>1 then raise exception 'guard failed: %', $fx$ap_precalculus|w|1.3$fx$; end if; t:=t+n;
update app.topic_explainers set mini_example_question=$fx$A table of a polynomial's values at equally spaced inputs shows first differences of 2, 6, 12, 20 (not constant). A student concludes the data isn't polynomial at all since the first differences aren't constant.$fx$,point_attaining_answer=$fx$1. Non-constant first differences don't rule out a polynomial; they rule out degree 1.
2. Second differences from 2,6,12,20 give 4,6,8 (still not constant).
3. Third differences from those give 2,2 (constant).
4. So the data fit a degree-3 (cubic) polynomial, the least degree that fits, not non-polynomial data.$fx$ where subject_key='ap_precalculus' and topic_code='1.4' and status='published' and md5(concat_ws('|',mini_example_question,weak_answer,point_attaining_answer))='fd2df553ac1a4ee3019058c32def5d80';
get diagnostics n=row_count; if n<>1 then raise exception 'guard failed: %', $fx$ap_precalculus|w|1.4$fx$; end if; t:=t+n;
update app.topic_explainers set point_attaining_answer=$fx$1. This is a reciprocal-confusion error.
2. The actual computed ratios are 50/100=0.5, 25/50=0.5, 12.5/25=0.5, a constant ratio of 0.5, not 2.
3. Describing this as 'a factor of 2' states the reciprocal of the actual computed ratio, which is a genuinely different (growth, not decay) number.$fx$ where subject_key='ap_precalculus' and topic_code='1.13' and status='published' and md5(concat_ws('|',mini_example_question,weak_answer,point_attaining_answer))='138aafdd18f03984aeac393f0243c8b2';
get diagnostics n=row_count; if n<>1 then raise exception 'guard failed: %', $fx$ap_precalculus|w|1.13$fx$; end if; t:=t+n;
update app.topic_explainers set point_attaining_answer=$fx$1. Citing r-squared is not sufficient reasoning.
2. Compute the actual ratios of consecutive outputs: 10/5=2, 20/10=2, 40/20=2.
3. The constant ratio of 2 is what actually demonstrates exponential behavior.$fx$ where subject_key='ap_precalculus' and topic_code='2.2' and status='published' and md5(concat_ws('|',mini_example_question,weak_answer,point_attaining_answer))='6b909fcd560e8c5658dbd06a7ff3abb3';
get diagnostics n=row_count; if n<>1 then raise exception 'guard failed: %', $fx$ap_precalculus|w|2.2$fx$; end if; t:=t+n;
update app.topic_explainers set point_attaining_answer=$fx$1. Neither pattern actually holds here, and 'growing faster' alone isn't valid reasoning.
2. Consecutive differences are 3, 5, 7 (not constant, so not linear).
3. Consecutive ratios are 7/4=1.75, 12/7≈1.714, 19/12≈1.583 (not constant either, so not exponential).
4. Neither linear nor exponential fits exactly; the differences rise by a constant 2 (5-3=2, 7-5=2), a quadratic pattern, so any choice between the two models should rest on residuals and context.$fx$ where subject_key='ap_precalculus' and topic_code='2.6' and status='published' and md5(concat_ws('|',mini_example_question,weak_answer,point_attaining_answer))='2a4dcf6886d06a9a0d3ddc6bb5dd292c';
get diagnostics n=row_count; if n<>1 then raise exception 'guard failed: %', $fx$ap_precalculus|w|2.6$fx$; end if; t:=t+n;
update app.topic_explainers set point_attaining_answer=$fx$1. The factoring is correct, but u=-3 must be rejected.
2. u represents e^x, and e^x is always strictly positive, so u=-3 is impossible and ln(-3) is not a real number.
3. The only valid solution is from u=4: e^x=4, so x=ln(4).
4. This explicit rejection step must be shown, not skipped.$fx$ where subject_key='ap_precalculus' and topic_code='2.13' and status='published' and md5(concat_ws('|',mini_example_question,weak_answer,point_attaining_answer))='843f182578ddb443be7b96d0a2b836cc';
get diagnostics n=row_count; if n<>1 then raise exception 'guard failed: %', $fx$ap_precalculus|w|2.13$fx$; end if; t:=t+n;
update app.topic_explainers set point_attaining_answer=$fx$- A semi-log plot uses a base n > 1, not merely n ≠ 1.
- With n = 1/2 the algebra still holds, but the slope log_(1/2)(2) = -1 makes growing data plot as a falling line, so 1/2 is not a semi-log plot base.
- A valid choice would be any n > 1, such as n=10 (a standard log) or n=e (a natural log), giving slope log_n(2) and intercept log_n(5).$fx$ where subject_key='ap_precalculus' and topic_code='2.15' and status='published' and md5(concat_ws('|',mini_example_question,weak_answer,point_attaining_answer))='b11db2c8a73548a01cf78e342e9ced5d';
get diagnostics n=row_count; if n<>1 then raise exception 'guard failed: %', $fx$ap_precalculus|w|2.15$fx$; end if; t:=t+n;
update app.topic_explainers set point_attaining_answer=$fx$1. Sine is never undefined; it's defined for every real angle.
2. Tangent is undefined specifically where cosine equals zero, since tangent = sine/cosine, and division by zero is undefined.
3. This happens at θ = π/2 + kπ for any integer k, which are exactly the angles where sine equals 1 or -1.$fx$ where subject_key='ap_precalculus' and topic_code='3.2' and status='published' and md5(concat_ws('|',mini_example_question,weak_answer,point_attaining_answer))='83adbea7a42a8709dcb06ab5d86bb7ce';
get diagnostics n=row_count; if n<>1 then raise exception 'guard failed: %', $fx$ap_precalculus|w|3.2$fx$; end if; t:=t+n;
update app.topic_explainers set weak_answer=$fx$Cosine with no phase shift is a fine choice here, since cosine is usually the default choice.$fx$ where subject_key='ap_precalculus' and topic_code='3.5' and status='published' and md5(concat_ws('|',mini_example_question,weak_answer,point_attaining_answer))='067b0d099a40f022c4e852934f851937';
get diagnostics n=row_count; if n<>1 then raise exception 'guard failed: %', $fx$ap_precalculus|w|3.5$fx$; end if; t:=t+n;
update app.topic_explainers set point_attaining_answer=$fx$1. b is not the period; the period is 2π divided by the absolute value of b.
2. Here b=4, so the period is 2π/4 = π/2, not 4.
3. A larger |b| compresses the graph, producing a shorter period, which is why the period formula divides by |b| rather than reporting it directly.$fx$ where subject_key='ap_precalculus' and topic_code='3.6' and status='published' and md5(concat_ws('|',mini_example_question,weak_answer,point_attaining_answer))='dcb331dc57ccb84cca0672f8714911b0';
get diagnostics n=row_count; if n<>1 then raise exception 'guard failed: %', $fx$ap_precalculus|w|3.6$fx$; end if; t:=t+n;
update app.topic_explainers set point_attaining_answer=$fx$1. b is not the frequency itself; the required conversion is b = 2π times the frequency.
2. So b = 2π(200) = 400π, not 200.
3. This conversion step must be shown explicitly rather than assumed.$fx$ where subject_key='ap_precalculus' and topic_code='3.7' and status='published' and md5(concat_ws('|',mini_example_question,weak_answer,point_attaining_answer))='5b37a8cf1b096e86ee3eb0ec0dab9c2e';
get diagnostics n=row_count; if n<>1 then raise exception 'guard failed: %', $fx$ap_precalculus|w|3.7$fx$; end if; t:=t+n;
update app.unit_reference_entries set body=$fx$If a+bi is a non-real zero of a polynomial function p with real coefficients, then its conjugate a−bi is also a zero of p.$fx$ where subject_key='ap_precalculus' and title=$fx$Non-real zeros come in conjugate pairs$fx$ and status='published' and md5(concat_ws('|',body,items::text))='f79c050fc834e2b19dba63005a9c408b';
get diagnostics n=row_count; if n<>1 then raise exception 'guard failed: %', $fx$ap_precalculus|ref|Non-real zeros come in conjugate pairs$fx$; end if; t:=t+n;
update app.unit_reference_entries set body=$fx$A rational function has a hole at an input c that is a real zero of both the numerator and the denominator if the multiplicity of c in the numerator is greater than or equal to its multiplicity in the denominator.$fx$ where subject_key='ap_precalculus' and title=$fx$Hole condition$fx$ and status='published' and md5(concat_ws('|',body,items::text))='814de1497b7297abe95f1be20fac82a7';
get diagnostics n=row_count; if n<>1 then raise exception 'guard failed: %', $fx$ap_precalculus|ref|Hole condition$fx$; end if; t:=t+n;
update app.unit_reference_entries set body=$fx$f(x)=\log_b x,\ g(x)=b^{x}:\quad g(f(x)) = x\ (x>0),\qquad f(g(x)) = x\ (\text{all real } x)$fx$ where subject_key='ap_precalculus' and title=$fx$Logarithmic and exponential functions are inverses$fx$ and status='published' and md5(concat_ws('|',body,items::text))='94211b8f3abf41114497db11f047f4cf';
get diagnostics n=row_count; if n<>1 then raise exception 'guard failed: %', $fx$ap_precalculus|ref|Logarithmic and exponential functions are inverses$fx$; end if; t:=t+n;
update app.unit_reference_entries set body=$fx$If g(x)=f(x+k) with k≠0 for a general-form logarithmic f, its input values are not proportional over equal-length output intervals; but if the input values of g(x)=f(x+k) for any function f are proportional over equal-length output intervals, then f can be modeled by an additive transformation of a logarithmic function.$fx$ where subject_key='ap_precalculus' and title=$fx$Recognizing logarithmic behavior via additive transformation$fx$ and status='published' and md5(concat_ws('|',body,items::text))='b061a675982bdab65cc1ee1d6e498e45';
get diagnostics n=row_count; if n<>1 then raise exception 'guard failed: %', $fx$ap_precalculus|ref|Recognizing logarithmic behavior via additive transformation$fx$; end if; t:=t+n;
update app.unit_reference_entries set body=$fx$\sec\theta=\frac{1}{\cos\theta}\ (\cos\theta\neq0),\qquad \csc\theta=\frac{1}{\sin\theta}\ (\sin\theta\neq0),\qquad \cot\theta=\frac{\cos\theta}{\sin\theta}\ (\sin\theta\neq0),\ \text{equal to }\frac{1}{\tan\theta}\text{ where }\tan\theta\text{ is defined and nonzero}$fx$ where subject_key='ap_precalculus' and title=$fx$Secant, cosecant, and cotangent definitions$fx$ and status='published' and md5(concat_ws('|',body,items::text))='50a202ef20ba5149250b7b78cfc77abb';
get diagnostics n=row_count; if n<>1 then raise exception 'guard failed: %', $fx$ap_precalculus|ref|Secant, cosecant, and cotangent definitions$fx$; end if; t:=t+n;
update app.unit_reference_entries set body=$fx$\tan^2\theta=\sec^2\theta-1,\qquad \arcsin x=\arccos\left(\sqrt{1-x^2}\right)\ (0\le x\le1)$fx$ where subject_key='ap_precalculus' and title=$fx$Forms derived from the Pythagorean identity$fx$ and status='published' and md5(concat_ws('|',body,items::text))='bdd5d5b994bd71867286d58cd30d75d6';
get diagnostics n=row_count; if n<>1 then raise exception 'guard failed: %', $fx$ap_precalculus|ref|Forms derived from the Pythagorean identity$fx$; end if; t:=t+n;
update app.topic_explainers set point_attaining_answer=$fx$Base pairing requires A with T and C with G, so the complement of ATGC is TACG.

Because DNA strands are antiparallel, the complementary strand must be written running the opposite way: 3'-TACG-5', which read 5' to 3' is 5'-GCAT-3'.

Each strand's sugar-phosphate backbone has an inherent directionality, and complementary bases pair correctly base-by-base along the helix only when the two backbones run in opposite directions. Separately, new nucleotides are added only at a growing strand's 3' end, which sets the direction of synthesis.$fx$ where subject_key='ap_biology' and topic_code='1.6' and status='published' and md5(concat_ws('|',mini_example_question,weak_answer,point_attaining_answer))='9e15a1e3a2e506e1ea3256e75a398d29';
get diagnostics n=row_count; if n<>1 then raise exception 'guard failed: %', $fx$ap_biology|w|1.6$fx$; end if; t:=t+n;
update app.unit_reference_entries set body=$fx$Water's polarity produces these three properties: hydrogen bonds between adjacent water molecules give cohesion and surface tension, and attraction between water and another substance gives adhesion.$fx$,items=$fx$[{"label": "Cohesion", "meaning": "Result of hydrogen bonds between adjacent water molecules"}, {"label": "Adhesion", "meaning": "Result of attraction between polar water molecules and another substance"}, {"label": "Surface tension", "meaning": "Result of hydrogen bonds between adjacent polar water molecules"}]$fx$::jsonb where subject_key='ap_biology' and title=$fx$Properties from hydrogen bonds between adjacent water molecules$fx$ and status='published' and md5(concat_ws('|',body,items::text))='e9f5911c330b97f1ea7c74a6cc468b73';
get diagnostics n=row_count; if n<>1 then raise exception 'guard failed: %', $fx$ap_biology|ref|Properties from hydrogen bonds between adjacent water molecules$fx$; end if; t:=t+n;
update app.topic_explainers set point_attaining_answer=$fx$1. ATP hydrolysis removes its terminal phosphate group, a reaction that releases energy overall, and transfers that phosphate to the transport protein in a coupled reaction.
2. This phosphorylation changes the transport protein's shape, driving the energetically unfavorable movement of the solute against its gradient.

The energy-releasing hydrolysis of ATP is directly coupled to the energy-requiring transport step, rather than the two happening independently.$fx$ where subject_key='ap_biology' and topic_code='3.3' and status='published' and md5(concat_ws('|',mini_example_question,weak_answer,point_attaining_answer))='1ff67104054561b86572776ff7259603';
get diagnostics n=row_count; if n<>1 then raise exception 'guard failed: %', $fx$ap_biology|w|3.3$fx$; end if; t:=t+n;
update app.topic_explainers set point_attaining_answer=$fx$| | Normal checkpoint | With the checkpoint mutation |
| Control | checkpoint machinery detects DNA damage during S phase and halts the cycle by regulating cyclin-CDK activity | cyclin-CDK-based control is bypassed |
| Outcome | time to repair the damage, or apoptosis if it is too severe, which helps keep damaged DNA from being passed on | cell replicates and divides despite the damage, passing mutations to daughter cells |

This kind of checkpoint failure, allowing continued division of cells with accumulating damage, is a key mechanism underlying cancer.$fx$ where subject_key='ap_biology' and topic_code='4.6' and status='published' and md5(concat_ws('|',mini_example_question,weak_answer,point_attaining_answer))='c10b1c3badbde2908ea0d38ed0cf2d30';
get diagnostics n=row_count; if n<>1 then raise exception 'guard failed: %', $fx$ap_biology|w|4.6$fx$; end if; t:=t+n;
update app.topic_explainers set point_attaining_answer=$fx$1. In the thylakoid membrane, chlorophyll absorbs light energy and an electron transport chain moves electrons from photosystem II to photosystem I, establishing a proton gradient across it.
2. Chemiosmosis through ATP synthase uses that gradient to generate ATP; electrons reduce NADP+ to NADPH at photosystem I.
3. ATP and NADPH supply the energy and reducing power the Calvin cycle in the stroma needs to build carbohydrates from carbon dioxide (no Calvin-cycle step names needed).$fx$ where subject_key='ap_biology' and topic_code='3.4' and status='published' and md5(concat_ws('|',mini_example_question,weak_answer,point_attaining_answer))='16c112fe677554365f58effab34004f3';
get diagnostics n=row_count; if n<>1 then raise exception 'guard failed: %', $fx$ap_biology|w|3.4$fx$; end if; t:=t+n;
update app.topic_explainers set point_attaining_answer=$fx$| Observation | Why it supports the theory |
| Double membrane | fits a free-living prokaryote engulfed by a host cell |
| Circular DNA, distinct from linear nuclear DNA | matches the circular chromosome typical of bacteria |
| Ribosomes differing in size from cytoplasmic ones | resemble prokaryotic, not eukaryotic, ribosomes |

Together, these three independent features point to mitochondria originating as free-living prokaryotes permanently incorporated into a host cell.$fx$ where subject_key='ap_biology' and topic_code='2.10' and status='published' and md5(concat_ws('|',mini_example_question,weak_answer,point_attaining_answer))='dcfcfd5f01b490f8824fa34c055b9191';
get diagnostics n=row_count; if n<>1 then raise exception 'guard failed: %', $fx$ap_biology|w|2.10$fx$; end if; t:=t+n;
update app.unit_reference_entries set body=$fx$Embedded proteins can be hydrophilic, hydrophobic, or both, and are oriented accordingly: hydrophilic regions are inside the protein or exposed to the cytosol or extracellular fluid, and hydrophobic regions form the protein surface that interacts with the fatty acids in the membrane interior.$fx$ where subject_key='ap_biology' and title=$fx$Orientation of embedded protein regions$fx$ and status='published' and md5(concat_ws('|',body,items::text))='1d202ff28e56fef162ae7c6c51b8a999';
get diagnostics n=row_count; if n<>1 then raise exception 'guard failed: %', $fx$ap_biology|ref|Orientation of embedded protein regions$fx$; end if; t:=t+n;
update app.unit_reference_entries set body=$fx$Facilitated diffusion uses transport or channel proteins to move charged ions and large polar molecules across the membrane down their gradient (the electrochemical gradient for ions) with no energy input.$fx$ where subject_key='ap_biology' and title=$fx$Facilitated diffusion$fx$ and status='published' and md5(concat_ws('|',body,items::text))='1729594f03b3b5cda31bea5c87c88c10';
get diagnostics n=row_count; if n<>1 then raise exception 'guard failed: %', $fx$ap_biology|ref|Facilitated diffusion$fx$; end if; t:=t+n;
update app.unit_reference_entries set body=$fx$Water moves by osmosis from regions of high water potential to regions of low water potential, which, when pressure potentials are equal, is the same as moving from low solute concentration (low osmolarity) to high solute concentration (high osmolarity).$fx$ where subject_key='ap_biology' and title=$fx$Direction of osmosis$fx$ and status='published' and md5(concat_ws('|',body,items::text))='eb349756ff6af825a3b588aca4409af7';
get diagnostics n=row_count; if n<>1 then raise exception 'guard failed: %', $fx$ap_biology|ref|Direction of osmosis$fx$; end if; t:=t+n;
update app.unit_reference_entries set body=$fx$Disruption of a protein's structure by a change in temperature, pH, or chemical environment, severe enough to eliminate its ability to catalyze reactions. A smaller shift away from the optimum can reduce efficiency without eliminating activity.$fx$ where subject_key='ap_biology' and title=$fx$Denaturation$fx$ and status='published' and md5(concat_ws('|',body,items::text))='fc824ea07bb73f77ac68bc5ba8fe0cad';
get diagnostics n=row_count; if n<>1 then raise exception 'guard failed: %', $fx$ap_biology|ref|Denaturation$fx$; end if; t:=t+n;
update app.topic_explainers set point_attaining_answer=$fx$| Isotope | Mass (amu) | Abundance | Product |
| Mg-24 | 23.985 | 0.7899 | 18.946 |
| Mg-25 | 24.986 | 0.1000 | 2.499 |
| Mg-26 | 25.983 | 0.1101 | 2.861 |

Sum ~ 24.31 amu, matching magnesium's periodic-table mass of 24.305.

Mg-24 and Mg-25 both have 12 protons (defining the element) and 12 electrons (neutral atom); the one-amu difference comes from Mg-25's one additional neutron.$fx$ where subject_key='ap_chemistry' and topic_code='1.2' and status='published' and md5(concat_ws('|',mini_example_question,weak_answer,point_attaining_answer))='1f47fdfb4719e9d2225b63f3f7623874';
get diagnostics n=row_count; if n<>1 then raise exception 'guard failed: %', $fx$ap_chemistry|w|1.2$fx$; end if; t:=t+n;
update app.topic_explainers set weak_answer=$fx$Steel and brass are both alloys, made by mixing elements together, so they're the same type of alloy.$fx$,point_attaining_answer=$fx$| Alloy | Radius comparison | Type | Second atom |
| Steel | carbon much smaller than iron | interstitial | in gaps between iron atoms |
| Brass | zinc comparable to copper | substitutional | replaces copper at lattice positions |

The types differ because classification rests on the radius comparison, not on both being alloys.

Steel still conducts, since interstitial atoms block layer sliding but mobile delocalized electrons remain, although alloying can change its electrical resistance.$fx$ where subject_key='ap_chemistry' and topic_code='2.4' and status='published' and md5(concat_ws('|',mini_example_question,weak_answer,point_attaining_answer))='a2dead347076ffc9ef6a74947ccc644b';
get diagnostics n=row_count; if n<>1 then raise exception 'guard failed: %', $fx$ap_chemistry|w|2.4$fx$; end if; t:=t+n;
update app.topic_explainers set mini_example_question=$fx$The molar volume of liquid water at 25C is about 18 mL/mol, and the molar volume of ice at 0C is about 19.6 mL/mol -- both far smaller than the ideal-gas molar volume at STP, about 22,400 mL/mol (a hypothetical value for water vapor). Explain this pattern in terms of particle spacing and motion, without referencing a phase diagram.$fx$,point_attaining_answer=$fx$| Phase | Molar volume (mL/mol) | Particles |
| Ice | about 19.6 | ordered lattice, close contact |
| Liquid water | about 18 | disordered, still close-packed |
| Water vapor (ideal-gas value at STP) | about 22,400 | far apart, independent, no fixed spacing or order |

Solid and liquid stay in the same narrow range (about 18-20 mL/mol) because hydrogen bonding and other IMFs keep molecules in close contact. The gas volume is roughly a thousand times larger because of spacing and motion, not a phase-diagram feature like a triple point.$fx$ where subject_key='ap_chemistry' and topic_code='3.3' and status='published' and md5(concat_ws('|',mini_example_question,weak_answer,point_attaining_answer))='70ac4b36560b63a895ae136eb328c3f9';
get diagnostics n=row_count; if n<>1 then raise exception 'guard failed: %', $fx$ap_chemistry|w|3.3$fx$; end if; t:=t+n;
update app.topic_explainers set point_attaining_answer=$fx$Total moles = 0.50 + 0.20 = 0.70 mol. T is already in Kelvin (300 K), R = 0.08206 L*atm/(mol*K): P_total = nRT/V = (0.70)(0.08206)(300)/10.0 = 1.72, so 1.7 atm to two significant figures.

| Gas | Moles | Mole fraction | Partial pressure |
| N2 | 0.50 | 0.714 | 0.714 x 1.72 = 1.23, so 1.2 atm |
| O2 | 0.20 | 0.286 | 0.286 x 1.72 = 0.49 atm |

Check: 1.23 + 0.49 = 1.72, which rounds to 1.7 atm, matching P_total by Dalton's law.$fx$ where subject_key='ap_chemistry' and topic_code='3.4' and status='published' and md5(concat_ws('|',mini_example_question,weak_answer,point_attaining_answer))='aedc7148f43794dd4ff50f161f44eb16';
get diagnostics n=row_count; if n<>1 then raise exception 'guard failed: %', $fx$ap_chemistry|w|3.4$fx$; end if; t:=t+n;
update app.topic_explainers set point_attaining_answer=$fx$These are the conditions where real gases generally deviate most from ideal, not least.

| Condition | Mechanism | Effect |
| Low temperature, near condensation | attractions between slow particles reduce wall-collision force | measured pressure lower than PV=nRT predicts |
| Very high pressure | particles' own finite volume (assumed negligible) is a real fraction of the total | less free space than the ideal model assumes |

One mechanism comes from attraction, one from particle volume; both make a gas behave less ideally.$fx$ where subject_key='ap_chemistry' and topic_code='3.6' and status='published' and md5(concat_ws('|',mini_example_question,weak_answer,point_attaining_answer))='d3f0b69a9a3739e13a21c8a0011cefbc';
get diagnostics n=row_count; if n<>1 then raise exception 'guard failed: %', $fx$ap_chemistry|w|3.6$fx$; end if; t:=t+n;
update app.topic_explainers set point_attaining_answer=$fx$Correctly made solution: M = n_solute / L_solution = 0.250 mol / 0.500 L = 0.500 M.

If the colleague measured 500. mL of water and then dissolved NaCl in it, the final volume would not be exactly 500 mL (the dissolving solid adds volume), so the true molarity would differ slightly from 0.500 M.

Always use the volume of the final solution after mixing, not the solvent volume measured beforehand; treating them as interchangeable can introduce a real, if small, error.$fx$ where subject_key='ap_chemistry' and topic_code='3.7' and status='published' and md5(concat_ws('|',mini_example_question,weak_answer,point_attaining_answer))='2edf39af0469aa07b9f1f10d2d2d5851';
get diagnostics n=row_count; if n<>1 then raise exception 'guard failed: %', $fx$ap_chemistry|w|3.7$fx$; end if; t:=t+n;
update app.topic_explainers set point_attaining_answer=$fx$Iodine is a nonpolar diatomic molecule, so its only intermolecular force is London dispersion.

| Solvent | Dominant IMF | Match with I2 | Result |
| Water | hydrogen bonding | mismatch: water would rather hydrogen-bond with itself | only slightly soluble |
| Hexane (nonpolar) | London dispersion | match: replaces iodine's own interactions | dissolves readily |

The deciding factor is the matched or mismatched force type, not simply invoking "like dissolves like."$fx$ where subject_key='ap_chemistry' and topic_code='3.10' and status='published' and md5(concat_ws('|',mini_example_question,weak_answer,point_attaining_answer))='210cbff2f07dd98495bbd4ec74179e51';
get diagnostics n=row_count; if n<>1 then raise exception 'guard failed: %', $fx$ap_chemistry|w|3.10$fx$; end if; t:=t+n;
update app.unit_reference_entries set body=$fx$As a rough guide, Ksp values greater than 1 correspond to soluble salts, and Ksp can be used to compare the relative solubility of different substances.$fx$ where subject_key='ap_chemistry' and title=$fx$Ksp and the solubility rules$fx$ and status='published' and md5(concat_ws('|',body,items::text))='d43d73da96942202418f213e33b9b17a';
get diagnostics n=row_count; if n<>1 then raise exception 'guard failed: %', $fx$ap_chemistry|ref|Ksp and the solubility rules$fx$; end if; t:=t+n;
if t<>81 then raise exception 'total %',t; end if; end $do$;