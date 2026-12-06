#!/usr/bin/env bash
# ==============================================================================
# Script de inyección autónomo de AI SDD & Spring AI MCP Framework (Bash)
# ==============================================================================

set -euo pipefail

TARGET_DIR="${1:-.}"
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
SKILL_ROOT="$(dirname "$SCRIPT_DIR")"
FRAMEWORK_SRC="$SKILL_ROOT"

echo "=================================================================="
echo " Inyectando java-api-to-mcp (Clean Architecture & Spring AI MCP)"
echo " Origen (Skill): $FRAMEWORK_SRC"
echo " Destino: $(realpath "$TARGET_DIR")"
echo "=================================================================="

# 1. Migración de AGENT.md legado a AGENTS.md
if [[ -f "$TARGET_DIR/AGENT.md" && ! -f "$TARGET_DIR/AGENTS.md" ]]; then
  echo "[MIGRACIÓN] Renombrando AGENT.md legado a AGENTS.md..."
  mv "$TARGET_DIR/AGENT.md" "$TARGET_DIR/AGENTS.md"
fi

# 2. Inyección de AGENTS.md y COMMIT_MESSAGE_CONVENTION.md
cp "$FRAMEWORK_SRC/AGENTS.md" "$TARGET_DIR/AGENTS.md"
echo "[OK] AGENTS.md inyectado."

cp "$FRAMEWORK_SRC/COMMIT_MESSAGE_CONVENTION.md" "$TARGET_DIR/COMMIT_MESSAGE_CONVENTION.md"
echo "[OK] COMMIT_MESSAGE_CONVENTION.md inyectado."

# 3. Inyección de directorios
for dir in docs examples overlays skills rules; do
  if [[ -d "$FRAMEWORK_SRC/$dir" ]]; then
    mkdir -p "$TARGET_DIR/$dir"
    cp -R "$FRAMEWORK_SRC/$dir/"* "$TARGET_DIR/$dir/"
    echo "[OK] $dir/ inyectado."
  fi
done

# 4. Validación Estructural Fail-Fast (HARD BLOCKER)
echo ""
echo "Ejecutando validación de integridad estructural (Fail-Fast)..."
REQUIRED_FILES=(
  "docs/playbooks/agent-api-to-mcp-workflow.md"
  "docs/playbooks/scaffold-baseline.md"
  "docs/playbooks/security-baseline.md"
  "docs/templates/api-contract-to-mcp.md"
  "docs/templates/feature-spec.md"
  "docs/templates/tasks-checklist.md"
  "docs/templates/traceability-matrix.md"
  "docs/sdd/adoption-guide.md"
  "overlays/api-to-mcp/README.md"
  "overlays/api-to-mcp/SKILL.md"
  "overlays/mcp-security-entra-id/README.md"
  "skills/api-design/SKILL.md"
  "skills/spec-intake/SKILL.md"
  "skills/traceability/SKILL.md"
  "rules/spring-rules.md"
  "COMMIT_MESSAGE_CONVENTION.md"
  "AGENTS.md"
)

MISSING=0
for file in "${REQUIRED_FILES[@]}"; do
  if [[ ! -f "$TARGET_DIR/$file" ]]; then
    echo "  - Falta: $file"
    MISSING=$((MISSING + 1))
  fi
done

if [[ $MISSING -gt 0 ]]; then
  echo ""
  echo "[FATAL FAIL-FAST] Faltan $MISSING archivos críticos requeridos."
  exit 1
fi

echo "=================================================================="
echo " [EXITO] Framework inyectado y validado (0 faltantes)."
echo "=================================================================="
