# OMNIVOICE - Max package + Node for Max (TypeScript)

This repo contains a Max package under `max-packages/OMNIVOICE` plus a Node for Max workspace for TypeScript.

## Quick start (Mac + Max 9)
1) Link the package into Max's Packages folder:
```
./init.sh OMNIVOICE
```
If the symlink already exists, the script will tell you and you can skip to step 2.

2) Launch Max 9 and open: Packages -> OMNIVOICE -> Patchers -> `OMNIVOICE.home.maxpat`.

## npm setup (what to install and why)
From the repo root:
```
cd max-packages/OMNIVOICE/misc/n4m
npm install
npm run build
```
That installs the dev tooling declared in `package.json`:
- `typescript`, `@types/node`, `@types/max-api` for typechecking and editor hints while you write Node for Max code.
- `@biomejs/biome` for linting + formatting.
- `vitest` for fast unit tests of pure logic.
- `tsx` for running small TS scripts without a build step.

Linters and formatters (Biome) keep the codebase consistent and catch common mistakes early. This is especially useful when iterating quickly or accepting agent-generated changes, because it makes diffs smaller and errors easier to spot before they reach Max.

TypeScript and its type packages give you compile-time checks and better autocomplete, while Vitest lets you test logic outside of Max. `tsx` is a convenience for quick scripts and one-off checks; it does not affect the Max runtime.

Note: do not `npm install max-api`. Max provides `max-api` at runtime when running under `node.script`.

## Directory structure (current)
- `max-packages/OMNIVOICE/package-info.json` tells Max this is a Package.
- `max-packages/OMNIVOICE/patchers/OMNIVOICE.home.maxpat` is a landing patcher with a `node.script` object.
- `max-packages/OMNIVOICE/misc/n4m/` is the Node for Max workspace:
  - `index.js` is the entrypoint loaded by `node.script` (sits next to `package.json`).
  - `src/` contains TypeScript source; `dist/` is the compiled output from `npm run build`.
- `max-packages/OMNIVOICE/devices`, `docs`, `examples` are placeholders for Max for Live devices, docs, and example patchers.

## In-Max workflow (Node for Max)
With the home patcher open in Max:
- `script misc/n4m/index.js`
- `script npm install`
- `script npm run build`
- `script start`

For a short setup checklist, see `AGENT_SETUP.md`.
