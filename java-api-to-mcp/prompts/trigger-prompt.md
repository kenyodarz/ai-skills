# Prompt Disparador Autónomo: Generación Masiva de Tools Spring AI MCP (java-api-to-mcp)

Copia y pega este prompt al interactuar con cualquier agente de IA (Antigravity, Cursor, Windsurf, Claude Code, GitHub Copilot, etc.) para inicializar el framework y toolificar APIs:

---

```markdown
Actúa como un Desarrollador Senior y Arquitecto de Integración especializado en Java 21, Spring Boot 4.2+, Spring Framework 7, Clean Architecture y el Model Context Protocol (MCP) con Spring AI 2.0.1 y Jackson 3 JsonMapper.

Necesito que implementes lo siguiente en este repositorio:

## Funcionalidad
1. Inicializa este repositorio activando la skill "java-api-to-mcp" (o inyectando la línea base localmente con su script de instalación). Valida que existan los archivos requeridos bajo la política Fail-Fast (detener el proceso si falta alguno).
2. Comprende el Playbook maestro en `docs/playbooks/agent-api-to-mcp-workflow.md` y las reglas de diseño en `rules/spring-rules.md`.
3. Procesa iterativamente el contrato JSON o YAML de la colección ubicada en: [LA_RUTA_HACIA_EL_POSTMAN_O_OPENAPI_AQUI]
4. Adicionalmente examina si hay métodos que no estén mapeados en el contrato.
5. Convierte cada uno de los métodos HTTP válidos encontrados en el contrato en una Tool MCP funcional en Spring AI (`@McpTool`), siguiendo el patrón de Clean Architecture del proyecto.

## Contexto técnico
- Stack: Java 21, Spring Boot 4.2+, Spring Framework 7, Gradle 9.7.1, Spring AI 2.0.1 (`org.springframework.ai:spring-ai-starter-mcp-server`).
- Serialización: Jackson 3 (`tools.jackson.databind.json.JsonMapper.builder().build()`) en adaptadores. Prohibido ObjectMapper legado y cero Jackson en dominio.
- Arquitectura Base: Clean Architecture (Scaffolder) Scaffolder (Plugin versión 4.6.2).
- Seguridad: Azure Entra ID (OAuth2 Resource Server) con política "Fail-Closed" (@PreAuthorize("hasRole('MCP.ROLE')")).
- Convenciones del proyecto: Seguir inquebrantablemente `docs/playbooks/agent-api-to-mcp-workflow.md` y `rules/spring-rules.md`. Recuerda la escala granular 1:1:
  1 Método HTTP descubierto = 1 Modelo de Dominio + 1 Caso de Uso + 1 Driven Adapter + 1 MCP Tool.
- Puedes usar Context7 para consultar la documentación oficial de Spring AI si es necesario.
- IMPORTANTE: MCP en este proyecto se implementa únicamente como Tools de Spring AI integradas al scaffold (@McpTool). NO se deben crear servidores MCP manuales, endpoints SSE directos ni protocolos WebFlux adicionales.

## Formato de entrega
Usa tus herramientas de terminal para ejecutar los comandos autogeneradores de Bancolombia (`./gradlew gm`, `./gradlew guc`, etc.) progresivamente. Entrega el código directamente modificando los archivos del proyecto. Al finalizar la generación masiva, entrégame un resumen con la lista de Tools expuestas y actualiza la matriz de trazabilidad en `docs/templates/api-contract-to-mcp.md`.

## Requisitos del código
1. Código Java 21 robusto, tipado y listo para producción; prohibidos los ejemplos genéricos.
2. Limpiar y eliminar obligatoriamente todas las clases "Sample" o "Placeholder" que genere el Scaffolder por defecto (`SampleTool`, `UseCaseSample`, etc.).
3. Aplicar el principio de responsabilidad única: Los Use Cases NUNCA deben tener código de cliente de red ni bloques de transporte (eso pertenece exclusivamente al Driven Adapter).
4. La política de roles y seguridad de Entra ID debe ser estrictamente "Fail-closed" (Rechazar por defecto si falta el token o claim).
5. Las URL base de las APIs deben extraerse sistemáticamente de `application.yaml` (Cero Hardcoding).
6. Las Tools MCP deben validar inputs y delegar exclusivamente en el UseCase correspondiente, sin lógica de negocio ni acceso a red.
7. Si realizas commits, sigue estrictamente las directrices de `COMMIT_MESSAGE_CONVENTION.md`.
```
