#!/usr/bin/env bash
set -euo pipefail

if [[ $# -lt 1 ]]; then
  echo "Usage: $0 <max_package_name>"
  echo "Example: $0 PawlM4L"
  exit 2
fi

PKG_NAME="$1"
REPO_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

# Avoid spaces in the package folder name unless you really mean it.
if [[ "$PKG_NAME" =~ [[:space:]] ]]; then
  echo "Error: <max_package_name> should not contain spaces (folder name)."
  exit 2
fi

PKG_DIR="$REPO_DIR/max-packages/$PKG_NAME"
N4M_DIR="$PKG_DIR/misc/n4m"
SCRIPTS_DIR="$REPO_DIR/scripts"

mkdir -p \
  "$PKG_DIR/patchers" \
  "$PKG_DIR/devices" \
  "$PKG_DIR/docs" \
  "$PKG_DIR/examples" \
  "$N4M_DIR/src" \
  "$SCRIPTS_DIR"

# Root README
cat > "$REPO_DIR/README.md" <<EOF
# $PKG_NAME — Max 9 + Max for Live starter (Node for Max + TypeScript)

This repo contains one or more **Max Packages** under \`max-packages/\`.

## Development workflow (recommended)
1. Symlink the package into Max 9's Packages folder:
   \`\`\`
   ./scripts/link-max9-package.sh "$PKG_NAME"
   \`\`\`
   Max 9 loads packages from: \`~/Documents/Max 9/Packages\` :contentReference[oaicite:3]{index=3}

2. Launch Max 9 and open the package home patcher:
   - File Browser → Packages → $PKG_NAME → Patchers → \`$PKG_NAME.home.maxpat\`

## Node for Max (TypeScript)
Node code lives at:
- \`max-packages/$PKG_NAME/misc/n4m\`

From inside Max, \`node.script\` can run npm commands:
- \`script npm install\`
- \`script npm run build\`
This assumes \`package.json\` is in the same folder as the script entrypoint. :contentReference[oaicite:4]{index=4}

## Max for Live note
If you're authoring devices for Ableton Live, keep \`.amxd\` files in:
- \`max-packages/$PKG_NAME/devices\` :contentReference[oaicite:5]{index=5}
EOF

# .gitignore (keep dist committed by default so patches can run “out of box”)
cat > "$REPO_DIR/.gitignore" <<'EOF'
.DS_Store
**/.DS_Store
**/.cache
**/node_modules
**/npm-debug.log*
**/yarn-debug.log*
**/yarn-error.log*
**/.idea
**/.vscode
EOF

# package-info.json per Max docs
cat > "$PKG_DIR/package-info.json" <<EOF
{
  "name": "$PKG_NAME",
  "displayname": "$PKG_NAME",
  "version": "0.1.0",
  "author": "",
  "description": "Max 9 + Max for Live starter package with Node for Max + TypeScript.",
  "tags": ["max", "maxforlive", "nodeformax", "typescript"],
  "website": "",
  "max_version_min": "9.1.2",
  "max_version_max": "none",
  "os": ["macintosh"],
  "homepatcher": "$PKG_NAME.home.maxpat"
}
EOF

# A tiny home patcher (JSON .maxpat). This is deliberately minimal:
# - one node.script object
# - a few message boxes to install/build/start
cat > "$PKG_DIR/patchers/$PKG_NAME.home.maxpat" <<EOF
{
  "patcher": {
    "fileversion": 1,
    "appversion": { "major": 9, "minor": 1, "revision": 2, "architecture": "x64", "modernui": 1 },
    "classnamespace": "box",
    "rect": [ 100.0, 100.0, 900.0, 500.0 ],
    "bglocked": 0,
    "openinpresentation": 0,
    "default_fontsize": 12.0,
    "default_fontface": 0,
    "default_fontname": "Arial",
    "gridonopen": 1,
    "gridsize": [ 15.0, 15.0 ],
    "toolbarvisible": 1,
    "boxes": [
      { "box": { "id": "obj-1", "maxclass": "comment", "text": "Node for Max starter (TypeScript). 1) click npm install 2) click build 3) click start 4) send 'ping' to see 'pong' in Max console.", "patching_rect": [ 30.0, 20.0, 820.0, 40.0 ] } },

      { "box": { "id": "obj-2", "maxclass": "newobj", "text": "node.script @watch 1", "patching_rect": [ 30.0, 80.0, 160.0, 22.0 ] } },

      { "box": { "id": "obj-3", "maxclass": "message", "text": "script npm install", "patching_rect": [ 30.0, 120.0, 120.0, 22.0 ] } },
      { "box": { "id": "obj-4", "maxclass": "message", "text": "script npm run build", "patching_rect": [ 160.0, 120.0, 140.0, 22.0 ] } },
      { "box": { "id": "obj-5", "maxclass": "message", "text": "script start", "patching_rect": [ 310.0, 120.0, 80.0, 22.0 ] } },
      { "box": { "id": "obj-6", "maxclass": "message", "text": "ping 1 2 3", "patching_rect": [ 400.0, 120.0, 90.0, 22.0 ] } },

      { "box": { "id": "obj-7", "maxclass": "comment", "text": "Set the script path once (relative to the package): misc/n4m/dist/index.js", "patching_rect": [ 30.0, 165.0, 420.0, 20.0 ] } },
      { "box": { "id": "obj-8", "maxclass": "message", "text": "script misc/n4m/dist/index.js", "patching_rect": [ 30.0, 190.0, 210.0, 22.0 ] } }
    ],
    "lines": [
      { "patchline": { "source": [ "obj-3", 0 ], "destination": [ "obj-2", 0 ] } },
      { "patchline": { "source": [ "obj-4", 0 ], "destination": [ "obj-2", 0 ] } },
      { "patchline": { "source": [ "obj-5", 0 ], "destination": [ "obj-2", 0 ] } },
      { "patchline": { "source": [ "obj-6", 0 ], "destination": [ "obj-2", 0 ] } },
      { "patchline": { "source": [ "obj-8", 0 ], "destination": [ "obj-2", 0 ] } }
    ],
    "autosave": 0
  }
}
EOF

# Node for Max TypeScript project
cat > "$N4M_DIR/package.json" <<EOF
{
  "name": "${PKG_NAME}-n4m",
  "private": true,
  "version": "0.1.0",
  "main": "dist/index.js",
  "scripts": {
    "build": "tsc -p tsconfig.json",
    "watch": "tsc -p tsconfig.json -w",
    "clean": "rm -rf dist"
  },
  "devDependencies": {
    "typescript": "^5.0.0",
    "@types/node": "^20.0.0",
    "@types/max-api": "^1.1.1"
  }
}
EOF

cat > "$N4M_DIR/tsconfig.json" <<'EOF'
{
  "compilerOptions": {
    "target": "ES2019",
    "module": "CommonJS",
    "rootDir": "src",
    "outDir": "dist",
    "strict": true,
    "esModuleInterop": false,
    "forceConsistentCasingInFileNames": true,
    "skipLibCheck": true
  },
  "include": ["src/**/*.ts"]
}
EOF

cat > "$N4M_DIR/src/index.ts" <<'EOF'
/**
 * Node for Max entrypoint.
 * Max exposes this API as "max-api" when running under [node.script].
 * Docs: https://docs.cycling74.com/apiref/nodeformax/  (runtime also auto-provides the module)
 */
const maxAPI = require("max-api");

maxAPI.post("n4m starter loaded (TypeScript -> dist/index.js).", maxAPI.POST_LEVELS.INFO);

// "ping ..." -> logs + outlets ["pong", ...args]
maxAPI.addHandler("ping", (...args: any[]) => {
  maxAPI.post(`pong ${JSON.stringify(args)}`, maxAPI.POST_LEVELS.INFO);
  maxAPI.outlet(["pong", ...args]);
});

// "echo ..." -> outlets args unchanged
maxAPI.addHandler("echo", (...args: any[]) => {
  maxAPI.outlet(args);
});
EOF

cat > "$N4M_DIR/README.md" <<EOF
# Node for Max (TypeScript)

This folder is a Node package so \`node.script\` can run npm commands. :contentReference[oaicite:6]{index=6}

In Max:
1) In the home patcher, click: \`script npm install\`
2) Click: \`script npm run build\`
3) Click: \`script misc/n4m/dist/index.js\`
4) Click: \`script start\`
5) Send: \`ping 1 2 3\` (you should see "pong" in the Max console)
EOF

# Symlink helpers
cat > "$SCRIPTS_DIR/link-max9-package.sh" <<'EOF'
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
EOF

cat > "$SCRIPTS_DIR/unlink-max9-package.sh" <<'EOF'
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
EOF

chmod +x "$SCRIPTS_DIR/link-max9-package.sh" "$SCRIPTS_DIR/unlink-max9-package.sh"

# Git init (if available)
if command -v git >/dev/null 2>&1; then
  mkdir -p "$REPO_DIR"
  if [[ ! -d "$REPO_DIR/.git" ]]; then
    (cd "$REPO_DIR" && git init >/dev/null)
  fi
  (cd "$REPO_DIR" && git add . >/dev/null)
  if (cd "$REPO_DIR" && git diff --cached --quiet); then
    :
  else
    (cd "$REPO_DIR" && git commit -m "Initialize Max 9 + M4L starter package (Node for Max + TypeScript)" >/dev/null || true)
  fi
else
  echo "Note: git not found; repo scaffolded without git init."
fi

echo "Done."
echo "Next:"
echo "  1) ./scripts/link-max9-package.sh $PKG_NAME"
echo "  2) Launch Max 9 and open: Packages -> $PKG_NAME -> Patchers -> $PKG_NAME.home.maxpat"
