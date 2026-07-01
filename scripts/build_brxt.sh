#!/usr/bin/env bash
set -euo pipefail
ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
cd "$ROOT"
mkdir -p dist
rm -f "dist/tamarindbioagent.brxt"
zip -qr "dist/tamarindbioagent.brxt" manifest.json README.md LICENSE NOTICE pyproject.toml uv.lock src skills -x '*/__pycache__/*' '*.pyc' '.venv/*'
echo "dist/tamarindbioagent.brxt"
