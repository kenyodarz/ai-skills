# Scripts y Comandos Disponibles

Referencia de scripts de automatización incluidos en cada skill (todos cuentan con versión PowerShell para Windows y Bash para Linux/macOS).

| Skill | Script | Propósito |
| :--- | :--- | :--- |
| `codebase-docs` | `codebase-docs/scripts/init-codebase-docs.ps1` / `.sh` | Crea el árbol `docs/` (3 audiencias + Diátaxis), copia `theme.css` y genera `mkdocs.yml`, `mkdocs.gh-pages.yml` y `.github/workflows/docs-pages.yml`. |
| `java-devops-repo-kickstart` | `java-devops-repo-kickstart/scripts/inject-governance.ps1` / `.sh` | Inyecta gobernanza multi-agente en `AGENTS.md` de forma idempotente, copia `rules/` y configura hooks/linters. |
| `java-devops-repo-kickstart` | `java-devops-repo-kickstart/scripts/scan-pr-secrets.sh` | Escanea cambios post-kickstart para prevenir fuga de tokens o secretos en PRs. |
| `java-sdd-workflow` | `java-sdd-workflow/scripts/inject-sdd.ps1` / `.sh` | Inyecta el bloque SDD v3.0 en `AGENTS.md` y prepara `docs/sdd/` con las plantillas de especificación, plan maestro y fases. |
| `java-api-to-mcp` | `java-api-to-mcp/scripts/inject-mcp.ps1` / `.sh` | Inyecta directivas Spring AI MCP en `AGENTS.md` y copia playbooks/reglas MCP. |
