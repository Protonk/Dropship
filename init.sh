#!/usr/bin/env bash
set -euo pipefail

PKG_NAME="${1:-}"
if [[ -z "$PKG_NAME" ]]; then
  echo "Usage: $0 <PackageName>"
  exit 2
fi
if [[ "$PKG_NAME" =~ [[:space:]] ]]; then
  echo "Error: PackageName should not contain spaces (folder name)."
  exit 2
fi

REPO_ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
PKG_DIR="$REPO_ROOT/max-packages/$PKG_NAME"
MAX_USER_PACKAGES="$HOME/Documents/Max 9/Packages"
LINK_PATH="$MAX_USER_PACKAGES/$PKG_NAME"

mkdir -p "$PKG_DIR"/{patchers,devices,docs,examples,misc/n4m/src}

# package-info.json (only create if missing)
if [[ ! -f "$PKG_DIR/package-info.json" ]]; then
  cat > "$PKG_DIR/package-info.json" <<EOF
{
  "name": "$PKG_NAME",
  "displayname": "$PKG_NAME",
  "version": "0.1.0",
  "description": "Max 9 / Max for Live package scaffold (Node for Max in misc/n4m).",
  "tags": ["max", "maxforlive", "nodeformax"],
  "max_version_min": "9.1.2",
  "max_version_max": "none",
  "os": ["macintosh"],
  "homepatcher": "$PKG_NAME.home.maxpat"
}
EOF
fi

# Minimal home patcher (only create if missing)
if [[ ! -f "$PKG_DIR/patchers/$PKG_NAME.home.maxpat" ]]; then
  cat > "$PKG_DIR/patchers/$PKG_NAME.home.maxpat" <<EOF
{
  "patcher": {
    "fileversion": 1,
    "rect": [100.0, 100.0, 900.0, 520.0],
    "bglocked": 0,
    "boxes": [
      { "box": { "id": "c1", "maxclass": "comment",
        "text": "Node for Max scaffold. 1) set script 2) npm install 3) build 4) start 5) ping",
        "patching_rect": [30.0, 20.0, 820.0, 40.0] } },

      { "box": { "id": "n1", "maxclass": "newobj", "text": "node.script @watch 1",
        "patching_rect": [30.0, 80.0, 160.0, 22.0] } },

      { "box": { "id": "m0", "maxclass": "message", "text": "script misc/n4m/index.js",
        "patching_rect": [30.0, 120.0, 170.0, 22.0] } },

      { "box": { "id": "m1", "maxclass": "message", "text": "script npm install",
        "patching_rect": [210.0, 120.0, 130.0, 22.0] } },

      { "box": { "id": "m2", "maxclass": "message", "text": "script npm run build",
        "patching_rect": [350.0, 120.0, 150.0, 22.0] } },

      { "box": { "id": "m3", "maxclass": "message", "text": "script start",
        "patching_rect": [510.0, 120.0, 90.0, 22.0] } },

      { "box": { "id": "m4", "maxclass": "message", "text": "ping 1 2 3",
        "patching_rect": [610.0, 120.0, 90.0, 22.0] } }
    ],
    "lines": [
      { "patchline": { "source": ["m0", 0], "destination": ["n1", 0] } },
      { "patchline": { "source": ["m1", 0], "destination": ["n1", 0] } },
      { "patchline": { "source": ["m2", 0], "destination": ["n1", 0] } },
      { "patchline": { "source": ["m3", 0], "destination": ["n1", 0] } },
      { "patchline": { "source": ["m4", 0], "destination": ["n1", 0] } }
    ]
  }
}
EOF
fi

# Symlink into Max's user packages folder
mkdir -p "$MAX_USER_PACKAGES"
if [[ -e "$LINK_PATH" ]]; then
  echo "Link target already exists: $LINK_PATH"
  echo "If it's an old symlink, remove it first: rm \"$LINK_PATH\""
  exit 1
fi

ln -s "$PKG_DIR" "$LINK_PATH"
echo "Symlinked:"
echo "  $LINK_PATH -> $PKG_DIR"
