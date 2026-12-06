# Análisis comparativo: repo de referencia MCP vs `untitled`

- Fecha: 2026-03-16
- Repo de referencia analizado: `<reference-mcp-server-repo>`
- Repo objetivo comparado: `<target-service-repo>`
- Alcance: entender la arquitectura MCP alineada a lineamientos bancarios, enfocada en el flujo **API externa -> adapter -> gateway -> use case -> tool MCP**.
- Exclusión explícita: se ignora el camino alterno `resource=local` como patrón objetivo de negocio; solo se menciona como comportamiento accesorio del repo de referencia.

---

## 1. Resumen ejecutivo

El repo de referencia **sí materializa** un patrón MCP funcional sobre el scaffold de Bancolombia. No es solo un scaffold con intenciones: incorpora módulos de infraestructura, consumo de API externa, seguridad OAuth2 con Entra ID, auditoría, CORS, resiliencia y un entry point MCP operativo.

`untitled` arrancó como una fase **docs-first / baseline**, luego recibió el bootstrap MCP del scaffold con:

```bat
gradlew.bat generateEntryPoint --type=mcp
```

y, después de eso, ya implementó un **primer vertical slice real** (`TermsAndConditions`) que valida el patrón objetivo del repositorio:

`Tool -> UseCase -> Gateway -> Adapter -> External API`

### Conclusión principal

La lectura correcta ya no es que `untitled` esté “solo en baseline MCP”.

Hoy `untitled` ya tiene implementados, para una primera slice real:

1. **Driven adapter real** (`:rest-consumer`) para consumir API externa
2. **Modelo de dominio, gateway y use case concretos** (`TermsAndConditions`, `TermsAndConditionsGateway`, `GetTermsAndConditionsUseCase`)
3. **Wiring funcional explícito** en `UseCasesConfig`
4. **Tool MCP real** (`get_terms_and_conditions`) con `@PreAuthorize`
5. **Configuración crítica y resiliencia** en `application.yaml`
6. **Pruebas por módulo y trazabilidad SDD** para el primer caso implementado

En seguridad con Entra ID, la evidencia actual también muestra que `untitled` **ya tiene una
baseline runtime equivalente en lo esencial** al repo de referencia:

- `McpSecurityConfig` con `OAuth2 Resource Server`
- `issuer-uri` y `client-id` externalizados en `application.yaml`
- extracción de roles desde `jwt.json-exp-roles`
- autorización por método con `@PreAuthorize`
- auditoría MCP capaz de extraer `clientId` desde claims JWT

Por eso, en este punto el gap principal ya no debe leerse como “falta seguridad Entra ID”, sino como
**falta hacer más visible, verificable y reusable esa baseline de seguridad en la documentación y en
los criterios de validación**.

### Estado actualizado de `untitled` después del primer slice

Además del baseline MCP generado por scaffold, `untitled` ya tiene:

- módulo `:mcp-server`
- módulo `:rest-consumer`
- dependencias MCP/WebFlux/Security/Actuator en `app-service`
- `application.yaml` con configuración `spring.ai.mcp.server.*` y `adapter.restconsumer.*`
- `McpSecurityConfig` y `CorsConfig`
- `TermsAndConditionsTool` como capacidad real que reemplaza `ExampleTool`
- `TermsAndConditions`, `TermsAndConditionsGateway` y `GetTermsAndConditionsUseCase`
- `McpAuditAspect` y circuito `getTermsAndConditions`
- pruebas de use case, adapter, tool y wiring

En cuanto a versiones, este estado debe leerse sobre `co.com.bancolombia.cleanArchitecture` `4.2.0` y con el módulo MCP usando Spring AI BOM `2.0.0-M2`, que es la combinación actualmente observada en el repositorio.

Por lo tanto, la brecha contra el repo de referencia ya no es “pasar de baseline MCP generado a flujo de negocio real”, porque esa transición **ya quedó demostrada por la primera slice**. La brecha restante es más concreta: **ampliar capacidades, endurecer gobierno/runtime y seguir cerrando placeholders fuera del camino crítico**.

---

## 2. Arquitectura observada en el repo de referencia

## 2.1 Estructura de módulos

El repo de referencia extiende el scaffold base con esta estructura Gradle:

- `:app-service`
- `:model`
- `:usecase`
- `:mcp-server`
- `:rest-consumer`

Mapeo físico:

- `applications/app-service`
- `domain/model`
- `domain/usecase`
- `infrastructure/entry-points/mcp-server`
- `infrastructure/driven-adapters/rest-consumer`

### Lectura arquitectónica

Esto confirma un patrón limpio y correcto:

- **Dominio** define modelos y gateways
- **Use case** orquesta el flujo de negocio
- **Driven adapter** implementa el gateway consumiendo una API externa
- **Entry point MCP** expone esa capacidad como Tool
- **App-service** ensambla seguridad, wiring y arranque

---

## 2.2 Flujo funcional principal

El flujo real encontrado es:

1. Un cliente llama el endpoint MCP
2. El Tool MCP `get_terms_and_conditions` recibe la solicitud
3. El Tool delega a `GetTermsAndConditionsUseCase`
4. El caso de uso delega a `TermsAndConditionsGateway`
5. El adapter `RestConsumer` implementa el gateway usando `WebClient`
6. El adapter consume una API HTTP externa
7. La respuesta vuelve al use case y luego al Tool MCP
8. Seguridad, auditoría y resiliencia envuelven el flujo

Representación resumida:

```text
Cliente MCP
  -> MCP Tool
    -> Use Case
      -> Gateway (dominio)
        -> RestConsumer (adapter)
          -> API externa
```

---

## 2.3 Dominio

### Modelo

Existe un modelo explícito:

- `TermsAndConditions`

Contiene:

- `content`
- `url`

### Puerto/gateway

Existe una interfaz de dominio:

- `TermsAndConditionsGateway`

Contrato:

- `Mono<TermsAndConditions> getTermsAndConditions()`

### Observación

Esto está alineado con Clean Architecture: el dominio no conoce `WebClient`, no conoce la URL externa, no conoce Spring Security ni anotaciones MCP.

---

## 2.4 Caso de uso

Existe un caso de uso simple y limpio:

- `GetTermsAndConditionsUseCase`

Responsabilidad:

- obtener términos y condiciones desde el gateway
- no contiene detalles de infraestructura

### Observación

El caso de uso es delgado, pero correcto. Es una buena señal: el entry point no se conecta directamente al adapter.

---

## 2.5 Driven adapter REST

Existe un adapter:

- `infrastructure/driven-adapters/rest-consumer`

### Responsabilidades observadas

- implementar `TermsAndConditionsGateway`
- usar `WebClient`
- configurar `baseUrl`, headers y timeouts desde properties
- aplicar `CircuitBreaker`
- transformar la respuesta HTTP a modelo de dominio

### Hallazgos importantes

- La URL externa está externalizada en `application.yaml`
- El timeout está externalizado
- Los headers están externalizados
- Se usa `Resilience4j` con un circuito llamado `getTermsAndConditions`

### Lectura arquitectónica

Este adapter representa el patrón correcto para “consumir API externa sin contaminar el dominio”.

---

## 2.6 Entry point MCP

Existe un entry point en:

- `infrastructure/entry-points/mcp-server`

### Implementación observada

- Tool anotado con `@McpTool`
- seguridad por método con `@PreAuthorize`
- delegación al caso de uso
- manejo reactivo con `Mono`
- logging y manejo básico de errores

### Tool encontrado

- `get_terms_and_conditions`

### Observación importante

En el patrón observado, el Tool **no implementa el negocio**; solo:

- recibe la invocación
- decide detalles de exposición
- llama al caso de uso
- adapta la salida a un formato útil para MCP

Eso es exactamente el patrón que conviene replicar.

---

## 2.7 Seguridad bancaria / transversal

En `app-service` existe una configuración importante:

### Seguridad

- `@EnableWebFluxSecurity`
- `@EnableReactiveMethodSecurity`
- OAuth2 Resource Server
- validación de JWT con issuer y client-id
- extracción de roles desde claims vía JSON path (`jwt.json-exp-roles`)
- autorización por roles en métodos MCP (`@PreAuthorize`)

### CORS

Existe `CorsConfig` con perfiles:

- `default`
- `local`
- `dev`, `qa`
- `pdn`

### Auditoría

Existe `McpAuditAspect` que audita:

- Tools
- Resources
- Prompts

Además intenta extraer `clientId` desde claims JWT (`appid`, `azp`, `aud`) y registra tiempo de ejecución y errores.

### Resiliencia

Hay configuración de `resilience4j.circuitbreaker` en `application.yaml`.

### Actuator

Se exponen al menos:

- `/actuator/health`
- `/actuator/info`

### Lectura arquitectónica

El repo de referencia no se queda en “MCP que funciona”, sino que incorpora controles transversales que son muy relevantes para una implementación bancaria.

---

## 2.8 Configuración MCP observada

En `application.yaml` aparece configuración de MCP:

- `spring.ai.mcp.server.protocol = STATELESS`
- endpoint streamable HTTP en `/mcp/stream`
- `type = ASYNC`
- `request-timeout = 30s`
- capacidades configuradas para:
  - tool = true
  - resource = true
  - prompt = true
  - completion = false

### Hallazgo de consistencia

Aquí aparece una diferencia interna del repo de referencia:

- `agent.md` dice que solo Tools están habilitados y que Resources/Prompts están deshabilitados
- pero `application.yaml` marca `resource: true` y `prompt: true`
- además, el comportamiento buscado parece ser compatibilidad de transporte más que exposición de
  valor de negocio por esas primitivas

### Conclusión sobre este punto

El repositorio de referencia sigue siendo útil como patrón arquitectónico, pero aquí conviene
distinguir dos niveles:

1. **capacidad de negocio real**
2. **capacidad MCP habilitada por compatibilidad `STATELESS`**

En `STATELESS`, mantener `resource: true` y `prompt: true` puede ser una decisión correcta para que
llamadas como `list/resources` o `list/prompts` no fallen, aun cuando el servidor todavía no tenga
una slice de negocio real detrás de esas primitivas.

Por eso, la regla correcta para `untitled` no es “deshabilitar `resource` y `prompt` si aún no
tienen negocio”, sino:

- mantenerlas habilitadas si el cliente MCP lo requiere para compatibilidad
- preferir que respondan vacío y evitar capacidades sample registrables
- documentar explícitamente que no forman parte del camino crítico de negocio

Lo que sí debe evitarse es describirlas como si fueran capacidades de negocio reales cuando aún no
lo son.

---

## 2.9 Wiring observado

`UseCasesConfig` del repo de referencia añade un `@Bean` explícito:

- `GetTermsAndConditionsUseCase(TermsAndConditionsGateway gateway)`

### Implicación

Esto sugiere que, al menos para ese flujo, el proyecto no depende solo del escaneo automático de `UseCase`, sino de wiring manual cuando el caso de uso necesita dependencias concretas.

Ese detalle importa mucho para `untitled`.

---

## 2.10 Hallazgos técnicos adicionales del repo de referencia

Se encontró además `findings_report.md` con dos alertas valiosas:

1. posible conflicto con `org.springaicommunity:mcp-server-security:0.1.2` por `ObjectMapper`
2. ausencia de `WebClient.Builder` auto-configurado en Spring Boot `4.0.3`, mitigada con inyección perezosa vía `ObjectProvider<WebClient.Builder>`

### Relevancia

Estas observaciones deben considerarse como **riesgos técnicos de implementación** si `untitled` va a evolucionar hacia el mismo stack MCP/WebFlux/Security.

---

## 2.11 Validación contra documentación oficial de Spring AI

Además del análisis del repo de referencia, se contrastó el patrón observado con documentación oficial de Spring AI consultada vía Context7.

### Confirmaciones importantes

1. **El starter `spring-ai-starter-mcp-server-webflux` sí es el camino oficial** para montar un servidor MCP reactivo con WebFlux.
2. **El protocolo `STATELESS` está soportado oficialmente** para WebFlux y está orientado a escenarios reactivos, sin manejo de sesión y con procesamiento non-blocking.
3. **Las anotaciones `@McpTool`, `@McpResource` y `@McpPrompt` son parte del modelo oficial** de Spring AI MCP.
4. **El escaneo de anotaciones MCP está soportado oficialmente** y, según la documentación actual, se habilita por defecto al usar los starters MCP.
5. **La capacidad declarada en configuración debe corresponder al comportamiento real expuesto**, porque el servidor MCP negocia y publica capabilities hacia los clientes.

### Hallazgos relevantes para este análisis

#### A. El patrón Tool -> Use Case -> Gateway -> Adapter es consistente con Spring AI

Spring AI define la forma de exponer capacidades MCP, pero no impone meter lógica de negocio dentro del Tool.

Por tanto, el patrón observado en el repo de referencia sigue siendo el más sano:

- `@McpTool` como adaptador de entrada
- use case como orquestador
- gateway como puerto de dominio
- adapter como implementación técnica para API externa

#### B. En servidores `STATELESS` hay restricciones de contexto

La documentación oficial indica que los servidores `STATELESS` **filtran métodos** que dependan de contextos bidireccionales como `McpSyncRequestContext` o `McpAsyncRequestContext`, y sí aceptan `McpTransportContext`.

Esto valida que, para `untitled`, conviene diseñar Tools/Resources/Prompts simples y compatibles con operación stateless, evitando depender de capacidades bidireccionales si el servidor se mantendrá en ese modo.

#### C. Hay una alerta importante sobre seguridad oficial

La documentación oficial consultada indica que el módulo **MCP Server Security** de Spring AI es compatible **solo con servidores basados en Spring WebMVC**.

### Implicación crítica

El repo de referencia usa **WebFlux** y resuelve seguridad con una combinación de Spring Security más una librería adicional, por lo que **esa parte no debe considerarse un patrón oficial nativo de Spring AI WebFlux**, sino una decisión de implementación específica del proyecto.

Esto refuerza dos ideas:

1. la seguridad de `untitled` debe diseñarse y validarse explícitamente
2. no conviene asumir que “usar Spring AI MCP” resuelve automáticamente la seguridad para WebFlux

#### D. Posible diferencia de propiedades según versión

La documentación oficial actual para servidores `STATELESS` menciona propiedades bajo:

- `spring.ai.mcp.server.stateless.*`

Mientras que el repo de referencia usa una configuración con:

- `spring.ai.mcp.server.streamable-http.mcp-endpoint`

en combinación con protocolo `STATELESS`.

### Implicación

Esto puede significar una de estas cosas:

1. el repo de referencia está usando una convención válida para una versión milestone específica
2. existe deuda técnica o configuración heredada
3. la documentación actual y la versión usada por el repo no están completamente alineadas

Para `untitled`, cualquier implementación futura debe validar propiedades **contra la versión exacta de Spring AI que se termine usando**, no solo contra ejemplos genéricos.

### Conclusión de contraste con Spring AI

Desde la documentación oficial, el informe original queda **reforzado** en estos puntos:

- usar WebFlux + MCP es un camino válido
- `STATELESS` tiene sentido para un servidor reactivo
- Tools/Resources/Prompts son primitives oficiales
- el patrón limpio con use cases y adapters sigue siendo el enfoque correcto

Y queda **matizado** en estos otros:

- la seguridad observada en el repo de referencia no es necesariamente el camino oficial para WebFlux
- las propiedades MCP pueden variar por versión y deben verificarse antes de automatizar skills o templates
- la consistencia entre capabilities declaradas y código expuesto no es opcional; forma parte del contrato MCP

---

## 3. Diferencias entre el repo de referencia y `untitled`

## 3.1 Vista general

| Criterio                       | Repo referencia      | `untitled`                                                                      | Gap                           |
|--------------------------------|----------------------|---------------------------------------------------------------------------------|-------------------------------|
| Módulos `infrastructure`       | Sí                   | Sí (`mcp-server`, `rest-consumer`)                                              | Cerrado para la primera slice |
| Entry point MCP                | Sí                   | Sí, con capacidad real y placeholders restantes                                 | Bajo                          |
| Driven adapter REST            | Sí                   | Sí, implementado para `TermsAndConditions`                                      | Cerrado para la primera slice |
| Modelo de dominio real         | Sí                   | Sí (`TermsAndConditions`)                                                       | Cerrado para la primera slice |
| Gateway de dominio             | Sí                   | Sí (`TermsAndConditionsGateway`)                                                | Cerrado para la primera slice |
| Use case concreto              | Sí                   | Sí (`GetTermsAndConditionsUseCase`)                                             | Cerrado para la primera slice |
| `application.yaml` MCP         | Sí                   | Sí, baseline + config del adapter y resiliencia                                 | Bajo                          |
| Seguridad OAuth2/Entra         | Sí                   | Sí, baseline generado y activo; faltaba explicitar su equivalencia y validación | Bajo / Documental             |
| `@PreAuthorize` en tools       | Sí                   | Sí, en `TermsAndConditionsTool`; el resto debe evaluarse por capacidad          | Bajo / Parcial                |
| Auditoría MCP                  | Sí                   | Sí, baseline generado y alineado con las anotaciones usadas en el código actual | Bajo                          |
| CORS por perfil                | Sí                   | Sí, baseline generado                                                           | Bajo                          |
| Resilience4j / circuit breaker | Sí                   | Sí, `getTermsAndConditions`                                                     | Cerrado para la primera slice |
| Base SDD/documental            | Parcial (`agent.md`) | Sí, más completa y ya alimentada por código real                                | Favor `untitled`              |
| Trazabilidad SDD               | Baja/implícita       | Sí, con spec, checklist y matriz actualizados                                   | Favor `untitled`              |

---

## 3.2 Diferencias por capa

### Dominio

**Referencia**
- tiene modelo concreto
- tiene gateway explícito
- tiene caso de uso concreto

**`untitled`**
- `domain/model` ya contiene `TermsAndConditions`
- `domain/model` ya expone `TermsAndConditionsGateway`
- `domain/usecase` ya contiene `GetTermsAndConditionsUseCase`

### Lectura actual

El gap de dominio que existía al momento del análisis inicial quedó **cerrado para la primera slice**.

### Infrastructure

**Referencia**
- `infrastructure/entry-points/mcp-server`
- `infrastructure/driven-adapters/rest-consumer`
- wiring y configuración asociados

**`untitled`**
- existe `infrastructure/entry-points/mcp-server`
- existe `infrastructure/driven-adapters/rest-consumer`
- el entry point ya no está compuesto solo por placeholders: `ExampleTool` fue reemplazado por `TermsAndConditionsTool`
- `HealthTool` permanece como capacidad operacional separada
- las carpetas fuente `resources/` y `prompts/` ya fueron retiradas del árbol actual después de
  extraer el aprendizaje del baseline MCP
- existe `McpAuditAspect` generado por scaffold

### Hallazgo fino del baseline generado

La desalineación potencial entre anotaciones MCP y AOP que aparecía como riesgo en una lectura
preliminar no se observa en el estado actual de `untitled` para las capacidades fuente que siguen
presentes: `TermsAndConditionsTool`, `HealthTool` y `McpAuditAspect` usan el mismo paquete de
anotaciones `org.springaicommunity.mcp.annotation.*`.

Eso no elimina el riesgo futuro si cambia la versión o la estrategia de anotaciones, pero sí permite considerar **cerrado ese gap en el estado actual del repositorio**.

### App-service

**Referencia**
- depende de `:mcp-server` y `:rest-consumer`
- tiene seguridad WebFlux/OAuth2
- tiene CORS
- tiene configuración MCP

**`untitled`**
- depende de `:model`, `:usecase`, `:mcp-server` y `:rest-consumer`
- tiene configuración MCP en `application.yaml`
- tiene `McpSecurityConfig` y `CorsConfig`
- `UseCasesConfig` ya incluye wiring explícito para `GetTermsAndConditionsUseCase`

### Lectura específica sobre Entra ID

En `untitled`, la seguridad observada ya cubre las mismas piezas esenciales que en la referencia
para el primer slice:

- `spring.security.oauth2.resourceserver.jwt.issuer-uri`
- `spring.security.oauth2.resourceserver.jwt.client-id`
- extracción de roles mediante `jwt.json-exp-roles`
- protección global del exchange y autorización fina en `TermsAndConditionsTool`

La diferencia principal frente al repo `mcp-server - Term` no es ausencia de Entra ID, sino que:

1. en `untitled` los valores siguen externalizados como placeholders (`TENANT_ID`, `CLIENT_ID`)
2. la narrativa documental todavía no dejaba suficientemente claro que esta baseline ya existe y
   debe tratarse como parte del baseline MCP bancario
3. la validación automatizada actual en `untitled` cubre extracción de roles, pero todavía no prueba
   de forma más amplia issuer/audience/method security end-to-end

---

## 3.3 Diferencias de madurez

### Lo que `untitled` ya tiene mejor

`untitled` ya tiene mejor base para trabajo guiado por agentes y además ya aterrizó esa base en una slice real:

- `AGENT.md`
- `docs/sdd/`
- templates de specs
- skills
- ADR inicial
- una spec `API -> MCP` implementada de punta a punta
- aprendizaje de proceso extraído desde código real y no solo desde lineamientos abstractos

### Lo que le falta respecto al repo de referencia

- más de una capacidad de negocio real
- autorización fina y consistente para cada capacidad futura, no solo para la primera tool real
- mayor endurecimiento de validaciones runtime alrededor de seguridad WebFlux, auditoría y compatibilidad de versiones
- consolidar criterios de cierre para futuras slices, no solo para la primera

En seguridad Entra ID, el faltante más importante ya no es de implementación base sino de *
*operacionalización y validación**:

- suministrar valores reales por ambiente para `TENANT_ID` y `CLIENT_ID`
- ampliar pruebas sobre audience / appid / autorización por método
- dejar la baseline Entra ID claramente visible en docs y specs futuras

### Conclusión de madurez

- **Referencia**: más madura en ejecución/runtime
- **`untitled`**: más madura en proceso/documentación SDD y ya con una primera validación runtime real

La combinación ideal sigue siendo quedarse con la base SDD de `untitled` y llevar nuevas slices a una implementación runtime parecida a la del repo de referencia, pero corrigiendo sus inconsistencias y usando el primer slice como patrón validado.

---

## 4. Cambios restantes en `untitled` para acercarse más al estado del repo de referencia

## 4.1 Fase 0: especificación antes de código

Esto ya quedó demostrado para la primera iniciativa real en `docs/specs/backlog/20260313-terms-and-conditions-api-to-mcp/`, que incluye al menos:

- `feature-spec.md`
- `api-contract-to-mcp.md`
- `tasks-checklist.md`
- `traceability-matrix.md`

### Aprendizaje consolidado

La regla ya no es hipotética: antes de abrir una nueva slice, la spec debe responder

- qué API se va a consumir
- qué operación concreta se expone por MCP
- si se expondrá como Tool, Resource o Prompt
- qué roles deben autorizarla
- qué datos sensibles aparecen
- qué errores deben preservarse
- qué observabilidad mínima se requiere

---

## 4.2 Fase 1: baseline MCP y estructura restante

El módulo `mcp-server` ya fue generado y `rest-consumer` también ya existe y está registrado en `settings.gradle`.

### Estado actual

- `:rest-consumer` ya fue incluido
- `projectDir` ya fue mapeado
- `app-service` ya depende del adapter

### Pendiente real

Para futuras slices, la regla pasa a ser: **si hace falta nueva estructura, generarla con scaffold antes de modelarla manualmente**.

---

## 4.3 Fase 2: modelado de dominio

Esto también quedó implementado para la primera slice.

Ya existe en `domain/model`:

- modelo(s) de negocio derivados del contrato API
- gateway(s) de dominio

Y ya existe en `domain/usecase`:

- uno o varios casos de uso concretos

### Regla clave

No modelar el dominio alrededor de “MCP”, sino alrededor del lenguaje del negocio y del contrato funcional.

---

## 4.4 Fase 3: driven adapter API

La primera versión de este paso ya quedó cerrada con `rest-consumer`, que:

- implemente el gateway del dominio
- encapsule `WebClient`
- externalice `url`, `path` y `timeout`
- aplique resiliencia
- traduzca payload externo -> modelo de dominio

### Recomendación vigente

Tomar como patrón el `rest-consumer` ya implementado en `untitled`, que a su vez fue contrastado contra el repo de referencia, no necesariamente copiar código literal.

---

## 4.5 Fase 4: aterrizar el entry point MCP generado

Este paso quedó **parcialmente cerrado**:

- `ExampleTool` ya fue reemplazado por `TermsAndConditionsTool`
- el flujo real ya delega a un use case
- el entry point ya no contiene la primera capacidad de negocio como placeholder

La tarea restante ahora es decidir qué hacer con las demás capacidades generadas por scaffold para que:

- exponga Tools/Resources/Prompts según la spec real
- delegue siempre a use cases
- mantenga el entry point delgado
- agregue manejo de errores y logs consistentes

### Recomendación importante

No asumir desde el inicio que habrá Tools, Resources y Prompts simultáneamente. Eso debe salir de la spec.

En el estado actual, `application.yaml` y el código sí exponen Tools, Resources y Prompts, pero solo una Tool responde ya a un caso de negocio real. Esa diferencia debe seguir gestionándose conscientemente.

---

## 4.6 Fase 5: seguridad y gobierno

Buena parte de esta fase ya está presente en `app-service`:

- WebFlux security
- OAuth2 Resource Server
- validación JWT
- extracción de roles
- `@PreAuthorize` en capacidades MCP sensibles
- CORS por ambiente/perfil

### Recomendación

Estas piezas ya deben considerarse parte obligatoria de cada nueva spec o ADR técnico. El gap restante no es “agregarlas”, sino **validarlas y refinarlas por slice futura**.

---

## 4.7 Fase 6: observabilidad y resiliencia

La primera slice ya dejó implementado como mínimo:

- auditoría de invocaciones MCP
- circuit breaker para consumo API
- actuator health/info
- logging con correlación útil

### Observación

La auditoría del repo de referencia sigue siendo una buena base conceptual, pero `untitled` ya tiene una implementación propia operando sobre su conjunto actual de anotaciones. El siguiente salto es robustecer validación y cobertura, no partir de cero.

---

## 4.8 Fase 7: wiring y configuración

La primera slice ya confirmó que conviene ajustar `UseCasesConfig` y/o configuración equivalente para:

- declarar beans explícitos cuando sea necesario
- conectar gateways con use cases
- evitar confiar ciegamente en el `ComponentScan`

### Hallazgo aplicado

El `UseCasesConfig` original no era suficiente por sí solo cuando apareció un gateway concreto; ese hallazgo ya se materializó y quedó resuelto con wiring explícito para `GetTermsAndConditionsUseCase`.

---

## 5. Ajustes ya incorporados a `skills`, `AGENT.md` y documentación

Durante esta iteración, las recomendaciones más importantes del análisis inicial ya fueron absorbidas por `AGENT.md`, `docs/sdd/README.md`, `docs/scaffold-baseline.md` y varias `skills`.

Esta sección debe leerse ahora como **resumen de qué aprendizaje ya migró a la base SDD**.

## 5.1 Ajustes incorporados en `AGENT.md`

Quedó explícitamente incorporado:

1. **Patrón objetivo de arquitectura**
   - API externa -> driven adapter -> gateway -> use case -> MCP Tool/Resource/Prompt

2. **Controles transversales mínimos para MCP bancario**
   - seguridad OAuth2/JWT
   - autorización por roles
   - auditoría
   - resiliencia
   - configuración por ambiente

3. **Regla de wiring**
   - cuando un use case dependa de gateways concretos, validar si requiere bean explícito en configuración

4. **Regla de consistencia documental**
   - no dejar divergencia entre capabilities declaradas, YAML y anotaciones realmente implementadas

---

## 5.2 Ajustes incorporados en `skills/api-to-mcp/SKILL.md`

Quedó incorporado o reforzado:

1. una sección de **patrón estructural objetivo**
   - primitive MCP -> use case -> gateway -> adapter

2. una sección de **controles no funcionales** por capacidad
   - auth requerida
   - roles
   - timeout
   - manejo de error
   - auditoría
   - trazabilidad

3. una regla especial para operaciones de lectura:
   - aunque una operación sea de lectura, puede exponerse como Tool por restricciones del cliente MCP o por lineamientos operativos; esto debe justificarse en la spec

4. una sección de **alineación de salida**
   - qué devuelve el Tool/Resource/Prompt al cliente MCP
   - cómo se formatea la respuesta
   - qué errores se degradan y cuáles deben propagarse

---

## 5.3 Ajustes incorporados en `skills/scaffold-generation/SKILL.md`

Quedó incorporado o reforzado:

1. generación y/o creación de módulos de infraestructura que luego deben verificarse en:
   - `settings.gradle`
   - `applications/app-service/build.gradle`
   - `application.yaml`

2. checklist post-generación más concreto:
   - confirmar dependencias MCP/WebFlux/Security
   - confirmar beans de `UseCasesConfig`
   - confirmar properties del adapter
   - confirmar CORS por perfil
   - confirmar capacidades MCP realmente implementadas

3. alertas técnicas aprendidas del repo de referencia:
   - revisar compatibilidad de librerías MCP Security
   - revisar disponibilidad de `WebClient.Builder` con Boot 4.x milestone

4. guía para no sobredeclarar capacidades MCP
   - no presentar `resource` o `prompt` como capacidades de negocio reales si siguen habilitadas
     solo por compatibilidad `STATELESS`
   - si permanecen habilitadas para atender `list/resources` o `list/prompts`, documentar
     explícitamente que la preferencia es retornar vacío y evitar samples registrables

---

## 5.4 Ajustes incorporados en `skills/traceability/SKILL.md`

Quedó incorporado o reforzado:

Agregar columnas o criterios para rastrear también:

- rol/autorización requerida
- adapter externo asociado
- configuración crítica (`yaml/properties`)
- estrategia de resiliencia
- tipo de primitive MCP realmente implementada

Esto ayudaría a capturar mejor necesidades bancarias reales.

---

## 5.5 Ajustes incorporados en `docs/sdd/README.md`

Quedó añadido o reforzado:

- una subsección llamada `Patrón de implementación MCP de referencia`
- una subsección llamada `Controles transversales mínimos`
- una subsección llamada `Consistencia entre spec, YAML y código`

---

## 5.6 Línea restante para `docs/specs/templates/api-contract-to-mcp.md`

### Recomendación vigente

Agregar columnas o secciones para:

- rol requerido
- nivel de sensibilidad del dato
- timeout esperado
- política de error/fallback
- circuito o resiliencia esperada
- tipo de salida para cliente MCP

---

## 6. Recomendación de implementación para `untitled` después del primer slice

## 6.1 Camino recomendado

### Paso 1
Crear la siguiente spec real basada en un caso API -> MCP.

### Paso 2
Modelar dominio y gateway con el mismo criterio probado en `TermsAndConditions`.

### Paso 3
Generar con scaffold la estructura adicional que haga falta en vez de crearla manualmente.

### Paso 4
Reemplazar o aislar placeholders del `mcp-server` tocados por la nueva slice.

### Paso 5
Extender seguridad, auditoría y configuración solo hasta el alcance de la nueva slice, sin dejar divergencias.

### Paso 6
Cerrar trazabilidad y pruebas por módulo.

---

## 6.2 Qué sí conviene copiar conceptualmente del repo de referencia

- separación por módulos
- gateway en dominio
- use case delgado
- adapter REST con properties y resiliencia
- entry point MCP delgado
- seguridad por roles
- auditoría reactiva

Además, el primer slice de `untitled` ya demostró que esas ideas pueden aterrizarse sin perder el enfoque SDD.

## 6.3 Qué no conviene copiar tal cual

- inconsistencias entre YAML, `agent.md` y capacidades reales
- fallback local como patrón principal
- asumir que la librería/security stack de referencia está libre de problemas
- asumir que el escaneo automático resolverá todo el wiring

---

## 7. Riesgos y validaciones a considerar

## Riesgos

1. **Compatibilidad de librerías MCP/Security** con Spring Boot `4.0.3`
2. **Diferencias entre documentación oficial de Spring AI y la versión exacta usada** (`2.0.0-M2` en este repo)
3. **Placeholders restantes de Resources/Prompts** que pueden confundir el alcance real de negocio si no se gobiernan explícitamente
4. **Lógica de negocio accidentalmente ubicada en Tools** en futuras slices
5. **Seguridad incompleta** si nuevas capacidades se dejan solo a nivel de endpoint y no por método
6. **Nuevos use cases con gateway** que queden sin wiring explícito cuando lo necesiten
7. **Asumir soporte oficial de MCP Security para WebFlux** cuando la documentación consultada sigue limitando el módulo oficial a WebMVC
8. **Cambios de anotaciones o librerías** que rompan la interceptación de auditoría hoy alineada

## Validaciones recomendadas

- prueba de arranque del contexto
- prueba de wiring de `UseCasesConfig`
- prueba del adapter REST con mock server
- prueba del Tool MCP con autorización y sin autorización
- validación de consistencia entre spec, `application.yaml` y anotaciones implementadas
- validación de propiedades MCP contra la versión exacta de Spring AI seleccionada
- validación de la estrategia de seguridad WebFlux fuera de supuestos no soportados oficialmente
- validación de que la auditoría AOP realmente intercepte Tools/Resources/Prompts anotados en el código generado

Para la primera slice, varias de estas validaciones ya existen en forma de pruebas por módulo; para las siguientes, deben repetirse como criterio de cierre, no como esfuerzo excepcional.

---

## 8. Veredicto del análisis

El repo `mcp-server - Term` sí sirve como **referencia arquitectónica válida** para lo que se quiere construir en `untitled`, especialmente en estos puntos:

- estructura Clean Architecture completa
- patrón de consumo API externa
- uso de MCP como entry point
- controles bancarios mínimos de seguridad/auditoría/resiliencia

Pero debe usarse como **referencia crítica**, no como plantilla literal, porque presenta al menos estas desviaciones:

- inconsistencia entre documentación y capacidades configuradas
- hallazgos técnicos reportados por librerías/auto-configuración
- un caso local accesorio que no debe convertirse en el patrón principal

### Recomendación final

**Aprobar el análisis como base de trabajo sí tiene sentido, pero ya actualizado por la evidencia del primer slice implementado.**

La mejor siguiente iteración ya no es “demostrar si el patrón funciona”, porque eso ya quedó probado en `untitled`. Ahora conviene:

1. usar la primera slice como patrón interno validado
2. seguir creando specs reales para nuevas capacidades
3. seguir generando e implementando módulos con criterio y cierre documental fuerte

---

## 9. Próximos pasos sugeridos si se aprueba este análisis

1. Mantener este informe sincronizado con el estado real del primer slice implementado
2. Usar `TermsAndConditions` como referencia canónica de `API -> MCP` dentro del repo
3. Definir la siguiente capacidad real y decidir si reemplaza otro placeholder o crea una nueva exposición MCP
4. Revisar si `resources` y `prompts` deben mantenerse habilitados tal como están, endurecerse o salir del camino crítico
5. Repetir el ciclo spec -> scaffold -> implementación -> pruebas -> trazabilidad para la siguiente slice

