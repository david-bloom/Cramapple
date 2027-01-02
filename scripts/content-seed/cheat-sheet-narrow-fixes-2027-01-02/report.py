#!/usr/bin/env python3
"""Usage: python3 -I report.py <label> [new|old]. Prints findings per topic, both models."""
import json, glob, pathlib, sys
H = pathlib.Path(__file__).resolve().parent; lab = sys.argv[1]; show = sys.argv[2] if len(sys.argv) > 2 else "new"
fx = json.load(open(H / "fixes.json")); R = {}
for g in sorted(glob.glob(str(H / f"check_out/*_{lab}_*.json"))):
    n = pathlib.Path(g).stem; m = "GPT" if "gpt" in n else "KIMI"; v = n[-3:]
    for b in json.load(open(g)):
        if isinstance(b["items"], str): print("FAILED", m, v, b["subject"], b["topics"]); continue
        for it in b["items"]:
            t = next((x for x in b["topics"] if x in it["id"].split()), it["id"])
            R.setdefault((b["subject"], t), {}).setdefault((v, m), []).extend(it["findings"])
for s in fx:
    for t in fx[s]:
        d = R.get((s, t), {}); print(f"\n== {s} {t}", "old:", {m: "".join(f["severity"] for f in d[("old", m)]) or "-" for m in ("GPT", "KIMI") if ("old", m) in d}, "new:", {m: "".join(f["severity"] for f in d[("new", m)]) or "-" for m in ("GPT", "KIMI") if ("new", m) in d})
        for m in ("GPT", "KIMI"):
            for f in d.get((show, m), []):
                if f["severity"] != "C": print(f"  {m} {f['severity']} {f['field']} | {f['quote'][:150]} | {f['problem'][:430]} | FIX {f['fix'][:230]}")
