#!/usr/bin/env python3
"""Blind check of changed topics: both models see whole sheets (version 'new' or 'old'), never told which, or that anything changed.
'old' is a control: those sheets hold confirmed problems. Usage: python3 -I check_fixes.py <label> <new|old> <model> [subject:topic,...]
Key read at run time from the gitignored scripts/vercel-gateway-check/.env.local, never printed."""
import json, pathlib, re, sys, time, urllib.request
from concurrent.futures import ThreadPoolExecutor
H = pathlib.Path(__file__).resolve().parent; ROOT = H.parents[2]
sys.path.insert(0, str(H.parent / "cheat-sheet-v3-tools"))
from subjects import SUBJECTS, ced_excerpt
label, ver, model = sys.argv[1:4]; only = set(sys.argv[4].split(",")) if len(sys.argv) > 4 else None
LIVE = H.parent / "cheat-sheet-narrow-checks-2027-01-02" / "live"; FX = json.load(open(H / "fixes.json"))
NAMES = dict(core_idea="KNOW 1", what_students_need_to_understand="KNOW 2", how_this_becomes_points="STEPS", common_point_loss="WEAK CARD", answer_move="FULL CREDIT CARD",
             mini_example_question="QUESTION", weak_answer="WEAK ANSWER", point_attaining_answer="FULL CREDIT WORKED ANSWER", practice_bridge="LINK")
SYS = "You are a strict, independent reviewer of exam-prep text for high-school students. Reply with one JSON object only."
def prompt(s, unit, items):
    return f"""Review these {SUBJECTS[s]['name']} cheat sheets. Answer only these four questions for each topic:
A. OVERCLAIM: is any general rule, exclusion or 'not credited' statement false or too broad in a case a student of this course could meet? Give the concrete counterexample.
B. EXAM READER: does the FULL CREDIT CARD, and separately the FULL CREDIT WORKED ANSWER, explicitly answer every part of the QUESTION, with the reason where one is asked for? Does the WEAK answer really lose credit, and for the reason the WEAK CARD gives (right step, right error)?
C. NUMBERS AND FACTS: recompute every number; check every fact, sign, unit and formula.
D. CONSISTENCY: do the cards contradict each other, refer to something the QUESTION does not say, or leave made-up numbers unlabelled?
Report a problem only if you can show it concretely. Wanting an extra condition that matters only outside this course, or different wording, is not a problem; cards are deliberately short. Severity: "A" = wrong, or would cost a student points; "B" = misleading, incomplete or inconsistent; "C" = minor.
Return {{"items":[{{"id":"<topic>","findings":[{{"severity":"A|B|C","field":"","quote":"","problem":"","fix":""}}]}}]}} with one item per topic, findings empty if none.

""" + "\n\n".join(f"=== TOPIC {t} {title}\n" + "\n\n".join(f"[{NAMES[k]}]\n{v}" for k, v in f.items()) for t, title, f in items) + f"\n\nCOURSE NOTES (our summary of the official course description; it can contain mistakes):\n{ced_excerpt(s, unit)}"
jobs = []
for s, ts in FX.items():
    live = {t["topic"]: t for t in json.load(open(LIVE / f"{s}.json"))}; by = {}
    for t, d in ts.items():
        if only and f"{s}:{t}" not in only: continue
        f = {k: (d["fields"][k]["new"] if ver == "new" and k in d["fields"] else live[t][k]) for k in NAMES}
        by.setdefault(live[t]["unit"], []).append((t, d["title"], f))
    for u, it in by.items():
        for i in range(0, len(it), 2): jobs.append((s, u, it[i:i + 2]))
KEY = [l.split("=", 1)[1].strip().strip("\"'") for l in (ROOT / "scripts/vercel-gateway-check/.env.local").read_text().splitlines() if l.startswith("AI_GATEWAY_API_KEY=")][0]
def call(j):
    s, u, it = j; body = dict(model=model, messages=[dict(role="system", content=SYS), dict(role="user", content=prompt(s, u, it))], temperature=0.2, max_tokens=16000, response_format=dict(type="json_object"))
    for _ in range(2):
        try:
            r = json.load(urllib.request.urlopen(urllib.request.Request("https://ai-gateway.vercel.sh/v1/chat/completions", data=json.dumps(body).encode(), headers={"Authorization": "Bearer " + KEY, "Content-Type": "application/json"}), timeout=240))
            return s, [t for t, _, _ in it], json.loads(r["choices"][0]["message"]["content"])["items"], float(r["usage"].get("market_cost") or 0)
        except Exception as ex: err = type(ex).__name__
    return s, [t for t, _, _ in it], err, 0
with ThreadPoolExecutor(6) as ex: res = list(ex.map(call, jobs))
od = H / "check_out"; od.mkdir(exist_ok=True)
(od / f"{model.replace('/', '_')}_{label}_{ver}.json").write_text(json.dumps([dict(subject=s, topics=t, items=i) for s, t, i, _ in res], ensure_ascii=False, indent=1))
print(f"## {model} {label} {ver} cost {sum(r[3] for r in res):.3f} FAILED", [(r[0], r[1]) for r in res if isinstance(r[2], str)])
