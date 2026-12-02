#!/usr/bin/env bash
# Run the integration test suite.
#
# Exit code 5 ("no tests collected") is treated as success so the pre-push hook
# does not block while the tests/ suite is still being brought over from core.
set -euo pipefail

python3 -m pytest "$@" && exit 0
code=$?
if [ "$code" -eq 5 ]; then
  echo "run-pytest: no tests collected yet — skipping."
  exit 0
fi
exit "$code"
