#!/usr/bin/env python3
"""Build source_snapshot.json files for one subject from a read-only Production query.

Step 1, print the SELECT (no writes):
    python3 -I fetch_snapshot.py sql <subject_key> > /path/fetch.sql
Step 2, the parent session runs it read-only against Production (ref confirmed with --debug):
    supabase db query --linked --workdir /Users/davidbloom -f /path/fetch.sql > /path/fetch.out
Step 3, split it into one folder per unit (or per explicit unit groups):
    python3 -I fetch_snapshot.py split <subject_key> /path/fetch.out <dest_prefix> [units]
    e.g. ... split ap_calculus_ab fetch.out scripts/content-seed/cheat-sheet-calc-ab-v3-2026-12-14/u   ->  .../u1, .../u2, ...
    units, optional: "1;2;3;4;5a=5.1-5.6;5b=5.7-5.12" to split a large unit by topic range.
Each snapshot keeps the row's updated_at and an md5 of its fields so a later apply can guard on them.
The snapshot shape is the one the Chemistry run used (ex / w / hooks / ref) plus "subject" and "unit".
"""
import json, pathlib, re, sys
sys.path.insert(0, str(pathlib.Path(__file__).resolve().parent))
from subjects import SUBJECTS

SQL = """select json_build_object(
 'ex', (select json_agg(json_build_object('t',te.topic_code,'unit',te.unit_number,'title',te.title,
    'core',te.core_idea,'wsu',te.what_students_need_to_understand,'hp',te.how_this_becomes_points,
    'am',te.answer_move,'cpl',te.common_point_loss,'pb',te.practice_bridge,'qt',te.quick_take,
    'updated_at',te.updated_at,
    'md5',md5(concat_ws('|',te.core_idea,te.what_students_need_to_understand,te.how_this_becomes_points,te.answer_move,te.common_point_loss,te.practice_bridge,te.quick_take)))
    order by te.unit_number, split_part(te.topic_code,'.',2)::int)
   from app.topic_explainers te where te.subject_key='{s}' and te.status='published'),
 'w', (select json_agg(json_build_object('t',te.topic_code,'q',te.mini_example_question,'weak',te.weak_answer,'strong',te.point_attaining_answer)
    order by te.unit_number, split_part(te.topic_code,'.',2)::int)
   from app.topic_explainers te where te.subject_key='{s}' and te.status='published'),
 'ref', (select coalesce(json_agg(json_build_object('kind',r.kind,'title',r.title,'body',r.body,'items',r.items,'codes',r.topic_codes,'unit',r.unit_number)
    order by r.unit_number, r.owner_topic_code, r.title),'[]'::json)
   from app.unit_reference_entries r where r.subject_key='{s}' and r.status='published'),
 'hooks', (select coalesce(json_agg(json_build_object('hook',h.hook_text,'codes',r.topic_codes,'unit',r.unit_number) order by h.created_at),'[]'::json)
   from app.topic_memory_hooks h join app.unit_reference_entries r using (reference_entry_id)
   where r.subject_key='{s}' and r.status='published' and h.status='published')
) as snapshot;"""

def topic_key(t):
    u, n = t.split("."); return int(u), int(n)

def load_cli_json(path):
    s = pathlib.Path(path).read_text()
    d = json.loads(s[s.index("{"):s.rindex("}") + 1])
    rows = d.get("rows") or next(v for v in d.values() if isinstance(v, list))
    snap = rows[0]["snapshot"]
    return json.loads(snap) if isinstance(snap, str) else snap

def groups(spec, units):
    if not spec: return [(str(u), lambda t, u=u: topic_key(t)[0] == u) for u in units]
    out = []
    for g in spec.split(";"):
        if "=" in g:
            name, rng = g.split("="); a, b = rng.split("-")
            out.append((name, lambda t, a=topic_key(a), b=topic_key(b): a <= topic_key(t) <= b))
        else:
            out.append((g, lambda t, u=int(g): topic_key(t)[0] == u))
    return out

if __name__ == "__main__":
    mode, subj = sys.argv[1], sys.argv[2]
    assert subj in SUBJECTS, f"unknown subject {subj}"
    assert re.fullmatch(r"[a-z0-9_]+", subj)
    if mode == "sql":
        print(SQL.replace("{s}", subj)); sys.exit(0)
    snap = load_cli_json(sys.argv[3]); prefix = sys.argv[4]; spec = sys.argv[5] if len(sys.argv) > 5 else ""
    units = sorted({e["unit"] for e in snap["ex"]})
    for name, pick in groups(spec, units):
        ex = [e for e in snap["ex"] if pick(e["t"])]
        if not ex: print("no topics for", name); continue
        codes = {e["t"] for e in ex}; unit = topic_key(ex[0]["t"])[0]
        out = dict(subject=subj, unit=unit, ex=ex, w=[w for w in snap["w"] if w["t"] in codes],
                   ref=[r for r in snap["ref"] if codes & set(r["codes"])],
                   hooks=[h for h in snap["hooks"] if codes & set(h["codes"])])
        d = pathlib.Path(prefix + name); d.mkdir(parents=True, exist_ok=True)
        (d / "source_snapshot.json").write_text(json.dumps(out, ensure_ascii=False, indent=1))
        print(d, len(ex), "topics", len(out["ref"]), "ref", len(out["hooks"]), "hooks")
