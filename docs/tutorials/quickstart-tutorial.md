# Tutorial: Primeros Pasos con AI Skills Suite

Aprende en menos de 5 minutos a clonar **AI Skills Suite**, instalar una skill en tu proyecto y aplicar gobernanza o documentación asistida por IA.

---

## Prerrequisitos

- Git instalado.
- Un asistente compatible con Agent Skills (Antigravity / Gemini, Cursor, Windsurf, Claude Code o GitHub Copilot).
- PowerShell (Windows) o Bash (Linux/macOS).

---

## Paso 1: Clona el repositorio

```bash
git clone https://github.com/kenyodarz/ai-skills.git
cd ai-skills
```

---

## Paso 2: Instala una skill en tu proyecto objetivo

Supongamos que tienes un microservicio Java en `../mi-servicio-java` y quieres inicializar gobernanza multi-agente:

=== "Windows (PowerShell)"

    ```powershell
    powershell -ExecutionPolicy Bypass -File .\java-devops-repo-kickstart\scripts\inject-governance.ps1 -TargetDir "..\mi-servicio-java"
    ```

=== "Linux / macOS (Bash)"

    ```bash
    bash ./java-devops-repo-kickstart/scripts/inject-governance.sh ../mi-servicio-java
    ```

Esto creará o actualizará `AGENTS.md` (sin borrar tu contenido previo), copiará `rules/spring-rules.md` y `rules/ALL_ARCHITECTURE_RULES.md`, y configurará `.cursorrules`, `.windsurfrules` y `.github/copilot-instructions.md`.

---

## Paso 3: Activa la skill en tu agente

Si quieres que tu agente de IA descubra automáticamente las skills en cualquier proyecto, cópialas a `.agents/skills/` dentro del repositorio o a tu directorio global de skills (por ejemplo `~/.gemini/config/skills/`).

Luego pídele a tu agente:

> *"Usa `codebase-docs` para generar la documentación Diátaxis de este proyecto."*
