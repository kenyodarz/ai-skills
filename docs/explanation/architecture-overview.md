# Arquitectura Interna y Flujos

> **Audiencia:** Pares Técnicos (Desarrolladores y Arquitectos).  
> **Enfoque:** Cómo se organizan las skills internamente y cómo interactúan entre sí.

---

## Diseño Modular de la Suite

Cada skill sigue el estándar de **Progressive Disclosure**:

1. **`SKILL.md`:** Define cuándo activar la skill, reglas cardinales y el flujo operativo paso a paso.
2. **`references/`:** Documentación técnica detallada que el agente consulta solo cuando la necesita.
3. **`assets/` y `scripts/`:** Plantillas y scripts idempotentes para evitar errores manuales al inicializar repositorios.

---

## Diagramas Interactivos

* [Capas de la Suite (`architecture_layers.html`)](../diagrams/architecture_layers.html)
* [Secuencia de Adopción e Inyección (`sequence_main.html`)](../diagrams/sequence_main.html)
* [Flujo de Trabajo SDD y Documental (`workflow_main.html`)](../diagrams/workflow_main.html)
