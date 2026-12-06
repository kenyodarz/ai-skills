#!/usr/bin/env bash
# ==============================================================================
# init-codebase-docs.sh
# Inicializa de forma no-destructiva la estructura documental unificada de
# codebase-docs (Diátaxis + Backstage TechDocs + GitHub Pages + Diagramas).
# ==============================================================================
set -euo pipefail

TARGET_DIR="${1:-.}"
SKIP_WORKFLOW="${2:-}"
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
TEMPLATES_DIR="$SCRIPT_DIR/../assets/templates"

echo "=================================================================="
echo " Inicializando Codebase Docs (Diátaxis + stack-diagram + Archify)"
echo " Destino: $TARGET_DIR"
echo "=================================================================="

# 1. Crear carpetas documentales en docs/ (3 Audiencias + Cuadrantes Diátaxis)
mkdir -p "$TARGET_DIR/docs/"{functional,leaders,tutorials,how-to,reference,explanation,adr,diagrams,stylesheets}
echo "  [+] Estructura docs/ (3 Audiencias + Diátaxis) asegurada."

# 2. Crear docs/index.md orientado a las 3 audiencias si no existe
if [ ! -f "$TARGET_DIR/docs/index.md" ]; then
  cat << 'EOF' > "$TARGET_DIR/docs/index.md"
# Portal de Documentación Técnica y de Negocio

Bienvenido a la documentación oficial del componente. Elige tu perfil para ir directamente a la información que necesitas:

### 💼 1. Vista Funcional *(Equipos de Negocio, Analistas y Stakeholders)*
* **[Qué Necesidades Resuelve esta Solución](functional/business-overview.md):** Propósito de negocio, actores beneficiados, capacidades principales, reglas de negocio y glosario (sin jerga técnica).

### 🧭 2. Vista para Líderes *(Product Owners y Líderes Técnicos)*
* **[Arquitectura Ejecutiva y Stack Tecnológico](leaders/executive-architecture.md):** Mapa de arquitectura con **`stack-diagram`**, tecnologías utilizadas e integraciones del ecosistema.
* **[Decisiones de Arquitectura (ADRs)](adr/index.md):** Registro histórico de decisiones clave y compromisos técnicos.

### 🧑‍💻 3. Vista para Pares Técnicos *(Desarrolladores)*
* 🚀 **[Tutoriales (Onboarding)](tutorials/quickstart-tutorial.md):** Cómo levantar y probar la app paso a paso.
* 🛠️ **[Guías Prácticas (How-To)](how-to/local-development.md):** Desarrollo local, pruebas y despliegue.
* 📖 **[Referencia Técnica](reference/api.md):** Contratos de API, variables de entorno y esquemas.
* 🏗️ **[Arquitectura Interna y Flujos (`Archify`)](explanation/architecture-overview.md):** Capas internas, secuencias y workflows interactivos.
EOF
  echo "  [+] Creado: docs/index.md (Navegación por 3 Audiencias)"
fi

# 3. Copiar plantillas base de Funcionales y Líderes si no existen
if [ ! -f "$TARGET_DIR/docs/functional/business-overview.md" ] && [ -f "$TEMPLATES_DIR/functional-overview.template.md" ]; then
  cp "$TEMPLATES_DIR/functional-overview.template.md" "$TARGET_DIR/docs/functional/business-overview.md"
  echo "  [+] Creado: docs/functional/business-overview.md (Audiencia: Funcionales)"
fi

if [ ! -f "$TARGET_DIR/docs/leaders/executive-architecture.md" ] && [ -f "$TEMPLATES_DIR/leaders-overview.template.md" ]; then
  cp "$TEMPLATES_DIR/leaders-overview.template.md" "$TARGET_DIR/docs/leaders/executive-architecture.md"
  echo "  [+] Creado: docs/leaders/executive-architecture.md (Audiencia: Líderes / PO)"
fi

# 3. Copiar hoja de estilos del portal
if [ ! -f "$TARGET_DIR/docs/stylesheets/theme.css" ] && [ -f "$TEMPLATES_DIR/theme.css" ]; then
  cp "$TEMPLATES_DIR/theme.css" "$TARGET_DIR/docs/stylesheets/theme.css"
  echo "  [+] Copiado: docs/stylesheets/theme.css"
fi

# 4. Copiar plantilla de Arquitectura si no existe
if [ ! -f "$TARGET_DIR/docs/explanation/architecture-overview.md" ] && [ -f "$TEMPLATES_DIR/architecture-overview.template.md" ]; then
  cp "$TEMPLATES_DIR/architecture-overview.template.md" "$TARGET_DIR/docs/explanation/architecture-overview.md"
  echo "  [+] Creado: docs/explanation/architecture-overview.md"
fi

# 5. Procedimiento A: Backstage TechDocs (mkdocs.yml)
if [ ! -f "$TARGET_DIR/mkdocs.yml" ] && [ -f "$TEMPLATES_DIR/mkdocs.techdocs.template.yml" ]; then
  cp "$TEMPLATES_DIR/mkdocs.techdocs.template.yml" "$TARGET_DIR/mkdocs.yml"
  echo "  [+] Creado: mkdocs.yml (Procedimiento A: Backstage TechDocs)"
fi

# 6. Procedimiento B: GitHub Pages (mkdocs.gh-pages.yml)
if [ ! -f "$TARGET_DIR/mkdocs.gh-pages.yml" ] && [ -f "$TEMPLATES_DIR/mkdocs.gh-pages.template.yml" ]; then
  cp "$TEMPLATES_DIR/mkdocs.gh-pages.template.yml" "$TARGET_DIR/mkdocs.gh-pages.yml"
  echo "  [+] Creado: mkdocs.gh-pages.yml (Procedimiento B: GitHub Pages)"
fi

# 7. Workflow de GitHub Pages (opcional, no-destructivo)
if [ "$SKIP_WORKFLOW" != "--skip-workflow" ]; then
  if [ ! -f "$TARGET_DIR/.github/workflows/docs-pages.yml" ] && [ -f "$TEMPLATES_DIR/docs-pages.workflow.template.yml" ]; then
    mkdir -p "$TARGET_DIR/.github/workflows"
    cp "$TEMPLATES_DIR/docs-pages.workflow.template.yml" "$TARGET_DIR/.github/workflows/docs-pages.yml"
    echo "  [+] Creado: .github/workflows/docs-pages.yml"
  fi
fi

echo "=================================================================="
echo " Estructura codebase-docs inicializada con éxito."
echo "=================================================================="
