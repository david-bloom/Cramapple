#!/usr/bin/env python3
"""Run the shared v3 validator on every fixed topic (new text merged over the live copy). Exit 1 on any problem."""
import json, pathlib, subprocess, sys, tempfile
H = pathlib.Path(__file__).resolve().parent; LIVE = H.parent / "cheat-sheet-narrow-checks-2027-01-02" / "live"
K = ["core_idea", "what_students_need_to_understand", "how_this_becomes_points", "common_point_loss", "answer_move", "practice_bridge", "mini_example_question", "weak_answer", "point_attaining_answer"]
SHORT = dict(core="core_idea", wsu="what_students_need_to_understand", hp="how_this_becomes_points", am="answer_move", cpl="common_point_loss", pb="practice_bridge")
bad = 0
for s, ts in json.load(open(H / "fixes.json")).items():
    live = {t["topic"]: t for t in json.load(open(LIVE / f"{s}.json"))}
    P = {t: {k: ts[t]["fields"].get(k, {}).get("new", live[t][k]) for k in K} for t in ts}
    S = dict(subject=s, unit=live[next(iter(ts))]["unit"], ex=[dict(t=t, n=live[t]["title"], qt="", **{a: live[t][b] for a, b in SHORT.items()}) for t in ts], w=[], ref=[])
    with tempfile.TemporaryDirectory() as d:
        (pathlib.Path(d) / "proposed.json").write_text(json.dumps(P)); (pathlib.Path(d) / "source_snapshot.json").write_text(json.dumps(S))
        r = subprocess.run([sys.executable, "-I", str(H.parent / "cheat-sheet-v3-tools" / "validate.py"), d], capture_output=True, text=True)
    print("##", s, "exit", r.returncode); print("\n".join(l for l in (r.stdout + r.stderr[-800:]).splitlines() if " words " not in l or l.startswith("TOTAL")))
    bad |= r.returncode
    for t in ts:
        for k in ("mini_example_question", "weak_answer", "point_attaining_answer", "title"):
            v = ts[t]["fields"].get(k, {}).get("new", "")
            for p in v.split("\n\n"):
                m = [l.startswith(("- ", "|")) or l[:2] in ("1.", "2.", "3.", "4.") for l in p.split("\n")]
                if any(m) and not all(m): print("MIXED", s, t, k); bad = 1
sys.exit(bad)
