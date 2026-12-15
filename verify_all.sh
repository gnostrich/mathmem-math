#!/usr/bin/env bash
set -euo pipefail

LEAN_BIN="${LEAN_BIN:-$(command -v lean || echo "$HOME/.elan/bin/lean")}"
if [[ ! -x "$LEAN_BIN" ]]; then
  echo "ERROR: Lean 4 binary not found. Install Lean 4.28.0 or set LEAN_BIN." >&2
  exit 1
fi

echo "Using $($LEAN_BIN --version)"
mapfile -t FILES < <(find lean/MathMem -type f -name '*.lean' | sort)
if [[ ${#FILES[@]} -eq 0 ]]; then
  echo "ERROR: No .lean files found under lean/MathMem" >&2
  exit 1
fi

if grep -rnE '\b(sorry|admit)\b' lean/MathMem; then
  echo "ERROR: Found sorry/admit in exported Lean files." >&2
  exit 1
fi

PASS=0
FAIL=0
for f in "${FILES[@]}"; do
  if "$LEAN_BIN" "$f" >/dev/null 2>&1; then
    PASS=$((PASS + 1))
  else
    echo "FAIL: $f" >&2
    "$LEAN_BIN" "$f" || true
    FAIL=$((FAIL + 1))
  fi
done

echo "Verified $PASS / ${#FILES[@]} standalone Lean 4 files ($FAIL failures, 0 sorry)."
[[ $FAIL -eq 0 ]]
