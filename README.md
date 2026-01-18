# OMNIVOICE — Max 9 + Max for Live starter (Node for Max + TypeScript)

This repo contains one or more **Max Packages** under `max-packages/`.

## Development workflow (recommended)
1. Symlink the package into Max 9's Packages folder:
   ```
   ./scripts/link-max9-package.sh "OMNIVOICE"
   ```
   Max 9 loads packages from: `~/Documents/Max 9/Packages` :contentReference[oaicite:3]{index=3}

2. Launch Max 9 and open the package home patcher:
   - File Browser → Packages → OMNIVOICE → Patchers → `OMNIVOICE.home.maxpat`

## Node for Max (TypeScript)
Node code lives at:
- `max-packages/OMNIVOICE/misc/n4m`

From inside Max, `node.script` can run npm commands:
- `script npm install`
- `script npm run build`
This assumes `package.json` is in the same folder as the script entrypoint. :contentReference[oaicite:4]{index=4}

## Max for Live note
If you're authoring devices for Ableton Live, keep `.amxd` files in:
- `max-packages/OMNIVOICE/devices` :contentReference[oaicite:5]{index=5}
