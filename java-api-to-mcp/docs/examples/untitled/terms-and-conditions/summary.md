# Example summary: Terms and Conditions

## Context

This was the first real vertical slice implemented in `untitled` after the repository had already established a Bancolombia scaffold baseline and later added MCP bootstrap.

## Problem solved

The repository still exposed mostly scaffold placeholders. A real capability was needed to prove that the intended architecture could consume an external API, map it into the domain, and expose it through MCP without leaking infrastructure concerns into business logic.

## Objective of the slice

Expose the latest terms and conditions to MCP clients through a secure reactive capability backed by an external HTTP source.

## Pattern validated

The slice validated the intended structural pattern:

`Tool -> UseCase -> Gateway -> Adapter -> External API`

It also confirmed these implementation moves:

- replace a scaffold placeholder with a real business capability
- keep business logic in the use case rather than in the MCP tool
- implement the external integration behind a domain gateway
- externalize critical adapter configuration
- keep security, resilience, tests, and traceability aligned with the slice

## Why this slice matters

This slice is important as example-only evidence because it proves the repository can move from:

- scaffold bootstrap

to:

- real business exposure

without breaking Clean Architecture boundaries.

## What not to generalize literally

Do not reuse literally from this slice unless the target repo intentionally adopts the same context:

- the business name
- the endpoint path
- the role names
- the exact MCP primitive name
- the exact adapter configuration keys

