#!/usr/bin/env python3
"""Write <folder>/DRAFTS.md from proposed.json, so the readable file cannot drift from the data.
Usage: python3 -I drafts_md.py <folder>"""
import json, pathlib, sys
sys.path.insert(0, str(pathlib.Path(__file__).resolve().parent))
from subjects import subject
d = pathlib.Path(sys.argv[1]); P = json.load(open(d / "proposed.json")); S = json.load(open(d / "source_snapshot.json"))
_, SUB = subject(S)
CARDS = [("core_idea", "Know"), ("what_students_need_to_understand", "Know: mechanism"), ("how_this_becomes_points", "Score: steps"),
         ("common_point_loss", "Score: Weak"), ("answer_move", "Score: Full credit"), ("practice_bridge", "Link"), ("hook", "Remember it"),
         ("mini_example_question", "Worked example: question"), ("weak_answer", "Worked example: weak answer"), ("point_attaining_answer", "Worked example: full-credit answer")]
out = [f"# {SUB['name']} Cheat Sheet v3 drafts: {d.name}", "",
       "DRAFTS FOR REVIEW. Generated from `proposed.json` by `cheat-sheet-v3-tools/drafts_md.py`; do not edit by hand.", ""]
for t, f in P.items():
    out += [f"## {t} {f.get('title', '')}", ""]
    for k, label in CARDS:
        if k in f:
            out += [f"**{label}**", "", "```", f[k], "```", ""]
(d / "DRAFTS.md").write_text("\n".join(out))
print("wrote", d / "DRAFTS.md", len(P), "topics")
