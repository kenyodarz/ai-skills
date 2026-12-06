#!/usr/bin/env bash
# Motor de inyección no-destructivo e idempotente de gobernanza Spring AI MCP (Bash)
set -euo pipefail

TARGET_DIR="${1:-.}"
RESOLVED_TARGET="$(cd "$TARGET_DIR" && pwd)"

echo "=================================================================="
echo " Inyectando Arquitectura MCP: java-api-to-mcp"
echo " Destino: $RESOLVED_TARGET"
echo "=================================================================="

AGENTS_FILE="$RESOLVED_TARGET/AGENTS.md"
START_MARKER="<!-- AI:SKILL:java-api-to-mcp:START -->"
END_MARKER="<!-- AI:SKILL:java-api-to-mcp:END -->"

BLOCK_CONTENT=$(cat << 'EOF'
<!-- AI:SKILL:java-api-to-mcp:START -->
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
<!-- AI:SKILL:java-api-to-mcp:END -->
EOF
)

if [ ! -f "$AGENTS_FILE" ]; then
    cat << EOF > "$AGENTS_FILE"
# AGENTS.md - Directivas de Proyecto

Este archivo contiene el contexto del repositorio y las instrucciones maestras para agentes de IA (Cursor, Claude Code, Antigravity, Copilot).

$BLOCK_CONTENT
EOF
    echo "[OK] AGENTS.md creado exitosamente con bloque de java-api-to-mcp."
else
    if grep -qF "$START_MARKER" "$AGENTS_FILE" && grep -qF "$END_MARKER" "$AGENTS_FILE"; then
        awk -v start="$START_MARKER" -v end="$END_MARKER" -v block="$BLOCK_CONTENT" '
            $0 ~ start { print block; skip=1; next }
            $0 ~ end { skip=0; next }
            !skip { print }
        ' "$AGENTS_FILE" > "$AGENTS_FILE.tmp" && mv "$AGENTS_FILE.tmp" "$AGENTS_FILE"
        echo "[OK] Bloque de java-api-to-mcp actualizado en AGENTS.md (contenido previo intacto)."
    else
        echo "" >> "$AGENTS_FILE"
        echo "$BLOCK_CONTENT" >> "$AGENTS_FILE"
        echo "[OK] Bloque de java-api-to-mcp anexado al final de AGENTS.md (contenido previo intacto)."
    fi
fi

echo "=================================================================="
echo " Inyección de java-api-to-mcp completada exitosamente."
echo "=================================================================="
