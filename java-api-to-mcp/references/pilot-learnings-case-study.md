# Extracted learnings: Terms and Conditions

## Purpose

This document captures the main reusable learnings extracted from the first real slice in `untitled` and from the comparative MCP analysis, while keeping business-specific details out of the reusable core docs.

## Reusable learnings

### 1. Scaffold generation is structural, not final business design

Generated modules, placeholders, and starter code are useful to create the path, but they still require business refinement.

### 2. The preferred MCP business path is indirect

The MCP primitive should not connect directly to the external integration.

Preferred pattern:

`Tool -> UseCase -> Gateway -> Adapter -> External API`

### 3. Placeholder replacement is part of the job

A real slice should replace or isolate scaffold placeholders once business capabilities exist.

### 4. Gateway-backed use cases may need explicit wiring

Default assembly or scanning may not be enough once a use case depends on a concrete gateway implementation.

### 5. Security baseline must be validated, not assumed absent

If the scaffold already produced security-related runtime pieces, they should be treated as an existing baseline to validate and refine.

### 6. Claim-based authorization must fail closed

If expected role claims are absent or empty, the system should grant no business roles from that path and avoid runtime failures.

### 7. Compatibility is not the same as business ownership

In `STATELESS` MCP, `resource` and `prompt` support may remain enabled for compatibility, but that does not mean a business slice owns those primitives yet.

Preferred behavior:

- document the choice explicitly
- avoid registrable sample capabilities in the business-critical path

### 8. Closure requires aligned evidence

A slice is not done only because it compiles. Real closure needs alignment among:

- code
- config
- tests
- traceability
- documented decisions

## Example-only observations from this slice

The original implementation also included concrete choices around:

- one read-only external API being exposed first as a Tool
- preserving upstream source metadata in the first iteration
- degrading some upstream failures into a controlled functional message

These choices were valid in that context, but they should be re-evaluated in each target repository and initiative.

## Sources for this extraction

- `docs/analysis/mcp-reference-gap-analysis.md`
- `docs/specs/backlog/20260313-terms-and-conditions-api-to-mcp/feature-spec.md`
- `docs/specs/backlog/20260313-terms-and-conditions-api-to-mcp/api-contract-to-mcp.md`
- `docs/specs/backlog/20260313-terms-and-conditions-api-to-mcp/traceability-matrix.md`

