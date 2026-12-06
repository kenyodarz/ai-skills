# Arquitectura Ejecutiva y Stack

> **Audiencia:** Product Owners, Tech Leads y Arquitectos.  
> **Enfoque:** Visión de alto nivel del ecosistema de skills, componentes clave, integraciones y decisiones arquitectónicas.

---

## Resumen Ejecutivo

**AI Skills Suite** es un monorepo modular de **Agent Skills** orientadas a dos pilares:

1. **Documentación continua y visual (`codebase-docs`):** Estandariza portales de conocimiento bajo Diátaxis con soporte nativo para **GitHub Pages** (Material for MkDocs) y **Backstage TechDocs**, complementado con diagramas estáticos (`stack-diagram`) e interactivos (`Archify`).
2. **Ciclo de vida de ingeniería Java / Spring Boot (`java-*`):** Cubre desde la gobernanza inicial del repositorio (`java-devops-repo-kickstart`), pasando por el desarrollo guiado por especificación (`java-sdd-workflow`), hasta la exposición de capacidades REST como herramientas MCP (`java-api-to-mcp`).

---

## Diagrama de Arquitectura del Ecosistema

* [Ver capas e interacciones en Archify (`architecture_layers.html`)](../diagrams/architecture_layers.html)
* [Ver flujo de trabajo (`workflow_main.html`)](../diagrams/workflow_main.html)

---

## Tabla de Tecnologías y Herramientas

| Componente / Tecnología | Rol en el Ecosistema |
| :--- | :--- |
| **Markdown + YAML Frontmatter (`SKILL.md`)** | Formato estándar portable entre Cursor, Windsurf, Claude Code, GitHub Copilot y Antigravity/Gemini. |
| **Material for MkDocs (`mkdocs-material`)** | Motor de generación del portal estático para GitHub Pages con modo Claro/Oscuro y búsqueda en español. |
| **GitHub Actions (`docs-pages.yml`)** | Pipeline CI/CD que compila y despliega automáticamente `docs/` en GitHub Pages ante cada cambio en `main`. |
| **Archify CLI (Node.js)** | Generación y validación (`9/9` checks) de diagramas SVG/HTML interactivos de arquitectura, secuencia y workflow. |
| **stack-diagram (Python)** | Compilación de diagramas de topología y stack tecnológico autocontenidos offline. |
| **PowerShell & Bash (`scripts/*.ps1`, `*.sh`)** | Scripts multiplataforma idempotentes para inyección de gobernanza y scaffolding documental. |
| **Java 21 / Spring Boot 4.x / Spring AI / Clean Architecture Scaffolder** | Stack objetivo de las skills de desarrollo, gobernanza y toolificación MCP. |

---

## Decisiones Arquitectónicas (ADRs)

Consulta el registro completo en [Índice de ADRs](../adr/index.md):

- [ADR-0001: Separación de repositorio público (Kenyodarz) y privado corporativo](../adr/0001-separacion-repo-publico-vs-privado.md)
- [ADR-0002: Inyección no destructiva por delimitadores en `AGENTS.md`](../adr/0002-inyeccion-no-destructiva-agents-md.md)
