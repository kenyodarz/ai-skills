#!/usr/bin/env bash
# Motor de inyección no-destructivo e idempotente de SDD para Java SDD Workflow (Bash)
set -euo pipefail

TARGET_DIR="${1:-.}"
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
SKILL_ROOT="$(cd "$SCRIPT_DIR/.." && pwd)"
RESOLVED_TARGET="$(cd "$TARGET_DIR" && pwd)"

echo "=================================================================="
echo " Inyectando SDD Framework: java-sdd-workflow"
echo " Destino: $RESOLVED_TARGET"
echo "=================================================================="

AGENTS_FILE="$RESOLVED_TARGET/AGENTS.md"
START_MARKER="<!-- AI:SKILL:java-sdd-workflow:START -->"
END_MARKER="<!-- AI:SKILL:java-sdd-workflow:END -->"

BLOCK_CONTENT=$(cat << 'EOF'
<!-- AI:SKILL:java-sdd-workflow:START -->
## 📋 Metodología SDD (Spec-Driven Development) - Java (Spring Boot & Clean Architecture)

> **Skill Activa:** `java-sdd-workflow` (v3.0.0 — Elephant-Goldfish & Security Audit Edition)  
> **Directorio de Trabajo:** `docs/sdd/`  
> **Comandos Rápidos:** `sdd:brainstorm`, `sdd:wizard`, `sdd:plan`, `sdd:fase`, `sdd:prompt`, `sdd:cerrar-fase`, `sdd:audit`, `sdd:drift`, `sdd:finalizar`

### 1. Flujo Estructural SDD v3.0 (Elefante -> Peces Constructores en Orden -> Pez Dorado Auditor)
* **🐘 El Elefante — Paso 0 (Brainstorming Crítico), Especificación (`EL QUÉ`), Plan Maestro (`EL CÓMO`) y Retiro tras `FASE-01`:** Antes de escribir código, inspeccionar el repositorio, leer `rules/` (`spring-rules.md`, `ALL_ARCHITECTURE_RULES.md`), aplicar *Stress-Testing / No Glazing* (Google EGM), hacer **1 sola pregunta por turno** y contrastar 2–3 enfoques técnicos. El Elefante genera `ESPECIFICACION-*.md` (permanente), `PLAN_MAESTRO.md`, `ESTADO.md`, `DECISIONES_PENDIENTES.md` y **SOLO crea `FASE-01.md` + `PROMPT-FASE-01.md`**; luego se retira y ya no interviene más.
* **🐠 Relevo Autónomo de Peces Dorados Constructores con TDD y Sub-fases `FASE-XXB` (`docs/sdd/fases/FASE-01..0N-1.md`):** Trabajan **estrictamente en orden secuencial** guiándose del `PLAN_MAESTRO.md` en lotes de **2 a 4 archivos** mediante **TDD (`🔴 RED` -> `🟢 GREEN` -> `🔵 REFACTOR`)**. Si surge una duda, la anotan en `DECISIONES_PENDIENTES.md` (`DP-XX`) y al resolverse crean la sub-fase **`FASE-XXB.md` + `PROMPT-FASE-XXB.md`**. Al cerrar su fase en verde, **es el propio Pez saliente quien registra hallazgos en `RESULTADO-FASE-XX.md`, actualiza `ESTADO.md` y crea la siguiente fase (`FASE-XX+1.md` y `PROMPT-FASE-XX+1.md`)**.
* **⏱️ Continuidad "Parar Hoy y Retomar Mañana" (Prompt Canónico de 7 Bloques):** Cada `PROMPT-FASE-XX.md` (bajo los 7 bloques de `_PLANTILLA_PROMPT.md`) y el tablero `docs/sdd/plan/ESTADO.md` están diseñados para que si el desarrollador decide parar por el día de hoy al cerrar una fase, mañana pueda abrir una sesión limpia y retomar donde lo dejó en menos de 30 segundos.
* **🛡️🐠 El Pez Dorado Auditor (`Fase 0N` / `sdd:audit` / `sdd:drift`):** Al concluir las fases constructivas, un Pez Dorado en contexto cero y solo lectura audita **1) Cero Drift (EGM)** contra `ESPECIFICACION-*.md`, **2) Pureza Arquitectónica (`rules/`)** y **3) Fronteras de Confianza (Cloudflare Security Audit)** emitiendo veredictos `confirmed`, `needs_validation` o `rejected` en `RESULTADO-FASE-0N.md`.
* **Higiene de Cierre (`sdd:finalizar`):** Al completar todas las fases (`🟢 COMPLETADA`), conservar la Especificación en `docs/sdd/specs/` y limpiar o archivar en `docs/sdd/historico/` las fases, prompts y resultados transitorios.

### 2. Reglas de Arquitectura (Java (Spring Boot & Clean Architecture))
* **Dominio Puro:** `domain/model` y `domain/usecase` sin dependencias técnicas ni anotaciones de frameworks (cero Jackson, Spring o persistencia en el dominio).
* **Reactividad:** Spring WebFlux sin bloqueos (`Mono`/`Flux`), cero `.block()`.
* **Serialización:** Jackson 3 (`JsonMapper`) en lugar de `ObjectMapper`.
* **Inmutabilidad:** Java `record` para modelos y DTOs.
<!-- AI:SKILL:java-sdd-workflow:END -->
EOF
)

if [ ! -f "$AGENTS_FILE" ]; then
    cat << EOF > "$AGENTS_FILE"
# AGENTS.md - Directivas de Proyecto

Este archivo contiene el contexto del repositorio y las instrucciones maestras para agentes de IA (Cursor, Claude Code, Antigravity, Copilot).

$BLOCK_CONTENT
EOF
    echo "[OK] AGENTS.md creado exitosamente con bloque de java-sdd-workflow."
else
    if grep -qF "$START_MARKER" "$AGENTS_FILE" && grep -qF "$END_MARKER" "$AGENTS_FILE"; then
        awk -v start="$START_MARKER" -v end="$END_MARKER" -v block="$BLOCK_CONTENT" '
            $0 ~ start { print block; skip=1; next }
            $0 ~ end { skip=0; next }
            !skip { print }
        ' "$AGENTS_FILE" > "$AGENTS_FILE.tmp" && mv "$AGENTS_FILE.tmp" "$AGENTS_FILE"
        echo "[OK] Bloque de java-sdd-workflow actualizado en AGENTS.md (contenido previo intacto)."
    else
        echo "" >> "$AGENTS_FILE"
        echo "$BLOCK_CONTENT" >> "$AGENTS_FILE"
        echo "[OK] Bloque de java-sdd-workflow anexado al final de AGENTS.md (contenido previo intacto)."
    fi
fi

# 2. CREACIÓN DE ESTRUCTURA docs/sdd/
mkdir -p "$RESOLVED_TARGET/docs/sdd/"{specs,plan,fases,prompts,resultados,templates,historico}
echo "[OK] Estructura docs/sdd/ asegurada."

# 3. COPIAR PLANTILLAS
if [ -d "$SKILL_ROOT/assets/templates" ]; then
    cp -r "$SKILL_ROOT/assets/templates/"* "$RESOLVED_TARGET/docs/sdd/templates/"
    echo "[OK] 8 Plantillas maestras inyectadas en docs/sdd/templates/."
fi

echo "=================================================================="
echo " Inyección de java-sdd-workflow completada con éxito."
echo "=================================================================="
