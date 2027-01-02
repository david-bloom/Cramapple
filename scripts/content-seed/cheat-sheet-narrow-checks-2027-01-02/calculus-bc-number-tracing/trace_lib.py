"""Shared ledger. c(topic, truth, *quotes): text between « » is a DERIVED number/expression.
Each quote must occur in the topic's live text; truth must be exactly True (sympy/exact/numeric)."""
import json, os, sys
sys.path.append(os.path.expanduser('~/Library/Python/3.9/lib/python/site-packages'))  # sympy, hidden by -I
HERE = os.path.dirname(os.path.abspath(__file__))
LIVE = json.load(open(os.path.join(HERE, 'live.json')))
FIELDS = ['core_idea','what_students_need_to_understand','how_this_becomes_points','common_point_loss','answer_move',
          'practice_bridge','mini_example_question','weak_answer','point_attaining_answer']
BY = {t['topic']: t for t in LIVE}
LEDGER = []
HAND = object()  # restated or read-off value: checked by eye, not computed
def c(topic, truth, *quotes):
    by = 'hand' if truth is HAND else 'script'
    for q in quotes:
        plain = q.replace('«','').replace('»','')
        hits = [f for f in FIELDS if plain in BY[topic][f]]
        LEDGER.append(dict(topic=topic, quote=q, ok=bool(truth) is True, found=hits, by=by))
def done(name):
    bad = [x for x in LEDGER if not x['ok']]; miss = [x for x in LEDGER if not x['found']]
    json.dump(LEDGER, open(os.path.join(HERE, 'ledger_%s.json' % name), 'w'), ensure_ascii=False, indent=0)
    print(name, 'claims', len(LEDGER), 'FAILED', len(bad), 'QUOTE NOT FOUND', len(miss))
    for x in bad: print('  FAIL', x['topic'], x['quote'])
    for x in miss: print('  MISSING', x['topic'], x['quote'])
