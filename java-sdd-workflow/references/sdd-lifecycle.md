# Playbook: Ciclo de Vida Operativo SDD v3.0 (Elefante -> Relevo Autónomo de Peces con TDD y Sub-fases XXB -> Pez Dorado Auditor)

Todo el ciclo de vida de SDD opera dentro del namespace **`docs/sdd/`**, manteniendo la raíz de `docs/` dedicada a la documentación viva para humanos y Backstage.

---

## 🚨 Mandato Inquebrantable de Lectura de Plantillas

Antes de redactar o guardar CUALQUIER archivo en `docs/sdd/`, el agente **DEBE invocar la herramienta de lectura (`view_file`) sobre la plantilla correspondiente en `docs/sdd/templates/_PLANTILLA_*.md`**. Queda PROHIBIDO generar artefactos o prompts de memoria o de forma telegráfica.

---

## Flujo A: Fase del Elefante — Diseño y Semilla de la Fase 01 (Luego el Elefante se Retira)

1. **Gestión de Histórico:** Si existen planes activos anteriores completados, archivarlos en `docs/sdd/historico/` o limpiarlos según `sdd:finalizar`.
2. **Paso 0 — Brainstorming con Escrutinio Crítico (`sdd:brainstorm`):**
   - Inspeccionar el repositorio y leer `AGENTS.md` y `rules/`.
   - Aplicar **Stress-Testing y Cero Complacencia (*No Glazing / Critique First* de Google EGM)**: hacer 1 pregunta enfocada por turno, desafiar suposiciones riesgosas y contrastar 2–3 enfoques técnicos según `rules/` aplicando *YAGNI*.
3. **Macro-Spec (Hito 1 — `EL QUÉ`):** Leer `docs/sdd/templates/_PLANTILLA_SPEC.md` y redactar `docs/sdd/specs/ESPECIFICACION-<iniciativa>.md` con criterios Given/When/Then listos para TDD. Solicitar confirmación explícita.
4. **Mapa Secuencial en el Plan Maestro (Etapa 2 — `EL CÓMO Y CON QUÉ`):**
   - Proponer el mapa de fases atómicas estrictamente secuenciales (`Fase 01` -> `Fase 02` -> ... -> `Fase 0N`) de 2 a 4 archivos de lógica por fase para los **Peces Dorados Constructores (TDD)**, culminando siempre en la **`Fase 0N` (🛡️🐠 Pez Dorado Auditor)**.
5. **Plan Maestro & Tablero (Hito 2):** Leer plantillas y redactar `docs/sdd/plan/PLAN_MAESTRO.md`, `docs/sdd/plan/DECISIONES_PENDIENTES.md` y `docs/sdd/plan/ESTADO.md` (con `Fase 01` en `🟡 PENDIENTE` y `02..0N` en `⚪ NO GENERADA`).
6. **Creación Exclusiva de la Fase 01 & Retiro del Elefante (Hito 3):**
   - **El Elefante SOLO crea los archivos del primer Pez:** lee `_PLANTILLA_FASE.md` y `_PLANTILLA_PROMPT.md` y redacta `docs/sdd/fases/FASE-01-<nombre>.md` y `docs/sdd/prompts/PROMPT-FASE-01.md` (con tareas TDD `🔴 RED` -> `🟢 GREEN` -> `🔵 REFACTOR`).
   - Presenta en el chat el prompt de 7 bloques de la `FASE-01`. **A partir de este momento, el Elefante ya no se involucra más.**

---

## Flujo B: Relevo Autónomo de Peces Dorados Constructores con TDD, Sub-fases `FASE-XXB` y Retome Inter-Día

> 🐠 **Autonomía de los Peces Dorados:** Cada Pez Dorado (`01` -> `02` -> ... -> `0N-1`) se guía del `PLAN_MAESTRO.md`, ejecuta con **TDD**, registra lo que hizo o sus hallazgos (`H-XX`) en `RESULTADO-FASE-XX.md`, actualiza `ESTADO.md` y **él mismo crea la siguiente fase (`FASE-XX+1.md` o `FASE-XXB.md`) y su prompt** antes de retirarse.

1. **Lectura en Cascada (Retome Hoy o Mañana en 30 Segundos):**
   - Leer `docs/sdd/plan/ESTADO.md` -> Identificar la fase activa en turno (`🟡 PENDIENTE` o `🔵 EN_CURSO`) y confirmar que la fase previa esté `🟢 COMPLETADA`.
   - Leer `docs/sdd/plan/DECISIONES_PENDIENTES.md` -> Verificar que no haya bloqueantes `🔴 ABIERTA`.
   - Leer `docs/sdd/specs/ESPECIFICACION-*.md` y `docs/sdd/plan/PLAN_MAESTRO.md`.
   - Leer `docs/sdd/fases/FASE-XX-*.md` y el resultado previo `docs/sdd/resultados/RESULTADO-FASE-XX-1.md` (para recoger los hallazgos `H-XX` dejados por el Pez anterior).
   - Leer las reglas del stack en `rules/`.
2. **Ejecución Quirúrgica mediante Ciclo TDD (`🔴 RED` -> `🟢 GREEN` -> `🔵 REFACTOR`):**
   - **Paso `🔴 RED` (Test-First):** Escribir primero la prueba unitaria de los escenarios Given/When/Then de la fase y verificar que falla por la ausencia de la lógica.
   - **Paso `🟢 GREEN` (Implementación Mínima):** Modificar o crear exclusivamente los 2 a 4 archivos de producción autorizados hasta que el test pase al 100% en verde.
   - **Paso `🔵 REFACTOR` (Pureza `rules/`):** Refactorizar manteniendo los tests en verde y validando compilación, linters y reglas de arquitectura.
3. **Manejo de Dudas en Caliente y Sub-fases Adaptativas (`FASE-XXB`):**
   - Si durante la `FASE-01` (o cualquier fase `XX`) surge una duda bloqueante o borde no definido:
     1. El Pez **no adivina**: registra la duda como `DP-XX` (`🔴 ABIERTA`) en `docs/sdd/plan/DECISIONES_PENDIENTES.md` y actualiza `ESTADO.md`.
     2. Cuando el desarrollador resuelve la duda (`DP-XX` pasa a `🟢 RESUELTA`), **el Pez crea la sub-fase `docs/sdd/fases/FASE-01B-<nombre>.md` y `docs/sdd/prompts/PROMPT-FASE-01B.md`** (insertándola en `ESTADO.md`) para que otro Pez o él mismo la ejecute con TDD antes de pasar a la `FASE-02`.
4. **Cierre de Fase y Relevo Autónomo (El Pez actual crea la siguiente Fase):**
   - Leer `docs/sdd/templates/_PLANTILLA_RESULTADO.md` y escribir `docs/sdd/resultados/RESULTADO-FASE-XX.md` con métricas TDD reales y hallazgos (`H-01..H-NN`).
   - Actualizar `docs/sdd/plan/ESTADO.md` marcando la fase actual en `🟢 COMPLETADA`.
   - **Guiándose del `PLAN_MAESTRO.md` y de los hallazgos `H-XX` descubiertos, el propio Pez lee `_PLANTILLA_FASE.md` y `_PLANTILLA_PROMPT.md` y crea en disco `docs/sdd/fases/FASE-XX+1-*.md` (o `FASE-XXB-*.md`) y `docs/sdd/prompts/PROMPT-FASE-XX+1.md`**.
   - Presentar en el chat el prompt de 7 bloques recién creado (para continuar ahora o parar por hoy y retomar mañana en 30s) y proponer el commit semántico.

---

## Flujo C: Fase 0N — El Pez Dorado Auditor (`sdd:audit` / `sdd:drift`) y Cierre (`sdd:finalizar`)

1. **Creación y Aislamiento Adversarial:** Cuando el último Pez Constructor (`FASE-0N-1`) termina su código en verde, él mismo crea `FASE-0N-auditoria-goldfish.md` y `PROMPT-FASE-0N.md`. El **🛡️🐠 Pez Dorado Auditor** entra en turno en una sesión limpia (contexto cero, solo lectura).
2. **Ejecución de los 3 Lentes (`references/goldfish-auditor-and-security.md`):**
   - **Lente 1 (EGM Drift Check & Calidad TDD):** Compara `docs/sdd/specs/ESPECIFICACION-*.md` contra el código y los tests reales para certificar `0 Drift` y cobertura TDD auténtica.
   - **Lente 2 (Pureza Arquitectónica):** Audita el cumplimiento estricto de `rules/`.
   - **Lente 3 (Cloudflare Security Audit):** Evalúa las fronteras de confianza del stack y emite veredictos estructurados (`confirmed`, `needs_validation`, `rejected`) en `docs/sdd/resultados/RESULTADO-FASE-0N.md`.
   - *(Si el Pez Auditor encuentra un `confirmed` bloqueante o deriva, registra el hallazgo y crea la sub-fase correctiva `FASE-0NB` para que un Pez Constructor lo corrija con TDD).*
3. **Compuerta de Cierre (`sdd:finalizar`):**
   - Con `0 Drift` y `0` bloqueantes, `sdd:finalizar` marca `ESPECIFICACION-*.md` como `🟢 IMPLEMENTADA` (conservándola permanentemente en `docs/sdd/specs/`) y limpia (Modo Ligero) o archiva en `docs/sdd/historico/` (Modo Histórico) el andamiaje táctico.
