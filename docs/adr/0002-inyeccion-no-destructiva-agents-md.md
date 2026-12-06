# ADR-0002: Inyección no destructiva por delimitadores en `AGENTS.md`

- **Estado:** Aceptada
- **Fecha:** 2026-12-06

## Contexto

Muchos repositorios existentes ya cuentan con un archivo `AGENTS.md` donde los equipos documentan su contexto de negocio, dominios y acuerdos locales. Sobrescribir ese archivo destruiría conocimiento crítico del proyecto.

## Decisión

Todos los scripts de inyección (`inject-governance.*`, `inject-sdd.*`, `inject-mcp.*`) operan de forma **idempotente y no destructiva** mediante marcadores HTML:

```markdown
<!-- AI:SKILL:<skill-name>:START -->
... bloque gestionado por la skill ...
<!-- AI:SKILL:<skill-name>:END -->
```

- Si los delimitadores existen, se actualiza únicamente el bloque interno.
- Si no existen, el bloque se anexa al final preservando intacto el contenido previo.

## Consecuencias

- Múltiples skills pueden convivir dentro del mismo `AGENTS.md` sin colisiones.
- Re-ejecutar los scripts de actualización es seguro y repetible.
