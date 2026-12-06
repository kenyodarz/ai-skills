# Skill: api-to-mcp

## When to use it

Use this skill when:

- a source API already exists
- the target repository must expose that capability through MCP
- the main design question is how to translate an API contract into the right MCP primitive

This skill applies to repositories adopting the **API -> MCP** mode on top of the Bancolombia scaffold baseline.

## Objective

Translate an API contract into an MCP experience **without breaking Clean Architecture responsibilities**.

The goal is not only to expose something through MCP, but to decide correctly:

- what becomes a **Tool**
- what becomes a **Resource**
- what becomes a **Prompt**
- what domain use case supports each exposed capability
- what auth, error, resilience, and output rules must remain explicit

## Expected input

Before using this skill, you should have at least:

- a source API contract or operation inventory
- a clear initiative spec
- a known repository baseline state
- a target MCP delivery need
- an initial view of the required business use cases and integrations

Useful references before proceeding:

- `AGENT.md`
- `docs/sdd/README.md`
- `docs/scaffold-baseline.md`
- `docs/specs/templates/api-contract-to-mcp.md`
- `skills/scaffold-generation/SKILL.md`

## Expected output

A clear API -> MCP mapping that makes explicit:

- which API capability maps to which MCP primitive
- which use case supports it
- which gateway and adapter path it depends on
- which validations, errors, metadata, and controls must be preserved
- why the chosen MCP primitive is the best fit

The expected result is not just an exposed primitive, but a **traceable mapping** that reduces ambiguity before implementation.

## Target structural pattern

The MCP primitive must not connect directly to the external integration.

The target pattern is:

`Tool/Resource/Prompt -> Use Case -> Gateway -> Adapter -> External API`

If the scaffold already generated MCP placeholders, treat them only as structural references, not as the final business design.

## Classification heuristics

Use the simplest primitive that matches the business need.

### Tool

Prefer **Tool** when the capability:

- performs an action
- changes state
- starts a business flow
- requires meaningful validation
- may produce side effects
- must behave as an explicit operation from the client perspective

### Resource

Prefer **Resource** when the capability:

- queries information
- is idempotent or predominantly read-only
- returns reusable context
- represents documentation, catalogs, configuration, or snapshots
- is more useful as navigable data than as an invoked command

### Prompt

Prefer **Prompt** when the capability:

- provides guided instructions
- needs conversational templates
- organizes context for an MCP or LLM client
- helps a user perform a task indirectly rather than executing the task itself

## Procedure

### 1. Inventory the source contract

List:

- endpoints or operations
- request inputs
- outputs
- business intent
- relevant upstream constraints

Do not start from the generated MCP classes. Start from the source contract and the initiative spec.

### 2. Identify the business intent of each capability

For each source operation, clarify:

- what business need it serves
- whether it is an action, a read, or guided support
- whether it must preserve validation, metadata, or functional errors
- whether it belongs to an existing use case or requires a new one

### 3. Classify each capability as Tool, Resource, or Prompt

Use the heuristics above, but do not apply them mechanically.

A read-only API capability may still be exposed first as a **Tool** when client behavior, authorization strategy, or product constraints justify it. If that happens, justify it explicitly in the spec.

### 4. Define the domain path behind the primitive

For each chosen MCP primitive, define:

- the supporting use case
- the gateway involved
- the driven adapter involved
- the required external dependency or upstream API

Do not map endpoint -> final MCP class directly without going through a use case.

### 5. Preserve capability-level controls

For each mapped capability, make explicit:

- required authentication
- required roles or authorization rules
- timeout expectations
- resilience or fallback policy
- audit expectations
- required metadata preservation

If the repository already includes a security baseline, validate it as an existing baseline instead of assuming it is still missing.

### 6. Define output and error alignment

Before implementation, specify:

- what the Tool / Resource / Prompt returns to the MCP client
- whether the output is plain text, JSON, or another MCP-friendly structure
- which upstream metadata must be preserved
- which errors are propagated
- which errors are intentionally degraded into controlled functional messages

### 7. Align transport behavior with runtime configuration

Ensure that:

- declared MCP capabilities match what the runtime will actually expose
- placeholder capabilities do not remain in the critical path once a real slice owns the capability
- compatibility choices are documented explicitly

In `STATELESS` MCP, `resource` and `prompt` may stay enabled for compatibility even before a real business slice uses them, but the preferred behavior is to avoid registrable sample capabilities and make the compatibility decision explicit.

### 8. Complete the API -> MCP matrix

Record the final mapping in the initiative artifacts so implementation can proceed with less ambiguity.

At minimum, the matrix should explain:

- source operation
- chosen MCP primitive
- supporting use case
- adapter path
- output type
- auth / error / resilience decisions
- reason for the chosen primitive

## Design rules

- Do not skip the use-case layer.
- Do not let MCP exposure types dictate domain language.
- If multiple operations share the same business intent, consolidate them into one use case when appropriate.
- If the value is primarily guidance rather than execution, evaluate Prompt seriously before defaulting to Tool.
- If the capability is primarily a stable read, evaluate Resource before Tool.
- If a capability ends up exposed in a less obvious way due to client or product constraints, document the reason explicitly.

## Common mistakes

- mapping API endpoints directly to final MCP classes without architectural mapping
- assuming every read-only operation must become a Resource
- treating scaffold placeholders as business-ready capabilities
- leaving output and error behavior implicit
- forgetting capability-level auth, audit, or resilience decisions
- declaring capabilities in configuration that do not match the actual runtime behavior
- copying one repository's MCP choices into another repository without re-evaluating the product context

## Example from `untitled`

`untitled` provided useful applied evidence for this skill:

- a read-only upstream API capability was exposed first as a Tool because that was the best fit for the intended MCP flow, client behavior, and authorization strategy
- upstream metadata preservation mattered to the client
- controlled functional error messaging was useful when explicitly defined in the spec
- placeholder MCP capabilities had to be replaced by real business exposure

Treat that as **example**, not as a mandatory default for every API -> MCP repository.
