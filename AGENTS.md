# Instructions for coding agents: the workspace

This folder holds three repositories side by side. Each is its own git repository. This folder is a fourth one (`iRavenIO/skein-workspace`) that ignores the other three.

## The map

| Folder | Repository | Own rules | Status |
|---|---|---|---|
| `Core/` | `iRavenIO/Skein` | [Core/AGENTS.md](Core/AGENTS.md) | [Core/tasks/STATUS.md](Core/tasks/STATUS.md) |
| `Drivers/` | `iRavenIO/skein-drivers` | [Drivers/AGENTS.md](Drivers/AGENTS.md) | [Drivers/tasks/STATUS.md](Drivers/tasks/STATUS.md) |
| `Steps/` | `iRavenIO/skein-steps` | [Steps/AGENTS.md](Steps/AGENTS.md) | [Steps/tasks/STATUS.md](Steps/tasks/STATUS.md) |

The overview is [docs/architecture.md](docs/architecture.md). The versions and stages are in [STATUS.md](STATUS.md).

## Order of work

1. `Core/`: finish every task in `Core/tasks/STATUS.md` (through Stage 12, version 0.2.0).
2. `Drivers/`: start only when the core is done. It depends on the core.
3. `Steps/`: start only when the drivers are done. It depends on the core and the drivers.

A change that a repository needs from one earlier in the order is made in that repository, with its own test and its own commit.

## Shared rules

- The docs decide. If code and docs disagree, the code is wrong. The specification is `Core/docs/`, plus each repository's own `docs/`.
- Tests first. A bug fix starts with a test that fails on the current code.
- Never weaken or delete a test to make it pass.
- One task at a time, in order. A task is done when its "Done when" commands pass. Then run `make check`, tick it in `tasks/STATUS.md` and write its report.
- If the design is unclear, take the smallest decision that fits the docs and record it in that repository's `docs/DECISIONS.md`.
- No git: commits are made outside this session. Do not commit, tag or push; read-only git is fine.
- Sibling paths are `../Core`, `../Drivers` and `../Steps`. Never write the old names (`../Skein`, `../Controller`, `../skein-drivers`, `../skein-steps`).

## Commands

```console
./bootstrap.sh     # clone missing repositories, uv sync in each
make check-all     # make check in Core, Drivers, Steps; stops at the first failure
```

Each repository's own commands are in its `AGENTS.md`.
