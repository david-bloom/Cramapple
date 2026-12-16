-- APPROVAL-0313: AP Biology 6.3, "5′ GTP cap" -> "5′ cap" in core_idea, answer_move, point_attaining_answer
-- Before md5(concat_ws('|',core_idea,answer_move,point_attaining_answer)) = 9efadb6cce88e8d51a0eddb5fa9e7594 (both projects)
-- After = 167a4411d1a692dc0943fc6a5758e620 (both projects)
do $do$
declare n int;
begin
  update app.topic_explainers set
    core_idea = replace(core_idea, '5′ GTP cap', '5′ cap'),
    answer_move = replace(answer_move, '5′ GTP cap', '5′ cap'),
    point_attaining_answer = replace(point_attaining_answer, '5′ GTP cap', '5′ cap')
  where subject_key='ap_biology' and topic_code='6.3'
    and md5(concat_ws('|',core_idea,answer_move,point_attaining_answer))='9efadb6cce88e8d51a0eddb5fa9e7594';
  get diagnostics n=row_count; if n<>1 then raise exception 'guard failed (%)', n; end if;
end
$do$;
