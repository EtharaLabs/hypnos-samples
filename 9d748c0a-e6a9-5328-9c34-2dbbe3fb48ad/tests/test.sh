#!/bin/bash
# Fail-closed two-stage verifier (ADR 0212): grade offline as uid 20003, score compiled items as uid 20002, and emit judge-request.json.
set -uo pipefail
LOGS=/logs/verifier
# Grading time limit; past it the submission scores 0.
GRADE_BUDGET=1200
mkdir -p "$LOGS"
printf '0\n' >"$LOGS/reward.txt"

mirror_reward_txt() {
  python3 -B - "$LOGS/reward.json" "$LOGS/reward.txt" <<'PY'
import json, math, sys
try:
    value = float(json.load(open(sys.argv[1]))["reward"])
    if not math.isfinite(value) or not 0.0 <= value <= 1.0:
        raise ValueError(value)
except (OSError, ValueError, KeyError, TypeError):
    value = 0.0
open(sys.argv[2], "w").write(f"{value}\n")
PY
}
trap mirror_reward_txt EXIT

run_rewardkit() {
  timeout -s KILL 420 setpriv --reuid=20002 --regid=20002 --clear-groups \
    env HOME=/home/verifier LANG=C.UTF-8 PYTHONNOUSERSITE=1 LITELLM_LOCAL_MODEL_COST_MAP=True \
    rewardkit "$1"
}

write_judge_request() {
  python3 -B -c '
import json, sys, tomllib
from pathlib import Path

tests = Path("/tests")
logs = Path("/logs/verifier")
bound = 4 * 1024 * 1024

stages = json.loads((tests / "judge/stages.json").read_text(encoding="utf-8"))
prompt = (tests / "judge/prompt.md").read_text(encoding="utf-8")
j_doc = tomllib.loads((tests / "judge.toml").read_text(encoding="utf-8"))
controls = json.loads((tests / "controls.json").read_text(encoding="utf-8"))
details = json.loads((logs / "reward-details.json").read_text(encoding="utf-8"))

def walk(node):
    if not isinstance(node, dict):
        return []
    found = [row for row in node.get("criteria") or [] if isinstance(row, dict)]
    for part in node.get("components") or []:
        found += walk(part.get("detail") if isinstance(part, dict) else None)
    return found

compiled = {}
for detail in details.values():
    for row in walk(detail):
        name, value = row.get("name"), row.get("value")
        if isinstance(name, str) and type(value) in (int, float):
            compiled[name] = min(float(value), compiled.get(name, float(value)))
if not compiled:
    sys.exit("compiled reward details empty")

files = [str(p) for p in j_doc["judge"]["files"]]
parts = []
for name in files:
    path = Path("/") / name.lstrip("/")
    if path.is_file() and not path.is_symlink():
        text = path.read_bytes()[:bound].decode("utf-8", errors="replace")
    else:
        text = "(absent)"
    parts.append(f"=== {name} ===\n{text}\n")
output = "".join(parts)

items = [
    {
        "id": str(row["id"]),
        "criterion": str(row["description"]),
        "controls": controls,
    }
    for row in j_doc["criterion"]
]

request = {
    "schemaVersion": "trinity.judge-request/v1",
    "provider": stages["provider"],
    "model": stages["model"],
    "temperature": stages["temperature"],
    "seed": stages["seed"],
    "trials": stages["trials"],
    "passLabel": stages["passLabel"],
    "prompt": prompt,
    "items": items,
    "output": output,
    "compiled": compiled,
}
text = json.dumps(request, sort_keys=True, separators=(",", ":"), ensure_ascii=False)
(logs / "judge-request.json").write_text(text + "\n", encoding="utf-8")
'
}

timeout -s KILL "$GRADE_BUDGET" bash /grading/grade.sh
rc=$?
# grade.sh empties the log directory before grading, so the fail-closed 0 is written again after it.
printf '0\n' >"$LOGS/reward.txt"
if [ "$rc" -eq 0 ]; then
  chown 20002:20002 "$LOGS"
  compiled=$(mktemp -d)
  cp -a /tests/. "$compiled/"
  rm -rf "$compiled/judge.toml" "$compiled/judge" "$compiled/combine.sh" "$compiled/controls.json"
  printf '[[reward]]\nname = "reward"\naggregation = "weighted-mean"\nweights = { test_output = 1 }\n\n[scoring.test_output]\naggregation = "weighted-mean"\n' >"$compiled/reward.toml"
  chmod -R a+rX "$compiled"
  rm -f "$LOGS/reward.json" "$LOGS/reward-details.json"
  run_rewardkit "$compiled"
  rk=$?
  chown -R 0:0 "$LOGS"
  rm -rf "$compiled"
  if [ -s "$LOGS/reward.json" ] && [ -s "$LOGS/reward-details.json" ]; then
    if write_judge_request; then
      exit 0
    fi
    reason="failed to write judge-request.json"
  else
    reason="compiled-only Reward Kit exited $rk without a reward"
  fi
elif [ "$rc" -eq 3 ]; then
  printf '{"reward": 0.0}\n' >"$LOGS/reward.json"
  exit 0
else
  reason="grading exited $rc"
fi
printf '{"reward": 0.0}\n' >"$LOGS/reward.json"
printf '{"gate": {"open": false, "reason": "%s"}}\n' "$reason" >"$LOGS/reward-details.json"
exit 0
