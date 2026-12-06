# Directrices de Arquitectura: Java & Clean Architecture (Bancolombia)

Aplica a microservicios backend basados en Clean Architecture y Scaffolder Bancolombia (v4.6.2+):

- **Pureza del Dominio:** `domain/model` y `domain/usecase` deben mantenerse estrictamente agnósticos a frameworks (sin anotaciones de Spring, Jackson o persistencia técnica).
- **Separación de Responsabilidades:** Los casos de uso (`usecase`) jamás realizan llamadas de red ni acceso a BD directamente; deben depender exclusivamente de puertos/interfaces del gateway.
- **Driven Adapters:** Los clientes REST (WebClient/RestClient), brokers (Reactive Commons, Kafka, RabbitMQ) y repositorios residen exclusivamente en `infrastructure/driven-adapters`.
- **Entry Points:** Controladores reactivos (WebFlux) o Tools MCP residen en `infrastructure/entry-points`.
- **Wiring & Configuración:** La inyección de dependencias y configuración de beans se realiza en `applications/app-service`.
- **Serialización Moderna:** Utilizar Jackson 3 (`tools.jackson.databind.json.JsonMapper`) en lugar del legado `ObjectMapper`.
- **Inmutabilidad y Records:** Preferir Java `record` o clases inmutables con builders para modelos y DTOs de transferencia.
- **Reactividad Estricta:** Manejo no bloqueante mediante Project Reactor (`Mono` / `Flux`). Prohibido terminantemente el uso de `.block()` en el hilo reactivo.
