#!/bin/bash
set -e
cd "$(dirname "$0")"

if ! command -v uv >/dev/null 2>&1; then
  echo "This project uses uv to manage Python and its dependencies."
  echo "Install it first: https://docs.astral.sh/uv/getting-started/installation/"
  echo "  (macOS: brew install uv)"
  exit 1
fi

echo ""
echo "  LiDAR Grade Explorer"
echo "  ─────────────────────────────────────"
echo "  Open http://localhost:5050 in your browser"
echo "  Upload a .ply or .e57 scan to get started"
echo "  Ctrl-C to stop"
echo ""

# uv run installs the pinned Python (.python-version) and the locked
# dependencies (uv.lock) into .venv on first run, then starts the app.
exec uv run --frozen app.py
