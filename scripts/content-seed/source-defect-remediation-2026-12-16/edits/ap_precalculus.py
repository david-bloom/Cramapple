S = 'ap_precalculus'
E = [
    # 1.3 strong: scoring claim
    (S, 'w', '1.3', 'point_attaining_answer',
     "- A real, documented scoring rule states that language describing a rate of change of a rate of change requires calculus and is not accepted in this course.",
     "- Language describing a rate of change of a rate of change requires calculus and is not accepted in this course."),
    # 1.4: degree 'confirmed' from a finite table; needs equal spacing
    (S, 'w', '1.4', 'mini_example_question',
     "A table of a polynomial's values shows first differences",
     "A table of a polynomial's values at equally spaced inputs shows first differences"),
    (S, 'w', '1.4', 'point_attaining_answer',
     "4. This confirms degree-3 (cubic) data, not non-polynomial data.",
     "4. So the data fit a degree-3 (cubic) polynomial, the least degree that fits, not non-polynomial data."),
    # 1.13 strong: scoring claim
    (S, 'w', '1.13', 'point_attaining_answer',
     "1. This is a documented, real reciprocal-confusion error.",
     "1. This is a reciprocal-confusion error."),
    # 2.2 strong: scoring claim
    (S, 'w', '2.2', 'point_attaining_answer',
     "1. Citing r-squared is not sufficient reasoning; this is a documented real scoring pattern where such justification fails to earn the point.",
     "1. Citing r-squared is not sufficient reasoning."),
    # 2.6 strong: rounding, missed quadratic pattern, 'neither should be selected'
    (S, 'w', '2.6', 'point_attaining_answer',
     "12/7≈1.71, 19/12≈1.58",
     "12/7≈1.714, 19/12≈1.583"),
    (S, 'w', '2.6', 'point_attaining_answer',
     "4. This data doesn't cleanly fit either competing model, and neither should be selected without an actual constant pattern found.",
     "4. Neither linear nor exponential fits exactly; the differences rise by a constant 2 (5-3=2, 7-5=2), a quadratic pattern, so any choice between the two models should rest on residuals and context."),
    # 2.13 strong: exam claim
    (S, 'w', '2.13', 'point_attaining_answer',
     "4. This explicit rejection step is exactly the lowest-scoring point pattern on the 2025 exam when it's skipped.",
     "4. This explicit rejection step must be shown, not skipped."),
    # 2.15 strong: n > 1 is the semi-log convention, not an algebraic requirement
    (S, 'w', '2.15', 'point_attaining_answer',
     "- The required restriction is n > 1, not merely n ≠ 1.\n- A base of 1/2 fails this stricter condition and is not a valid choice for this linearization.",
     "- A semi-log plot uses a base n > 1, not merely n ≠ 1.\n- With n = 1/2 the algebra still holds, but the slope log_(1/2)(2) = -1 makes growing data plot as a falling line, so 1/2 is not a semi-log plot base."),
    # 3.2 strong: overstatement
    (S, 'w', '3.2', 'point_attaining_answer',
     "for any integer k, a completely different set of angles from anything related to sine's own behavior.",
     "for any integer k, which are exactly the angles where sine equals 1 or -1."),
    # 3.5 weak: did not show its own error
    (S, 'w', '3.5', 'weak_answer',
     "Cosine is a fine choice here, since either function can model periodic data with the right adjustments.",
     "Cosine with no phase shift is a fine choice here, since cosine is usually the default choice."),
    # 3.6 strong: larger |b|
    (S, 'w', '3.6', 'point_attaining_answer',
     "3. A larger b value compresses the graph, producing a shorter period, which is why the period formula divides by b rather than reporting it directly.",
     "3. A larger |b| compresses the graph, producing a shorter period, which is why the period formula divides by |b| rather than reporting it directly."),
    # 3.7 strong: exam claim
    (S, 'w', '3.7', 'point_attaining_answer',
     "3. This specific conversion step was documented as one of the lowest-scoring points on a real administered exam, so it must be shown explicitly rather than assumed.",
     "3. This conversion step must be shown explicitly rather than assumed."),
    # Reference entries
    (S, 'ref', 'Non-real zeros come in conjugate pairs', 'body',
     "a non-real zero of a polynomial function p,",
     "a non-real zero of a polynomial function p with real coefficients,"),
    (S, 'ref', 'Hole condition', 'body',
     "has a hole at an input if the multiplicity of that real zero in the numerator",
     "has a hole at an input c that is a real zero of both the numerator and the denominator if the multiplicity of c in the numerator"),
    (S, 'ref', 'Logarithmic and exponential functions are inverses', 'body',
     r"g(f(x)) = f(g(x)) = x",
     r"g(f(x)) = x\ (x>0),\qquad f(g(x)) = x\ (\text{all real } x)"),
    (S, 'ref', 'Recognizing logarithmic behavior via additive transformation', 'body',
     "then f is logarithmic.",
     "then f can be modeled by an additive transformation of a logarithmic function."),
    (S, 'ref', 'Secant, cosecant, and cotangent definitions', 'body',
     r"\cot\theta=\frac{1}{\tan\theta}\ (\tan\theta\neq0)=\frac{\cos\theta}{\sin\theta}\ (\sin\theta\neq0)",
     r"\cot\theta=\frac{\cos\theta}{\sin\theta}\ (\sin\theta\neq0),\ \text{equal to }\frac{1}{\tan\theta}\text{ where }\tan\theta\text{ is defined and nonzero}"),
    (S, 'ref', 'Forms derived from the Pythagorean identity', 'body',
     r"\arcsin x=\arccos\left(\sqrt{1-x^2}\right)",
     r"\arcsin x=\arccos\left(\sqrt{1-x^2}\right)\ (0\le x\le1)"),
]
