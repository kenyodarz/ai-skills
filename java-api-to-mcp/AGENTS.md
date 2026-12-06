# AGENTS.md

## Purpose

This repository follows **Spec-Driven Development (SDD)** to evolve solutions on top of Clean Architecture with explicit architectural traceability.

The operating goal is always the same:

1. understand the current repository baseline
2. define or refine the specification
3. map the change to architecture
4. generate structure when appropriate
5. implement, validate, and document with traceability

This file is intended to be **portable**. It defines reusable operating rules, not the history of one specific business slice.

## Core rule

**Do not implement first. Fix the spec first.**

Controlled exception: when the target delivery baseline does not exist yet, structural scaffold bootstrap may happen before a concrete feature is implemented. That bootstrap is still **technical setup**, not business completion.

Before creating or changing code, modules, or configuration:

1. read `docs/scaffold-baseline.md`
2. read `docs/sdd/README.md`
3. locate or create the corresponding initiative under `docs/specs/backlog/`
4. review the applicable implemented `skills/`
5. record or update architectural decisions if the structure changes

## Pre-flight diagnosis

Before starting any initiative, answer these questions explicitly:

### 1. What baseline does the repository already have?

- scaffold plugin version currently in use
- current modules and registered Gradle projects
- current entry points already present
- current driven adapters already present
- current cross-cutting baseline already present, if any:
  - security
  - audit
  - CORS
  - resilience

### 2. What delivery mode is the initiative targeting?

- domain-only change
- REST API
- API consuming external systems
- API -> MCP
- MCP-first capability

### 3. What must be created versus what must be refined?

- missing scaffold structure
- placeholder code that must be replaced
- existing adapters or entry points that must be extended
- config and wiring that must be verified

Do not assume all repositories already contain REST, MCP, or a specific security baseline. Verify first.

## Recommended startup sequence

1. identify the current scaffold baseline
2. ensure the target delivery baseline only if it is actually missing
3. create or update `feature-spec.md`
4. create or update the applicable delivery contract:
   - `api-contract.md`
   - `api-contract-to-mcp.md`
5. create or update `tasks-checklist.md`
6. create or update `traceability-matrix.md`
7. generate additional structure if the spec requires it
8. implement
9. test
10. update navigable documentation

## Mandatory workflow

### 1. Understand the baseline

- confirm the repository state before changing it
- identify whether the missing step is structural bootstrap or business implementation
- review generated configuration and module registration after any generation step

### 2. Work from a spec

- every relevant change must belong to an initiative folder under `docs/specs/backlog/`
- use the repository templates instead of inventing ad hoc spec formats
- make scope, acceptance criteria, constraints, and open questions explicit before implementation

### 3. Map the change to Clean Architecture

- business language and entities -> `domain/model`
- orchestration -> `domain/usecase`
- exposure -> `infrastructure/entry-points`
- external integrations -> `infrastructure/driven-adapters`
- assembly and bean wiring -> `applications/app-service` or equivalent application module

### 4. Prefer scaffold generation for structure

- if the change requires structural modules or skeletons, prefer scaffold tasks over manual folder creation
- treat generated output as a starting point, not as finished business design
- expect generated models, gateways, adapters, controllers, tools, resources, or prompts to require refinement
- replace placeholders once a real business capability owns that path

### 5. Refine generated output into business code

- keep the domain free of infrastructure details
- rename generated artifacts when the business language requires it
- move business rules into use cases, not into entry points or adapters
- externalize adapter-specific configuration
- add explicit wiring where component scanning or default assembly is not sufficient

### 6. Validate cross-cutting controls

- authentication and authorization
- auditability
- resilience and timeout behavior
- environment-specific configuration
- consistency between declared capabilities, runtime behavior, and documentation

If the baseline already includes security or role extraction, validate it as an existing capability instead of assuming it is missing.

If role extraction depends on optional claims, the behavior must **fail closed**: missing claims must result in no business roles being granted, not in runtime errors.

### 7. Document the technical decision

- add or update an ADR when the structural approach changes
- keep README or equivalent navigable documentation aligned with the real repository behavior

### 8. Maintain traceability

Every relevant requirement must be traceable to:

- spec artifacts
- model or entity
- use case
- entry point or exposure primitive
- driven adapter
- critical configuration
- tests

## Architecture invariants

- Do not pollute `domain/model` with technology-specific dependencies.
- Do not place business logic inside controllers, tools, prompts, resources, or adapters.
- Do not introduce technology names into the domain unless they are part of the business language.
- Preserve scaffold naming conventions and module boundaries unless there is an explicit documented reason to diverge.
- Do not allow undocumented divergence between declared capabilities and runtime behavior.
- Do not keep scaffold sample code in the critical path once a real business capability has replaced it.
- Treat placeholders as scaffolding, not as business implementation.
- Do not assume auto-generated wiring is always sufficient for gateway-backed use cases.

## Delivery heuristics

Use the simplest delivery primitive that matches the business need.

- **REST endpoint**: synchronous capability exposed to client applications
- **Tool**: action, command, mutation, validated operation, or behavior with relevant side effects
- **Resource**: stable read, query, catalog, configuration, or navigable context
- **Prompt**: guided instructions, templates, or contextual composition for conversational clients

If the repository adopts an MCP-specific mode, refine these heuristics with the applicable MCP skill and contract template rather than treating this section as the final design authority.

## Closure checklist for a real slice

Before treating a slice as complete or reusable process learning, verify that:

- the business model contains real business fields or rules where applicable
- the gateway contract reflects domain language
- the driven adapter implements the intended gateway and uses externalized configuration
- the exposed capability delegates to a use case instead of embedding business logic
- replaced placeholder code has been removed or intentionally isolated from the critical path
- critical security expectations are explicit for the slice when applicable
- critical wiring is explicit and verifiable
- tests exist at the appropriate levels: use case, adapter, entry point, and wiring where relevant
- config, tests, and documentation agree with the real runtime behavior

## Minimum Definition of Done

A task is only complete if:

- a spec or spec update exists
- the technical decision is explicit
- traceability exists between spec and code
- generated structure respects the scaffold or the documented architectural baseline
- relevant tests were executed
- navigable documentation was updated

## References

Read these artifacts before or during implementation:

- `docs/scaffold-baseline.md`
- `docs/sdd/README.md`
- `docs/sdd/adoption-guide.md`
- `docs/specs/README.md`
- `docs/specs/templates/`
- implemented `skills/`

Typical skills by adoption mode:

- common core:
  - `skills/spec-intake/SKILL.md`
  - `skills/traceability/SKILL.md`
- API-oriented repos:
  - `skills/api-design/SKILL.md` when implemented
  - `skills/scaffold-generation/SKILL.md`
- API -> MCP or MCP-oriented repos:
  - `skills/api-to-mcp/SKILL.md`
  - `skills/scaffold-generation/SKILL.md`

If a rule appears to conflict with a real repository baseline, do not guess. Reconcile the baseline, the spec, and the intended architecture explicitly before coding.
