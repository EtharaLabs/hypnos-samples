#!/bin/bash
set -euo pipefail
exec python3 -B -c '
import json, math, re, sys, tomllib
from pathlib import Path

tests = Path("/tests")
req = json.loads(Path("/judge/judge-request.json").read_text(encoding="utf-8"))
scores = json.loads(Path("/judge/judge-scores.json").read_text(encoding="utf-8"))

compiled = req["compiled"]
judged = {}
for item in scores["items"]:
    if item.get("status") != "scored":
        sys.exit("stage 2 recorded a gap")
    val = float(item["score"])
    if not math.isfinite(val):
        sys.exit("non-finite judge score")
    judged[str(item["id"])] = val

test_py = (tests / "test_output.py").read_text(encoding="utf-8")
c_weights = [
    (name, float(w))
    for w, name in re.findall(r"weight\s*=\s*(\d+(?:\.\d+)?)\s*,\s*name\s*=\s*\"([^\"]+)\"", test_py)
]
if not c_weights:
    sys.exit("no compiled criteria weights found")
c_score = sum(float(compiled[name]) * w for name, w in c_weights) / sum(w for _, w in c_weights)

j_doc = tomllib.loads((tests / "judge.toml").read_text(encoding="utf-8"))
j_weights = [(str(r["id"]), float(r.get("weight", 1.0))) for r in j_doc["criterion"]]
j_score = sum(judged[cid] * w for cid, w in j_weights) / sum(w for _, w in j_weights)

r_doc = tomllib.loads((tests / "reward.toml").read_text(encoding="utf-8"))
r_table = next(r for r in r_doc["reward"] if r["name"] == "reward")
weights = r_table["weights"]
w_test = float(weights["test_output"])
w_judge = float(weights["judge"])
total = round((w_test * c_score + w_judge * j_score) / (w_test + w_judge), 4)
if not math.isfinite(total) or not 0.0 <= total <= 1.0:
    sys.exit("invalid combined reward")
out = Path("/logs/verifier/reward.json")
out.write_text(json.dumps({"reward": total}, sort_keys=True, separators=(",", ":")) + "\n", encoding="utf-8")
'
