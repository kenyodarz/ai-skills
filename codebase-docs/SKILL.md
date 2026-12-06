---
name: codebase-docs
description: Skill unificada y 100% puramente documental para generar la documentación completa de cualquier proyecto de software dirigida obligatoriamente a 3 audiencias (Funcionales, Líderes/PO y Pares Técnicos). Integra (1) Documentación escrita bajo Diátaxis y "El Narrador" con doble compatibilidad para Backstage TechDocs y GitHub Pages, (2) Diagramas de arquitectura, topología y stack con logos oficiales mediante stack-diagram (HTML autocontenido + PNG Light/Dark), y (3) Diagramas interactivos de flujos, secuencias y capas internas mediante Archify. Solo lectura sobre código fuente.
license: MIT
compatibility: Agnostic (Java, Angular, Python, Flutter, Elixir, Node.js, Go). Requiere Python 3.9+ para stack-diagram y Node.js para Archify.
metadata:
  author: Jorge Mario Mina Diaz (Kenyodarz)
  version: 1.1.0
  created_at: 2026-12-01
  updated_at: 2026-12-01
  category: development
  platforms: ['macos', 'linux', 'windows']
  interactive: true
  tags: [documentation, multi-audience, diataxis, mkdocs, techdocs, github-pages, stack-diagram, archify, architecture-diagram, sequence-diagram, workflow-diagram, el-narrador]
  maturity: stable
  complexity: intermediate
---

# Codebase Docs — Suite Unificada de Documentación por 3 Audiencias, Arquitectura y Flujos

> **Principio Rector (Skill Puramente Documental):** Esta skill existe con un único propósito: **generar y mantener la documentación escrita y visual completa de un proyecto segmentada en 3 audiencias** (**Funcionales**, **Líderes/PO** y **Pares Técnicos**). **Es estrictamente de solo lectura sobre el código fuente (`src/`, `lib/`):** jamás realiza code reviews, jamás modifica código productivo ni escanea vulnerabilidades o dependencias.

---

## 👥 1. Entrega Obligatoria para 3 Audiencias

Toda documentación generada por `codebase-docs` **DEBE** estructurarse y entregarse siempre para estas **3 audiencias diferenciadas** desde `docs/index.md` y la barra superior de MkDocs (`nav:`):

| Audiencia | Carpeta / Artefactos Clave | Qué Debe Contener | Qué NO Debe Contener |
| :--- | :--- | :--- | :--- |
| **💼 1. Funcionales** *(Negocio, Analistas y Stakeholders)* | `docs/functional/business-overview.md` (plantilla [`functional-overview.template.md`](assets/templates/functional-overview.template.md)) | **Qué necesidades de negocio resuelve la app**, actores/usuarios beneficiados, capacidades funcionales, reglas de negocio, límites (*Out of Scope*) y glosario de negocio. | **Cero código**, cero comandos de terminal, cero nombres de frameworks o jerga técnica. |
| **🧭 2. Líderes** *(POs y Líderes Técnicos)* | `docs/leaders/executive-architecture.md` (plantilla [`leaders-overview.template.md`](assets/templates/leaders-overview.template.md)) + `docs/adr/` + `docs/diagrams/stack-architecture.*` | Resumen ejecutivo, **diagrama `stack-diagram`** (embebido Light/Dark + HTML), **tabla de tecnologías utilizadas y su rol**, integraciones del ecosistema y **ADRs (Architecture Decision Records)**. | Sin pasos de instalación local ni contratos JSON campo por campo. |
| **🧑‍💻 3. Pares Técnicos** *(Desarrolladores)* | `README.md` raíz (< 30s Quickstart) + `docs/{tutorials, how-to, reference, explanation, diagrams}/` | Cómo levantar y probar la app localmente, variables de entorno, tutoriales, guías How-To, referencia de API/esquemas y diagramas interactivos de **Archify** (`architecture_layers.html`, `sequence_main.html`, `workflow_main.html`). | Todo el detalle técnico necesario para operar y evolucionar el código. |

---

## 🎯 2. Los 3 Motores Integrados (Sin Solapamiento)

| Motor | Responsabilidad Única | Artefactos Generados |
| :--- | :--- | :--- |
| **1. Diátaxis + El Narrador** *(Documentación Escrita)* | `README.md` raíz (< 30s Quickstart) y portal `docs/` en 4 cuadrantes con paleta personalizada (`theme.css`) y **doble publicación: Backstage TechDocs + GitHub Pages**. | `README.md`, `docs/{index.md, tutorials/, how-to/, reference/, explanation/, adr/, stylesheets/theme.css}`, `mkdocs.yml`, `mkdocs.gh-pages.yml`, `.github/workflows/docs-pages.yml` |
| **2. `stack-diagram`** *(Arquitectura, Stack e Infraestructura)* | Diagrama de topología de sistema, servicios, cloud y stack tecnológico con **logos oficiales reales**, contenedores agrupados y flechas ortogonales en **HTML autocontenido + PNG Light/Dark**. | `docs/diagrams/stack-architecture.html`, `docs/diagrams/stack-architecture.png`, `docs/diagrams/stack-architecture-dark.png` (incrustados con `<picture>` en `docs/explanation/architecture-overview.md`) |
| **3. Archify** *(Flujos, Secuencias y Capas Internas)* | Diagramas interactivos HTML con trazado animado: secuencia principal, workflow de decisiones, capas internas y flujos adicionales bajo demanda (`--quality showcase`). | `docs/diagrams/architecture_layers.html`, `docs/diagrams/sequence_main.html`, `docs/diagrams/workflow_main.html` (+ `sequence_<flujo>.html` bajo demanda) |

---

## 🛡️ 2. Reglas Cardinales de Alcance y Seguridad

1. **Solo Lectura sobre Código Fuente:** Prohibido modificar archivos en `src/`, `lib/`, `app/` o agregar comentarios/docstrings inline. Todos los archivos generados viven en `docs/`, `README.md`, `mkdocs.yml`, `mkdocs.gh-pages.yml` y `.github/workflows/docs-pages.yml`.
2. **Prohibido Análisis de Código / Auditoría:** No generar reportes de dependencias (`DEPENDENCY_SCAN`), ni evaluaciones de PR o seguridad (esas responsabilidades pertenecen a `*-sdd-workflow` v3.0).
3. **Política de Confidencialidad en `stack-diagram` (CERO Subida a Galerías Públicas):**
   * **PROHIBIDO TERMINANTEMENTE** publicar, compartir o enviar cualquier diagrama, PNG o metadata a galerías externas (como `stacks.caru.moe`). El script `share.py` fue eliminado intencionalmente de esta skill por seguridad institucional.
   * Los diagramas generados permanecen **exclusivamente en local / dentro del repositorio privado**.
4. **Paleta de Colores del Portal:** Todo estilo de MkDocs, admonitions y bloques Mermaid DEBE usar `docs/stylesheets/theme.css` (`primaryYellow: #FDDA24`, `primaryGreen: #00C389`, `primaryPurple: #9063CD`, `primaryOrange: #FF7F41`, `primaryPink: #F5B6CD`, `primaryBlue: #59CBE8`, `textDark: #2c2a29`, `textLight: #ffffff`, `textMuted: #b0b0b0`).

---

## 🧭 3. Flujo Operativo Unificado (5 Pasos)

```text
Paso 1: Inspección ──► Paso 2: README ──► Paso 3: Portal Diátaxis ──► Paso 4: Arquitectura ──► Paso 5: Flujos y Secuencias
  (Solo Lectura)       (El Narrador)     (TechDocs + GitHub Pages)      (stack-diagram)                (Archify)
```

---

### Paso 1: Inspección de Solo Lectura del Repositorio
Explora la raíz y archivos de configuración (ver [`references/multi-stack-discovery.md`](references/multi-stack-discovery.md)) para extraer:
1. **Identidad y Stack:** Nombre, propósito en 2–3 frases, lenguajes, frameworks, bases de datos, brokers, servicios cloud y herramientas CI/CD.
2. **Comandos Reales (< 30s Quickstart):** Instalación, variables de entorno, arranque local y ejecución de pruebas.
3. **Capas y Contratos:** Entry points (APIs REST, eventos, UI), lógica de negocio y adaptadores externos.
4. **Flujo Principal y Secundarios:** Identificar la transacción principal (*happy path*) y listar flujos secundarios para generación bajo demanda.

---

### Paso 2: README del Narrador (`README.md` Raíz)
Genera o actualiza el `README.md` raíz siguiendo [`assets/templates/README.narrator.template.md`](assets/templates/README.narrator.template.md):
* **Regla de los 30 Segundos:** Quien llegue al repositorio debe poder copiar y pegar los comandos de instalación y arrancar el proyecto sin fricción.
* Incluir enlaces directos al portal Diátaxis (`docs/index.md`), al diagrama de arquitectura (`docs/diagrams/stack-architecture.html`) y a los diagramas de flujo (`docs/diagrams/sequence_main.html`).

---

### Paso 3: Portal Multi-Audiencia y Diátaxis con Doble Publicación (Backstage TechDocs + GitHub Pages)
Inicializa la estructura documental en `docs/` (puedes ejecutar [`scripts/init-codebase-docs.ps1`](scripts/init-codebase-docs.ps1) o [`.sh`](scripts/init-codebase-docs.sh)) y redacta el contenido para las **3 audiencias** respetando los **4 cuadrantes de Diátaxis** (ver [`references/diataxis-techdocs-ghpages-guide.md`](references/diataxis-techdocs-ghpages-guide.md)):
* `docs/index.md`: Portada con las **3 puertas de entrada por audiencia** (**Funcionales**, **Líderes/PO**, **Pares Técnicos**).
* **💼 Audiencia Funcionales:** `docs/functional/business-overview.md` ([`functional-overview.template.md`](assets/templates/functional-overview.template.md)) — 100% lenguaje de negocio, qué necesidades resuelve, reglas de negocio y glosario.
* **🧭 Audiencia Líderes (PO y Líderes Técnicos):**
  * `docs/leaders/executive-architecture.md` ([`leaders-overview.template.md`](assets/templates/leaders-overview.template.md)) — diagrama **`stack-diagram`**, tecnologías utilizadas, integraciones y enlaces a ADRs.
  * `docs/adr/`: Decisiones arquitectónicas ([`adr.template.md`](assets/templates/adr.template.md)).
* **🧑‍💻 Audiencia Pares Técnicos (Desarrolladores):**
  * `docs/tutorials/quickstart-tutorial.md`: Aprender haciendo paso a paso para nuevos integrantes.
  * `docs/how-to/`: Recetas prácticas ([`how-to.template.md`](assets/templates/how-to.template.md)).
  * `docs/reference/`: Contratos de API ([`api-guide.template.md`](assets/templates/api-guide.template.md)), variables de entorno y esquemas.
  * `docs/explanation/architecture-overview.md`: Arquitectura interna y flujos interactivos ([`architecture-overview.template.md`](assets/templates/architecture-overview.template.md)).
* `docs/stylesheets/theme.css`: paleta personalizada.

#### Doble Procedimiento de Publicación sobre un Único Árbol `docs/`:
1. **Procedimiento A — Backstage TechDocs (`mkdocs.yml`):**
   * Basado en [`assets/templates/mkdocs.techdocs.template.yml`](assets/templates/mkdocs.techdocs.template.yml) con `plugins: [techdocs-core]`.
   * Requiere en `catalog-info.yaml` la anotación `backstage.io/techdocs-ref: dir:.`.
2. **Procedimiento B — GitHub Pages (`mkdocs.gh-pages.yml` + Workflow):**
   * Basado en [`assets/templates/mkdocs.gh-pages.template.yml`](assets/templates/mkdocs.gh-pages.template.yml) usando `theme: material` puro (sin `techdocs-core`, evitando conflictos de plugins y habilitando toggle Light/Dark completo, `navigation.tabs` y búsqueda en español).
   * Acompañado del workflow [`.github/workflows/docs-pages.yml`](assets/templates/docs-pages.workflow.template.yml) que ejecuta `mkdocs build -f mkdocs.gh-pages.yml`.

---

### Paso 4: Diagrama de Arquitectura y Stack Tecnológico (`stack-diagram`)
Genera el diagrama visual de arquitectura, servicios, cloud y stack tecnológico con **logos oficiales reales** siguiendo [`references/stack-diagram-guide.md`](references/stack-diagram-guide.md) y [`references/stack-diagram-geometry.md`](references/stack-diagram-geometry.md):

1. **Identificar Nodos, Grupos y Conexiones:**
   * Nodos: cada tecnología/servicio real detectado en el Paso 1.
   * Grupos: contenedores lógicos (ej. `AWS VPC`, `Kubernetes`, `Microservicio`, `Monorepo`).
   * Aristas: sólida acentuada (flujo principal), sólida neutra (conexiones internas), discontinua neutra (CI/CD o despliegue).
2. **Descargar Logos Oficiales (en carpeta temporal fuera de `docs/`):**
   ```bash
   python3 <SKILL_DIR>/scripts/stack-diagram/fetch_icons.py <tmp-icons-dir> java springboot postgresql kafka "aws:aws/AWS-Cloud-logo"
   ```
3. **Planear Coordenadas y Compilar HTML Autocontenido:**
   * Construir el borrador a partir de `<SKILL_DIR>/assets/stack-diagram/template.html` siguiendo la geometría exacta de `references/stack-diagram-geometry.md` (cero flechas cruzando texto).
   * Compilar incrustando fuentes (`Geist`, `JetBrainsMono`) y logos como Data URIs offline:
   ```bash
   python3 <SKILL_DIR>/scripts/stack-diagram/build.py <draft.html> <tmp-icons-dir> docs/diagrams/stack-architecture.html --fonts <SKILL_DIR>/assets/stack-diagram/fonts
   ```
4. **Exportar PNGs Light & Dark (si Playwright está disponible):**
   ```bash
   python3 <SKILL_DIR>/scripts/stack-diagram/render_png.py docs/diagrams/stack-architecture.html docs/diagrams/stack-architecture.png --scale 2
   ```
   * Genera `stack-architecture.png` (claro) y `stack-architecture-dark.png` (oscuro) para embeber con `<picture>` en `docs/explanation/architecture-overview.md`.
   * *Fallback:* Si Playwright no está instalado en el entorno, entregar `docs/diagrams/stack-architecture.html` (100% autocontenido) y enlazarlo directamente en `architecture-overview.md`.

---

### Paso 5: Diagramas Interactivos de Flujos, Secuencias y Capas Internas (`Archify`)
Genera los diagramas de comportamiento y capas internas en `docs/diagrams/` utilizando Archify CLI (ver [`references/archify-compilation-guide.md`](references/archify-compilation-guide.md)):

1. **Capas Internas del Código:** `docs/diagrams/architecture_layers.json` $\rightarrow$ `architecture_layers.html` (tipo `architecture`, basado en [`architecture.template.json`](assets/archify-specs/architecture.template.json)).
2. **Secuencia Principal:** `docs/diagrams/sequence_main.json` $\rightarrow$ `sequence_main.html` (tipo `sequence`, basado en [`sequence.template.json`](assets/archify-specs/sequence.template.json)).
3. **Flujo de Proceso / Reglas:** `docs/diagrams/workflow_main.json` $\rightarrow$ `workflow_main.html` (tipo `workflow`, basado en [`workflow.template.json`](assets/archify-specs/workflow.template.json)).
4. **Flujos Adicionales Bajo Demanda:** Cuando el usuario solicite un flujo secundario específico, generar `docs/diagrams/sequence_<flujo>.html` o `workflow_<flujo>.html` y actualizar la tabla de inventario en `docs/explanation/architecture-overview.md`.

```bash
ARCHIFY_BIN="${ARCHIFY_BIN:-$HOME/.gemini/config/skills/archify/bin/archify.mjs}"
node "$ARCHIFY_BIN" deliver architecture docs/diagrams/architecture_layers.json docs/diagrams/architecture_layers.html --quality showcase --json
node "$ARCHIFY_BIN" deliver sequence docs/diagrams/sequence_main.json docs/diagrams/sequence_main.html --quality showcase --json
node "$ARCHIFY_BIN" deliver workflow docs/diagrams/workflow_main.json docs/diagrams/workflow_main.html --quality showcase --json
```
> Todos los diagramas Archify deben compilar con **0 errores y 0 warnings** (`status: pass`, 9/9 checks).

---

## 🛠️ 4. Comandos de Inicialización Rápida

* **Windows (PowerShell):**
  ```powershell
  pwsh scripts/init-codebase-docs.ps1 -TargetDir "."
  ```
* **Linux / macOS (Bash):**
  ```bash
  bash scripts/init-codebase-docs.sh "."
  ```
