do $mig$
declare n int;
begin
update app.topic_explainers set what_students_need_to_understand = $v3$What to check at each special point in the interval:

| Special point | Check or result |
| Not in the domain (e.g., denominator 0) | f is not continuous on the interval |
| Interior piecewise boundary | left-hand limit = right-hand limit = f(c) |
| Closed endpoint | the one-sided limit from inside equals f(endpoint) |$v3$ where subject_key='ap_calculus_ab' and status='published' and topic_code='1.12' and md5(concat_ws('|',core_idea,what_students_need_to_understand,how_this_becomes_points,answer_move,common_point_loss,practice_bridge,quick_take)) = '31010f5f62c4e5ec886938a0c90c9937';
get diagnostics n = row_count; if n <> 1 then raise exception 'guard failed for 1.12'; end if;
end
$mig$;
