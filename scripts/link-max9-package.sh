#!/usr/bin/env bash
set -euo pipefail

if [[ $# -lt 1 ]]; then
  echo "Usage: $0 <PackageName>"
  exit 2
fi

PKG_NAME="$1"
REPO_ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
SRC="$REPO_ROOT/max-packages/$PKG_NAME"
DEST="$HOME/Documents/Max 9/Packages/$PKG_NAME"

mkdir -p "$HOME/Documents/Max 9/Packages"

if [[ ! -d "$SRC" ]]; then
  echo "Error: source package not found: $SRC"
  exit 2
fi

if [[ -e "$DEST" ]]; then
  echo "Error: destination already exists: $DEST"
  echo "Remove it (or unlink) first."
  exit 2
fi

ln -s "$SRC" "$DEST"
echo "Linked: $DEST -> $SRC"
