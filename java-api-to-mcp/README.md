# Java API to MCP — Playbook de Arquitectura & Aprendizaje Guía

Asset oficial de arquitectura y metodología para la **toolificación masiva de APIs REST a herramientas MCP (Model Context Protocol)** con **Spring AI 2.0.1** sobre microservicios con **Clean Architecture** (Java 21, Spring Boot 4.2+, Jackson 3 JsonMapper, Gradle 9.7.1 y Scaffolder 4.6.2).

---

## 💡 Naturaleza de este Asset: Aprendizaje & Playbook de Referencia

Este módulo no es una skill aislada, sino una **base de conocimiento y aprendizaje arquitectónico aplicado** derivado de casos reales de pilotaje real (*terms-and-conditions*). Resuelve el desafío de conectar agentes de IA con el núcleo de negocio sin degradar la arquitectura limpia:

```text
               ┌────────────────────────────────────────────────────────┐
               │              LLM / Agente Autónomo                     │
               └──────────────────────────┬─────────────────────────────┘
                                          │ Invocación JSON-RPC / MCP
                                          ▼
┌────────────────────────────────────────────────────────────────────────────────────────┐
│ ENTRY POINTS (infrastructure/entry-points/mcp)                                         │
│ @McpTool("nombreTool", "descripción") ──► Validación de Entra ID (@PreAuthorize)       │
└─────────────────────────────────────────┬──────────────────────────────────────────────┘
                                          │ Parámetros validados
                                          ▼
┌────────────────────────────────────────────────────────────────────────────────────────┐
│ USE CASES (domain/usecase)                                                             │
│ Orquestación pura de negocio (Agnóstica a Spring, MCP y HTTP)                          │
└─────────────────────────────────────────┬──────────────────────────────────────────────┘
                                          │ Interfaz de Gateway
                                          ▼
┌────────────────────────────────────────────────────────────────────────────────────────┐
│ DRIVEN ADAPTERS (infrastructure/driven-adapters)                                       │
│ WebClient / RestClient con Jackson 3 JsonMapper ──► API Externa / Sistema Core         │
└────────────────────────────────────────────────────────────────────────────────────────┘
```

---

## 🎯 Capacidades Principales

1. **Cadena de Conexión Indirecta:**
   Prohibido conectar una Tool MCP directamente a un cliente HTTP. El flujo debe atravesar obligatoriamente:  
   `Tool (@McpTool) ➔ UseCase ➔ Gateway (Port) ➔ Driven Adapter ➔ API Externa / BD`.
2. **Pureza Estricta de Dominio:**
   `domain/model` y `domain/usecase` no contienen anotaciones de frameworks (cero Jackson, Spring o dependencias de Spring AI).
3. **Serialización Moderna con Jackson 3:**
   Uso exclusivo de `tools.jackson.databind.json.JsonMapper` en los adaptadores, erradicando el legado `ObjectMapper`.
4. **Seguridad Fail-Closed (Azure Entra ID):**
   Validación estricta de claims y roles (`@PreAuthorize("hasRole('MCP.<ROL>')")`). Si no se proveen los claims, se deniega el acceso de inmediato.
5. **Aislamiento de Placeholders:**
   Directrices para remover componentes `Sample*` generados por el scaffolder de Bancolombia una vez modelados los endpoints reales.

---

## 🛠️ Instalación y Gobernanza No-Destructiva

Para inyectar las directivas arquitectónicas de MCP en un repositorio sin sobrescribir ni dañar el `AGENTS.md` preexistente:

### Windows (PowerShell)
```powershell
pwsh scripts/inject-mcp.ps1 -TargetDir "."
```

### Linux / macOS (Bash)
```bash
bash scripts/inject-mcp.sh "."
```

Ambos scripts insertan o actualizan el bloque delimitado `<!-- AI:SKILL:java-api-to-mcp:START -->` respetando todo el contexto de negocio y lineamientos previos.

---

## 📦 Estructura del Playbook

```text
java-api-to-mcp/
├── SKILL.md                            # Manifiesto y protocolo de toolificación en 5 fases
├── catalog-info.yaml                   # Descriptor Backstage con appcode: nu1041002
├── README.md                           # Este documento de referencia
├── AGENTS.md                           # Guía operativa para agentes
├── COMMIT_MESSAGE_CONVENTION.md        # Convención institucional de commits
├── assets/
│   ├── templates/                      # Plantillas de contratos API a MCP y matrices
│   └── diagrams/                       # Diagramas interactivos Archify de flujo MCP
├── references/
│   ├── spring-ai-mcp-rules.md          # Reglas técnicas de Spring Boot 4, WebFlux y Jackson 3
│   ├── security-entra-id-baseline.md   # Configuración de seguridad Fail-Closed
│   ├── scaffold-baseline.md            # Tareas Gradle 9.7.1 y Scaffolder 4.6.2
│   ├── agent-api-to-mcp-workflow.md    # Protocolo detallado de toolificación
│   └── pilot-learnings-case-study.md   # Lecciones aprendidas del pilotaje real
├── scripts/
│   ├── inject-mcp.ps1                  # Inyección idempotente (PowerShell)
│   └── inject-mcp.sh                   # Inyección idempotente (Bash)
└── evals/
    └── evals.json                      # Casos de prueba para el evaluador de skills
```
