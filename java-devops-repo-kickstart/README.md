# ☕ Skill: Java DevOps Repo Kickstart

> **Gobernanza de Repositorios, Multi-Agente y Filtro de Secretos para Java & Spring Boot**  
> **Ecosistema:** Clean Architecture (Scaffolder) | Java 21 | Gradle 9 / Maven  
> **Categoría:** `devops`  
> **Identificador:** `skill-java-devops-repo-kickstart`

---

## 📖 Descripción

Esta Skill estandariza de forma inmediata cualquier repositorio de microservicio **Java** en Java / Spring Boot, asegurando:
1. **Preservación Total de `AGENTS.md` (Fuente Única de Verdad):** Utiliza inyección por delimitadores; si tu proyecto ya tiene un `AGENTS.md` con descripción de negocio, **nunca lo sobrescribe**, sino que fusiona las reglas de arquitectura Java al final para que todos los agentes (Cursor, Windsurf, Claude Code, Gemini/Antigravity, Copilot) lo tomen como única fuente de verdad.
2. **Multi-Agente Listo:** Inyecta configuraciones de arranque para Cursor (`.cursorrules`), Windsurf (`.windsurfrules`) y GitHub Copilot (`.github/copilot-instructions.md`) enlazadas a `AGENTS.md`.
3. **Escaneo de Secretos Post-Kickstart (Compatible con Monorepos):** Instala `scan-pr-secrets.sh` para auditar en CI (`validate-commits.yml`) y pre-push únicamente los cambios posteriores a la inicialización del kickstart dentro del proyecto, ignorando historial pre-kickstart y otras aplicaciones del monorepo.
4. **Commits Semánticos en Español:** Enforza la convención (`COMMIT_MESSAGE_CONVENTION.md`) mediante el hook local `.githooks/commit-msg` (con snippet opcional `assets/snippets/build.gradle.snippet` para Gradle) y Semantic Release.
5. **Catálogo de Reglas en `rules/`:** Copia `spring-rules.md` y `ALL_ARCHITECTURE_RULES.md` (Reactividad, BlockHound y ArchUnit) y los enlaza desde `AGENTS.md`.

---

## 🚀 Uso Rápido

Para aplicar esta skill en tu repositorio Java:

```powershell
# En Windows (PowerShell)
powershell -ExecutionPolicy Bypass -File .\scripts\inject-governance.ps1 -TargetDir "."
```

```bash
# En Linux / macOS (Bash)
bash ./scripts/inject-governance.sh -t "."
```

O solicita a tu asistente de IA:
> *"Aplica la skill java-devops-repo-kickstart en este proyecto para establecer la gobernanza sin borrar el contexto existente."*
