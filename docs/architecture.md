# Architecture of the workspace

Skein is three repositories. The dependency runs one way: **Steps → Drivers → Core**. The core knows nothing about the other two.

```mermaid
flowchart LR
    Steps["Steps<br/>skein-steps<br/>data, ai, ticket-triage"] --> Drivers["Drivers<br/>skein-drivers<br/>files, model"]
    Steps --> Core
    Drivers --> Core["Core<br/>Skein<br/>language, planner, engine, CLI"]
```

## What each part does

- **Core** reads feature files, checks the whole workflow, runs it and records the run. It defines the interface that the other two use.
- **Drivers** are how a step reaches the outside world. Each driver is a contract (what it can do) and implementations (how). A driver never calls another driver.
- **Steps** are the step definitions a feature file matches. They depend on driver contracts, never on a provider SDK.

## The interface version

The interface is everything a driver or step package touches in the core. It has one number, `skein.INTERFACE`, today **0**. A package states the core versions it supports (`skein>=0.2,<1`) and is checked by `skein lint`. Details: [Core/docs/18](../Core/docs/18-interface-and-packages.md).

## Where each concept is specified

| Concept | Document |
|---|---|
| Features, scenarios, steps, kinds | [01 Concepts](../Core/docs/01-concepts.md), [06 Kinds](../Core/docs/06-kinds.md) |
| Parts of the core | [02 Architecture](../Core/docs/02-architecture.md) |
| How a run executes | [03 Execution](../Core/docs/03-execution.md) |
| The feature language | [04 Feature language](../Core/docs/04-feature-language.md) |
| Step definitions | [05 Steps](../Core/docs/05-steps.md) |
| Executors | [07 Executors](../Core/docs/07-executors.md) |
| Drivers | [08 Drivers](../Core/docs/08-drivers.md) |
| Data and context | [09 Data and context](../Core/docs/09-data-and-context.md) |
| Security | [10 Security](../Core/docs/10-security.md) |
| Config, CLI, API | [11 Config, CLI, API](../Core/docs/11-config-cli-api.md) |
| Testing | [12 Testing](../Core/docs/12-testing.md) |
| Project structure | [13 Project structure](../Core/docs/13-project-structure.md) |
| Roadmap | [14 Roadmap](../Core/docs/14-roadmap.md) |
| Failure modes | [15 Failure modes](../Core/docs/15-failure-modes.md) |
| Placement | [16 Placement](../Core/docs/16-placement.md) |
| Driver settings and services | [17 Settings and services](../Core/docs/17-settings-and-services.md) |
| Interface and packages | [18 Interface and packages](../Core/docs/18-interface-and-packages.md) |
| Large sources, `Each` | [19 Large sources](../Core/docs/19-large-sources.md) |
| Decisions made while building | [DECISIONS](../Core/docs/DECISIONS.md) |
| Driver packages | [Drivers/docs/layout.md](../Drivers/docs/layout.md), [files](../Drivers/docs/files.md), [model](../Drivers/docs/model.md) |
| Step packages | [Steps/docs/layout.md](../Steps/docs/layout.md), [steps](../Steps/docs/steps.md) |

## Local development

Each repository finds the others by relative path: `../Core`, `../Drivers`, `../Steps` (`[tool.uv.sources]` and CI use the same folder names).
