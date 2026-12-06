# AGENTS.md

Guidance for AI agents (and humans) working in this repository.

## Project

Learning Lean 4 by building and proving facts about the natural numbers.
Plain Lean with Lake; no Mathlib.

- `LearnLean.lean`: library root. Every proof file must be imported here, or `lake build` will not check it.
- `LearnLean/Naturals/`: one file per topic.
- `lean-toolchain`: pinned Lean version. Change it only on purpose, in its own `chore/` branch.

## Verifying

```sh
lake build --wfail
```

`--wfail` turns warnings into errors, so a proof left as `sorry` fails.
CI (`.github/workflows/lean.yml`) runs the same command on every pull request and on pushes to `main`.
A change is done only when this passes.

In Claude Code cloud sessions, `.claude/hooks/session-start.sh` installs elan and the toolchain from `lean-toolchain` at session start, so `lake` is ready.

## Branches

Never commit directly to `main`. Branch from the latest `main` and name the branch:

- `fix/<short-description>`: fixing something that is wrong.
- `chore/<short-description>`: maintenance: tooling, CI, docs, dependencies.

Use lowercase words separated by hyphens, e.g. `fix/zero-proof-name`, `chore/pin-toolchain`.
Describe the change in words only: no random numbers, timestamps, session ids or tool names (`claude/`, `ccr-...`) in branch names.

## Commits

Use [Conventional Commits](https://www.conventionalcommits.org/):

```
<type>(<optional scope>): <description>

<optional body>
```

- Types: `feat`, `fix`, `chore`, `docs`, `ci`, `refactor`, `test`.
- Description: imperative mood, lowercase, no trailing period.
- Use `!` after the type (e.g. `feat!:`) for a breaking change, such as renaming a definition other files use.

Examples:

```
feat(naturals): define MyNat with zero and succ
fix(naturals): correct statement of succ_8_eq_9
chore: pin Lean toolchain to v4.36.0
ci: run lake build with --wfail
docs: describe repository layout in README
```

## Pull requests

- Title follows the same Conventional Commits format as a commit.
- CI must be green before merging.
