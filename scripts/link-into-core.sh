#!/usr/bin/env bash
# Symlink this integration into a Home Assistant Core checkout's config dir so an
# *unmodified* core runs it the same way an end user's HACS install does: loaded
# from <config>/custom_components/, never embedded under homeassistant/components/.
#
# Usage:
#   scripts/link-into-core.sh [CORE_CHECKOUT]
#
# CORE_CHECKOUT defaults to ../core (sibling checkout) or $HA_CORE if set.
# Re-running is safe: an existing correct symlink is left alone, and a stale copy
# or wrong link is replaced.
set -euo pipefail

DOMAIN="falcosense"
REPO_ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
SRC="$REPO_ROOT/custom_components/$DOMAIN"

CORE="${1:-${HA_CORE:-$REPO_ROOT/../core}}"
CORE="$(cd "$CORE" && pwd)"
DEST_DIR="$CORE/config/custom_components"
DEST="$DEST_DIR/$DOMAIN"

if [ ! -d "$SRC" ]; then
  echo "link-into-core: integration source not found: $SRC" >&2
  exit 1
fi
if [ ! -d "$CORE/homeassistant" ]; then
  echo "link-into-core: '$CORE' does not look like a core checkout." >&2
  echo "                Pass the path explicitly or set HA_CORE." >&2
  exit 1
fi

mkdir -p "$DEST_DIR"

if [ -L "$DEST" ] && [ "$(readlink -f "$DEST")" = "$SRC" ]; then
  echo "link-into-core: $DEST already points at the repo — nothing to do."
else
  rm -rf "$DEST"
  ln -s "$SRC" "$DEST"
  echo "link-into-core: linked $DEST -> $SRC"
fi

cat <<EOF

Next steps (run once, in the core checkout's venv):
  pip install falcosense==0.1.0

Then run the unmodified core:
  cd "$CORE" && hass -c config --debug

HA will log a "custom integration" warning for '$DOMAIN' — that is the correct
signal you are testing the HACS path, not a core-embedded copy.
EOF
