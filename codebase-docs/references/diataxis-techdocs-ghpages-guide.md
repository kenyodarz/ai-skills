# Guía de 3 Audiencias, Cuadrantes Diátaxis y Doble Publicación (Backstage TechDocs + GitHub Pages)

## 1. Estrategia Multi-Audiencia (Funcionales, Líderes y Pares Técnicos)

Todo portal generado por `codebase-docs` organiza su navegación superior (`nav:`) en torno a **3 audiencias claras** para que nadie tenga que leer documentación que no corresponde a su rol:

| Audiencia | Carpeta / Entrada | Propósito y Tono |
| :--- | :--- | :--- |
| **💼 Funcionales** *(Negocio / Analistas)* | `docs/functional/business-overview.md` | Qué necesidades resuelve la app, actores, capacidades, reglas de negocio y glosario. **Tono 100% de negocio, cero código ni nombres de frameworks.** |
| **🧭 Líderes** *(PO y Líderes Técnicos)* | `docs/leaders/executive-architecture.md` + `docs/adr/` | Resumen ejecutivo, **diagrama `stack-diagram`**, tabla de tecnologías utilizadas, integraciones externas y **ADRs**. |
| **🧑‍💻 Pares Técnicos** *(Desarrolladores)* | `README.md` + `docs/{tutorials, how-to, reference, explanation, diagrams}/` | Quickstart (< 30s), cómo levantar la app, cuadrantes Diátaxis completos y diagramas interactivos **Archify**. |

---

## 2. Los 4 Cuadrantes de Diátaxis (Vista de Pares Técnicos)

Para mantener la documentación limpia y libre de ruido, cada documento dentro de `docs/` debe pertenecer a un único cuadrante:

| Cuadrante | Carpeta | Orientación | Regla de Estilo |
| :--- | :--- | :--- | :--- |
| **Tutoriales** | `docs/tutorials/` | Aprender haciendo | Guía paso a paso con resultado exitoso garantizado para alguien nuevo en el proyecto. |
| **Guías Prácticas (How-To)** | `docs/how-to/` | Resolver tareas | Recetas directas para objetivos puntuales (ej. *Cómo levantar el entorno local*, *Cómo desplegar*). |
| **Referencia Técnica** | `docs/reference/` | Consulta exacta | Descripción neutral y precisa de APIs, esquemas, comandos y variables de entorno. Sin opiniones. |
| **Explicación y ADRs** | `docs/explanation/` y `docs/adr/` | Entendimiento | El *por qué* de la arquitectura, diagramas de topología (`stack-diagram`), flujos (`Archify`) y decisiones históricas. |

---

## 2. Doble Procedimiento de Publicación sobre un Único Árbol `docs/`

Backstage TechDocs y GitHub Pages tienen requisitos distintos de plugins en MkDocs. Para soportar ambos sin duplicar los archivos Markdown ni romper estilos, mantenemos **un único directorio `docs/`** y **dos archivos de configuración**:

### Procedimiento A: Backstage TechDocs (`mkdocs.yml`)
* **Archivo:** `mkdocs.yml` (plantilla `assets/templates/mkdocs.techdocs.template.yml`).
* **Plugin clave:** `techdocs-core`.
* **Integración en Backstage:** Asegurar en `catalog-info.yaml`:
  ```yaml
  metadata:
    annotations:
      backstage.io/techdocs-ref: dir:.
  ```
* **Vista previa local (Backstage):**
  ```bash
  npx @techdocs/cli serve
  ```

### Procedimiento B: GitHub Pages (`mkdocs.gh-pages.yml` + GitHub Actions)
* **Archivo:** `mkdocs.gh-pages.yml` (plantilla `assets/templates/mkdocs.gh-pages.template.yml`).
* **Tema y plugins:** `theme: material` puro + `plugins: [search]` en español + `extra_css: [stylesheets/theme.css]`, sin `techdocs-core`. Esto evita conflictos de extensiones y habilita el toggle Light/Dark completo, pestañas superiores (`navigation.tabs`) y botón de copiado de código.
* **Workflow CI/CD:** `.github/workflows/docs-pages.yml` (plantilla `assets/templates/docs-pages.workflow.template.yml`).
* **Vista previa local (Material):**
  ```bash
  pip install mkdocs-material
  mkdocs serve -f mkdocs.gh-pages.yml
  ```

---

## 3. Paleta de Colores del Portal (`docs/stylesheets/theme.css`)

| Token | Hex | Uso Semántico |
| :--- | :---: | :--- |
| `primaryYellow` | `#FDDA24` | Amarillo primario de acento (barra superior, pestañas activas, acento oscuro) |
| `primaryGreen` | `#00C389` | Verde primario (`ok`, `success`, `tip`) |
| `primaryPurple` | `#9063CD` | Morado primario (`example`, `abstract`, enlaces accesibles) |
| `primaryOrange` | `#FF7F41` | Naranja primario (`warning`, `caution`) |
| `primaryPink` | `#F5B6CD` | Rosa primario (`error`, `danger`) |
| `primaryBlue` | `#59CBE8` | Azul primario (`info`, `note`, enlaces en modo oscuro) |
| `textDark` | `#2c2a29` | Carbón de marca (cabecera, footer y texto principal en modo claro) |
| `textLight` | `#ffffff` | Blanco |
| `textMuted` | `#b0b0b0` | Gris secundario |
