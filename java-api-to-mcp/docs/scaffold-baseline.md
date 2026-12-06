# Bancolombia scaffold baseline

## Purpose

This document defines the **real technical baseline** used in this repository family: the **Clean Architecture (Scaffolder) scaffold**.

What must remain portable is the scaffold-based way of working.

What must **not** be treated as universal is the specific learning repository name or one concrete business slice.

In other words:

- **Bancolombia scaffold** is the baseline
- **`untitled`** is only an applied learning source

Use this document to understand:

1. which baseline states are valid
2. what the scaffold usually solves for you
3. what still requires business refinement after generation
4. what must be reviewed before treating generated structure as delivery-ready

## Baseline real

The expected starting point is a repository created and evolved with the **Bancolombia scaffold**, not a manually assembled structure.

That means the repository should be interpreted through scaffold concepts such as:

- domain modules
- use case modules
- entry points
- driven adapters
- application assembly
- scaffold generation tasks for structural bootstrap

The scaffold is the default structural authority unless the repository documents an intentional architectural divergence.

## Recognized baseline states

A repository based on the Bancolombia scaffold may validly be in one of these states.

### 1. Clean Architecture baseline

The repository contains the core scaffolded structure and is ready for domain-driven evolution.

Typical expectation:

- `applications/app-service`
- `domain/model`
- `domain/usecase`
- `infrastructure/`

This is the minimum structural baseline.

### 2. Clean Architecture + REST entry point baseline

Use this state when the target repository must expose HTTP APIs.

At this point, the scaffold may already have created:

- REST entry-point structure
- application module dependencies
- base runtime configuration for the selected entry point

This is still **structural bootstrap**, not business completion.

### 3. Clean Architecture + MCP entry point baseline

Use this state when the target repository must expose MCP capabilities.

At this point, the scaffold may already have created:

- MCP entry-point structure
- application module dependencies
- MCP runtime configuration
- placeholder Tool / Resource / Prompt capabilities
- base cross-cutting support such as security, CORS, or audit, depending on scaffold version and options

This state is especially important in MCP-first repositories because the real operational baseline may start **after** MCP bootstrap, not only after initial Clean Architecture generation.

### Baseline rule

Do not assume a repository is already in REST or MCP baseline.

Verify explicitly:

- current registered modules
- current entry points
- current driven adapters
- current configuration
- current cross-cutting baseline

## Generic scaffold command families

Exact parameters may vary by plugin version and repository setup, so they must always be verified in the current target repo.

Common command families include:

```bat
gradlew.bat cleanArchitecture ...
gradlew.bat gep --type restmvc
gradlew.bat generateEntryPoint --type=mcp
gradlew.bat gm --name <ModelName>
gradlew.bat guc --name <UseCaseName>
```

Treat these as **structural generation commands**, not as proof that business implementation is complete.

## What the scaffold usually solves

When used correctly, the Bancolombia scaffold usually solves a meaningful part of the technical baseline, such as:

- modular Clean Architecture structure
- Gradle module registration
- application assembly baseline
- entry-point bootstrap
- driven-adapter bootstrap
- initial configuration wiring
- placeholder code to illustrate the path created by the generator

Depending on the selected entry point and scaffold version, it may also generate:

- security baseline
- CORS baseline
- audit baseline
- sample controllers, tools, resources, prompts, consumers, DTOs, or tests

## What the scaffold does not solve for you

Even when the structure is generated correctly, the scaffold does **not** complete the business slice.

Business refinement still includes work such as:

- filling real business fields and rules in generated models
- refining use-case orchestration
- renaming repository-like or placeholder contracts into domain language when needed
- replacing sample adapter methods with real integration behavior
- replacing placeholder entry-point capabilities with real business exposure
- externalizing adapter-specific configuration
- defining resilience, auth, audit, and error policies for the real capability
- aligning tests, documentation, and traceability with the implemented slice

## Invariants when working on top of the scaffold

- Prefer scaffold generation over manual structure creation when a suitable generator exists.
- Treat generated output as a starter structure, not as final business design.
- Keep business logic out of controllers, tools, prompts, resources, and adapters.
- Keep the domain free of infrastructure-specific concerns.
- Preserve scaffold naming conventions and module boundaries unless a documented reason justifies divergence.
- Do not keep sample or placeholder code in the critical path once a real business capability replaces it.
- Do not assume default wiring is always enough for gateway-backed use cases.

## Post-generation review checklist

After any relevant scaffold generation step, review at least these areas:

### Structure

- `settings.gradle`
- generated or updated modules
- module dependencies in the application layer

### Runtime configuration

- `application.yaml` or equivalent config files
- generated endpoint properties
- adapter-specific properties that still need real values
- resilience or timeout settings when the slice needs them

### Assembly and wiring

- application configuration classes
- explicit bean wiring when a use case depends on a gateway implementation
- whether generated scanning rules still match the real design

### Placeholders and samples

- generated sample classes
- placeholder tools/resources/prompts/controllers
- sample consumer methods or DTOs
- generated tests that no longer match the real slice

### Cross-cutting controls

- security behavior
- authorization coverage
- role extraction behavior when applicable
- audit interception
- CORS or equivalent transport controls

If role extraction depends on optional claims, the behavior must **fail closed**: no implicit role grant and no runtime exception just because the claim is absent.

## How to interpret MCP baseline

When the target repo uses MCP, the scaffold baseline may include sample capabilities and transport compatibility that are useful structurally but are not themselves the business slice.

Practical rule:

- placeholders can exist as bootstrap artifacts
- business logic must move into use cases
- the final exposed capability must be traceable to spec, use case, adapter, config, and tests

If the scaffold leaves `resource` or `prompt` support enabled for protocol compatibility, document explicitly whether those capabilities are business-relevant or only transport-level compatibility.

## How to interpret generated security baseline

If the scaffold generates security-related runtime pieces, treat that as an **existing baseline to validate and refine**, not as “security still missing by default”.

What must be verified depends on the target repository, but usually includes:

- environment-specific values
- authentication behavior
- authorization coverage
- claim mapping
- auditability of the exposed capability
- consistency between spec, config, and runtime behavior

Do not copy one repository's exact security settings into another repo unless that adoption decision is explicit.

## Example from `untitled`

`untitled` was a **learning repository**, not the universal template.

For the observed repository-state summary, use:

- [`examples/untitled/current-baseline.md`](examples/untitled/current-baseline.md)

What it proved is still useful as evidence:

1. the Bancolombia scaffold can be used to establish the technical baseline first and refine a real business slice afterward
2. generated model, use case, MCP, and driven-adapter code should be treated as structural starters
3. gateway-backed use cases may require explicit wiring in the application layer
4. placeholder MCP capabilities should be replaced or isolated once real business exposure exists
5. generated adapter samples must be replaced by the real gateway contract and real configuration
6. closure requires aligned code, config, tests, and traceability rather than compilation only

What should **not** be generalized from `untitled` as if it were mandatory for every repo:

- the repository name
- a concrete business capability name
- a concrete role name
- a concrete endpoint or external URL
- one specific adapter contract
- one specific YAML key set tied to a single slice

## How to read this document together with the rest of the SDD package

- `AGENT.md` tells you how to operate
- `docs/sdd/README.md` tells you how the SDD method works
- `docs/scaffold-baseline.md` tells you what the scaffold baseline means technically
- `docs/sdd/adoption-guide.md` tells you how to package and export the reusable parts
- `skills/` tell you how to execute recurring tasks

## Operating rule

Always treat the **Bancolombia scaffold** as the structural baseline.

Treat any concrete repository, including `untitled`, as an **example of applied learning** unless the target repository explicitly adopts the same choices.
