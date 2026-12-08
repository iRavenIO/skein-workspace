# Skein workspace

Skein runs AI and data pipelines written as plain-language feature files. A feature is one workflow made of named scenarios. Each step line starts with a keyword (`When`, `Then`, `Wait`, `Watch`) and matches a step definition: a Python function that declares what it needs and what it returns.

The engine checks the whole workflow before anything runs, then runs it line by line and records the run. Steps reach the outside world only through drivers, so a workflow does not depend on one provider.

This folder holds the three repositories that make up Skein, side by side. Work in them together through this workspace.

## The repositories

| Folder | GitHub | What it is |
|---|---|---|
| `Core/` | [iRavenIO/Skein](https://github.com/iRavenIO/Skein) | The core: language, planner, engine, CLI and the interface that packages use. |
| `Drivers/` | [iRavenIO/skein-drivers](https://github.com/iRavenIO/skein-drivers) | Driver packages: `files` and `model`. |
| `Steps/` | [iRavenIO/skein-steps](https://github.com/iRavenIO/skein-steps) | Step packages `data` and `ai`, and the `ticket-triage` example. |

## Start

```console
./bootstrap.sh     # clone what is missing, run uv sync in each repository
make check-all     # make check in Core, then Drivers, then Steps; stops at the first failure
```

Current versions and stages: [STATUS.md](STATUS.md). How the parts fit: [docs/architecture.md](docs/architecture.md). Rules for coding agents: [AGENTS.md](AGENTS.md).

## Docs in each repository

- Core: [README](https://github.com/iRavenIO/Skein/blob/main/README.md), [docs/](https://github.com/iRavenIO/Skein/tree/main/docs), [roadmap](https://github.com/iRavenIO/Skein/blob/main/docs/14-roadmap.md), [tasks](https://github.com/iRavenIO/Skein/blob/main/tasks/README.md)
- Drivers: [README](https://github.com/iRavenIO/skein-drivers/blob/main/README.md), [docs/](https://github.com/iRavenIO/skein-drivers/blob/main/docs/layout.md), [tasks](https://github.com/iRavenIO/skein-drivers/blob/main/tasks/README.md)
- Steps: [README](https://github.com/iRavenIO/skein-steps/blob/main/README.md), [docs/](https://github.com/iRavenIO/skein-steps/blob/main/docs/layout.md), [tasks](https://github.com/iRavenIO/skein-steps/blob/main/tasks/README.md)

## License

Apache 2.0, like the three repositories.
