#!/usr/bin/env bash
set -euo pipefail

if [[ $# -lt 1 ]]; then
  echo "Usage: $0 <PackageName>"
  exit 2
fi

PKG_NAME="$1"
DEST="$HOME/Documents/Max 9/Packages/$PKG_NAME"

if [[ -L "$DEST" ]]; then
  rm "$DEST"
  echo "Unlinked: $DEST"
else
  echo "Nothing to unlink (not a symlink): $DEST"
fi
