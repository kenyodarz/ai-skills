# Playbook: Pez Dorado Auditor — Cero Drift (EGM) y Auditoría de Seguridad (Cloudflare) para Java & Spring WebFlux

Este documento define el protocolo de ejecución del **Pez Dorado Auditor (`sdd:audit` / `sdd:drift` / Última Fase `FASE-0N` del Plan Maestro)** dentro de **SDD v3.0** para microservicios **Java 21+, Spring Boot 4.x, WebFlux y Clean Architecture**.

---

## 1. Principio Rector: Aislamiento Goldfish y Validación Adversarial

Inspirado en **`google/elephant-goldfish-model` (EGM)** y **`cloudflare/security-audit-skill`**:
1. **Aislamiento de Memoria (Contexto Cero):** El agente que audita **JAMÁS** debe arrastrar el sesgo conversacional del hilo que escribió el código. Entra como un **Pez Dorado fresco** leyendo únicamente los artefactos en disco (`docs/sdd/specs/ESPECIFICACION-*.md`, `docs/sdd/plan/PLAN_MAESTRO.md`, `rules/`) y el código fuente real.
2. **Orden Secuencial Estricto:** El Pez Dorado Auditor se ejecuta en **orden secuencial** una vez que los Peces Constructores (`FASE-01` a `FASE-0N-1`) completaron la implementación en verde (`100%` tests pasando).
3. **Cero Complacencia (*No Glazing / Critique First*):** Prohibido usar adjetivos aduladores o dar por válido un componente sin verificar su traza real en el código fuente.

---

## 2. Los 3 Lentes Secuenciales del Pez Dorado Auditor

El Pez Dorado Auditor evalúa el repositorio en **tres pasadas de solo lectura**:

### Lente 1: Verificación de Cero Deriva (*EGM Drift*) y Disciplina TDD (`🔴 RED` -> `🟢 GREEN` -> `🔵 REFACTOR`)
Cruza `docs/sdd/specs/ESPECIFICACION-<iniciativa>.md` (`EL QUÉ`), `docs/sdd/plan/PLAN_MAESTRO.md` (`EL CÓMO`) y los resultados `RESULTADO-FASE-01..0N-1.md` (incluyendo sub-fases `FASE-XXB`) contra el código fuente:
* **Missing Features:** Reglas de negocio o escenarios Given/When/Then definidos en la Especificación que no están implementados en los `UseCase` o `Handler`.
* **Incomplete Models:** `record` de dominio o DTOs de entrada/salida a los que les faltan campos, validaciones o mapeos especificados en los contratos.
* **Auditoría de Calidad TDD (JUnit 5 + `StepVerifier`):** Verificar que cada escenario Given/When/Then tenga pruebas unitarias reales con aserciones fuertes (`StepVerifier.create(...).expectNextMatches(...).verifyComplete()`), rechazando tests cosméticos o sin assertions.
* **Logic Shortcuts:** Valores quemados (*hardcoded*), mocks infiltrados en código productivo o manejo de errores omitido.

### Lente 2: Verificación de Pureza Arquitectónica (`rules/`)
Audita que ningún Pez Constructor haya degradado las reglas de Clean Architecture:
* **`domain/model` y `domain/usecase` 100% puros:** Cero imports de `org.springframework.*`, `tools.jackson.*`, `jakarta.*` o drivers de base de datos.
* **Reactividad Estricta (BlockHound):** Cero llamadas bloqueantes (`.block()`, `.blockFirst()`, `Thread.sleep()`, `CompletableFuture.get()`) dentro de flujos `Mono`/`Flux`.
* **Serialización Moderna:** Uso de Jackson 3 (`tools.jackson.databind.json.JsonMapper`) e inmutabilidad con `record`.

### Lente 3: Auditoría de Fronteras de Confianza y Seguridad (*Cloudflare Security Audit Engine*)
Basado en la metodología defensiva *source-first* de **`cloudflare/security-audit-skill`**, el Pez Dorado Auditor inspecciona las fronteras de confianza (*trust boundaries*) aplicables a microservicios Java/WebFlux:

| Clase de Ataque (Cloudflare) | Qué Auditar en Java / Spring Boot / WebFlux (Clean Architecture) |
| :--- | :--- |
| **`WEB-PROTOCOL-AND-AUTH`** | • **Bypass de Autenticación/Autorización:** Endpoints en `RouterRest` / `Handler` o Tools MCP que omitan validación de JWT / OAuth2 (Entra ID) o cabeceras de identidad.<br>• **SSRF / Path Traversal en WebClient:** Construcción de URIs en `driven-adapters` concatenando parámetros de usuario sin sanitizar o sin lista blanca de hosts. |
| **`DATA-ISOLATION-AND-LIFECYCLE`** | • **IDOR / Fuga Cross-Tenant:** Consultas en adaptadores R2DBC/DynamoDB/Redis que filtren por `id` de recurso sin cruzar contra el `customerId`/`documentNumber` del principal autenticado.<br>• **Exposición de PII o Secretos:** Logs (`log.info`, `doOnNext`) o respuestas HTTP de error (`ErrorResponse`) que impriman tokens, PAN de tarjetas, claves, payloads crudos o *stacktraces* internos. |
| **`PROTOCOLS-RPC-AND-MESSAGING`** | • **Deserialización y Consumo de Eventos:** Consumidores de Kafka / RabbitMQ (`Reactive Commons`) que procesen payloads sin validar esquema, permitan *poison pills* (reintentos infinitos sin DLQ) o confíen ciegamente en metadatos del mensaje. |
| **`RESOURCE-EXHAUSTION-AND-AVAILABILITY`** | • **Agotamiento Reactivo y Memoria:** Uso de `.collectList()` sobre `Flux` no acotados, ausencia de `.timeout()` en llamadas `WebClient` externas, o reintentos sin *backoff* que provoquen cascadas de fallos. |

---

## 3. Taxonomía de Veredictos (Estándar Cloudflare)

El Pez Dorado Auditor **NO reporta desviaciones teóricas de checklist como vulnerabilidades**. Todo hallazgo de seguridad o deriva debe clasificarse en uno de tres veredictos:

1. **`confirmed` (Confirmado — Requiere Corrección):**
   * Existe una traza completa en el código fuente desde la superficie de entrada hasta la violación real de la frontera de confianza, regla de arquitectura o contrato de la Spec.
   * **Severidad (solo para `confirmed`):** `critical`, `high`, `medium`, `low` o `informational` (basada en `probabilidad × impacto demostrado`).
   * **Acción Obligatoria (*Smallest Effective Source Fix*):** Especificar el archivo exacto, la línea y el cambio mínimo en el último punto de decisión confiable para corregirlo antes de `sdd:finalizar`.
2. **`needs_validation` (Requiere Validación Externa — Sin Severidad):**
   * Hipótesis fundada en el código cuya explotación o mitigación depende de un control externo no visible en el repositorio (ej. políticas de API Gateway, AWS WAF, configuración de Ingress o ACLs del broker).
   * **No lleva severidad**; debe documentar el hecho exacto faltante y cómo validarlo de forma segura.
3. **`rejected` (Descartado):**
   * Candidato evaluado y refutado porque una capa previa (ej. filtro de seguridad, validación de dominio o tipado inmutable) impide que se viole la frontera.

---

## 4. Salida del Pez Dorado Auditor en `docs/sdd/`

El resultado de la auditoría se escribe siempre en **`docs/sdd/resultados/RESULTADO-FASE-0N.md`** (o en `docs/sdd/plan/AUDIT_REPORT.md` cuando se invoca `sdd:audit` / `sdd:drift` de forma independiente):
* Si existen hallazgos `confirmed` de severidad `critical` o `high` o deriva funcional contra la Spec, la fase permanece abierta o se genera una fase correctiva quirúrgica antes de permitir `sdd:finalizar`.
* Si hay **0 Drift** y **0 hallazgos `confirmed` bloqueantes**, la iniciativa queda certificada para `sdd:finalizar`.
