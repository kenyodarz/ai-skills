<#
.SYNOPSIS
    Script de inyección autónomo de AI SDD & Spring AI MCP Framework.
.DESCRIPTION
    Copia la línea base de gobernanza (AGENTS.md, docs, examples, overlays, skills, rules, COMMIT_MESSAGE_CONVENTION.md)
    desde la raíz de la Skill hacia el repositorio destino y valida la integridad estructural (Fail-Fast).
.PARAMETER TargetDir
    Ruta del proyecto destino. Por defecto es el directorio actual.
#>

param (
    [string]$TargetDir = "."
)

$ErrorActionPreference = "Stop"

$SkillRoot = Split-Path -Parent (Split-Path -Parent $MyInvocation.MyCommand.Path)
$FrameworkSource = $SkillRoot

$ResolvedTarget = Resolve-Path $TargetDir
Write-Host "==================================================================" -ForegroundColor Cyan
Write-Host " Inyectando java-api-to-mcp (Clean Architecture & Spring AI MCP)" -ForegroundColor Cyan
Write-Host " Origen (Skill): $FrameworkSource" -ForegroundColor Gray
Write-Host " Destino: $ResolvedTarget" -ForegroundColor Gray
Write-Host "==================================================================" -ForegroundColor Cyan

# 1. Migración de AGENT.md obsoleto a AGENTS.md si existe
$oldAgentFile = Join-Path $ResolvedTarget "AGENT.md"
$newAgentFile = Join-Path $ResolvedTarget "AGENTS.md"
if ((Test-Path $oldAgentFile) -and (-not (Test-Path $newAgentFile))) {
    Write-Host "[MIGRACIÓN] Renombrando AGENT.md legado a AGENTS.md..." -ForegroundColor Yellow
    Rename-Item -Path $oldAgentFile -NewName "AGENTS.md" -Force
}

# 2. Inyección de AGENTS.md y COMMIT_MESSAGE_CONVENTION.md
Copy-Item -Path (Join-Path $FrameworkSource "AGENTS.md") -Destination (Join-Path $ResolvedTarget "AGENTS.md") -Force
Write-Host "[OK] AGENTS.md inyectado." -ForegroundColor Green

Copy-Item -Path (Join-Path $FrameworkSource "COMMIT_MESSAGE_CONVENTION.md") -Destination (Join-Path $ResolvedTarget "COMMIT_MESSAGE_CONVENTION.md") -Force
Write-Host "[OK] COMMIT_MESSAGE_CONVENTION.md inyectado." -ForegroundColor Green

# 3. Inyección de carpetas: docs, examples, overlays, skills, rules
$directoriesToCopy = @("docs", "examples", "overlays", "skills", "rules")
foreach ($dir in $directoriesToCopy) {
    $srcPath = Join-Path $FrameworkSource $dir
    if (Test-Path $srcPath) {
        $destPath = Join-Path $ResolvedTarget $dir
        if (-not (Test-Path $destPath)) {
            New-Item -ItemType Directory -Path $destPath -Force | Out-Null
        }
        Copy-Item -Path "$srcPath\*" -Destination $destPath -Recurse -Force
        Write-Host "[OK] $dir/ inyectado exitosamente." -ForegroundColor Green
    }
}

# 4. Validación Estructural Fail-Fast (HARD BLOCKER)
Write-Host "`nEjecutando validación de integridad estructural (Fail-Fast)..." -ForegroundColor Cyan
$requiredFiles = @(
    "docs\playbooks\agent-api-to-mcp-workflow.md",
    "docs\playbooks\scaffold-baseline.md",
    "docs\playbooks\security-baseline.md",
    "docs\templates\api-contract-to-mcp.md",
    "docs\templates\feature-spec.md",
    "docs\templates\tasks-checklist.md",
    "docs\templates\traceability-matrix.md",
    "docs\sdd\adoption-guide.md",
    "overlays\api-to-mcp\README.md",
    "overlays\api-to-mcp\SKILL.md",
    "overlays\mcp-security-entra-id\README.md",
    "skills\api-design\SKILL.md",
    "skills\spec-intake\SKILL.md",
    "skills\traceability\SKILL.md",
    "rules\spring-rules.md",
    "COMMIT_MESSAGE_CONVENTION.md",
    "AGENTS.md"
)

$missing = @()
foreach ($file in $requiredFiles) {
    $fullPath = Join-Path $ResolvedTarget $file
    if (-not (Test-Path $fullPath)) {
        $missing += $file
    }
}

if ($missing.Count -gt 0) {
    Write-Host "`n[FATAL FAIL-FAST] Faltan los siguientes archivos críticos:" -ForegroundColor Red
    foreach ($m in $missing) {
        Write-Host "  - $m" -ForegroundColor Red
    }
    Write-Error "La inyección falló la validación obligatoria. Se detiene el proceso."
    exit 1
}

Write-Host "==================================================================" -ForegroundColor Green
Write-Host " [EXITO] Framework inyectado y validado (0 faltantes)." -ForegroundColor Green
Write-Host " Listo para proceder con la generación de Tools MCP Spring AI." -ForegroundColor Yellow
Write-Host "==================================================================" -ForegroundColor Green
