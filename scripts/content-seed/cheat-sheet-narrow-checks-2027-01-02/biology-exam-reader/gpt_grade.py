#!/usr/bin/env python3
"""Independent exam-reader grading by openai/gpt-6.1-sol. Claude's rubrics and verdicts are NOT shown to it.
Usage: python3 -I gpt_grade.py [batch numbers to rerun]. Key read at run time from the gitignored .env.local, never printed."""
import json, pathlib, sys, time, urllib.request
from concurrent.futures import ThreadPoolExecutor
D = pathlib.Path(__file__).resolve().parent; ROOT = D.parents[3]; OUT = D / "gpt_out"; OUT.mkdir(exist_ok=True)
MODEL = "openai/gpt-6.1-sol"
KEY = [l.split("=", 1)[1].strip().strip("\"'") for l in (ROOT / "scripts/vercel-gateway-check/.env.local").read_text().splitlines() if l.startswith("AI_GATEWAY_API_KEY=")][0]
L = json.load(open(D / "live.json")); B = [L[i:i + 4] for i in range(0, len(L), 4)]
SYS = "You are an experienced, strict AP Biology exam reader. You credit only what is written, never what the student probably meant, and you never require anything the question did not ask for. Reply with one JSON object only."
def prompt(b):
    t = "\n\n".join(f"=== TOPIC {x['topic']} {x['title']}\nQUESTION: {x['mini_example_question']}\n\nSTEPS taught on the card:\n{x['how_this_becomes_points']}\n\nFULL CREDIT CARD (numbered to match the steps):\n{x['answer_move']}\n\nWORKED FULL-CREDIT ANSWER (another screen):\n{x['point_attaining_answer']}\n\nWEAK CARD (quotes a weak answer, then says why it loses the point):\n{x['common_point_loss']}\n\nWORKED WEAK ANSWER (another screen):\n{x['weak_answer']}" for x in b)
    return f"""Grade these study-card answers as you would grade student papers. Task verbs: Identify = no elaboration needed; Describe = relevant characteristics; Explain = how or why, with evidence or reasoning; Justify = evidence plus the reasoning that links it to the claim; Predict = the effect of a change; Calculate = correct setup, value and units. The cards are deliberately short: do not flag an answer for omitting something the question did not ask for, and do not flag style.

For each topic, from the question alone first write a short rubric (one line per point). Then answer only these questions:
1. full_credit_card: does the FULL CREDIT CARD, read alone with the question, explicitly earn every rubric point, mechanism included, without the reader filling in a link? Is every statement correct?
2. worked_answer: the same for the WORKED FULL-CREDIT ANSWER.
3. weak: does each weak answer really fail to earn full credit, and is the reason the card gives for the loss the true and accurate reason? Flag a weak answer that would earn the point, or that fails for a different reason.
4. steps: do the numbered steps match what the full-credit card demonstrates, number by number?

{t}

Return {{"items":[{{"topic":"","rubric":["..."],"full_credit_card":{{"points_earned":0,"points_possible":0,"ok":true}},"worked_answer":{{"points_earned":0,"points_possible":0,"ok":true}},"weak_ok":true,"steps_ok":true,"flags":[{{"field":"full_credit_card|worked_answer|weak|steps","severity":"loses_point|wrong_reason|mismatch|wording","quote":"exact words","problem":"","fix":"minimal replacement"}}]}}]}} with one item per topic. An empty flags list is a good answer when nothing is wrong."""
def run(i):
    req = {"model": MODEL, "messages": [{"role": "system", "content": SYS}, {"role": "user", "content": prompt(B[i])}], "temperature": 0.2, "max_tokens": 16000, "response_format": {"type": "json_object"}}
    r = urllib.request.Request("https://ai-gateway.vercel.sh/v1/chat/completions", data=json.dumps(req).encode(), method="POST", headers={"Authorization": "Bearer " + KEY, "Content-Type": "application/json"})
    t0 = time.time()
    try: resp = json.load(urllib.request.urlopen(r, timeout=900)); txt = resp["choices"][0]["message"]["content"] or ""; u = resp.get("usage", {})
    except Exception as e: txt, u = f"ERROR {e}", {}
    (OUT / f"batch_{i:02d}.json").write_text(txt); (OUT / f"usage_{i:02d}.json").write_text(json.dumps(u))
    try: n = len(json.loads(txt)["items"])
    except Exception: n = "NO JSON"
    return f"batch {i} items {n} cost {u.get('market_cost', u.get('cost'))} {round(time.time() - t0)}s"
todo = [int(a) for a in sys.argv[1:]] or range(len(B))
with ThreadPoolExecutor(6) as ex:
    for s in ex.map(run, todo): print(s, flush=True)
