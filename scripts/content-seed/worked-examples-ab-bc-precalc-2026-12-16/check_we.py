#!/usr/bin/env python3
"""Two-family check of authored worked examples (q/w/p) against each topic's published v3 text.
Usage: python3 -I check_we.py <bio|ab> <label> [plant]   (plant: also run a copy with planted defects from plants_<n>.json)
Key from AI_GATEWAY_API_KEY env var, never printed. Output in check_out/.
"""
import json, os, sys, time, pathlib, urllib.request
from concurrent.futures import ThreadPoolExecutor
D = pathlib.Path(__file__).resolve().parent
n, label = sys.argv[1], sys.argv[2]
SRC = {r["t"]: r for r in json.load(open(D / f"src_{n}.json"))}
OUT = json.load(open(D / f"out_{n}.json"))["items"]
NAME = {"bio": "AP Biology", "ab": "AP Calculus AB", "misc": "AP Calculus AB, AP Calculus BC and AP Precalculus"}[n]
MODELS = os.environ.get("CHECK_MODELS", "openai/gpt-6.1-sol,moonshotai/kimi-k3.1-pro").split(",")
ONLY = os.environ.get("ONLY")
topics = [t for t in SRC if (not ONLY or t in ONLY.split(","))]
SYS = f"You are an independent content checker for {NAME} exam-prep text. Count as defects only: factual errors (including arithmetic, algebra, notation, rounding), changed meaning against the source, new facts not in the source (other than restating its own case), a question that does not match the case its answer works, a question that gives away the answer, overgeneralized rules (a lost hedge or condition), or anything that would mislead a student. Style preferences are suggestions. Reply with one JSON object only."
def block(t, o):
    s = SRC[t]
    return (f"=== {t} {s['title']}\nSOURCE steps: {s['hp']}\nSOURCE full credit: {s['am']}\nSOURCE weak: {s['cpl']}\n"
            f"DRAFT question: {o['q']}\nDRAFT weak answer: {o['w']}\nDRAFT full-credit answer: {o['p']}")
def prompt(ts, d):
    return (f"Each {NAME} topic below has published SOURCE text and a DRAFT worked example (question, weak answer, full-credit answer) built from it. "
            "The draft must work the SAME illustrative case as the source full credit, add no new facts, and keep every number, symbol and hedge.\n\n"
            + "\n\n".join(block(t, d[t]) for t in ts) +
            "\n\nFor each topic check: (1) the draft question sets up exactly the source case and asks for what the full credit delivers, without giving the answer away; "
            "(2) every fact, number, symbol and computation in the draft full-credit answer is correct and matches the source, with no lost hedge or condition; "
            "(3) the draft weak answer is the source's quoted Weak answer; (4) nothing would mislead a student. If the SOURCE itself is wrong, say so as a suggestion naming the source. "
            'Return {"items":[{"id":"<topic code>","findings":[{"severity":"defect|suggestion","field":"q|w|p","issue":"","evidence":""}],"verdict":"pass|fail"}]} with one item per topic code.')
def planted():
    d = json.loads(json.dumps(OUT))
    for p in json.load(open(D / f"plants_{n}.json")):
        assert p["a"] in d[p["t"]][p["k"]], f"stale plant {p}"
        d[p["t"]][p["k"]] = d[p["t"]][p["k"]].replace(p["a"], p["b"])
    return d
B = [topics[i:i + 4] for i in range(0, len(topics), 4)]
jobs = [(f"{n}_{label}_clean_{i}", prompt(b, OUT)) for i, b in enumerate(B)]
if len(sys.argv) > 3 and sys.argv[3] == "plant":
    pt = {p["t"] for p in json.load(open(D / f"plants_{n}.json"))}
    PD = planted()
    jobs += [(f"{n}_{label}_plant_{i}", prompt(b, PD)) for i, b in enumerate(B) if pt & set(b)]
def run(m, name, p, k):
    req = {"model": m, "messages": [{"role": "system", "content": SYS}, {"role": "user", "content": p}], "temperature": 0.2, "max_tokens": 12000, "response_format": {"type": "json_object"}}
    r = urllib.request.Request("https://ai-gateway.vercel.sh/v1/chat/completions", data=json.dumps(req).encode(), method="POST", headers={"Authorization": "Bearer " + k, "Content-Type": "application/json"})
    t0 = time.time()
    try: resp = json.load(urllib.request.urlopen(r, timeout=900)); txt = resp["choices"][0]["message"]["content"] or ""; u = resp.get("usage", {})
    except Exception as e: txt, u = f"ERROR {e}", {}
    od = D / "check_out"; od.mkdir(exist_ok=True); (od / f"{m.replace('/', '_')}_{name}.json").write_text(txt)
    try: res = json.loads(txt)
    except Exception: return f"{m} {name} NO JSON len={len(txt)}"
    fl = [(x["id"], [(f.get("severity"), f.get("field")) for f in x.get("findings", [])]) for x in res.get("items", []) if x.get("findings") or x.get("verdict") != "pass"]
    return f"{m} {name} items={len(res.get('items', []))} flagged {fl} cost {u.get('market_cost')} {round(time.time() - t0)}s"
if os.environ.get("CHECK_DRY"): print(SYS); print(jobs[0][1][:3000]); print([j[0] for j in jobs]); sys.exit(0)
k = os.environ["AI_GATEWAY_API_KEY"]
with ThreadPoolExecutor(10) as ex:
    for f in [ex.submit(run, m, nm, p, k) for m in MODELS for nm, p in jobs]: print(f.result(), flush=True)
