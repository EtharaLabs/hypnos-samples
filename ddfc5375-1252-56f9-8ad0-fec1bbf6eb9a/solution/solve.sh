#!/bin/bash
set -euo pipefail
SCRIPT_DIR=$(cd "$(dirname "$0")" && pwd)
cd /app
if command -v patch >/dev/null 2>&1; then
  patch -p1 --fuzz=0 <"$SCRIPT_DIR/fix.patch"
else
  git apply --whitespace=nowarn "$SCRIPT_DIR/fix.patch"
fi
