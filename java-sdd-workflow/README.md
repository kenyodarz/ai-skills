# Java SDD Workflow v3.0 (Elephant-Goldfish & Security Audit Edition)

Skill para la metodología **Spec-Driven Development (SDD v3.0)** aplicada a proyectos en **Java (Spring Boot & Clean Architecture)**, integrando el paradigma **Elephant-Goldfish (`google/elephant-goldfish-model`)** en orden secuencial y la auditoría adversarial de fronteras de confianza (**`cloudflare/security-audit-skill`**).

## 🚀 Características
- **🐘 El Elefante y 🐠 Peces Dorados en Orden Secuencial:** El Elefante diseña con contexto profundo (`Paso 0` con escrutinio crítico, `ESPECIFICACION-*.md` y `PLAN_MAESTRO.md`), mientras que los Peces Dorados Constructores ejecutan fases quirúrgicas de **2 a 4 archivos** en estricto orden secuencial con memoria fresca.
- **⏱️ Continuidad "Parar Hoy y Retomar Mañana" (Prompt de 7 Bloques):** Cada `PROMPT-FASE-XX.md` y el tablero `ESTADO.md` están diseñados para que si el desarrollador decide parar por el día de hoy, mañana pueda abrir una sesión limpia y retomar donde lo dejó en menos de 30 segundos.
- **🛡️🐠 Pez Dorado Auditor (`Fase 0N` / `sdd:audit` / `sdd:drift`):** Audita en contexto cero y solo lectura **Cero Drift (Google EGM)** contra la Spec, pureza arquitectónica (`rules/`) y **Seguridad de Fronteras de Confianza (Cloudflare Security Audit)** (`confirmed`, `needs_validation`, `rejected`).
- **Inyección No-Destructiva:** Añade directivas a `AGENTS.md` mediante bloques delimitados únicos sin alterar el contexto de negocio preexistente.

## 📦 Instalación Rápida

Para inicializar la estructura de carpetas y las 8 plantillas en un proyecto destino:

### Windows (PowerShell)
```powershell
pwsh scripts/inject-sdd.ps1 -TargetDir "."
```

### Linux / macOS (Bash)
```bash
bash scripts/inject-sdd.sh "."
```

## 📋 Protocolo de Trabajo del Agente
1. `sdd:brainstorm` / `sdd:wizard` (🐘 Elefante): Entrevista crítica contra `rules/` para generar la Especificación (`EL QUÉ`).
2. `sdd:plan` (🐘 Elefante): Desglose del Plan Maestro (`EL CÓMO Y CON QUÉ`), cadena secuencial de fases y creación de `FASE-01` + `PROMPT-FASE-01`.
3. `sdd:fase` / `sdd:cerrar-fase` (🐠 Peces Constructores en orden): Ejecución atómica de la fase actual siguiendo el prompt canónico de 7 bloques, validación 100% verde, `RESULTADO-FASE-XX.md` y creación de la siguiente fase lista para hoy o mañana.
4. `sdd:audit` / `sdd:drift` (🛡️🐠 Pez Dorado Auditor — `Fase 0N`): Certificación de Cero Drift y veredictos de seguridad de Cloudflare antes de `sdd:finalizar`.
