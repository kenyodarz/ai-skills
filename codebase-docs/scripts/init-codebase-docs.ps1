<#
.SYNOPSIS
    Inicializa de forma no-destructiva la estructura documental unificada de codebase-docs.
.DESCRIPTION
    Crea el portal Diátaxis en docs/ (tutorials, how-to, reference, explanation, adr, diagrams, stylesheets),
    copia los estilos del portal (theme.css) e inicializa el doble procedimiento de publicación:
    - Procedimiento A: mkdocs.yml (Backstage TechDocs con techdocs-core)
    - Procedimiento B: mkdocs.gh-pages.yml (GitHub Pages con Material puro) + .github/workflows/docs-pages.yml
.PARAMETER TargetDir
    Directorio raíz del repositorio destino (por defecto el directorio actual).
.PARAMETER SkipWorkflow
    Si se especifica, omite la creación de .github/workflows/docs-pages.yml.
#>

[CmdletBinding()]
param(
    [string]$TargetDir = ".",
    [switch]$SkipWorkflow
)

$ErrorActionPreference = "Stop"
$TemplatesDir = Join-Path $PSScriptRoot "..\assets\templates"

Write-Host "==================================================================" -ForegroundColor Cyan
Write-Host " Inicializando Codebase Docs (Diátaxis + stack-diagram + Archify)" -ForegroundColor Cyan
Write-Host " Destino: $TargetDir" -ForegroundColor Gray
Write-Host "==================================================================" -ForegroundColor Cyan

# 1. Crear carpetas documentales en docs/ (3 Audiencias + Cuadrantes Diátaxis)
$folders = @(
    "docs/functional",
    "docs/leaders",
    "docs/tutorials",
    "docs/how-to",
    "docs/reference",
    "docs/explanation",
    "docs/adr",
    "docs/diagrams",
    "docs/stylesheets"
)

foreach ($folder in $folders) {
    $fullPath = Join-Path $TargetDir $folder
    if (-not (Test-Path $fullPath)) {
        New-Item -ItemType Directory -Path $fullPath -Force | Out-Null
        Write-Host "  [+] Creada carpeta: $folder" -ForegroundColor Green
    }
}

# 2. Crear docs/index.md orientado a las 3 audiencias si no existe
$indexFile = Join-Path $TargetDir "docs/index.md"
if (-not (Test-Path $indexFile)) {
    @"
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
"@ | Set-Content -Path $indexFile -Encoding UTF8
    Write-Host "  [+] Creado archivo: docs/index.md (Navegación por 3 Audiencias)" -ForegroundColor Green
}

# 3. Copiar plantillas base de Funcionales y Líderes si no existen
$funcDst = Join-Path $TargetDir "docs/functional/business-overview.md"
$funcSrc = Join-Path $TemplatesDir "functional-overview.template.md"
if ((-not (Test-Path $funcDst)) -and (Test-Path $funcSrc)) {
    Copy-Item -Path $funcSrc -Destination $funcDst
    Write-Host "  [+] Creado: docs/functional/business-overview.md (Audiencia: Funcionales)" -ForegroundColor Green
}

$leadDst = Join-Path $TargetDir "docs/leaders/executive-architecture.md"
$leadSrc = Join-Path $TemplatesDir "leaders-overview.template.md"
if ((-not (Test-Path $leadDst)) -and (Test-Path $leadSrc)) {
    Copy-Item -Path $leadSrc -Destination $leadDst
    Write-Host "  [+] Creado: docs/leaders/executive-architecture.md (Audiencia: Líderes / PO)" -ForegroundColor Green
}

# 3. Copiar hoja de estilos del portal
$cssDst = Join-Path $TargetDir "docs/stylesheets/theme.css"
$cssSrc = Join-Path $TemplatesDir "theme.css"
if ((-not (Test-Path $cssDst)) -and (Test-Path $cssSrc)) {
    Copy-Item -Path $cssSrc -Destination $cssDst
    Write-Host "  [+] Copiado: docs/stylesheets/theme.css" -ForegroundColor Green
}

# 4. Copiar plantilla de Arquitectura si no existe
$archDst = Join-Path $TargetDir "docs/explanation/architecture-overview.md"
$archSrc = Join-Path $TemplatesDir "architecture-overview.template.md"
if ((-not (Test-Path $archDst)) -and (Test-Path $archSrc)) {
    Copy-Item -Path $archSrc -Destination $archDst
    Write-Host "  [+] Creado: docs/explanation/architecture-overview.md" -ForegroundColor Green
}

# 5. Procedimiento A: Backstage TechDocs (mkdocs.yml)
$mkdocsTechDst = Join-Path $TargetDir "mkdocs.yml"
$mkdocsTechSrc = Join-Path $TemplatesDir "mkdocs.techdocs.template.yml"
if ((-not (Test-Path $mkdocsTechDst)) -and (Test-Path $mkdocsTechSrc)) {
    Copy-Item -Path $mkdocsTechSrc -Destination $mkdocsTechDst
    Write-Host "  [+] Creado: mkdocs.yml (Procedimiento A: Backstage TechDocs)" -ForegroundColor Green
}

# 6. Procedimiento B: GitHub Pages (mkdocs.gh-pages.yml)
$mkdocsGhDst = Join-Path $TargetDir "mkdocs.gh-pages.yml"
$mkdocsGhSrc = Join-Path $TemplatesDir "mkdocs.gh-pages.template.yml"
if ((-not (Test-Path $mkdocsGhDst)) -and (Test-Path $mkdocsGhSrc)) {
    Copy-Item -Path $mkdocsGhSrc -Destination $mkdocsGhDst
    Write-Host "  [+] Creado: mkdocs.gh-pages.yml (Procedimiento B: GitHub Pages)" -ForegroundColor Green
}

# 7. Workflow de GitHub Pages (opcional, no-destructivo)
if (-not $SkipWorkflow) {
    $wfDir = Join-Path $TargetDir ".github/workflows"
    $wfDst = Join-Path $wfDir "docs-pages.yml"
    $wfSrc = Join-Path $TemplatesDir "docs-pages.workflow.template.yml"
    if ((-not (Test-Path $wfDst)) -and (Test-Path $wfSrc)) {
        New-Item -ItemType Directory -Path $wfDir -Force | Out-Null
        Copy-Item -Path $wfSrc -Destination $wfDst
        Write-Host "  [+] Creado: .github/workflows/docs-pages.yml" -ForegroundColor Green
    }
}

Write-Host "==================================================================" -ForegroundColor Cyan
Write-Host " Estructura codebase-docs inicializada con éxito." -ForegroundColor Green
Write-Host "==================================================================" -ForegroundColor Cyan
