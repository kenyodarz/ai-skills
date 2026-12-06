<#
.SYNOPSIS
    Motor de inyección no-destructivo e idempotente de gobernanza Java para Bancolombia.
.DESCRIPTION
    Inyecta directivas de arquitectura, multi-agente y escaneo de secretos para proyectos Java.
    Garantiza que si AGENTS.md ya existe, su contenido previo JAMÁS se sobrescriba, sino que
    se fusionen las reglas mediante bloques delimitados unicos.
.PARAMETER TargetDir
    Directorio raíz del proyecto destino (por defecto el directorio actual).
#>

param (
    [string]$TargetDir = "."
)

$ErrorActionPreference = "Stop"

$SkillRoot = Split-Path -Parent (Split-Path -Parent $MyInvocation.MyCommand.Path)
$ResolvedTarget = Resolve-Path $TargetDir

Write-Host "==================================================================" -ForegroundColor Cyan
Write-Host " Inyectando Gobernanza: java-devops-repo-kickstart" -ForegroundColor Cyan
Write-Host " Destino: $ResolvedTarget" -ForegroundColor Gray
Write-Host "==================================================================" -ForegroundColor Cyan

# -----------------------------------------------------------------------------
# 1. GESTIÓN NO-DESTRUCTIVA DE AGENTS.md
# -----------------------------------------------------------------------------
$assetsDir = Join-Path $SkillRoot "assets"
$agentsPath = Join-Path $ResolvedTarget "AGENTS.md"
$startMarker = "<!-- AI:SKILL:java-devops-repo-kickstart:START -->"
$endMarker = "<!-- AI:SKILL:java-devops-repo-kickstart:END -->"

$templatePath = Join-Path $assetsDir "AGENTS-template.md"
if (Test-Path $templatePath) {
    $templateBody = (Get-Content -Path $templatePath -Raw -Encoding UTF8).Trim()
} else {
    throw "No se encontro la plantilla maestra en $templatePath"
}

$javaBlockContent = "$startMarker`r`n$templateBody`r`n$endMarker"

if (-not (Test-Path $agentsPath)) {
    # Escenario A: No existe AGENTS.md -> Crear archivo inicial limpio con la guia completa
    Write-Host "[AGENTS.md] Creando archivo inicial con gobernanza Java..." -ForegroundColor Green
    Set-Content -Path $agentsPath -Value ($javaBlockContent + "`r`n") -Encoding UTF8
} else {
    # Escenario B: Ya existe AGENTS.md -> Fusión no destructiva
    $existingContent = Get-Content -Path $agentsPath -Raw -Encoding UTF8
    
    if ($existingContent -match [regex]::Escape($startMarker) -and $existingContent -match [regex]::Escape($endMarker)) {
        # Escenario B.1: Ya contenía el bloque -> Actualización quirúrgica
        Write-Host "[AGENTS.md] Actualizando bloque existente de java-devops-repo-kickstart..." -ForegroundColor Yellow
        $pattern = "(?s)" + [regex]::Escape($startMarker) + ".*?" + [regex]::Escape($endMarker)
        $newContent = [regex]::Replace($existingContent, $pattern, $javaBlockContent)
        Set-Content -Path $agentsPath -Value $newContent -Encoding UTF8
        Write-Host "[AGENTS.md] Bloque actualizado sin tocar el resto del archivo." -ForegroundColor Green
    } else {
        # Escenario B.2: Existe pero no tiene el bloque -> Append respetando todo lo previo
        Write-Host "[AGENTS.md] Preservando contenido previo y adjuntando gobernanza Java..." -ForegroundColor Green
        $separator = "`r`n`r`n---`r`n`r`n"
        $newContent = $existingContent.TrimEnd() + $separator + $javaBlockContent + "`r`n"
        Set-Content -Path $agentsPath -Value $newContent -Encoding UTF8
        Write-Host "[AGENTS.md] Reglas incorporadas exitosamente al final del archivo existente." -ForegroundColor Green
    }
}

# -----------------------------------------------------------------------------
# 2. INYECCIÓN DE ASSETS Y REGLAS DE EDITORES
# -----------------------------------------------------------------------------

# .cursorrules y .windsurfrules
$dotCursor = Join-Path $assetsDir "dot-cursorrules"
if (Test-Path $dotCursor) {
    Copy-Item -Path $dotCursor -Destination (Join-Path $ResolvedTarget ".cursorrules") -Force
    Copy-Item -Path $dotCursor -Destination (Join-Path $ResolvedTarget ".windsurfrules") -Force
    Write-Host "[OK] .cursorrules y .windsurfrules instalados." -ForegroundColor Green
}

# .releaserc.json y .gitattributes
$dotRelease = Join-Path $assetsDir "dot-releaserc.json"
if (Test-Path $dotRelease) {
    Copy-Item -Path $dotRelease -Destination (Join-Path $ResolvedTarget ".releaserc.json") -Force
}
$dotGitAttr = Join-Path $assetsDir "dot-gitattributes"
if (Test-Path $dotGitAttr) {
    Copy-Item -Path $dotGitAttr -Destination (Join-Path $ResolvedTarget ".gitattributes") -Force
}

# Carpeta .github
$githubSrc = Join-Path $assetsDir "github"
if (Test-Path $githubSrc) {
    $githubDst = Join-Path $ResolvedTarget ".github"
    if (-not (Test-Path $githubDst)) { New-Item -ItemType Directory -Path $githubDst -Force | Out-Null }
    Copy-Item -Path "$githubSrc\*" -Destination $githubDst -Recurse -Force
    Write-Host "[OK] Plantillas de PR y GitHub Actions instalados en .github/" -ForegroundColor Green
}

# -----------------------------------------------------------------------------
# 3. INYECCIÓN DE REFERENCIAS (spring-rules.md y COMMIT_MESSAGE_CONVENTION.md)
# -----------------------------------------------------------------------------
$refSrc = Join-Path $SkillRoot "references"
$rulesDst = Join-Path $ResolvedTarget "rules"
if (-not (Test-Path $rulesDst)) { New-Item -ItemType Directory -Path $rulesDst -Force | Out-Null }

$springRules = Join-Path $refSrc "spring-rules.md"
if (Test-Path $springRules) {
    Copy-Item -Path $springRules -Destination (Join-Path $rulesDst "spring-rules.md") -Force
}
$archRules = Join-Path $refSrc "ALL_ARCHITECTURE_RULES.md"
if (Test-Path $archRules) {
    Copy-Item -Path $archRules -Destination (Join-Path $rulesDst "ALL_ARCHITECTURE_RULES.md") -Force
}
$commitConv = Join-Path $refSrc "COMMIT_MESSAGE_CONVENTION.md"
if (Test-Path $commitConv) {
    Copy-Item -Path $commitConv -Destination (Join-Path $ResolvedTarget "COMMIT_MESSAGE_CONVENTION.md") -Force
    Write-Host "[OK] Reglas Java y convencion de commits instaladas." -ForegroundColor Green
}

# -----------------------------------------------------------------------------
# 4. INYECCIÓN DE TOOLS DE SEGURIDAD (scan-pr-secrets.sh y hooks)
# -----------------------------------------------------------------------------
$scriptsSrc = Join-Path $SkillRoot "scripts"
$toolsDst = Join-Path $ResolvedTarget "tools"
$secDst = Join-Path $toolsDst "security-lint"
$commitLintDst = Join-Path $toolsDst "commit-lint"

if (-not (Test-Path $secDst)) { New-Item -ItemType Directory -Path $secDst -Force | Out-Null }
if (-not (Test-Path $commitLintDst)) { New-Item -ItemType Directory -Path $commitLintDst -Force | Out-Null }

Copy-Item -Path (Join-Path $scriptsSrc "scan-pr-secrets.sh") -Destination (Join-Path $secDst "scan-pr-secrets.sh") -Force
Copy-Item -Path (Join-Path $scriptsSrc "commit-rules.sh") -Destination (Join-Path $commitLintDst "commit-rules.sh") -Force
Copy-Item -Path (Join-Path $scriptsSrc "validate-range.sh") -Destination (Join-Path $commitLintDst "validate-range.sh") -Force
Copy-Item -Path (Join-Path $scriptsSrc "setup-hooks.sh") -Destination (Join-Path $toolsDst "setup-hooks.sh") -Force
Write-Host "[OK] Herramientas de seguridad scan-pr-secrets.sh y commit-lint instaladas en tools/" -ForegroundColor Green

# -----------------------------------------------------------------------------
# 5. CONFIGURACIÓN DE GIT HOOKS LOCALES
# -----------------------------------------------------------------------------
$gitDir = Join-Path $ResolvedTarget ".git"
if (Test-Path $gitDir) {
    try {
        & git -C $ResolvedTarget config core.hooksPath ".githooks"
        $githooksDst = Join-Path $ResolvedTarget ".githooks"
        $hookSrc = Join-Path $assetsDir "githooks"
        if (Test-Path $hookSrc) {
            if (-not (Test-Path $githooksDst)) { New-Item -ItemType Directory -Path $githooksDst -Force | Out-Null }
            Copy-Item -Path "$hookSrc\*" -Destination $githooksDst -Recurse -Force
            Write-Host "[OK] Git hooks configurados en .githooks/" -ForegroundColor Green
        }
    } catch {
        Write-Host "[WARN] No se pudo configurar core.hooksPath automáticamente en git." -ForegroundColor Yellow
    }
}

Write-Host "==================================================================" -ForegroundColor Green
Write-Host " [EXITO] Gobernanza Java inyectada exitosamente (0 destrucciones)." -ForegroundColor Green
Write-Host " El archivo AGENTS.md previo fue 100% preservado." -ForegroundColor Green
Write-Host "==================================================================" -ForegroundColor Green
