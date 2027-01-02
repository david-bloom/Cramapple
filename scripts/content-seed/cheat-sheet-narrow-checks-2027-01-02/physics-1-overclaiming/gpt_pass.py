#!/usr/bin/env python3
"""Independent counterexample pass (one question only). Usage: python3 -I gpt_pass.py [batch indexes...]
Key read at run time from the gitignored gateway .env.local; never printed. Raw output in gpt_out/."""
import json, pathlib, sys, time, urllib.request
from concurrent.futures import ThreadPoolExecutor
D = pathlib.Path(__file__).resolve().parent
ROOT = next(p for p in D.parents if (p / "scripts/vercel-gateway-check").is_dir())
MODEL = "openai/gpt-6.1-sol"
T = json.load(open(D / "live.json"))
SKIP = {"topic", "unit", "title", "live_md5", "live_updated_at", "weak_answer"}
B = [T[i:i + 4] for i in range(0, len(T), 4)]
SYS = "You are a physicist testing general claims by counterexample. Reply with one JSON object only."
ASK = """Below are study cards for AP Physics 1 (algebra-based: mechanics, rotation, oscillations, ideal fluids). One question only: for each general claim (rule, equation used as a rule, table row, comparison, exclusion, causal statement, procedure step that says what to do or conclude), is there a concrete counterexample that a student could realistically meet in an AP Physics 1 problem? Look hardest at claims that are absolute WITHOUT words like always, never or only.
Report a claim only if you can give the counterexample as a specific situation. Do not report: conditions already stated on the same topic's cards or plainly set by the topic; situations outside the course (relativity, calculus, real-gas effects, sub-atomic); style; quotes inside a Weak answer (they are wrong on purpose). Most topics may have nothing to report.
Return {"topics":[{"topic":"<code>","claims_examined":<int>,"findings":[{"field":"","quote":"<exact text>","counterexample":"<specific situation and what the claim would wrongly predict>","missing_condition":"","severity":"A false in a case students meet|B needs an unstated condition a student could get wrong|C wording","replacement":"<minimal>"}]}]} with one entry per topic.

"""
def run(i):
    p = ASK + "\n\n".join(f"=== TOPIC {t['topic']} {t['title']}\n" + "\n\n".join(f"[{k}]\n{v}" for k, v in t.items() if k not in SKIP and isinstance(v, str)) for t in B[i])
    req = {"model": MODEL, "messages": [{"role": "system", "content": SYS}, {"role": "user", "content": p}], "temperature": 0.2, "max_tokens": 16000, "response_format": {"type": "json_object"}}
    r = urllib.request.Request("https://ai-gateway.vercel.sh/v1/chat/completions", data=json.dumps(req).encode(), method="POST", headers={"Authorization": "Bearer " + K, "Content-Type": "application/json"})
    t0 = time.time()
    try:
        resp = json.load(urllib.request.urlopen(r, timeout=900)); txt = resp["choices"][0]["message"]["content"] or ""; u = resp.get("usage", {})
    except Exception as e: txt, u = f"ERROR {type(e).__name__} {getattr(e, 'code', '')}", {}
    (D / "gpt_out").mkdir(exist_ok=True); (D / f"gpt_out/batch_{i:02d}.json").write_text(txt); (D / f"gpt_out/usage_{i:02d}.json").write_text(json.dumps(u))
    return f"{i} {[t['topic'] for t in B[i]]} len={len(txt)} cost={u.get('market_cost', u.get('cost'))} {time.time()-t0:.0f}s"
K = [l.split("=", 1)[1].strip().strip("\"'") for l in (ROOT / "scripts/vercel-gateway-check/.env.local").read_text().splitlines() if l.startswith("AI_GATEWAY_API_KEY=")][0]
idx = [int(a) for a in sys.argv[1:]] or range(len(B))
with ThreadPoolExecutor(6) as ex:
    for l in ex.map(run, idx): print(l, flush=True)
