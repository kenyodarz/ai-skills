# Principios Nucleares de Spec-Driven Development (SDD v3.0 — Elephant-Goldfish, TDD & Security Audit Edition)

El desarrollo asistido por IA requiere un cambio de paradigma: pasar del modelo artesanal de autocompletado (*Vibe Coding*) a un modelo de ingeniería disciplinada donde la **especificación formal**, la **división cognitiva Elefante / Peces Dorados Secuenciales con Relevo Autónomo** (`google/elephant-goldfish-model`), el desarrollo guiado por pruebas **TDD (`🔴 RED` -> `🟢 GREEN` -> `🔵 REFACTOR`)** y la **auditoría adversarial de seguridad** (`cloudflare/security-audit-skill`) gobiernan cada cambio.

---

## 1. Los Cuatro Problemas Crónicos de la IA en Desarrollo
1. **Saturación de Contexto y Sesgo de Confirmación:** Cuando un mismo hilo conversacional diseña, programa y revisa su propio código, acumula miles de tokens de ruido y valida sus propias suposiciones erróneas. SDD v3.0 separa al **Elefante** (quien diseña con contexto profundo y se retira tras crear `FASE-01`) de la **cadena secuencial y autónoma de Peces Dorados (`Goldfish`)** que ejecutan con **TDD** y auditan con memoria fresca.
2. **Dispersión Horizontal (*Scope Creep*) e Implementación sin Rieles:** La IA tiende a programar código especulativo y luego hacer tests que solo confirman lo que escribió. SDD v3.0 lo frena limitando cada fase constructiva a **2-4 archivos de lógica** y obligando a cada Pez Dorado a trabajar bajo **TDD estricto (`🔴 RED` -> `🟢 GREEN` -> `🔵 REFACTOR`)**.
3. **Pérdida de Continuidad entre Días o Sesiones:** Los reinicios del IDE o el cambio de día borran la memoria del chat. SDD lo soluciona con el tablero vivo (`docs/sdd/plan/ESTADO.md`) y los prompts canónicos de 7 bloques (`PROMPT-FASE-XX.md`), diseñados específicamente para que **si el desarrollador decide parar por el día de hoy, mañana pueda retomar donde lo dejó en menos de 30 segundos**.
4. **Deriva Documental (*Drift*) y Puntos Ciegos de Seguridad:** El código evoluciona y se divorcia de su diseño o introduce brechas en fronteras de confianza. SDD v3.0 cierra cada iniciativa con un **Pez Dorado Auditor (`Fase 0N`)** que certifica **Cero Drift (EGM)**, calidad de tests **TDD** y ejecuta el motor de **Cloudflare Security Audit** (`confirmed`, `needs_validation`, `rejected`).

---

## 2. El Modelo Elefante y el Relevo Autónomo de Peces Dorados con TDD

| Rol Agéntico | Memoria / Contexto | Responsabilidad Exacta en `docs/sdd/` |
| :--- | :--- | :--- |
| **🐘 El Elefante (Arquitecto — Se retira tras crear `FASE-01`)** | Contexto profundo del proyecto, `AGENTS.md`, `rules/` y entrevista con el desarrollador (con escrutinio crítico / *Stress-Testing*). | Ejecuta el Paso 0 (`sdd:brainstorm`), redacta la Especificación permanente (`specs/ESPECIFICACION-*.md` — `EL QUÉ`), diseña el `plan/PLAN_MAESTRO.md` (`EL CÓMO Y CON QUÉ`) y **SOLO crea los archivos del primer Pez (`fases/FASE-01.md` + `prompts/PROMPT-FASE-01.md`)**. A partir de ahí, **el Elefante ya no interviene más**. |
| **🐠 Peces Dorados Constructores (`FASE-01`..`FASE-0N-1` y sub-fases `FASE-XXB`)** | **Contexto Cero / Memoria Fresca** por fase. Trabajan **estrictamente en orden secuencial**, guiándose del `PLAN_MAESTRO.md`. | Leen en cascada `ESTADO.md` -> `DECISIONES_PENDIENTES.md` -> `PLAN_MAESTRO.md` -> `FASE-XX.md` -> `RESULTADO-FASE-XX-1.md`. Ejecutan sus 2-4 archivos con **TDD (`🔴 RED` -> `🟢 GREEN` -> `🔵 REFACTOR`)**. Si surge una duda bloqueante, la anotan en `DECISIONES_PENDIENTES.md` (`DP-XX`) y al resolverse crean la sub-fase **`FASE-XXB.md` + `PROMPT-FASE-XXB.md`**. Al cerrar su fase en verde, **es el propio Pez quien crea la siguiente fase (`FASE-XX+1.md` y `PROMPT-FASE-XX+1.md`)** actualizando `ESTADO.md` y `RESULTADO-FASE-XX.md`. |
| **🛡️🐠 Pez Dorado Auditor (`FASE-0N` / `sdd:audit`)** | **Contexto Cero / Solo Lectura** (el agente que audita jamás es el mismo hilo que programó). | Creado por el último Pez Constructor al terminar el código. Audita **1) Cero Drift (EGM) y Cobertura TDD real** contra `ESPECIFICACION-*.md`, **2) Pureza Arquitectónica (`rules/`)** y **3) Fronteras de Confianza (Cloudflare Security Audit)**. |

---

## 3. Las Siete Reglas de Oro

1. **Cero Código sin Especificación y Escrutinio Crítico (*No Glazing*):** El Elefante desafía supuestos contra `rules/` antes de aprobar el diseño y se retira tras entregar `FASE-01`.
2. **Precisión por TDD (`🔴 RED` -> `🟢 GREEN` -> `🔵 REFACTOR`):** Ningún Pez Constructor escribe lógica de producción sin haber escrito antes su prueba unitaria (`🔴 RED`) basada en los criterios Given/When/Then.
3. **Atomicidad Quirúrgica y Orden Secuencial:** Cada Pez Constructor abarca de 2 a 4 archivos de lógica como máximo y solo inicia cuando la fase anterior está en `🟢 COMPLETADA`.
4. **Política de No-Asunción y Sub-fases Adaptativas (`FASE-XXB`):** Si a un Pez le surge una duda en `FASE-01`, la deja registrada como `DP-XX` (`🔴 ABIERTA`) en `DECISIONES_PENDIENTES.md`; cuando el desarrollador la resuelve, el Pez crea la sub-fase **`FASE-01B.md` + `PROMPT-FASE-01B.md`** para otro Pez o para sí mismo sin alterar la numeración del `PLAN_MAESTRO.md`.
5. **Relevo Autónomo entre Peces (La Regla del Doble Artefacto — "Parar Hoy y Retomar Mañana"):** El Elefante no crea las fases `02..0N`. Es el **Pez de la Fase `XX`** quien al cerrar genera `RESULTADO-FASE-XX.md` (con sus hallazgos `H-XX`), actualiza `ESTADO.md` y crea en disco `FASE-XX+1.md` y `PROMPT-FASE-XX+1.md` listos para ejecutarse hoy o mañana en 30 segundos.
6. **Validación Adversarial del Pez Dorado Auditor:** Ninguna iniciativa se cierra sin que el Pez Dorado Auditor (`Fase 0N`) verifique `0 Drift`, cobertura TDD real y clasifique los riesgos de seguridad en `confirmed`, `needs_validation` o `rejected`.
7. **Mejora Continua y Adaptabilidad:** Los hallazgos reales (`H-XX`) descubiertos por un Pez durante el TDD se inyectan directamente en el prompt que él mismo crea para el siguiente Pez.
