<#
.SYNOPSIS
    Motor de inyección no-destructivo e idempotente de gobernanza Spring AI MCP.
.DESCRIPTION
    Inyecta directivas de arquitectura, toolificación MCP y directrices Spring AI en AGENTS.md
    preservando intacto cualquier contenido previo mediante bloques delimitados únicos.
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
Write-Host " Inyectando Arquitectura MCP: java-api-to-mcp" -ForegroundColor Cyan
Write-Host " Destino: $ResolvedTarget" -ForegroundColor Gray
Write-Host "==================================================================" -ForegroundColor Cyan

# 1. GESTIÓN NO-DESTRUCTIVA DE AGENTS.md
$agentsPath = Join-Path $ResolvedTarget "AGENTS.md"
$startMarker = "<!-- AI:SKILL:java-api-to-mcp:START -->"
$endMarker = "<!-- AI:SKILL:java-api-to-mcp:END -->"

$blockContent = @"
$startMarker
## 🤖 Guía de Arquitectura & Toolificación MCP - Spring AI (Clean Architecture)

> **Skill / Playbook Activo:** `java-api-to-mcp` (v1.0.0)  
> **Compatibilidad:** Java 21, Spring Boot 4.2+, Spring Framework 7, Spring AI 2.0.1, Jackson 3, Gradle 9.7.1, Scaffolder 4.6.2

### 1. Reglas de Toolificación MCP (Clean Architecture)
* **Cadena de Responsabilidad Indirecta:**
  `Tool (@McpTool) ➔ UseCase ➔ Gateway (Port) ➔ Driven Adapter (WebClient/RestClient) ➔ API Externa / BD`
  Prohibido que una Tool se conecte directamente a la infraestructura externa sin pasar por UseCase y Gateway.
* **Mapeo 1:1:** 1 Endpoint OpenAPI / Postman = 1 Modelo de Dominio, 1 UseCase, 1 Gateway Port, 1 Driven Adapter, 1 Tool MCP.
* **Pureza del Dominio:** `domain/model` y `domain/usecase` no contienen anotaciones de Jackson, Spring ni dependencias de Spring AI.
* **Serialización con Jackson 3:** Usar exclusivamente `tools.jackson.databind.json.JsonMapper` en capas de infraestructura. Prohibido `ObjectMapper` legado.
* **Seguridad Fail-Closed:** Autorización obligatoria con Microsoft Entra ID. Si no vienen los roles o claims requeridos, denegar acceso inmediatamente.
* **Remoción de Placeholders:** Tras la toolificación, aislar o remover clases de ejemplo generadas por el scaffolder (`Sample*`).
$endMarker
"@

if (-not (Test-Path $agentsPath)) {
    $initialContent = @"
# AGENTS.md - Directivas de Proyecto

Este archivo contiene el contexto del repositorio y las instrucciones maestras para agentes de IA (Cursor, Claude Code, Antigravity, Copilot).

$blockContent
"@
    Set-Content -Path $agentsPath -Value $initialContent -Encoding utf8
    Write-Host "[OK] AGENTS.md creado exitosamente con bloque de java-api-to-mcp." -ForegroundColor Green
} else {
    $existing = Get-Content -Path $agentsPath -Raw -Encoding utf8
    if ($existing.Contains($startMarker) -and $existing.Contains($endMarker)) {
        $pattern = "(?s)" + [regex]::Escape($startMarker) + ".*?" + [regex]::Escape($endMarker)
        $updated = [regex]::Replace($existing, $pattern, $blockContent)
        Set-Content -Path $agentsPath -Value $updated -Encoding utf8
        Write-Host "[OK] Bloque de java-api-to-mcp actualizado en AGENTS.md (contenido previo intacto)." -ForegroundColor Green
    } else {
        $updated = $existing.TrimEnd() + "`r`n`r`n" + $blockContent + "`r`n"
        Set-Content -Path $agentsPath -Value $updated -Encoding utf8
        Write-Host "[OK] Bloque de java-api-to-mcp anexado al final de AGENTS.md (contenido previo intacto)." -ForegroundColor Green
    }
}

Write-Host "==================================================================" -ForegroundColor Cyan
Write-Host " Inyección de java-api-to-mcp completada exitosamente." -ForegroundColor Green
Write-Host "==================================================================" -ForegroundColor Cyan
