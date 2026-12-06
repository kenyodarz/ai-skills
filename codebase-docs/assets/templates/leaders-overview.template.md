# 🧭 Vista para Líderes — Arquitectura Ejecutiva, Stack Tecnológico y ADRs

> **Audiencia:** Product Owners (POs), Líderes Técnicos y Arquitectos de Solución.  
> **Enfoque:** Visión de alto nivel de la solución, mapa tecnológico con **`stack-diagram`**, tecnologías utilizadas, integraciones externas y **Decisiones Arquitectónicas (ADRs)**.

---

## 1. Resumen Ejecutivo de la Solución

<Resume en 3–4 líneas el propósito estratégico del componente, su criticidad, su modelo de despliegue y cómo encaja dentro del ecosistema tecnológico.>

---

## 2. Mapa de Arquitectura y Stack Tecnológico (`stack-diagram`)

El siguiente diagrama muestra la topología de la solución, las tecnologías oficiales utilizadas, la infraestructura y el flujo principal de datos:

<picture>
  <source media="(prefers-color-scheme: dark)" srcset="../diagrams/stack-architecture-dark.png">
  <img src="../diagrams/stack-architecture.png" alt="Diagrama de Arquitectura y Stack Tecnológico" width="100%">
</picture>

> 🌐 **[Abrir diagrama interactivo autocontenido (`stack-architecture.html`)](../diagrams/stack-architecture.html)** *(funciona 100% offline con modo claro y oscuro)*.

---

## 3. Tecnologías Utilizadas en la Solución

| Categoría | Tecnología / Servicio | Versión | Rol en la Solución |
| :--- | :--- | :---: | :--- |
| **Lenguaje / Runtime** | <Ej. Java 21 / Node.js 22 / Python 3.12> | `x.y` | <Rol principal> |
| **Framework Principal** | <Ej. Spring Boot WebFlux / Angular 22 / FastAPI> | `x.y` | <Rol principal> |
| **Persistencia / Caché** | <Ej. PostgreSQL / DynamoDB / Redis> | `x.y` | <Qué datos almacena> |
| **Mensajería / Integración** | <Ej. Kafka / RabbitMQ / REST API> | `x.y` | <Qué eventos o APIs conecta> |
| **Infraestructura / Cloud** | <Ej. AWS EKS / Azure App Service / GCP Cloud Run> | — | <Cómo corre en producción> |
| **Observabilidad / CI-CD** | <Ej. OpenTelemetry / GitHub Actions / Azure DevOps> | — | <Cómo se monitorea y despliega> |

---

## 4. Integraciones y Dependencias del Ecosistema

| Sistema / Servicio Externo | Dirección | Protocolo | Propósito de Negocio |
| :--- | :---: | :---: | :--- |
| **<Sistema A>** | Entrada / Salida | HTTP REST / Async Event | <Qué información intercambia> |
| **<Sistema B>** | Salida | HTTP REST / SQL | <Qué información intercambia> |

---

## 5. Decisiones de Arquitectura Clave (ADRs)

Las decisiones técnicas con impacto en costo, mantenibilidad, resiliencia o compromisos (*trade-offs*) están documentadas formalmente en los **Architecture Decision Records (ADRs)**:

| ADR | Decisión | Estado | Enlace |
| :---: | :--- | :---: | :--- |
| **ADR-0001** | <Título de la decisión arquitectónica principal> | 🟢 Aceptado | [Ver ADR](../adr/index.md) |

> 📚 **[Ir al Índice Completo de ADRs](../adr/index.md)**  
> 🧑‍💻 *¿Necesitas el detalle técnico de cómo levantar la app, endpoints o diagramas de secuencia?* Consulta la sección de **[Pares Técnicos](../explanation/architecture-overview.md)**.
