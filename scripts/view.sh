#!/usr/bin/env bash
# Clone the edtrace viewer if needed, install its frontend deps, and start it.
# Serves http://localhost:5173?trace=var/traces/lecture_01.json
# (edtrace/frontend/public/var and images are symlinks to this repo).

set -euo pipefail

ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
cd "$ROOT"

EDTRACE_URL="https://github.com/percyliang/edtrace.git"

if [[ ! -d edtrace/.git ]]; then
  if [[ -e edtrace ]]; then
    echo "error: ./edtrace exists but is not a git checkout. Remove it and retry." >&2
    exit 1
  fi
  git clone --depth 1 "$EDTRACE_URL" edtrace
fi

if [[ ! -d edtrace/frontend/node_modules ]]; then
  npm ci --prefix=edtrace/frontend
fi

exec npm run --prefix=edtrace/frontend dev
