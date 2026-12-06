---
name: java-api-to-mcp
description: Framework de desarrollo guiado por especificación (SDD) y toolificación masiva de APIs a Spring AI MCP sobre el Scaffold Clean Architecture (Scaffolder) (Java 21, Spring Boot 4.2+, Spring Framework 7, Spring AI 2.0.1, Jackson 3 JsonMapper, Gradle 9.7.1, Plugin 4.6.2). Inyecta la gobernanza AGENTS.md, playbooks, spring-rules.md y convenios de commit en proyectos nuevos o existentes.
license: MIT
compatibility: Java 21, Gradle 9.7.1, Spring Boot 4.2+, Spring Framework 7, Spring AI 2.0.1, Jackson 3
metadata:
  author: Jorge Mario Mina Diaz (Kenyodarz)
  version: 1.0.0
  created_at: 2026-09-23
  category: development
  platforms: ['macos', 'linux', 'windows']
  interactive: true
  tags: [java, spring-boot-4, spring-ai, mcp, clean-architecture, jackson-3, sdd]
  maturity: stable
  complexity: advanced
---

# Java API to MCP — Clean Architecture (Scaffolder) & Spring AI

Este framework estandariza la inicialización arquitectónica, gobernanza multi-agente (`AGENTS.md`) y la generación masiva de herramientas (**Tools**) de **Spring AI MCP** a partir de contratos OpenAPI o colecciones Postman sobre el **Scaffold Clean Architecture (Scaffolder)** (Java 21, Spring Boot 4.2+, Spring Framework 7, Gradle 9.7.1).

---

## 🎯 Cuándo Activar esta Skill

El agente **DEBE** activar este procedimiento cuando el usuario solicite:
1. *"Inicializa este repositorio con el framework SDD"* o *"Inyecta las reglas de Clean Architecture (Scaffolder) y MCP"*.
2. *"Convierte este contrato OpenAPI / Postman en Tools MCP"* o *"Toolifica esta API usando Spring AI y Clean Architecture"*.
3. *"Genera casos de uso y adaptadores para exponer endpoints como herramientas MCP con Spring AI 2.0.1"*.
4. *"Aplica la gobernanza AGENTS.md y reglas de Clean Architecture a este microservicio"*.

---

## 🛠️ Stack Tecnológico Oficial

* **Lenguaje:** Java 21 (LTS).
* **Framework:** Spring Boot 4.x (4.2+) & Spring Framework 7.x.
* **Módulo MCP:** Spring AI `2.0.1` (`org.springframework.ai:spring-ai-starter-mcp-server` / `spring-ai-bom:2.0.1`).
* **Scaffolding:** `co.com.bancolombia.cleanArchitecture` Gradle Plugin versión `4.6.2`.
* **Herramienta de Construcción:** Gradle `9.7.1`.
* **Serialización JSON (Infraestructura):** **Jackson 3.x** (`tools.jackson.*`) utilizando exclusivamente **`JsonMapper`** (`tools.jackson.databind.json.JsonMapper.builder().build()`). Prohibido `ObjectMapper` legado en nuevos desarrollos.
* **Pureza de Dominio:** Cero anotaciones de Jackson o Spring en `domain/model`.
* **Seguridad:** Azure Entra ID (OAuth2 Resource Server) con política **Fail-Closed** (`@PreAuthorize("hasRole('MCP.ROLE')")`).
* **Estándar Multi-Agente:** `AGENTS.md` (harness-agnostic).

---

## 🧭 Flujo de Ejecución Paso a Paso

> 📊 **Diagrama Interactivo del Flujo:** Consulta el esquema visual compilado en [assets/diagrams/sdd-mcp-workflow.html](assets/diagrams/sdd-mcp-workflow.html) (especificación en [assets/diagrams/sdd-mcp-workflow.json](assets/diagrams/sdd-mcp-workflow.json)).

El agente ejecutará estrictamente estas 5 fases:

```text
Fase 1: Inyección Local & Fail-Fast ──► Fase 2: Diagnóstico Arquitectura ──► Fase 3: Scaffolding Bancolombia
  (AGENTS.md seguro, rules, commit)      (Gradle 9.7.1, Spring Boot 4, AI 2.0)   (cleanArchitecture, gep mcp)
                                                                                         │
Fase 5: Limpieza & DoD              ◄── Fase 4: Toolificación Masiva 1:1        ◄────────┘
  (Borrar Samples, gradlew test)         (1 Método = 1 Model, 1 UC, 1 Adapt, 1 Tool)
```

---

### Fase 1: Inyección Local de Línea Base MCP (No-Destructiva & FAIL-FAST)

Cuando se ejecute sobre un repositorio destino que requiera la línea base de gobernanza y directivas MCP, el agente debe aplicar la inyección **preservando intacto cualquier contenido previo de `AGENTS.md`**:

1. **Inyección Automatizada Segura:**
   * En Windows:
     ```powershell
     pwsh scripts/inject-mcp.ps1 -TargetDir "."
     ```
   * En Linux / macOS:
     ```bash
     bash scripts/inject-mcp.sh "."
     ```
   Ambos scripts insertan o actualizan el bloque unívoco `<!-- AI:SKILL:java-api-to-mcp:START -->` garantizando que **jamás se borre el contexto de negocio** ni directivas de otras skills.

2. **Referencias Técnicas Reutilizables:**
   * Consultar [`references/spring-ai-mcp-rules.md`](references/spring-ai-mcp-rules.md) para reglas de arquitectura y serialización con Jackson 3.
   * Consultar [`references/security-entra-id-baseline.md`](references/security-entra-id-baseline.md) para la configuración de seguridad Fail-Closed.
   * Consultar [`references/pilot-learnings-case-study.md`](references/pilot-learnings-case-study.md) para lecciones aprendidas del pilotaje real.

2. **Validación Estructural Obligatoria (FAIL-FAST - Hard Blocker):**
   Verificar que existan los siguientes 17 archivos en el repositorio destino. Si falta CUALQUIERA, **DETENER EL PROCESO INMEDIATAMENTE**:
   * `docs/playbooks/agent-api-to-mcp-workflow.md`
   * `docs/playbooks/scaffold-baseline.md`
   * `docs/playbooks/security-baseline.md`
   * `docs/templates/api-contract-to-mcp.md`
   * `docs/templates/feature-spec.md`
   * `docs/templates/tasks-checklist.md`
   * `docs/templates/traceability-matrix.md`
   * `docs/sdd/adoption-guide.md`
   * `overlays/api-to-mcp/README.md`
   * `overlays/api-to-mcp/SKILL.md`
   * `overlays/mcp-security-entra-id/README.md`
   * `skills/api-design/SKILL.md`
   * `skills/spec-intake/SKILL.md`
   * `skills/traceability/SKILL.md`
   * `rules/spring-rules.md`
   * `COMMIT_MESSAGE_CONVENTION.md`
   * `AGENTS.md`

---

### Fase 2: Diagnóstico y Comprensión Arquitectónica

1. **Leer Playbook Maestro:** Leer `docs/playbooks/agent-api-to-mcp-workflow.md` y `rules/spring-rules.md`.
2. **Verificar Configuración de Construcción:**
   * En `build.gradle` / `main.gradle`, verificar que el plugin Clean Architecture esté en versión `4.6.2`:
     ```groovy
     plugins {
         id 'co.com.bancolombia.cleanArchitecture' version '4.6.2'
     }
     ```
   * En `gradle/wrapper/gradle-wrapper.properties`, validar Gradle `9.7.1`:
     ```properties
     distributionUrl=https\://services.gradle.org/distributions/gradle-9.7.1-bin.zip
     ```
   * En `applications/app-service/build.gradle`, asegurar la gestión de dependencias de Spring AI `2.0.1` sobre Spring Boot 4.x / Spring Framework 7:
     ```groovy
     dependencyManagement {
         imports {
             mavenBom "org.springframework.ai:spring-ai-bom:2.0.1"
         }
     }
     dependencies {
         implementation 'org.springframework.ai:spring-ai-starter-mcp-server'
     }
     ```
3. **Verificar Modelo de Exposición:**
   * **IMPORTANTE:** MCP en este ecosistema se implementa exclusivamente como **Tools de Spring AI** integradas al scaffold (`@McpTool` o beans `ToolCallback`). **NO** se deben crear servidores MCP manuales, endpoints SSE directos ni implementaciones de bajo nivel.

---

### Fase 3: Scaffolding y Bootstrap Bancolombia

Si el repositorio carece de los módulos requeridos, generarlos mediante las tareas oficiales de Gradle:

1. **Inicializar arquitectura (si es repositorio en blanco):**
   ```bash
   ./gradlew cleanArchitecture --package=co.com.bancolombia --type=reactive
   ```
2. **Habilitar Entry Point MCP:**
   ```bash
   ./gradlew generateEntryPoint --type=mcp
   ```

---

### Fase 4: Toolificación Masiva desde Contrato (OpenAPI / Postman)

Al recibir el archivo OpenAPI (YAML/JSON) o la colección Postman:

1. **Procesar iterativamente cada método HTTP válido.**
2. **Regla de Escala Granular 1:1 Inquebrantable:**
   Por cada endpoint analizado (ej: `POST /customers/actions/balance-inquiry`), generar:
   * **1 Modelo de Dominio (`domain/model`)**: Ejecutar `./gradlew gm --name <ModelName>`. Debe ser un modelo puro sin dependencias de Spring, Jackson o HTTP.
   * **1 Caso de Uso (`domain/usecase`)**: Ejecutar `./gradlew guc --name <UseCaseName>UseCase`. Orquesta la intención de negocio. **PROHIBIDO** incluir código de cliente de red o try-catch de transporte en el UseCase.
   * **1 Puerto / Gateway (`domain/model/.../gateways`)**: Interfaz pura en el dominio que define el contrato de salida.
   * **1 Driven Adapter (`infrastructure/driven-adapters`)**: Adaptador concreto que consume la API externa vía `WebClient` o `RestClient`. Extrae las URLs base y credenciales de `application.yaml` (**Cero Hardcoding**). Realiza el mapeo DTO <-> Modelo de Dominio usando **Jackson 3 `JsonMapper`**.
   * **1 MCP Tool (`infrastructure/entry-points/mcp`)**: Método anotado con `@McpTool(name = "...", description = "...")` que valida los parámetros de entrada y delega exclusivamente en el UseCase.

3. **Seguridad Entra ID (Fail-Closed):**
   * Anotar cada Tool con control de acceso: `@PreAuthorize("hasRole('MCP.<NOMBRE_ROL>')")`.
   * **Regla Fail-Closed:** Rechazar inmediatamente la invocación si el token no está presente o el claim requerido no existe.

---

### Fase 5: Limpieza, Trazabilidad y Criterios DoD

Para declarar la tarea como terminada (*Definition of Done*):

1. **Eliminar Placeholders:** Borrar o excluir obligatoriamente todas las clases `Sample*` generadas por el Scaffolder (ej: `SampleTool`, `UseCaseSample`, etc.).
2. **Matriz de Trazabilidad:** Documentar cada método HTTP mapeado en [`assets/templates/api-contract-to-mcp.md`](assets/templates/api-contract-to-mcp.md) (Método -> UseCase -> Adapter -> Tool MCP).
3. **Verificación de Compilación:**
   ```bash
   ./gradlew build -x test
   ./gradlew test
   ```
4. **Convención de Commits:**
   Si se solicitan commits, aplicar estrictamente las reglas de [COMMIT_MESSAGE_CONVENTION.md](COMMIT_MESSAGE_CONVENTION.md) (en español, snake_case en scope, prefijos SemVer).
