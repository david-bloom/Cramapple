do $mig$
declare n int; total int := 0;
begin
update app.topic_explainers set core_idea = $v3$- Scatterplot: explanatory variable on the x-axis, response variable on the y-axis.
- A full description names all four: form, direction, strength, unusual features. A description that leaves one out is incomplete, even when what it names is accurate.$v3$, what_students_need_to_understand = $v3$| Component | What it answers |
| Form | Linear or non-linear? |
| Direction | Positive or negative: does y tend to rise or fall as x increases? |
| Strength | Strong, moderate or weak: how tightly points cluster around the pattern (not how many points, not how large the values) |
| Unusual features | Clusters, or points off the general pattern |$v3$, how_this_becomes_points = $v3$1. Name the form and the direction, in context.
2. Name the strength from the scatter around the pattern.
3. Name any unusual features, or say there are none.$v3$, answer_move = $v3$Full credit: (1) The relationship between study hours and test score is linear and positive. (2) It is strong: the points cluster tightly along the line. (3) One unusual point: a student scored far higher than the pattern would predict for that number of study hours.$v3$, common_point_loss = $v3$Weak: “There's a strong positive relationship.” It breaks step 1 (no form named) and skips step 3: the point far above the pattern is never mentioned.$v3$, practice_bridge = $v3$Topic 5.2 puts a number on direction and strength, but only for a linear form, so name the form first.$v3$, quick_take = null where subject_key='ap_statistics' and status='published' and topic_code='5.1' and md5(concat_ws('|',core_idea,what_students_need_to_understand,how_this_becomes_points,answer_move,common_point_loss,practice_bridge,quick_take)) = '87d3ea505e2af0f3cc0d6103457856e5';
get diagnostics n = row_count; if n <> 1 then raise exception 'guard failed for 5.1'; end if; total := total + n;
update app.topic_explainers set core_idea = $v3$- Correlation r is unit-free, with −1 ≤ r ≤ 1, so it compares relationships measured in different units.
- Sign of r: direction. |r| closer to 1: a stronger linear association.
- r is calculated using technology; cite the reported value, no hand formula is expected.$v3$, what_students_need_to_understand = $v3$| Question | Can r alone answer it? |
| How strong is the linear association? | Yes: the magnitude of r |
| Is a linear model appropriate? | No: r near ±1 does not guarantee it; check a residual plot |
| Does x cause y? | No: correlation does not imply causation |$v3$, how_this_becomes_points = $v3$1. Read the sign of r as direction and |r| as the strength of the linear association, in context.
2. Say what r cannot show: that one variable causes the other, or that a linear model fits.
3. Give the alternative explanation, such as a third variable that drives both.$v3$, answer_move = $v3$Full credit: (1) r = 0.91 shows a strong positive linear association between ice cream sales and drowning incidents across the cities. (2) A strong correlation does not show that one variable causes the other, so the conclusion is not supported. (3) A third variable, such as hot weather driving both ice cream sales and swimming, likely explains the pattern.$v3$, common_point_loss = $v3$Weak: “The conclusion is correct, since r = 0.91 is a very strong correlation.” It breaks step 2: a strong correlation is taken as proof of cause.$v3$, practice_bridge = $v3$Topic 5.4's residual plot is the check that helps assess what r cannot: whether a linear model is appropriate.$v3$, quick_take = null where subject_key='ap_statistics' and status='published' and topic_code='5.2' and md5(concat_ws('|',core_idea,what_students_need_to_understand,how_this_becomes_points,answer_move,common_point_loss,practice_bridge,quick_take)) = '2810943aa3ffa67d7585aa3f3c4f447b';
get diagnostics n = row_count; if n <> 1 then raise exception 'guard failed for 5.2'; end if; total := total + n;
update app.topic_explainers set core_idea = $v3$- ŷ = a + bx: a is the y-intercept, b the slope, ŷ a predicted (not observed) y.
- Interpolation: predicting at an x inside the x-range used to fit the model.
- Extrapolation: predicting at an x outside that range; less reliable, more so the further out.$v3$, what_students_need_to_understand = $v3$Where x sits decides the name, not r or r², and a strong fit does not rescue an extrapolation.

| Requested x | Name | Prediction |
| Inside the data's x-range | Interpolation | Generally reliable, if the linear model is appropriate |
| Outside, model fits well | Extrapolation | Still less reliable |
| Far outside | Extrapolation | Even less reliable |$v3$, how_this_becomes_points = $v3$1. Compare the requested x-value with the x-range of the data used to build the model.
2. Name the prediction interpolation or extrapolation.
3. Treat an extrapolation as less reliable, however well the model fits the original data.$v3$, answer_move = $v3$Full credit: (1) The model was built from advertising spends of $10,000 to $50,000, and $200,000 falls far outside that range. (2) So the prediction is an extrapolation. (3) It is unreliable, regardless of how well the model fits the original data.$v3$, common_point_loss = $v3$Weak: “The prediction is valid since we can plug $200,000 into the equation.” It skips steps 1 and 2: $200,000 is never compared with the data's range.$v3$, practice_bridge = $v3$Topic 5.5 meets the same problem at x = 0: an intercept outside the data's x-range is an extrapolation and should not be interpreted.$v3$, quick_take = null where subject_key='ap_statistics' and status='published' and topic_code='5.3' and md5(concat_ws('|',core_idea,what_students_need_to_understand,how_this_becomes_points,answer_move,common_point_loss,practice_bridge,quick_take)) = 'fbdc41f84a2a18f4f202e33c54d649ec';
get diagnostics n = row_count; if n <> 1 then raise exception 'guard failed for 5.3'; end if; total := total + n;
update app.topic_explainers set core_idea = $v3$- Residual = y − ŷ (observed − predicted).
- Positive residual: actual above predicted, the model underpredicted. Negative: the model overpredicted.
- Residual plot: residuals against predicted values (or against x-values).$v3$, what_students_need_to_understand = $v3$The residual plot, not r, decides whether a straight line is the right shape:

| Residual plot shows | Conclusion |
| Apparent random scatter around 0 | Supports a linear model |
| Clear curvature | A linear model is not appropriate, however large r is |$v3$, how_this_becomes_points = $v3$1. Compute observed minus predicted, keeping the sign.
2. From that sign, name underprediction or overprediction in context before writing the conclusion.$v3$, answer_move = $v3$Full credit: (1) Residual = 295,000 − 310,000 = −$15,000. (2) Negative: the house sold for $15,000 less than predicted, so the model overpredicted its price.$v3$, common_point_loss = $v3$Weak: “The residual is −15,000, so the model underpredicted the house's value.” The number is right, but it breaks step 2: a negative residual means the model overpredicted.$v3$, practice_bridge = $v3$Topic 5.5's least-squares line is the one line that makes the sum of these squared residuals as small as possible.$v3$, quick_take = null where subject_key='ap_statistics' and status='published' and topic_code='5.4' and md5(concat_ws('|',core_idea,what_students_need_to_understand,how_this_becomes_points,answer_move,common_point_loss,practice_bridge,quick_take)) = 'eb2159f5dad7eaec508d85f79b8587ea';
get diagnostics n = row_count; if n <> 1 then raise exception 'guard failed for 5.4'; end if; total := total + n;
update app.topic_explainers set core_idea = $v3$- The least-squares line minimizes the sum of squared residuals, Σ(y − ŷ)², and passes through (x̄, ȳ).
- Slope b and intercept a are calculated using technology.
- r² (coefficient of determination): the proportion of variation in y explained by the linear relationship with x.$v3$, what_students_need_to_understand = $v3$| Quantity | Interpret as |
| Slope b | Predicted increase (or decrease) in y for a one-unit increase in x, in context |
| r² | A proportion of variation explained: not r itself, not the share of points on the line |
| Intercept a | Predicted y at x = 0, only when x = 0 is within the data's x-range and the predicted y is realistic |$v3$, how_this_becomes_points = $v3$1. Check whether x = 0 falls inside the data's x-range and gives a realistic predicted y.
2. If either check fails, state that the intercept should not be interpreted, and why; otherwise interpret it in context.$v3$, answer_move = $v3$Full credit: (1) The model was built from ages 24 to 60 months, so age 0 is far outside the data. (2) The 45 cm intercept should not be interpreted: doing so would be extrapolation far beyond the data.$v3$, common_point_loss = $v3$Weak: “Yes, a 45 cm intercept means a newborn at age 0 is predicted to be 45 cm tall.” It skips step 1: age 0 lies outside the 24 to 60 month range.$v3$, practice_bridge = $v3$Before interpreting b or r², use the Topic 5.4 residual plot to confirm a linear model is appropriate at all.$v3$, quick_take = null where subject_key='ap_statistics' and status='published' and topic_code='5.5' and md5(concat_ws('|',core_idea,what_students_need_to_understand,how_this_becomes_points,answer_move,common_point_loss,practice_bridge,quick_take)) = '043e3a4f1c3e37db3a3b0a3e3b5d1673';
get diagnostics n = row_count; if n <> 1 then raise exception 'guard failed for 5.5'; end if; total := total + n;
if total <> 5 then raise exception 'expected 5, got %', total; end if;
end
$mig$;
