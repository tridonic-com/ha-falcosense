#!/usr/bin/env bash
# Run the integration test suite when pytest is available; otherwise skip.
#
# The hook is a local convenience that runs on push. When pytest is not
# installed in the active environment (e.g. pushing from a bare shell), skip
# rather than block the push — CI (.github/workflows/quality.yml) enforces the
# tests against a full Home Assistant install. Exit code 5 ("no tests
# collected") is also treated as success while the tests/ suite is still being
# brought over.
set -euo pipefail

if ! python3 -c "import pytest" >/dev/null 2>&1; then
  echo "run-pytest: pytest not installed — skipping (CI enforces it)."
  echo "            pip install -r requirements-dev.txt to run it locally."
  exit 0
fi

python3 -m pytest "$@" && exit 0
code=$?
if [ "$code" -eq 5 ]; then
  echo "run-pytest: no tests collected yet — skipping."
  exit 0
fi
exit "$code"
