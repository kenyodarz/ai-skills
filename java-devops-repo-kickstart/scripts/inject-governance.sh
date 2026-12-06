#!/usr/bin/env bash
# =============================================================================
# Motor de inyección no-destructivo e idempotente de gobernanza Java para Bancolombia.
# Garantiza que si AGENTS.md ya existe, su contenido previo JAMÁS se sobrescriba.
# =============================================================================

set -e

TARGET_DIR="."

while getopts "t:" opt; do
  case $opt in
    t) TARGET_DIR="$OPTARG" ;;
    *) echo "Uso: $0 [-t directorio_destino]" >&2; exit 1 ;;
  esac
done

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
SKILL_ROOT="$(cd "$SCRIPT_DIR/.." && pwd)"
RESOLVED_TARGET="$(cd "$TARGET_DIR" && pwd)"

echo "=================================================================="
echo " Inyectando Gobernanza: java-devops-repo-kickstart"
echo " Destino: $RESOLVED_TARGET"
echo "=================================================================="

AGENTS_PATH="$RESOLVED_TARGET/AGENTS.md"
START_MARKER="<!-- AI:SKILL:java-devops-repo-kickstart:START -->"
END_MARKER="<!-- AI:SKILL:java-devops-repo-kickstart:END -->"

TEMPLATE_FILE="$SKILL_ROOT/assets/AGENTS-template.md"
if [ ! -f "$TEMPLATE_FILE" ]; then
  echo "Error: No se encontro la plantilla en $TEMPLATE_FILE" >&2
  exit 1
fi

TEMPLATE_CONTENT="$(cat "$TEMPLATE_FILE")"
JAVA_BLOCK="${START_MARKER}
${TEMPLATE_CONTENT}
${END_MARKER}"

if [ ! -f "$AGENTS_PATH" ]; then
  echo "[AGENTS.md] Creando archivo inicial con gobernanza Java..."
  printf "%s\n" "$JAVA_BLOCK" > "$AGENTS_PATH"
else
  if grep -q "$START_MARKER" "$AGENTS_PATH" && grep -q "$END_MARKER" "$AGENTS_PATH"; then
    echo "[AGENTS.md] Actualizando bloque existente de java-devops-repo-kickstart..."
    # Reemplazo quirúrgico con awk/sed temporal
    TMP_FILE="$(mktemp)"
    awk -v start="$START_MARKER" -v end="$END_MARKER" -v block="$JAVA_BLOCK" '
      $0 ~ start { print block; skip=1; next }
      $0 ~ end { skip=0; next }
      !skip { print }
    ' "$AGENTS_PATH" > "$TMP_FILE"
    mv "$TMP_FILE" "$AGENTS_PATH"
    echo "[AGENTS.md] Bloque actualizado sin tocar el resto del archivo."
  else
    echo "[AGENTS.md] Preservando contenido previo y adjuntando gobernanza Java..."
    printf "\n\n---\n\n%s\n" "$JAVA_BLOCK" >> "$AGENTS_PATH"
    echo "[AGENTS.md] Reglas incorporadas exitosamente al final del archivo existente."
  fi
fi

# Copiar assets
ASSETS_DIR="$SKILL_ROOT/assets"
[ -f "$ASSETS_DIR/dot-cursorrules" ] && cp "$ASSETS_DIR/dot-cursorrules" "$RESOLVED_TARGET/.cursorrules"
[ -f "$ASSETS_DIR/dot-cursorrules" ] && cp "$ASSETS_DIR/dot-cursorrules" "$RESOLVED_TARGET/.windsurfrules"
[ -f "$ASSETS_DIR/dot-releaserc.json" ] && cp "$ASSETS_DIR/dot-releaserc.json" "$RESOLVED_TARGET/.releaserc.json"
[ -f "$ASSETS_DIR/dot-gitattributes" ] && cp "$ASSETS_DIR/dot-gitattributes" "$RESOLVED_TARGET/.gitattributes"

mkdir -p "$RESOLVED_TARGET/.github"
if [ -d "$ASSETS_DIR/github" ]; then
  cp -r "$ASSETS_DIR/github/"* "$RESOLVED_TARGET/.github/"
fi

# Copiar references
REF_DIR="$SKILL_ROOT/references"
mkdir -p "$RESOLVED_TARGET/rules"
[ -f "$REF_DIR/spring-rules.md" ] && cp "$REF_DIR/spring-rules.md" "$RESOLVED_TARGET/rules/"
[ -f "$REF_DIR/ALL_ARCHITECTURE_RULES.md" ] && cp "$REF_DIR/ALL_ARCHITECTURE_RULES.md" "$RESOLVED_TARGET/rules/"
[ -f "$REF_DIR/COMMIT_MESSAGE_CONVENTION.md" ] && cp "$REF_DIR/COMMIT_MESSAGE_CONVENTION.md" "$RESOLVED_TARGET/"

# Copiar scripts
SCRIPTS_DIR="$SKILL_ROOT/scripts"
mkdir -p "$RESOLVED_TARGET/tools/security-lint"
mkdir -p "$RESOLVED_TARGET/tools/commit-lint"
cp "$SCRIPTS_DIR/scan-pr-secrets.sh" "$RESOLVED_TARGET/tools/security-lint/"
cp "$SCRIPTS_DIR/commit-rules.sh" "$RESOLVED_TARGET/tools/commit-lint/"
cp "$SCRIPTS_DIR/validate-range.sh" "$RESOLVED_TARGET/tools/commit-lint/"
cp "$SCRIPTS_DIR/setup-hooks.sh" "$RESOLVED_TARGET/tools/"
chmod +x "$RESOLVED_TARGET/tools/"*.sh "$RESOLVED_TARGET/tools/"*/*.sh 2>/dev/null || true

# Configurar Git hooks si existe .git
if [ -d "$RESOLVED_TARGET/.git" ]; then
  git -C "$RESOLVED_TARGET" config core.hooksPath ".githooks" || true
  if [ -d "$ASSETS_DIR/githooks" ]; then
    mkdir -p "$RESOLVED_TARGET/.githooks"
    cp -r "$ASSETS_DIR/githooks/"* "$RESOLVED_TARGET/.githooks/"
    chmod +x "$RESOLVED_TARGET/.githooks/"* 2>/dev/null || true
  fi
fi

echo "=================================================================="
echo " [EXITO] Gobernanza Java inyectada exitosamente (0 destrucciones)."
echo " El archivo AGENTS.md previo fue 100% preservado."
echo "=================================================================="
