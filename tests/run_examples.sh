#!/usr/bin/env bash
# Runs every example with --strict and fails if any is not watertight.
set -euo pipefail
cd "$(dirname "$0")/.."
fail=0
for f in examples/*.forma; do
  out=$(npx -y forma-3d eval --strict --scene --out /tmp/forma-skill-test.glb < "$f" 2>&1) || { echo "FAIL $f"; echo "$out"; fail=1; continue; }
  if echo "$out" | grep -q 'WT=ok NM=0'; then echo "ok   $f"; else echo "FAIL $f"; echo "$out"; fail=1; fi
done
exit $fail
