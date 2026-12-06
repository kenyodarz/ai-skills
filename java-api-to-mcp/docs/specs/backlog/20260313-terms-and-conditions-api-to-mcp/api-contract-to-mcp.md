# API Contract to MCP
## 1. Metadata
- Initiative name: Terms and Conditions API to MCP
- Source API: Example Terms and Conditions public endpoint
- Contract version: v0-draft
- Status: implemented
## 2. Source contract summary
- API type: external HTTP read-only endpoint
- base path: `https://api.example.com`
- authentication: assumed none for the upstream source in the first iteration
- payload format: plain text payload returned from a `.txt` resource
## 3. Assumptions
- The external endpoint returns the latest official terms and conditions content.
- The MCP server will remain protected even if the upstream source itself is public.
- The first iteration will focus on one vertical slice only.
## 3.1 Current technical baseline
- Does the initiative start from an already generated MCP baseline?: yes
- Which MCP capabilities are already enabled in `application.yaml`?: tools, resources, prompts
- Which real business capabilities already exist in the repo?: none at initiative start; after implementation, `get_terms_and_conditions`
- Which scaffold placeholders will be replaced in this initiative?: `ExampleTool`
- Which scaffold placeholders will be intentionally retained outside the critical path?:
  `HealthTool` in the current source tree; `SystemInfoResource`, `UserInfoResource`, and
  `ExamplePrompt` were part of the generated baseline but were later removed from source
- Is a new driven adapter required?: yes
- Are new domain model and use case artifacts required?: yes
## 4. Operation inventory
| ID | Source operation | Method / verb | Route or identifier | Objective | Notes |
|----|------------------|---------------|---------------------|-----------|-------|
| API-01 | Get latest terms and conditions | GET | `/terms-and-conditions/NEG/NEG.txt` | Read the latest official terms and conditions content | Response is expected as plain text |
## 5. MCP mapping rules
### Tool
Use it when the operation:
- performs an action
- changes state
- triggers business logic
- requires strong validation or side effects
### Resource
Use it when the operation:
- exposes queryable information
- is mostly read-only
- is stable or idempotent
- provides useful context to the MCP client
### Prompt
Use it when the operation:
- guides interactions
- encapsulates conversational context
- builds reusable instructions
## 6. API -> MCP matrix
| API ID | MCP Primitive                               | Proposed MCP name          | Associated use case            | Main input | MCP output type | Main output                 | Required role                   | Sensitivity                | Timeout           | Error/Fallback                                                  | Resilience                              | Critical config                                                                                                   | Placeholder impact    | Notes                                                                                                                                               |
|--------|---------------------------------------------|----------------------------|--------------------------------|------------|-----------------|-----------------------------|---------------------------------|----------------------------|-------------------|-----------------------------------------------------------------|-----------------------------------------|-------------------------------------------------------------------------------------------------------------------|-----------------------|-----------------------------------------------------------------------------------------------------------------------------------------------------|
| API-01 | Tool (primary), Resource (future candidate) | `get_terms_and_conditions` | `GetTermsAndConditionsUseCase` | none       | text            | source URL + latest content | `MCP.TOOL.TERMS` or `MCP.ADMIN` | low / public legal content | 5000 ms candidate | controlled functional error message in v1 for upstream failures | circuit breaker `getTermsAndConditions` | `adapter.restconsumer.url`, `adapter.restconsumer.path`, `adapter.restconsumer.timeout`, `spring.ai.mcp.server.*` | replace `ExampleTool` | `resource`/`prompt` may remain enabled in `STATELESS` mode for compatibility, but the preferred behavior is empty lists without registrable samples |
## 7. Derived domain design
### Candidate models
- `TermsAndConditions`
### Candidate use cases
- `GetTermsAndConditionsUseCase`
### Candidate gateways or adapters
- `TermsAndConditionsGateway`
- `rest-consumer`
### MCP placeholders to replace
- `ExampleTool`

### MCP placeholders intentionally retained
- `HealthTool`

### MCP placeholders removed after baseline learning was extracted
- `SystemInfoResource`
- `UserInfoResource`
- `ExamplePrompt`
## 8. Security considerations
- authentication: MCP endpoint remains protected by OAuth2 Resource Server
- authorization: candidate roles `MCP.TOOL.TERMS` and `MCP.ADMIN`
- Entra ID baseline: validate `issuer-uri`, `client-id`, and `jwt.json-exp-roles` against the target
  environment
- authorization edge cases: missing or empty role claims must fail closed and must not break role
  extraction with runtime exceptions
- sensitive data: no personal data expected in the upstream payload
- audit: record caller identity, method, result, and timing
## 9. Observability
- logs: start, upstream success, upstream failure, controlled error path
- metrics: candidate future enhancement
- traces: candidate future enhancement
- audit events: expected through `McpAuditAspect`
## 9.1 Output toward the MCP client
- response type: plain text in the first iteration
- output formatting rule: prepend the source URL and then return the upstream content in the same response body
- metadata that must be preserved: source URL
- allowed error degradation: upstream failures may degrade to a clear functional message in v1
- errors that must not be degraded: authentication/authorization failures, token audience/appid
  mismatch, and structural misconfiguration should surface through the platform security/runtime
  path
- source fields that must remain verbatim: upstream text content and canonical source URL
## 10. Scaffold generation plan
- models to generate: evaluate manual creation vs scaffold model generation for `TermsAndConditions`
- use cases to generate: `GetTermsAndConditionsUseCase`
- entry point to generate: already generated as MCP baseline; replace placeholder implementation
- adapters to generate: add `rest-consumer`
- additional wiring / configuration to adjust: `settings.gradle`, `app-service` dependencies if a new adapter module is added, `application.yaml` adapter properties, `UseCasesConfig` explicit bean wiring if needed

### Expected follow-up after generation

- placeholders to replace or isolate: replace `ExampleTool`; keep `HealthTool` outside the business
  critical path; `SystemInfoResource`, `UserInfoResource`, and `ExamplePrompt` were later removed
  from source
- expected `application.yaml` keys to add or update: `adapter.restconsumer.url`, `adapter.restconsumer.path`, `adapter.restconsumer.timeout`, `resilience4j.circuitbreaker.instances.getTermsAndConditions`
- expected `UseCasesConfig` or equivalent wiring changes: explicit bean wiring for `GetTermsAndConditionsUseCase(TermsAndConditionsGateway)`
- tests expected by module: use case, rest consumer, MCP tool, wiring, and security tests
## 11. Acceptance criteria
- [x] Every relevant operation was classified as Tool, Resource, or Prompt.
- [x] Every MCP primitive is traceable to a use case.
- [x] The mapping preserves authentication, validation, and source contract errors.
- [x] Authorization, resilience, and MCP output policy were defined per capability.
- [x] Baseline state and placeholder impact were made explicit before implementation.
- [x] Critical configuration keys were identified for each external-API-backed capability.
## 12. Open questions
- Should the first business exposure remain Tool-only for alignment with the reference repo?
- Should a `Resource` be added in the same iteration or deferred?
- Do production requirements demand structured JSON instead of text for the first release?
