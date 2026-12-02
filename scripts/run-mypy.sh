#!/usr/bin/env bash
# Type-check with mypy when it is available; otherwise skip.
#
# The hook is a local convenience. When the dev dependencies are not installed
# in the active environment (e.g. committing from a bare shell), skip rather than
# block — CI (.github/workflows/quality.yml) enforces mypy against a full
# Home Assistant install.
set -euo pipefail

if ! command -v mypy >/dev/null 2>&1; then
  echo "run-mypy: mypy not installed — skipping (CI enforces it)."
  echo "          pip install -r requirements-dev.txt to run it locally."
  exit 0
fi

exec mypy "$@"
