---
name: java-devops-repo-kickstart
description: >
  Initializes and enforces repository governance, multi-agent configuration, and security commit-msg hooks
  specifically tailored for Java and Spring Boot microservices following Clean Architecture (Scaffolder).
  Use it when a user wants to equip a Java repository with agent guidelines (AGENTS.md as single source of truth,
  .cursorrules, .windsurfrules, .github/copilot-instructions.md), commit message validation in Spanish,
  semantic release, and automated post-kickstart secret scanning in PRs before pushing to trunk.
license: MIT
compatibility: Java 21, Gradle 9, Spring Boot 4.2+, Maven 3.9+
metadata:
  author: Jorge Mario Mina Diaz (Kenyodarz)
  version: 1.0.0
  created_at: 2026-09-29
  category: devops
  platforms: ['macos', 'linux', 'windows']
  interactive: true
  tags: [java, spring-boot, clean-architecture, governance, git-hooks, pre-commit, secrets-scanner, multi-agent]
  maturity: stable
  complexity: intermediate
  requires:
    tools: [git, java, bash]
    minVersions:
      java: "21"
      git: "2.30"
  links:
    repository: https://github.com/Kenyodarz/ai-skills
    documentation: https://github.com/Kenyodarz/ai-skills/blob/main/java-devops-repo-kickstart/README.md
---

# Java DevOps Repo Kickstart

Esta skill equipa a cualquier agente de codificación (Cursor, Windsurf, Claude Code, GitHub Copilot, Gemini/Antigravity) para inicializar y gobernar repositorios **Java / Spring Boot** bajo los estándares de ingeniería y Clean Architecture.

---

## 🎯 Cuándo Usar esta Skill

Activa esta skill cuando:
* Se cree o aprovisione un nuevo microservicio Java en Java / Spring Boot.
* Se requiera alinear un repositorio Java existente con las políticas de CI/CD, Semantic Release y gobernanza de agentes.
* Se necesite instalar el filtro de seguridad de secretos antes de hacer commit o push a ramas protegidas (*trunk*).
* Se deban actualizar las directivas de agentes (`AGENTS.md`, `.cursorrules`) sin destruir el contexto preexistente del proyecto.

---

## 🚨 Regla Crítica: Preservación No-Destructiva de `AGENTS.md`

> ⚠️ **MANDATO OBLIGATORIO DE INYECCIÓN:**  
> **NUNCA** sobrescribas un archivo `AGENTS.md` existente en el repositorio del usuario.
>
> 1. Si el archivo `AGENTS.md` **NO existe**: créalo con la guía integral oficial (Secciones 0 a 6: commits en español para Copilot/Junie, Clean Architecture, rules/spring-rules.md, Conventional Commits y Semantic Release, Política de No-Asunción, testing Given/When/Then con reglas Sonar, y Checklist de 6 puntos).
> 2. Si el archivo `AGENTS.md` **YA existe**: ejecuta una inyección idempotente mediante los delimitadores:
>    ```markdown
>    <!-- AI:SKILL:java-devops-repo-kickstart:START -->
>    # Guía de Agentes de IA y Desarrolladores (AGENTS.md)
>    ... (Guía completa de 6 secciones) ...
>    <!-- AI:SKILL:java-devops-repo-kickstart:END -->
>    ```
> 3. Si los delimitadores ya existen, actualiza únicamente el contenido interno. Si no existen, añádelos al final del archivo respetando íntegramente la descripción del negocio y los acuerdos de la célula.

---

## 📋 Estructura de la Skill

* **`assets/`**: Plantillas oficiales para inyectar en el proyecto (`AGENTS-template.md`, `.cursorrules`, `.windsurfrules`, `.releaserc.json`, GitHub Actions `validate-commits.yml`, plantillas de PR, y `snippets/build.gradle.snippet` con la tarea opcional `installGitHooks` para automatizar la activación de `.githooks` en el build de Gradle).
* **`references/`**: Documentación técnica que el agente debe consultar:
  * `spring-rules.md`: Directivas de Clean Architecture, inmutabilidad y reactividad en Spring Boot.
  * `ALL_ARCHITECTURE_RULES.md`: Catálogo integral de reglas de arquitectura y reactividad (Grupo 1 Reactividad con BlockHound, y Grupo 2 ArchUnit y Concurrencia).
  * `COMMIT_MESSAGE_CONVENTION.md`: Estándar de commits semánticos en español.
* **`scripts/`**:
  * `inject-governance.ps1` / `inject-governance.sh`: Inyectores automatizados no destructivos.
  * `scan-pr-secrets.sh`: Escáner de seguridad preventivo contra tokens y credenciales en el delta post-kickstart del PR (compatible con monorepos, ejecutado en CI y disponible para validación manual pre-push).
  * `setup-hooks.sh`: Instalador del hook `commit-msg` local en `.githooks/`.
* **`evals/`**: Pruebas de calidad y validación para el evaluador de skills (`evals.json`).

---

## 🛠️ Instrucciones de Ejecución para el Agente

Cuando el usuario pida aplicar `java-devops-repo-kickstart`:

1. **Inspección del Proyecto:**
   * Verifica la existencia de `build.gradle`, `build.gradle.kts` o `pom.xml`.
   * Verifica la presencia de los módulos de Clean Architecture (`applications`, `domain`, `infrastructure`).
2. **Inyección de Gobernanza:**
   * Ejecuta el script `scripts/inject-governance.ps1` (en Windows) o `scripts/inject-governance.sh` (en Linux/macOS) apuntando a la raíz del repositorio destino.
   * Alternativamente, realiza la inyección manual de los delimitadores en `AGENTS.md` si no se dispone de terminal.
3. **Instalación de Hooks de Git y Gradle:**
   * Asegura que `tools/setup-hooks.sh` (hook local `commit-msg`) y `tools/security-lint/scan-pr-secrets.sh` (escaneo de secretos post-kickstart en CI / PR) queden configurados en el proyecto.
   * Opcionalmente, sugiere incorporar `assets/snippets/build.gradle.snippet` en el `build.gradle` raíz si el equipo desea activar `.githooks` automáticamente al compilar con Gradle.
4. **Verificación:**
   * Confirma que el microservicio compila exitosamente (`./gradlew tasks` o `./gradlew testClasses`).
   * Entrega un reporte con la lista de archivos inyectados y confirma que el `AGENTS.md` original fue preservado.
