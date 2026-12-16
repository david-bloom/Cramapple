DO $do$
DECLARE n int;
BEGIN
  update app.topic_explainers set mini_example_question=$fx$(Illustrative x-values.) A table gives f(1.9) = 4.9, f(1.99) = 4.99, f(2.01) = 5.01 and f(2.1) = 5.1. Estimate lim x→2 f(x).$fx$, weak_answer=$fx$The limit is 5.1 because that is in the table.$fx$, point_attaining_answer=$fx$1. Left of 2 (x = 1.9, 1.99): 4.9, 4.99; right of 2 (x = 2.01, 2.1): 5.01, 5.1.
2. The left values rise toward 5 and the right values fall toward 5.
3. The limit appears to be 5.$fx$, updated_at=now() where subject_key='ap_calculus_ab' and topic_code='1.4' and status='published' and md5(concat_ws('|',mini_example_question,weak_answer,point_attaining_answer))='c12749d5ef13a74ca4d8233a760e17cd';
  get diagnostics n = row_count; if n <> 1 then raise exception 'ap_calculus_ab 1.4 worked example: % rows', n; end if;
  update app.topic_explainers set mini_example_question=$fx$(Illustrative numbers.) f(2) = 4 and f′(2) = 3. Use the line tangent to the graph of f at x = 2 to approximate f(1.9).$fx$, weak_answer=$fx$f′(2) = 5, so L(1.9) = 4 + 5(−0.1) = 3.5.$fx$, point_attaining_answer=$fx$1. f(2) = 4 and f′(2) = 3.
2. L(x) = 4 + 3(x − 2).
3. L(1.9) = 4 + 3(−0.1) = 3.7, so f(1.9) ≈ 3.7.$fx$, updated_at=now() where subject_key='ap_calculus_ab' and topic_code='4.6' and status='published' and md5(concat_ws('|',mini_example_question,weak_answer,point_attaining_answer))='f259b34aa450a8bfa0cbd962fca589f3';
  get diagnostics n = row_count; if n <> 1 then raise exception 'ap_calculus_ab 4.6 worked example: % rows', n; end if;
  update app.topic_explainers set mini_example_question=$fx$Find the derivative of h(x) = 3 sin x − 2eˣ + 5 ln x.$fx$, weak_answer=$fx$h′(x) = 3 cos x − 2eˣ + 5x.$fx$, point_attaining_answer=$fx$1. 3 sin x is sine, −2eˣ exponential, 5 ln x logarithm.
2. They give 3 cos x, −2eˣ and 5/x.
3. h′(x) = 3 cos x − 2eˣ + 5/x.$fx$, updated_at=now() where subject_key='ap_calculus_bc' and topic_code='2.7' and status='published' and md5(concat_ws('|',mini_example_question,weak_answer,point_attaining_answer))='84b38aaeceae8c5e6b7af8137d2410a5';
  get diagnostics n = row_count; if n <> 1 then raise exception 'ap_calculus_bc 2.7 worked example: % rows', n; end if;
  update app.topic_explainers set mini_example_question=$fx$(Illustrative question.) On 0 ≤ θ < 2π, at what angle θ is cos θ smallest, and what is that minimum value?$fx$, weak_answer=$fx$At θ = 3π/2, the lowest point of the circle.$fx$, point_attaining_answer=$fx$1. cos θ is the x-coordinate of the unit-circle point at angle θ.
2. x is smallest, −1, at the point (−1, 0).
3. That point is at θ = π, so on 0 ≤ θ < 2π the minimum is cos π = −1.$fx$, updated_at=now() where subject_key='ap_precalculus' and topic_code='3.4' and status='published' and md5(concat_ws('|',mini_example_question,weak_answer,point_attaining_answer))='13ab81238915974d7e35c43b4d51f415';
  get diagnostics n = row_count; if n <> 1 then raise exception 'ap_precalculus 3.4 worked example: % rows', n; end if;
  update app.topic_explainers bc set core_idea=ab.core_idea, how_this_becomes_points=ab.how_this_becomes_points, answer_move=ab.answer_move, common_point_loss=ab.common_point_loss, updated_at=now()
   from app.topic_explainers ab
   where ab.subject_key='ap_calculus_ab' and ab.topic_code='2.7' and ab.status='published' and md5(concat_ws('|',ab.core_idea,ab.what_students_need_to_understand,ab.how_this_becomes_points,ab.answer_move,ab.common_point_loss,ab.practice_bridge,ab.quick_take))='2256f312253bd160c834c0f74b6d9ff6'
     and bc.subject_key='ap_calculus_bc' and bc.topic_code='2.7' and bc.status='published' and md5(concat_ws('|',bc.core_idea,bc.what_students_need_to_understand,bc.how_this_becomes_points,bc.answer_move,bc.common_point_loss,bc.practice_bridge,bc.quick_take))='2b812bd231a748798d9aca4601d98104';
  get diagnostics n = row_count; if n <> 1 then raise exception 'BC 2.7 v3: % rows', n; end if;
  if (select md5(concat_ws('|',core_idea,what_students_need_to_understand,how_this_becomes_points,answer_move,common_point_loss,practice_bridge,quick_take)) from app.topic_explainers where subject_key='ap_calculus_bc' and topic_code='2.7' and status='published') <> '2256f312253bd160c834c0f74b6d9ff6' then raise exception 'BC 2.7 v3 after-hash mismatch'; end if;
END
$do$;
