# Source-defect remediation edits for AP Chemistry (worked examples and Reference entries).
# Tuple: (subject_key, kind, key, field, old, new)
S = 'ap_chemistry'
E = [
    # 1.2: 23.985 x 0.7899 = 18.9457515 -> 18.946
    (S, 'w', '1.2', 'point_attaining_answer',
     '| 0.7899 | 18.945 |',
     '| 0.7899 | 18.946 |'),
    # 2.4: steel is iron plus carbon, not two metals
    (S, 'w', '2.4', 'weak_answer',
     'both alloys made of two metals mixed together',
     'both alloys, made by mixing elements together'),
    (S, 'w', '2.4', 'point_attaining_answer',
     'not on both being metal mixtures.',
     'not on both being alloys.'),
    # 3.3: 22,400 mL/mol is the ideal-gas molar volume at STP, not a measured water-vapor value
    (S, 'w', '3.3', 'mini_example_question',
     'the molar volume of water vapor at standard conditions, which is about 22,400 mL/mol.',
     'the ideal-gas molar volume at STP, about 22,400 mL/mol (a hypothetical value for water vapor).'),
    (S, 'w', '3.3', 'point_attaining_answer',
     '| Water vapor | about 22,400 |',
     '| Water vapor (ideal-gas value at STP) | about 22,400 |'),
    # 3.4: 2-sig-fig moles -> 2 sig figs in results
    (S, 'w', '3.4', 'point_attaining_answer',
     '(300)/10.0 = 1.72 atm.',
     '(300)/10.0 = 1.72, so 1.7 atm to two significant figures.'),
    (S, 'w', '3.4', 'point_attaining_answer',
     '0.714 x 1.72 = 1.23 atm',
     '0.714 x 1.72 = 1.23, so 1.2 atm'),
    (S, 'w', '3.4', 'point_attaining_answer',
     'Check: 1.23 + 0.49 = 1.72 atm,',
     'Check: 1.23 + 0.49 = 1.72, which rounds to 1.7 atm,'),
    # 3.6: absolute "deviate most"
    (S, 'w', '3.6', 'point_attaining_answer',
     'These are the conditions where real gases deviate most from ideal, not least.',
     'These are the conditions where real gases generally deviate most from ideal, not least.'),
    # 3.7: absolute "slightly more than 500 mL", "slightly lower", "introduces"
    (S, 'w', '3.7', 'point_attaining_answer',
     'the final volume would be slightly more than 500 mL (the dissolving solid adds volume), so the true molarity is slightly lower than 0.500 M.',
     'the final volume would not be exactly 500 mL (the dissolving solid adds volume), so the true molarity would differ slightly from 0.500 M.'),
    (S, 'w', '3.7', 'point_attaining_answer',
     'treating them as interchangeable introduces a real, if small, error.',
     'treating them as interchangeable can introduce a real, if small, error.'),
    # 3.10: "much stronger" simplification
    (S, 'w', '3.10', 'point_attaining_answer',
     '| Water | hydrogen bonding, much stronger than London forces |',
     '| Water | hydrogen bonding |'),
    # Reference 7.11: Ksp > 1 stated categorically
    (S, 'ref', 'Ksp and the solubility rules', 'body',
     'Ksp values greater than 1 correspond to soluble salts,',
     'As a rough guide, Ksp values greater than 1 correspond to soluble salts,'),
]
