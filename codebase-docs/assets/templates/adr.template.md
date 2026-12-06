# ADR-{{NUMBER}}: {{TITLE_IN_IMPERATIVE}}

* **Fecha:** {{YYYY-MM-DD}}
* **Estado:** {{ESTADO: Propuesto | Aceptado | Rechazado | Obsoleto | Supersedido por ADR-XXXX}}
* **Autor(es):** {{AUTHORS}}
* **Aprobadores:** {{APPROVERS}}

---

## 1. Contexto y Planteamiento del Problema

{{Explica qué problema de negocio o técnico motivó esta decisión. Describe las fuerzas en conflicto, limitaciones del entorno, acuerdos de nivel de servicio (SLAs) o dependencias de terceros. Evita justificaciones vagas.}}

> **Ejemplo de contexto:** La pasarela de pagos externa sufre timeouts esporádicos en respuestas HTTP pero procesa el débito internamente. Los reintentos síncronos automáticos están duplicando transacciones a los clientes.

---

## 2. Opciones Evaluadas

| Opción | Ventajas | Desventajas |
| :--- | :--- | :--- |
| **Opción A:** {{Nombre}} | {{Ventajas}} | {{Desventajas}} |
| **Opción B:** {{Nombre}} | {{Ventajas}} | {{Desventajas}} |
| **Opción C:** {{Nombre}} | {{Ventajas}} | {{Desventajas}} |

---

## 3. Decisión Adoptada

**Vamos a** {{explicar claramente el camino elegido en tiempo presente/futuro imperativo}}.

### Racional / Justificación:
{{Explica por qué esta opción es la más adecuada frente a las alternativas evaluadas.}}

---

## 4. Consecuencias y Compromisos

### Positivas (Lo que ganamos):
* {{Beneficio 1: ej. Eliminación garantizada de cobros duplicados.}}
* {{Beneficio 2: ej. Reducción de carga en el backend durante picos de latencia.}}

### Negativas / Riesgos Aceptados (Lo que asumimos):
* {{Desventaja 1: ej. La conciliación de estado ahora toma hasta 5 minutos por ser asíncrona.}}
* {{Desventaja 2: ej. Requiere mantener un nuevo worker programado en Kubernetes.}}

---

## 5. Referencias y Enlaces Relacionados

* Enlace a Issue / PR: {{PR_OR_ISSUE_URL}}
* Documentación o RFC externa: {{EXTERNAL_DOCS_URL}}
