#!/usr/bin/env python3
"""Two-family checker for one Cheat Sheet v3 unit folder (proposed.json + source_snapshot.json + optional plants.json).
Any subject: the subject comes from source_snapshot.json ("subject", default ap_chemistry) and subjects.py.

Usage (from anywhere):
  python3 -I check_unit.py <folder> run                 clean + planted copies, 3 topics per call
  python3 -I check_unit.py <folder> recheck1 "5.1;5.2"   clean only, one call per ';' group ("5.1,5.2;5.3" batches)
  python3 -I check_unit.py <folder> report               summarise check_out/: plant catches per model, flags per file
plants.json: [{"t":"3.2","k":"answer_move","a":"text present","b":"planted wrong text"}, ...] (2 to 4; every target must exist).
Key read from the gitignored scripts/vercel-gateway-check/.env.local, never printed. Raw output in <folder>/check_out/.
New topics (nothing published yet): the snapshot entry has "new": true and "ced_pages": [pdf page numbers], the snapshot has "ced_pdf"
(repo path). The topic's CED pages are read with pdftotext at run time and shown to the checkers as the source; the text is never saved.
New topics also carry a worked example in proposed.json (mini_example_question, weak_answer, point_attaining_answer), which is checked too.
CHECK_DRY=<chars> prints the system prompt and the first prompt, spends nothing.
Models: CHECK_MODELS env var, default openai/gpt-6.1-sol,moonshotai/kimi-k3.1-pro.
"""
import json, pathlib, urllib.request, time, sys, os, re, subprocess
from concurrent.futures import ThreadPoolExecutor
sys.path.insert(0, str(pathlib.Path(__file__).resolve().parent))
from subjects import ROOT, subject, ced_excerpt

D = pathlib.Path(sys.argv[1]).resolve(); suffix = sys.argv[2]
SRC = json.load(open(D / "source_snapshot.json"))
SKEY, SUB = subject(SRC)
MODELS = os.environ.get("CHECK_MODELS", "openai/gpt-6.1-sol,moonshotai/kimi-k3.1-pro").split(",")

def report():
    od = D / "check_out"; pl = json.load(open(D / "plants.json")) if (D / "plants.json").exists() else []
    planted = {p["t"] for p in pl}
    for m in MODELS:
        mm = m.replace("/", "_"); caught = set()
        for f in sorted(od.glob(f"{mm}_run_plant_*.json")):
            try: res = json.loads(f.read_text())
            except Exception: print(m, f.name, "NO JSON"); continue
            for x in res.get("items", []):
                if x.get("id") in planted and any(fd.get("severity") == "defect" for fd in x.get("findings", [])): caught.add(x["id"])
        if pl: print(f"{m}: plants caught {sorted(caught)} of {sorted(planted)}" + ("" if caught == planted else "  MISSED " + str(sorted(planted - caught))))
        for f in sorted(od.glob(f"{mm}_*clean*.json")) + sorted(od.glob(f"{mm}_recheck*.json")):
            try: res = json.loads(f.read_text())
            except Exception: print("  ", f.name, "NO JSON"); continue
            fl = [(x["id"], [fd.get("severity") for fd in x.get("findings", [])]) for x in res.get("items", []) if x.get("findings") or x.get("verdict") != "pass"]
            print("  ", f.name, "flagged", fl)
if suffix == "report": report(); sys.exit(0)

def key():
    env = ROOT / "scripts/vercel-gateway-check/.env.local"
    if not env.exists() and os.environ.get("AI_GATEWAY_API_KEY"):  # cloud sessions: key comes from the environment, never written to disk
        return os.environ["AI_GATEWAY_API_KEY"]
    return [l.split("=", 1)[1].strip().strip("\"'") for l in env.read_text().splitlines() if l.startswith("AI_GATEWAY_API_KEY=")][0]
P = json.load(open(D / "proposed.json"))
unit = int(SRC.get("unit") or next(iter(P)).split(".")[0])
CED = ced_excerpt(SKEY, unit)
NAME, DISC, NOTE = SUB["name"], SUB["discipline"], SUB.get("note", "")
LABEL = {"core_idea": "KNOW core_idea", "what_students_need_to_understand": "KNOW mechanism (what_students_need_to_understand)", "how_this_becomes_points": "SCORE steps", "common_point_loss": "SCORE weak", "answer_move": "SCORE full credit", "practice_bridge": "LINK", "hook": "HOOK",
         "mini_example_question": "WORKED EXAMPLE question", "weak_answer": "WORKED EXAMPLE weak answer", "point_attaining_answer": "WORKED EXAMPLE full-credit answer"}
def ced_pages(pages):
    out = []
    for n in pages:
        t = subprocess.run(["pdftotext", "-layout", "-f", str(n), "-l", str(n), str(ROOT / SRC["ced_pdf"]), "-"], capture_output=True, text=True, check=True).stdout
        out.append(re.sub(r"\n\s*\n+", "\n", re.sub(r" {2,}", "  ", t)))
    return "\n".join(out)
def src_block(t):
    e = next(x for x in SRC["ex"] if x["t"] == t); w = None
    if e.get("new"):
        return f"=== SOURCE {t} {e['title']}\nNo published text exists; the draft is new writing. The source is the official CED page text below. Some spaces are lost in extraction and most equations are images that do not extract: take the equations from the CED EXCERPT.\n{ced_pages(e['ced_pages'])}"
    w = next((x for x in SRC["w"] if x["t"] == t), {"q": "(none)", "weak": "(none)", "strong": "(none)"})
    ref = [f"{r['kind']}: {r['title']}: {r['body']}" + (f" items={json.dumps(r['items'], ensure_ascii=False)}" if r.get("items") else "") for r in SRC["ref"] if t in r["codes"]]
    hooks = [h["hook"] for h in SRC["hooks"] if t in h["codes"]]
    return f"=== SOURCE {t} {e['title']}\ncore_idea: {e['core']}\nwhat_to_understand: {e['wsu']}\nsteps: {e['hp']}\nanswer_move: {e['am']}\ncommon_point_loss: {e['cpl']}\npractice_bridge: {e['pb']}\nHOOKS: {json.dumps(hooks, ensure_ascii=False)}\nWORKED EXAMPLE question: {w['q']}\nWORKED weak answer: {w['weak']}\nWORKED point-attaining answer: {w['strong']}\nREFERENCE entries: {json.dumps(ref, ensure_ascii=False)}"
def draft_block(t, f):
    return f"=== DRAFT {t} {f.get('title', '')}\n" + "\n\n".join(f"[{LABEL[k]}]\n{v}" for k, v in f.items() if k in LABEL)
SYS = f"You are an independent content checker for {NAME} exam-prep text. Count as defects only: factual errors (including arithmetic, algebra, notation and rounding), changed meaning against the sources, unsupported additions that are wrong or unverifiable, overgeneralized rules (missing 'generally', 'tend to', 'supports' or a stated condition where the source hedges or the rule has conditions), or something that would mislead a student. Style preferences are suggestions. Reply with one JSON object only."
FMT = 'Return {"items":[{"id":"<topic code>","findings":[{"severity":"defect|suggestion|overlap","card":"","issue":"","evidence":""}],"verdict":"pass|fail"}]} with one item per topic code.'
def prompt(topics, d):
    return f"""Check these draft cheat sheets for {NAME} topics {', '.join(topics)}. Each draft has Know cards, Score cards (steps, Weak and Full credit render together as one worked unit), a Link and sometimes a Hook. Sources for each topic (published fields, worked example, reference entries, hooks) and a CED excerpt follow the drafts.{(' Subject note: ' + NOTE) if NOTE else ''}

""" + "\n\n".join(draft_block(t, d[t]) for t in topics) + "\n\n" + "\n\n".join(src_block(t) for t in topics) + f"""

CED EXCERPT:
{CED}

For each topic check: (1) every {DISC} fact, every number and every piece of notation in the draft is correct, including all arithmetic, algebra and rounding in the Full-credit answer and every table cell; (2) nothing contradicts, inverts or loses meaning against that topic's sources, and any 'not tested' line matches the CED exclusions; (3) the Weak answer really breaks the step it names, and the Full-credit (1), (2), (3) really correspond to steps 1 to 3; {NEWCHK}(4) any claim that would mislead a student, including rules stated more absolutely than the source states them or without the conditions they need. Facts in a draft that are not in the sources are derived or standard {DISC}: judge them as {DISC} only and say so. If a source itself looks wrong, say so as a suggestion naming the source field; do not mark the draft wrong for correcting it. Also list, with severity "overlap", any two cards in one topic that make the same claim, in the same situation, for the same purpose (pure rewording); a concept stated, then used in a table, then demonstrated in a worked answer is NOT overlap. {FMT}"""
NEWCHK = ("(3b) the worked example's question gives everything needed to answer it, its weak answer makes the same mistake as the Weak card, and its full-credit answer agrees with the Full-credit card (the worked example deliberately repeats the Score case on another screen: that is not overlap); " if any(e.get("new") for e in SRC["ex"]) else "")
def plant(d):
    d = json.loads(json.dumps(d)); pl = json.load(open(D / "plants.json"))
    assert 2 <= len(pl) <= 4, "plants.json needs 2 to 4 plants"
    for p in pl:
        assert p["a"] in d[p["t"]][p["k"]], f"stale plant, target text missing {p['t']}.{p['k']}: {p['a']!r} (repoint it)"
        assert p["a"] != p["b"]; d[p["t"]][p["k"]] = d[p["t"]][p["k"]].replace(p["a"], p["b"])
    return d
topics = list(P)
if len(sys.argv) > 3: BATCHES = [b.split(",") for b in sys.argv[3].split(";")]
else: BATCHES = [topics[i:i + 3] for i in range(0, len(topics), 3)]
jobs = []
for bi, b in enumerate(BATCHES):
    jobs.append((f"{suffix}_clean_{bi}", prompt(b, P)))
    if suffix == "run":
        pd = plant(P); jobs.append((f"{suffix}_plant_{bi}", prompt(b, pd)))
def run(model, name, p, k):
    req = {"model": model, "messages": [{"role": "system", "content": SYS}, {"role": "user", "content": p}], "temperature": 0.2, "max_tokens": 16000, "response_format": {"type": "json_object"}}
    r = urllib.request.Request("https://ai-gateway.vercel.sh/v1/chat/completions", data=json.dumps(req).encode(), method="POST", headers={"Authorization": "Bearer " + k, "Content-Type": "application/json"})
    t0 = time.time()
    try: resp = json.load(urllib.request.urlopen(r, timeout=900)); txt = resp["choices"][0]["message"]["content"] or ""; u = resp.get("usage", {})
    except Exception as e: txt, u = f"ERROR {e}", {}
    od = D / "check_out"; od.mkdir(exist_ok=True); (od / f"{model.replace('/', '_')}_{name}.json").write_text(txt)
    try: res = json.loads(txt)
    except Exception: return f"{model} {name} NO JSON len={len(txt)} (rerun that batch with a smaller batch list)"
    fl = [(x["id"], [(f.get("severity"), f.get("card", "")[:20]) for f in x.get("findings", [])], x.get("verdict")) for x in res.get("items", []) if x.get("verdict") != "pass" or x.get("findings")]
    return f"{model} {name} items={len(res.get('items', []))} flagged {fl} cost {u.get('market_cost')} {round(time.time() - t0)}s"
if os.environ.get("CHECK_DRY"):
    print(SYS); print(jobs[0][1][:int(os.environ['CHECK_DRY'])]); print('JOBS', [n for n, _ in jobs], 'CED chars', len(CED)); sys.exit(0)
k = key()
with ThreadPoolExecutor(8) as ex:
    futs = [ex.submit(run, m, n, p, k) for m in MODELS for n, p in jobs]
    for f in futs: print(f.result(), flush=True)
