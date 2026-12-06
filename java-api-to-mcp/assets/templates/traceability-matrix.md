# Traceability Matrix Template

| Requirement ID | Description | Spec artifact | Exposure type                            | Model / entity | Use case | Entry point | Adapter | Placeholder impact | Auth / role | Wiring / assembly             | Critical config | Resilience / audit | Test | Status |
|----------------|-------------|---------------|------------------------------------------|----------------|----------|-------------|---------|--------------------|-------------|-------------------------------|-----------------|--------------------|------|--------|
| RF-01          |             |               | REST endpoint / Tool / Resource / Prompt |                |          |             |         | replace/retain/n-a |             | `UseCasesConfig` / auto / n-a |                 |                    |      | draft  |

## Usage notes

- `Exposure type` should identify how the capability reaches the consumer (`REST endpoint`, `Tool`,
  `Resource`, `Prompt`, or another explicit delivery primitive).
- `Placeholder impact` should record whether a scaffold placeholder is replaced, intentionally retained outside the critical path, or not affected.
- `Wiring / assembly` should identify the class or mechanism that connects the use case to its dependencies when that matters (`UseCasesConfig`, auto-scan, explicit bean, etc.).
- `Critical config` should point to the exact keys or config areas required by the requirement.
- `Test` should name the module level expected to prove the requirement (use case, adapter, entry point, wiring, integration, regression).

## Status guidance

- `draft`: the requirement exists in spec but code, config, or tests are still incomplete.
- `implemented`: code path, placeholder decision, wiring, critical config, and at least one relevant test already exist.
- `verified`: the implemented requirement was also revalidated through the planned test scope and final documentation alignment.

## Minimum rule learned from the first slice

Do not move a requirement to `implemented` if any of these are still missing:

- the placeholder decision on that path is undefined
- the use case, adapter, and entry point are not yet wired together
- the critical configuration keys are not yet present
- there is no test at the appropriate module level

