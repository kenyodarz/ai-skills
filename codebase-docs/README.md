# 📚 Codebase Docs — Suite Unificada de Documentación Técnica (Diátaxis + `stack-diagram` + Archify)

Skill **100% puramente documental** que unifica las capacidades de documentación escrita (**Diátaxis + El Narrador**), diagramas de arquitectura con logos oficiales (**`caru-ini/stack-diagram`**) y diagramas interactivos de flujos/secuencias (**Archify**).

> Reemplaza a las skills anteriores `codebase-docs-diataxis` y `codebase-docs-archify` (ahora marcadas como `deprecated`), eliminando cualquier lógica de auditoría de dependencias, code review o modificación de código fuente.

## 🚀 Qué Genera esta Skill (Siempre para 3 Audiencias)

1. **💼 Vista Funcional (`docs/functional/business-overview.md`):** Orientada a equipos de negocio, analistas y stakeholders — explica **qué necesidades resuelve la app**, actores, capacidades y reglas de negocio sin código ni jerga técnica.
2. **🧭 Vista para Líderes (`docs/leaders/executive-architecture.md` + `docs/adr/` + `stack-diagram`):** Orientada a POs y Líderes Técnicos — entrega el diagrama **`stack-diagram`** (HTML autocontenido offline con logos oficiales + PNG Light/Dark), la tabla de tecnologías utilizadas, integraciones y los **ADRs**. *(Sin `share.py` por seguridad).*
3. **🧑‍💻 Vista para Pares Técnicos (`README.md` + `docs/{tutorials, how-to, reference, explanation, diagrams}/`):** Orientada a desarrolladores — Quickstart (< 30s), cómo levantar la app localmente, tutoriales, guías How-To, referencia de API/esquemas y diagramas interactivos **Archify** (`architecture_layers.html`, `sequence_main.html`, `workflow_main.html`).
4. **Doble compatibilidad real sobre un único árbol `docs/`:**
   * **Backstage TechDocs:** `mkdocs.yml` (con `techdocs-core`).
   * **GitHub Pages:** `mkdocs.gh-pages.yml` (Material for MkDocs puro con modo claro/oscuro) + `.github/workflows/docs-pages.yml`.

## 📦 Inicialización Rápida

### Windows (PowerShell)
```powershell
pwsh scripts/init-codebase-docs.ps1 -TargetDir "."
```

### Linux / macOS (Bash)
```bash
bash scripts/init-codebase-docs.sh "."
```

## 📋 Requisitos Opcionales por Motor
* **Documentación Diátaxis (MkDocs):** Python + `mkdocs-material` (para GitHub Pages) o `mkdocs-techdocs-core` (para Backstage TechDocs).
* **`stack-diagram`:** Python 3.9+ (HTML autocontenido) y Playwright + Chromium (opcional para exportar PNG Light/Dark).
* **Archify:** Node.js + Archify CLI (`$HOME/.gemini/config/skills/archify/bin/archify.mjs`).
