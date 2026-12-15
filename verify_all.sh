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

AGDA_BIN="${AGDA_BIN:-$(command -v agda || true)}"
if [[ -n "$AGDA_BIN" && -d agda/MathMem ]]; then
  echo "Using $($AGDA_BIN --version)"
  mapfile -t AFILES < <(find agda/MathMem -type f -name '*.agda' ! -name 'Prelude.agda' | sort)
  if grep -rnE '\bpostulate\b|\{!' agda/MathMem; then
    echo "ERROR: Found postulate or hole in exported Cubical Agda files." >&2
    exit 1
  fi
  APASS=0
  AFAIL=0
  for f in "${AFILES[@]}"; do
    if "$AGDA_BIN" --cubical --safe -i agda "$f" >/dev/null 2>&1; then
      APASS=$((APASS + 1))
    else
      echo "AGDA FAIL: $f" >&2
      "$AGDA_BIN" --cubical --safe -i agda "$f" || true
      AFAIL=$((AFAIL + 1))
    fi
  done
  find agda -name '*.agdai' -delete
  echo "Verified $APASS / ${#AFILES[@]} standalone Cubical Agda (--cubical --safe) files ($AFAIL failures)."
  [[ $AFAIL -eq 0 ]]
fi
