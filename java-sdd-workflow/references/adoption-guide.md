# Guía de Adopción de SDD en Proyectos Nuevos o Existentes

Esta guía explica cómo inyectar y adoptar el marco de trabajo Spec-Driven Development (SDD) en cualquier repositorio.

---

## 1. Adopción en un Repositorio Nuevo
1. Copia la carpeta `docs/` y `skills/` en la raíz del proyecto.
2. Copia `AGENTS.md` en la raíz.
3. Copia el overlay tecnológico correspondiente (`overlays/angular`, `overlays/spring-boot`, etc.) si aplica.
4. Instruye a tu agente de IA:
   > *"Lee AGENTS.md, activa la skill sdd-workflow en Modo Wizard y entrevistame para diseñar la solución."*

---

## 2. Adopción en un Repositorio Existente (Brownfield)
1. **No sobreescribas código de negocio:** El framework vive 100% dentro de `docs/`, `skills/` y `AGENTS.md`.
2. **Si ya existen planes previos:** Muévelos a `docs/historico/plan_<nombre_anterior>/`.
3. Inicia la nueva iniciativa ejecutando el Modo Wizard para generar la Macro-Spec alineada con el código existente.
