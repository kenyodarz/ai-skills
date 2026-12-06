# Guía de Descubrimiento de Repositorios Multi-Stack

Esta guía orienta al agente de IA para explorar e inspeccionar repositorios de cualquier tecnología sin hacer suposiciones, detectando capas de arquitectura, puntos de entrada y dependencias clave.

---

## 🔍 Matriz de Inspección por Tecnología

| Stack | Archivos de Build / Manifiestos | Capas y Rutas Típicas | Caso de Uso Principal (Happy Path) |
| :--- | :--- | :--- | :--- |
| **Java (Spring Boot / Clean Architecture)** | `build.gradle`, `pom.xml`, `application.yaml` | • Entry Points: `infrastructure/entry-points/reactive-web` o `api-rest`<br>• Casos de Uso: `domain/usecase`<br>• Dominio: `domain/model`<br>• Driven Adapters: `infrastructure/driven-adapters/` | Transacción del Controller / RouterFunction ➔ UseCase ➔ Driven Adapter (R2DBC, REST, Broker). |
| **Angular Moderno** | `angular.json`, `package.json`, `tsconfig.json` | • Páginas / Features: `src/app/features/` o `src/app/pages/`<br>• Componentes UI: `src/app/shared/components/`<br>• Servicios / Estado: `src/app/core/services/` (Signals)<br>• Clientes HTTP: `src/app/core/api/` | Interacción de usuario en componente Standalone ➔ Service con Signal ➔ HttpClient ➔ Backend API. |
| **Flutter / Dart** | `pubspec.yaml`, `analysis_options.yaml` | • Presentación: `lib/presentation/` (Widgets, Pages, BLoC/Cubit)<br>• Dominio: `lib/domain/` (Use Cases, Entities, Contracts)<br>• Datos: `lib/data/` (Data Sources, Repositories, Models) | Evento en UI ➔ BLoC/Cubit State ➔ Use Case ➔ Data Source (Dio/SecureStorage) ➔ Gateway. |
| **Python (FastAPI / Clean Arch)** | `pyproject.toml`, `requirements.txt`, `main.py` | • Routers: `app/api/` o `app/routers/`<br>• Casos de Uso: `app/services/` o `app/usecases/`<br>• Entidades: `app/domain/models/`<br>• Adaptadores: `app/adapters/` o `app/infrastructure/` | Request HTTP ➔ APIRouter ➔ Service / UseCase ➔ Repository (SQLAlchemy/Asyncpg) ➔ DB. |
| **Elixir / Phoenix** | `mix.exs`, `config/config.exs` | • Web / Entry: `lib/<app>_web/controllers/` o `live/`<br>• Functional Core: `lib/<app>/core/` (Funciones puras)<br>• Capa OTP: `lib/<app>/boundary/` (GenServers, Supervisors) | Petición Web / LiveView ➔ Context Module ➔ Functional Core ➔ GenServer / Ecto Repo. |
| **Node.js / Express / NestJS** | `package.json`, `nest-cli.json` | • Controladores: `src/**/*.controller.ts`<br>• Servicios: `src/**/*.service.ts`<br>• Módulos: `src/**/*.module.ts` | Request ➔ Guard / Middleware ➔ Controller ➔ Service ➔ Repository / Prisma / TypeORM. |
| **Go** | `go.mod`, `main.go` | • Handlers: `internal/handler/` o `cmd/`<br>• Dominio / Servicios: `internal/service/` o `internal/domain/`<br>• Repositorios: `internal/repository/` | Request ➔ Chi / Gin Handler ➔ Service ➔ Repository ➔ DB driver. |

---

## 📋 Pasos para la Inspección Rigurosa

1. **Lectura de Manifiestos de Build:**
   - Identificar dependencias exactas y versiones (ej. Java 21, Spring Boot 4.x, Angular 19, Flutter 3.24, Python 3.12).
2. **Localización de Entry Points:**
   - Buscar rutas REST, GraphQL, listeners de mensajería (Kafka/RabbitMQ/Reactive Commons) o herramientas MCP.
3. **Mapeo del "Camino Crítico" (Happy Path):**
   - Rastrear el flujo de datos desde la llegada del payload, validaciones de esquema, reglas de negocio hasta la persistencia o llamada a sistemas externos.
4. **Detección de Bifurcaciones y Reglas de Negocio:**
   - Identificar condiciones donde la transacción puede fallar (validación de saldo, formato inválido, timeout de servicio externo, etc.).
5. **Comandos de Ejecución Local:**
   - Extraer comandos precisos para compilar (`gradle build`, `npm run build`, `mix compile`), correr pruebas unitarias y levantar el entorno local con variables simuladas.
