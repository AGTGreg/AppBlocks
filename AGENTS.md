# AppBlocks

A tiny browser JavaScript library for building micro apps: templates,
directives, filters, methods, data binding and requests. Source is in `src/`
(entry `src/index.js`), tests in `tests/`, docs (docsify) in `docs/`.

Read before changing code:

- `.specify/memory/constitution.md`: stay small, no new runtime dependencies,
  tests first, docs updated with every change, shared code in `src/helpers.js`.
- `.github/copilot-instructions.md`: test layout, fixtures and naming patterns.

## Setup

```bash
npm ci
```

No env files.

## Dev server

There is no app server. To view the docs site on a port:

```bash
python3 -m http.server <port> --directory docs
```

For a behaviour you need to see in a browser, write a throwaway HTML page under
`tmp/` (gitignored) that loads `dist/appblocks.umd.js`. `dist/` holds the last
release, so run `npm run build` first to get the branch's code, and
`git restore dist/` before you finish.

## Validation

```bash
bash factory/checks.sh
```

It runs `npm ci` when `node_modules` is missing or stale, then
`npm test -- --runInBand` (compiles `src/` to `build-cjs/` and runs Jest), the
same as CI. There is no lint or typecheck script.

## Conventions

- Update the matching page in `docs/` and add an entry to `docs/changelog.md`
  for any user-visible change.
- Don't commit changes to `dist/`. It is rebuilt with `npm run build` at
  release time only, and the factory gate rejects branches that modify it.

## Software factory

`/factory run` builds every open GitHub issue labeled `factory` through
intake → spec → build → gate → review → approve, one PR per issue. State is in
`factory/jobs/` (gitignored); `factory/bin/job` is its only writer. Checks:
`factory/checks.sh`. Dashboard: `cd factory && python3 -m http.server`, then
open http://localhost:8000/dashboard.html.

Each job works in its own git worktree, a full checkout of the repo at
`.worktrees/<job-id>` (gitignored). A tool run from the repo root that doesn't
read `.gitignore` sees those copies too; exclude `.worktrees/` in its config
(Jest already does, in `jest.config.cjs`).

The factory calls `gh` as the active account. Run `gh auth switch -u AGTGreg`
before `/factory run`.
