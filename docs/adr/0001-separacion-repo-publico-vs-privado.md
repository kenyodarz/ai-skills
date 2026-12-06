# ADR-0001: Separación de repositorio público y privado

- **Estado:** Aceptada
- **Fecha:** 2026-12-06

## Contexto

Las skills nacieron con reglas y plantillas reutilizables de alto valor para la comunidad (documentación Diátaxis, SDD v3.0, gobernanza Java, conversión API-to-MCP), pero mezcladas con metadatos y políticas internas de un entorno corporativo.

## Decisión

Mantener dos repositorios independientes con historiales Git separados:

1. **Repositorio público (`kenyodarz/ai-skills`):** Licencia MIT, historial limpio desde cero, libre de metadatos corporativos (`catalog-info.yaml`, wikis internos, tokens/URLs privadas), conservando únicamente referencias a herramientas open source como el **Clean Architecture Scaffolder** (`co.com.bancolombia.cleanArchitecture`).
2. **Repositorio privado:** Conserva las personalizaciones y reglas internas de la organización.

## Consecuencias

- La comunidad puede adoptar, auditar y contribuir a las skills sin fricción ni exposición de información sensible.
- Los cambios genéricos se evolucionan en `ai-skills` y pueden sincronizarse selectivamente hacia entornos privados.
