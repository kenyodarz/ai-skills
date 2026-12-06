# Skill: scaffold-generation

## When to use it

Use this skill when:

- a spec is already clear enough to justify structural generation
- the repository still lacks a required baseline such as REST or MCP
- models, use cases, entry points, or driven adapters should be scaffolded instead of created manually

This skill is about working correctly on top of the **Bancolombia scaffold baseline**.

## Objective

Use the scaffold to create or extend structural building blocks **without confusing generated structure with finished business implementation**.

This skill covers both:

- **bootstrap generation**: establishing a required technical baseline
- **business-oriented generation**: creating structural starters for a concrete initiative

## Expected input

Before using this skill, you should have at least:

- a repository that uses the Bancolombia scaffold
- a clear view of the current baseline state
- an identified initiative or spec update
- the target delivery mode:
  - domain-only
  - REST API
  - API consuming external systems
  - API -> MCP
  - MCP-first capability

## Expected output

A scaffold-consistent structure that is:

- registered correctly in the project
- aligned with the intended initiative
- reviewed after generation
- ready for business refinement

The expected output is **not** a completed business slice by itself.

## Baseline-first checks

Before generating anything, confirm all of these:

1. the current repository baseline state
2. whether the missing step is **bootstrap** or **business refinement**
3. whether the target structure already exists
4. whether the initiative spec already defines the needed change
5. which placeholders or samples will have to be replaced after generation

Use these references before proceeding:

- `AGENT.md`
- `docs/scaffold-baseline.md`
- `docs/sdd/README.md`
- the current initiative under `docs/specs/backlog/`

## Common scaffold command families

Exact parameters depend on the current plugin version and repository setup, so always verify them in the target repo before executing anything.

Typical command families include:

```bat
gradlew.bat cleanArchitecture ...
gradlew.bat gep --type restmvc
gradlew.bat generateEntryPoint --type=mcp
gradlew.bat gm --name <ModelName>
gradlew.bat guc --name <UseCaseName>
```

Treat these commands as **structural generation actions**, not as proof that the feature is already implemented.

## Procedure

### 1. Diagnose the baseline

Confirm:

- what modules already exist
- what entry points already exist
- what driven adapters already exist
- what runtime configuration already exists
- what cross-cutting baseline already exists, if any:
  - security
  - authorization
  - audit
  - CORS
  - resilience

Do not generate a baseline that is already present.

### 2. Confirm the initiative is ready for generation

Before generating business-oriented structure, ensure the initiative already defines:

- objective
- scope
- acceptance criteria
- architectural mapping
- expected exposure type when applicable
- adapter need when external integration exists

If the spec is still ambiguous, fix the spec first.

### 3. Decide whether generation is bootstrap or business-oriented

#### Bootstrap generation

Use this when the repo still lacks a required structural baseline, for example:

- missing REST entry point for an API-focused repository
- missing MCP entry point for an MCP-focused repository

This is a valid early step, but it is still **technical setup**.

#### Business-oriented generation

Use this when the baseline already exists and the initiative needs structural starters such as:

- model
- use case
- driven adapter
- entry-point extension or related generated structure

### 4. Generate only what the initiative needs

Prefer the smallest useful generation step.

Examples:

- generate a model when the domain concept does not exist yet
- generate a use case when orchestration structure is missing
- generate an entry point only when the delivery baseline is missing
- generate a driven adapter when the initiative requires an external integration path

Avoid creating extra structure just because the generator allows it.

### 5. Review generated output immediately

After each generation step, review at least:

- `settings.gradle`
- affected module build files
- application assembly and configuration classes
- `application.yaml` or equivalent runtime configuration
- generated placeholders, samples, and tests

Do not postpone this review until after multiple generation steps.

### 6. Refine generated structure into business-aligned code

After generation, the next step is refinement, not celebration.

Expected refinement activities include:

- fill real business fields and domain language
- rename repository-like or placeholder contracts when needed
- replace sample adapter methods with real gateway behavior
- externalize adapter-specific configuration
- move business rules into the use case
- keep entry points and adapters focused on translation and integration
- add explicit wiring when default assembly is not sufficient

### 7. Validate cross-cutting controls

If generation introduced or touched runtime concerns, validate:

- authentication behavior
- authorization coverage
- role extraction behavior when applicable
- audit behavior
- CORS or transport controls
- resilience and timeout configuration

If role extraction depends on optional claims, the behavior must **fail closed**.

### 8. Update traceability and tests

Before considering the generation step complete:

- update the initiative checklist if needed
- update the traceability matrix
- align tests with the generated and refined path
- verify that documentation still matches runtime behavior

## Post-generation review checklist

Use this checklist after any relevant scaffold step.

- [ ] The generated structure matches a real initiative need.
- [ ] The repository baseline is still coherent after generation.
- [ ] `settings.gradle` and affected module builds are correct.
- [ ] Runtime configuration was reviewed.
- [ ] Placeholder or sample code was identified for replacement or isolation.
- [ ] Business logic remains outside entry points and adapters.
- [ ] Explicit wiring was added where needed.
- [ ] Security and authorization behavior were reviewed when applicable.
- [ ] Missing role claims fail closed when claim-based authorization is used.
- [ ] Tests and traceability were updated.

## Common mistakes

- generating modules without a clear spec or initiative need
- confusing bootstrap completion with business completion
- manually creating structure that the scaffold should generate
- assuming generated names already match business language
- leaving placeholder or sample code in the critical path
- placing business logic inside controllers, tools, prompts, resources, or adapters
- skipping configuration review after generation
- assuming security generated by the scaffold is already fully correct for the target use case
- failing to check whether default wiring is enough for a gateway-backed use case

## Example from `untitled`

`untitled` validated this practical sequence as an example of good use of the skill:

1. establish or confirm the scaffold baseline
2. generate structural starters when the initiative requires them
3. replace placeholders and samples with real domain behavior
4. add explicit wiring where needed
5. align configuration, tests, and traceability before calling the slice done

Treat that as **applied evidence**, not as a literal template for every repository.
