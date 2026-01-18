# Agent Setup (Node for Max tooling)

From repo root:

1) ./init.sh <PackageName>
2) cd max-packages/<PackageName>/misc/n4m
3) npm install (installs: typescript, @types/node, @types/max-api, @biomejs/biome, vitest, tsx)
4) npm run build
5) Optional: npm run lint / npm run format / npm run test

Notes:
- Do not `npm install max-api`; Max provides it at runtime.
