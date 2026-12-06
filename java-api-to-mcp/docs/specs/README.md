# Specs

## Purpose

This folder stores the specification artifacts that allow initiatives to be designed, implemented, and evolved in a reproducible way.

These artifacts do not define the technical baseline by themselves. They are used **on top of** the repository's real baseline, which should be verified first.

For baseline and operating rules, use:

- `AGENT.md`
- `docs/scaffold-baseline.md`
- `docs/sdd/README.md`

## What lives here

- `templates/`: reusable templates for new initiatives
- `backlog/`: real initiatives, one folder per topic or slice

## Minimum initiative artifacts

Each relevant initiative should live in its own folder under `backlog/` and include at least:

- `feature-spec.md`
- `api-contract.md` if the target is an API
- `api-contract-to-mcp.md` if the input is an existing API and the target is MCP
- `tasks-checklist.md`
- `traceability-matrix.md`

If the initiative changes important technical guidance, add or update an ADR under `docs/adr/`.

## Template selection

Choose templates according to the target delivery mode.

### Common starting point

Use for almost every initiative:

- `feature-spec.md`
- `tasks-checklist.md`
- `traceability-matrix.md`

### API-oriented initiative

Add:

- `api-contract.md`

Use this when the repository must expose or refine a REST API.

### API -> MCP initiative

Add:

- `api-contract-to-mcp.md`

Use this when the source is an existing API contract and the target is an MCP experience.

When this template applies, make explicit at least:

- current baseline state
- placeholder impact
- capability-level auth and authorization
- error policy
- resilience expectations
- output type toward the MCP client

## Reading and usage sequence

A practical sequence is:

1. verify the current repository baseline
2. create or update the initiative folder under `backlog/`
3. complete `feature-spec.md`
4. complete the applicable delivery contract
5. complete `tasks-checklist.md`
6. complete `traceability-matrix.md`
7. only then move into generation and implementation

Do not treat templates as paperwork to fill in after coding. They are the basis for design decisions.

## Traceability rule

Every relevant implementation should be traceable to an initiative folder inside `backlog/`.

That includes, when applicable:

- REST endpoints
- MCP capabilities
- use cases
- driven adapters
- critical configuration
- tests
- explicit cross-cutting controls

## Boundary rule

This folder describes **initiative artifacts**, not repository history.

Do not treat one concrete repository state, one slice, or one set of generated placeholders as the universal default for every future repo.

Use examples only as learning evidence. Use the templates and initiative folders as the operational source of truth.

## Related guides

- `AGENT.md`: overall operating flow
- `docs/scaffold-baseline.md`: scaffold baseline and post-generation review expectations
- `docs/sdd/README.md`: portable SDD method and adoption modes
- `docs/examples/untitled/README.md`: example-only evidence derived from this repository
- `skills/README.md`: how to choose the relevant skill for the initiative
