# ADR-0001 - Adoptar SDD liviano basado en repositorio

- Estado: Aceptado
- Fecha: 2026-03-13

## Contexto

El proyecto nace sobre el scaffold de Clean Architecture (Scaffolder). El objetivo inmediato no es implementar una feature aislada, sino crear una base que permita a futuras instancias construir un MCP a partir de especificaciones y contratos API.

Necesitamos una forma de trabajo que:

- sea fácil de versionar
- pueda ser consumida por agentes
- no dependa de una plataforma externa
- preserve trazabilidad entre intención, arquitectura y código generado
- aproveche las capacidades nativas del scaffold

## Decisión

Adoptamos un enfoque de **Spec-Driven Development liviano** basado en:

- `AGENT.md` como guía operativa principal
- `docs/sdd/` para el proceso y convenciones
- `docs/specs/` para specs y trazabilidad por iniciativa
- `docs/adr/` para decisiones estructurales
- `skills/` para tareas repetitivas ejecutables por agentes

La generación y evolución del sistema debe seguir este orden:

1. especificación
2. mapeo a Clean Architecture
3. decisión de generación con scaffold
4. implementación
5. validación

## Consecuencias positivas

- Menor ambigüedad para instancias futuras.
- Mejor trazabilidad de requisitos a módulos del scaffold.
- Menor riesgo de introducir estructura manual inconsistente.
- Facilita automatización progresiva de tareas repetitivas.

## Consecuencias negativas

- Requiere disciplina documental antes de codificar.
- Agrega artefactos de proceso que deben mantenerse al día.
- No reemplaza el criterio técnico al usar el scaffold ni al modelar dominio.

## Alternativas consideradas

### 1. Implementar directamente y documentar después

Descartada porque rompe la trazabilidad y hace difícil automatizar flujos futuros.

### 2. Adoptar un framework externo pesado de SDD

Descartada por sobrecosto operativo y por acoplar el proceso a herramientas externas cuando el repo ya puede almacenar los artefactos clave.

### 3. Usar solo issues o tickets externos como fuente de verdad

Descartada porque no deja el contexto mínimo junto al código ni facilita reutilización por agentes.

## Notas de implementación

Cuando exista una iniciativa concreta API -> MCP, deberá crearse una carpeta en `docs/specs/backlog/` y trazarse explícitamente hacia:

- `domain/model`
- `domain/usecase`
- `infrastructure/entry-points`
- `infrastructure/driven-adapters`

