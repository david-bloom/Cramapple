-- APPROVAL-0313 rollback (each field held "5′ GTP cap" exactly once before)
update app.topic_explainers set
  core_idea = replace(core_idea, '5′ cap', '5′ GTP cap'),
  answer_move = replace(answer_move, '5′ cap', '5′ GTP cap'),
  point_attaining_answer = replace(point_attaining_answer, '5′ cap', '5′ GTP cap')
where subject_key='ap_biology' and topic_code='6.3'
  and md5(concat_ws('|',core_idea,answer_move,point_attaining_answer))='167a4411d1a692dc0943fc6a5758e620';
