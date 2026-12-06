# AI Skills Suite

Colección abierta de **Agent Skills** estandarizadas para desarrollo con agentes de IA (Cursor, Windsurf, Claude Code, GitHub Copilot, Antigravity / Gemini), enfocada en **documentación de codebases** y **ingeniería Java / Spring Boot con Clean Architecture**.

> **Portal de Documentación (Diátaxis / GitHub Pages):** [docs/index.md](docs/index.md) · **Sitio GitHub Pages:** `https://kenyodarz.github.io/ai-skills/`  
> **Diagramas Interactivos (Archify):** [Arquitectura](docs/diagrams/architecture_layers.html) · [Secuencia](docs/diagrams/sequence_main.html) · [Workflow](docs/diagrams/workflow_main.html)

---

## Catálogo de Skills

| Skill | Categoría | Descripción |
| :--- | :--- | :--- |
| [`codebase-docs`](codebase-docs/) | Documentation | Skill puramente documental (solo lectura sobre código fuente) para 3 audiencias (Funcionales, Líderes/PO y Pares Técnicos). Integra **Diátaxis** (Backstage TechDocs + GitHub Pages), **stack-diagram** y **Archify**. |
| [`java-devops-repo-kickstart`](java-devops-repo-kickstart/) | DevOps & Governance | Inicializa y enforza gobernanza multi-agente (`AGENTS.md` con inyección no destructiva por delimitadores, `.cursorrules`, `.windsurfrules`, `.github/copilot-instructions.md`), reglas de arquitectura (`spring-rules.md`, `ALL_ARCHITECTURE_RULES.md`), hooks de commits semánticos y escáner preventivo de secretos (`scan-pr-secrets.sh`). |
| [`java-sdd-workflow`](java-sdd-workflow/) | Development (SDD) | Metodología **Spec-Driven Development (SDD v3.0)** con patrón **Elephant-Goldfish** en orden secuencial, TDD por fases atómicas (2–4 archivos), continuidad entre sesiones y auditoría adversarial de fronteras de confianza para Java 21, Spring Boot, WebFlux y Clean Architecture. |
| [`java-api-to-mcp`](java-api-to-mcp/) | Development (MCP) | Convierte endpoints REST en microservicios basados en el [Bancolombia Clean Architecture Scaffolder](https://github.com/bancolombia/scaffold-clean-architecture) a herramientas **Model Context Protocol (MCP)** usando **Spring AI**, Spring Boot 4.x y Jackson 3 (`JsonMapper`). |

---

## Cómo usarlas

Cada carpeta contiene un archivo `SKILL.md` autocontenido junto con sus `references/`, `assets/` y `scripts/`.

### Instalación manual en tu proyecto o entorno global

Copia la carpeta de la skill deseada al directorio de skills de tu agente:

- **Proyecto (multi-agente):** `.agents/skills/<nombre-skill>/`
- **Antigravity / Gemini:** `~/.gemini/config/skills/<nombre-skill>/`
- **Cursor / Claude Code / Windsurf:** Copia la carpeta en tu ruta de skills configurada o referencia directamente `SKILL.md` y `AGENTS.md`.

### Ejemplo: inicializar gobernanza en un repo Java

```powershell
# Windows (PowerShell)
powershell -ExecutionPolicy Bypass -File .\java-devops-repo-kickstart\scripts\inject-governance.ps1 -TargetDir "C:\ruta\a\tu-proyecto"
```

```bash
# Linux / macOS
bash ./java-devops-repo-kickstart/scripts/inject-governance.sh /ruta/a/tu-proyecto
```

---

## Licencia

Distribuido bajo licencia **MIT**. Consulta [LICENSE](LICENSE) para más detalles.
