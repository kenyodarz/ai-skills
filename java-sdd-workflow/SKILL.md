---
name: java-sdd-workflow
description: Metodología de Spec-Driven Development (SDD v3.0 — Elephant-Goldfish & Security Audit Edition) para Agentes de IA en microservicios Java con Spring Boot y Clean Architecture. El Elefante diseña con escrutinio crítico (Paso 0 Brainstorming, Spec QUÉ y Plan Maestro CÓMO), los Peces Dorados Constructores ejecutan fases de 2-4 archivos en orden secuencial (con continuidad para parar hoy y retomar mañana en 30s) y el Pez Dorado Auditor certifica Cero Drift (Google EGM) y Seguridad de Fronteras de Confianza (Cloudflare Security Audit).
license: MIT
compatibility: Java 21, Gradle 9, Spring Boot 4.2+, WebFlux
metadata:
  author: Jorge Mario Mina Diaz (Kenyodarz)
  version: 3.0.0
  created_at: 2026-09-29
  updated_at: 2026-11-28
  category: development
  platforms: ['macos', 'linux', 'windows']
  interactive: true
  tags: [development, sdd, spec-driven-development, elephant-goldfish, security-audit, brainstorming, governance, multi-agent, wizard, planning, java]
  maturity: stable
  complexity: intermediate
---

# Java SDD Workflow v3.0 — Elephant-Goldfish & Security Audit Edition (Bancolombia)

Esta habilidad equipa al agente de IA para desempeñarse bajo la metodología **Spec-Driven Development (SDD v3.0)** de Bancolombia para **Java (Spring Boot & Clean Architecture)**, integrando el paradigma **Elephant-Goldfish Model (`google/elephant-goldfish-model`)** en orden secuencial y el motor de auditoría adversarial **`cloudflare/security-audit-skill`**.

Todo el andamiaje del agente vive encapsulado bajo el namespace **`docs/sdd/`**, preservando la raíz de `docs/` limpia para la documentación viva del software (onboarding en `docs/README.md`, escaneo de dependencias y diagramas interactivos en `docs/diagrams/`).

SDD v3.0 resuelve las cuatro dolencias críticas del desarrollo asistido por IA:
1. **Saturación de contexto y sesgo de confirmación:** Separando al **Elefante** (quien explora y diseña con contexto profundo) de la **cadena secuencial de Peces Dorados (`Goldfish`)** que construyen y auditan con memoria fresca (`0` tokens de arrastre conversacional).
2. **Dispersión horizontal (*Scope Creep*):** Mediante el **Paso 0 (Brainstorming con Escrutinio Crítico / *Stress-Testing*)**, una estricta **Política de No-Asunción** y fases quirúrgicas de **2 a 4 archivos de lógica**.
3. **Amnesia entre sesiones o días ("Parar Hoy y Retomar Mañana"):** Cada `PROMPT-FASE-XX.md` de 7 bloques y el tablero vivo `docs/sdd/plan/ESTADO.md` están diseñados para que **si el desarrollador decide parar por el día de hoy al cerrar una fase, mañana pueda abrir una sesión limpia y retomar exactamente donde lo dejó en menos de 30 segundos**.
4. **Deriva documental (*Drift*) y brechas de seguridad:** Cerrando cada plan con un **Pez Dorado Auditor (`Fase 0N` / `sdd:audit`)** que certifica **Cero Drift (EGM)** contra la Spec y audita fronteras de confianza con **Cloudflare Security Audit** (`confirmed`, `needs_validation`, `rejected`).

---

## 🧠 Arquitectura SDD v3.0: El Elefante $\rightarrow$ Peces Constructores en Orden $\rightarrow$ Pez Dorado Auditor

El flujo SDD divide el ciclo de vida en roles cognitivos estrictamente secuenciales:

1. **🐘 El Elefante — Brainstorming Crítico (`Paso 0`), Especificación (`EL QUÉ`) y Plan Maestro (`EL CÓMO Y CON QUÉ`):**
   * **Paso 0 (`sdd:brainstorm` / Inicio del `sdd:wizard`):** Inspecciona el repositorio y lee obligatoriamente `AGENTS.md` y `rules/` (`spring-rules.md`, `ALL_ARCHITECTURE_RULES.md`). Opera bajo escrutinio crítico (**Stress-Testing & No Glazing** de Google EGM: cero adulación, lidera señalando riesgos y contra-argumentos), hace **1 sola pregunta por turno** y evalúa 2–3 enfoques técnicos aplicando *YAGNI* (*Hard-Gate*: prohibido tocar código fuente).
   * **La Especificación (`docs/sdd/specs/ESPECIFICACION-<iniciativa>.md` $\rightarrow$ `EL QUÉ`):** Define propósito funcional, reglas de negocio, *Out of Scope*, contratos inmutables (Endpoints/Eventos/DTOs) y criterios Given/When/Then. **Permanece siempre en `docs/sdd/specs/`** como memoria funcional viva.
   * **El Plan Maestro (`docs/sdd/plan/PLAN_MAESTRO.md`) $\rightarrow$ `EL CÓMO Y CON QUÉ` (y Retiro del Elefante):** Diagnóstico de componentes reales (`D-01..D-NN`), diseño por capas según `rules/` y mapa secuencial de fases (`Fase 01` a `Fase 0N`). **El Elefante SOLO crea los archivos del primer Pez (`FASE-01.md` y `PROMPT-FASE-01.md`) y se retira definitivamente.**
2. **🐠 Relevo Autónomo de Peces Dorados Constructores con TDD y Sub-fases `FASE-XXB` (`docs/sdd/fases/FASE-01..0N-1.md` — `sdd:fase`):**
   * **Orden Secuencial y Ciclo TDD Estricto (`🔴 RED` $\rightarrow$ `🟢 GREEN` $\rightarrow$ `🔵 REFACTOR`):** Los Peces Dorados trabajan **uno por uno en orden** guiándose del `PLAN_MAESTRO.md`. Para máxima precisión con contexto cero, cada Pez escribe primero el test que falla (`🔴 RED`), luego implementa la lógica mínima en sus **2 a 4 archivos** hasta pasar al 100% en verde (`🟢 GREEN`) y finalmente refactoriza contra `rules/` (`🔵 REFACTOR`).
   * **Decisiones Pendientes (`DP-XX`) y Sub-fases Adaptativas (`FASE-XXB`):** Si a un Pez le surge una duda en `FASE-01`, la deja anotada en `DECISIONES_PENDIENTES.md` (`🔴 ABIERTA`); cuando el usuario la resuelve, el Pez crea la sub-fase **`FASE-01B.md` + `PROMPT-FASE-01B.md`** para que otro Pez o él mismo la ejecute con TDD.
   * **Quién crea la siguiente Fase (Continuidad Hoy/Mañana):** Al cerrar su turno en verde (`sdd:cerrar-fase`), **es el propio Pez de la Fase `XX`** (y no el Elefante) quien registra sus hallazgos (`H-XX`) en `RESULTADO-FASE-XX.md`, actualiza `ESTADO.md` y **crea en disco `FASE-XX+1.md` y `PROMPT-FASE-XX+1.md`** listos por si el desarrollador decide parar hoy y retomar mañana en 30 segundos.
3. **🛡️🐠 El Pez Dorado Auditor (`Fase 0N` / `sdd:audit` / `sdd:drift`):**
   * Entra en orden secuencial al terminar las fases constructivas, con **contexto cero y en modo solo lectura** (el agente que audita jamás es el mismo hilo que programó).
   * Ejecuta los **3 Lentes** definidos en [`references/goldfish-auditor-and-security.md`](references/goldfish-auditor-and-security.md):
     1. **Lente 1 — Cero Deriva (*Google EGM Drift Check*):** Verifica que el código implemente al 100% los contratos y escenarios de `ESPECIFICACION-*.md`.
     2. **Lente 2 — Pureza Arquitectónica (`rules/`):** Verifica dominio puro, WebFlux sin `.block()`, Jackson 3 e inmutabilidad.
     3. **Lente 3 — Seguridad de Fronteras de Confianza (*Cloudflare Security Audit*):** Evalúa `WEB-PROTOCOL-AND-AUTH`, `DATA-ISOLATION-AND-LIFECYCLE`, `PROTOCOLS-RPC-AND-MESSAGING` y `RESOURCE-EXHAUSTION`, emitiendo veredictos `confirmed`, `needs_validation` o `rejected` en `RESULTADO-FASE-0N.md`.
4. **Cierre de Iniciativa e Higiene (`sdd:finalizar`):**
   * Con todas las fases (incluida la `Fase 0N` del Pez Dorado Auditor) en `🟢 COMPLETADA`, la Especificación (`ESPECIFICACION-*.md`) se conserva en `docs/sdd/specs/` (con estado `🟢 IMPLEMENTADA`), mientras que el andamiaje táctico transitorio (`fases/`, `prompts/`, `resultados/`) se limpia (Modo Ligero) o se archiva en `docs/sdd/historico/`.

---

## 🚨 REGLA CARDINAL: LECTURA OBLIGATORIA DE PLANTILLAS Y PROMPT CANÓNICO

> ⚠️ **MANDATO INQUEBRANTABLE:**  
> El agente **TIENE TERMINANTEMENTE PROHIBIDO** improvisar formatos libres, resúmenes telegráficos o prompts simplistas ("Modificar exclusivamente el archivo X para hacer Y").
>
> 1. **Lectura Previa Obligatoria (`view_file`):** Antes de redactar o guardar CUALQUIER archivo en `docs/sdd/` (`specs/`, `plan/`, `fases/`, `prompts/`, `resultados/`), el agente **DEBE leer la plantilla correspondiente** ubicada en `docs/sdd/templates/_PLANTILLA_*.md` (o desde la carpeta `assets/templates/` de esta skill).
> 2. **Inyección Inmediata si Faltan:** Si el repositorio de trabajo no cuenta con las plantillas en `docs/sdd/templates/`, el agente **DEBE ejecutar el script de inyección** o copiarlas antes de generar cualquier artefacto.
> 3. **Anatomía Canónica del Prompt de Fase (7 Bloques — Continuidad Hoy/Mañana):** Todo archivo `docs/sdd/prompts/PROMPT-FASE-XX.md` y todo prompt presentado al usuario en el chat DEBE estructurarse bajo los **7 bloques inquebrantables** de `_PLANTILLA_PROMPT.md`:
>    - **B-1: Rol Experto y Aislamiento Goldfish** (Stack Java Spring Boot & Clean Architecture, operando como Pez Dorado secuencial con memoria fresca).
>    - **B-2: Lecturas Obligatorias en Cascada (Retome en 30s)** (`docs/sdd/plan/ESTADO.md`, `DECISIONES_PENDIENTES.md`, `ESPECIFICACION-*.md`, `PLAN_MAESTRO.md`, `FASE-XX.md`, `rules/`).
>    - **B-3: Check de Orden Secuencial y Decisiones Bloqueantes** (Detenerse de inmediato si la fase previa no está `🟢 COMPLETADA` o si hay una `DP-XX` en `🔴 ABIERTA`).
>    - **B-4: Tareas Técnicas Detalladas (`T-01..T-NN`)** (Rutas de archivo completas, clases, interfaces, specs unitarias, o los 3 lentes de auditoría en la `Fase 0N`).
>    - **B-5: Restricciones de Arquitectura, Seguridad y Contención** (Regla de 2-4 archivos, fronteras de confianza, qué NO tocar, tipado estricto, cero `.block()`).
>    - **B-6: Comandos de Validación Local** (Build y tests reales del proyecto para validar 100% verde).
>    - **B-7: Doble Artefacto de Cierre (Stop & Resume) y Commit Semántico** (`RESULTADO-FASE-XX.md`, actualizar `ESTADO.md`, dejar nacidos en disco `FASE-XX+1.md` y `PROMPT-FASE-XX+1.md` por si el desarrollador para hoy y retoma mañana, y formato del commit).

---

## 🏛️ Directrices de Arquitectura para Java (Spring Boot & Clean Architecture)

El agente debe hacer cumplir las siguientes restricciones específicas para este stack en el Brainstorming (Paso 0), en cada Especificación, en cada Pez Constructor y en el Pez Dorado Auditor:

- **Pureza del Dominio:** `domain/model` y `domain/usecase` deben mantenerse estrictamente agnósticos a frameworks (sin anotaciones de Spring, Jackson o persistencia técnica).
- **Separación de Responsabilidades:** Los casos de uso (`usecase`) jamás realizan llamadas de red ni acceso a BD directamente; deben depender exclusivamente de puertos/interfaces del gateway.
- **Driven Adapters:** Los clientes REST (WebClient/RestClient), brokers (Reactive Commons, Kafka, RabbitMQ) y repositorios residen exclusivamente en `infrastructure/driven-adapters`.
- **Entry Points:** Controladores reactivos (WebFlux) o Tools MCP residen en `infrastructure/entry-points`.
- **Wiring & Configuración:** La inyección de dependencias y configuración de beans se realiza en `applications/app-service`.
- **Serialización Moderna:** Utilizar Jackson 3 (`tools.jackson.databind.json.JsonMapper`) en lugar del legado `ObjectMapper`.
- **Inmutabilidad y Records:** Preferir Java `record` o clases inmutables con builders para modelos y DTOs de transferencia.
- **Reactividad Estricta:** Manejo no bloqueante mediante Project Reactor (`Mono` / `Flux`). Prohibido terminantemente el uso de `.block()` en el hilo reactivo.

Para mayor detalle de estas restricciones y de la auditoría Goldfish/Cloudflare, consultar:
* [`references/architecture-rules.md`](references/architecture-rules.md)
* [`references/goldfish-auditor-and-security.md`](references/goldfish-auditor-and-security.md)

---

## 🎯 Cuándo Activar esta Skill

El agente **DEBE** activar este flujo cuando:
* El usuario consulte cómo implementar un comportamiento según las reglas del proyecto o solicite planificar una nueva funcionalidad, refactorización o cambio de arquitectura en Java (Spring Boot & Clean Architecture).
* El usuario pida ejecutar o continuar una fase de desarrollo en el repositorio (o retome el trabajo al día siguiente).
* El usuario solicite auditar deriva documental o seguridad de fronteras de confianza sobre lo implementado.
* El usuario invoque comandos como `sdd:brainstorm`, `sdd:wizard`, `sdd:plan`, `sdd:fase`, `sdd:prompt`, `sdd:cerrar-fase`, `sdd:audit`, `sdd:drift` o `sdd:finalizar`.

---

## 📦 Estructura del Framework en el Proyecto (`docs/sdd/`)

```
docs/sdd/
├── specs/                   # 🐘 EL QUÉ: Especificaciones funcionales permanentes según las reglas
├── plan/                    # 🐘🔗 EL CÓMO Y EL PUENTE: PLAN_MAESTRO.md, ESTADO.md y DECISIONES_PENDIENTES.md
├── fases/                   # 🐠 Desglose secuencial: Peces Constructores (2-4 archivos) + Fase 0N Pez Auditor
├── prompts/                 # 🐠 Prompts canónicos de 7 bloques (autosuficientes para parar hoy y retomar mañana)
├── resultados/              # 📋 Evidencia de ejecución y veredictos de auditoría (RESULTADO-FASE-XX.md)
├── templates/               # 📐 Las 8 plantillas maestras inmutables
└── historico/               # 🗄️ Planes maestros y fases anteriores archivados al cerrar ciclo
```

---

## 🛠️ Comandos y Scripts

* Inyección en Windows (PowerShell):
  ```powershell
  pwsh scripts/inject-sdd.ps1 -TargetDir "."
  ```
* Inyección en Linux / macOS:
  ```bash
  bash scripts/inject-sdd.sh "."
  ```
Ambos scripts garantizan la **inyección no-destructiva e idempotente** en `AGENTS.md` respetando cualquier contenido preexistente.
