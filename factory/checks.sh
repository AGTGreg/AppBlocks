#!/usr/bin/env bash
# The repo's checks. Exit 0 only when the branch is fit to review.
#
# The gate runs this script from the main checkout with the job's worktree as
# the working directory. Keep it fast, deterministic and non-interactive: no
# watch modes, no prompts, nothing that rewrites files.
#
# Mirrors .github/workflows/ci.yml. `npm test` compiles src/ with Babel into
# build-cjs/ (gitignored) before running Jest, so syntax errors fail here too.
# ponytail: no `npm run build` — rollup rewrites the tracked dist/ files, which
# would dirty every worktree. Build a throwaway copy if bundle checks matter.
set -euo pipefail

# Fresh worktree, or the lockfile changed since the last install.
if [ ! -f node_modules/.package-lock.json ] || [ package-lock.json -nt node_modules/.package-lock.json ]; then
  npm ci --prefer-offline --no-audit --no-fund
fi

npm test -- --runInBand
