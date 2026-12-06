#!/bin/bash
# Check Second Hand Smoke.command — runs every test Second Hand Smoke has. test_rig.py builds a
# throwaway catalog, cards and drives in a temp folder and checks every rule.
# Nothing is built, signed, changed or sent anywhere.
cd "$(dirname "$0")" || exit 1

finish() {
  echo ""
  if [ "$1" = 0 ]; then echo "✅ All checks passed."; else echo "❌ Something failed. Scroll up for the details."; fi
  # Pause only when a person double-clicked it (GYST runs it with no keyboard).
  if [ -t 0 ]; then read -r -n 1 -s -p "Press any key to close."; echo; fi
  exit "$1"
}

PY=".venv/bin/python"
if [ ! -x "$PY" ] || ! "$PY" -c 'import flask, xxhash, numpy, PIL, reportlab' 2>/dev/null; then
  echo "Setting up the private Python environment (once, needs internet)…"
  [ -x "$PY" ] || python3 -m venv .venv || finish 1
  "$PY" -m pip install --quiet -r requirements.txt || finish 1
fi
PYTHONDONTWRITEBYTECODE=1 "$PY" test_rig.py || finish 1
finish 0
