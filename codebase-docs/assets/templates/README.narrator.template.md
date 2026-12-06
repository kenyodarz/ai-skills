# {{PROJECT_NAME}}

> {{ONE_SENTENCE_PUNCHY_DESCRIPTION: ¿Qué problema resuelve este componente en 2 o 3 frases contundentes?}}

[![Build Status]({{CI_BADGE_URL}})]({{CI_URL}})
[![TechDocs]({{TECHDOCS_BADGE_URL}})]({{TECHDOCS_URL}})

---

## ⚡ Quickstart (Menos de 30 Segundos)

Sigue estos pasos para clonar, configurar y ejecutar el proyecto localmente sin fricción:

### Requisitos Previos
* **{{RUNTIME_OR_LANGUAGE}}:** Versión `{{REQUIRED_VERSION}}` o superior.
* **{{PACKAGE_MANAGER_OR_TOOL}}:** `{{TOOL_VERSION}}` (ej. Docker, Gradle, pnpm).

### Puesta en Marcha Inmediata

```bash
# 1. Clonar el repositorio
git clone {{REPO_URL}}
cd {{REPO_DIRECTORY}}

# 2. Configurar variables de entorno iniciales
cp .env.example .env

# 3. Instalar dependencias
{{INSTALL_COMMAND}} # ej: npm install / ./gradlew build -x test / poetry install

# 4. Iniciar en modo desarrollo
{{START_COMMAND}}   # ej: npm run dev / ./gradlew bootRun / uvicorn main:app --reload
```

Una vez levantado, el servicio estará respondiendo en: `http://localhost:{{PORT}}` (Healthcheck: `http://localhost:{{PORT}}/health`).

---

## 📂 Estructura del Proyecto

Organización modular del código base:

```text
{{PROJECT_ROOT}}/
├── {{DIR_ENTRYPOINTS}}/       # Controladores, rutas HTTP, comandos CLI o adaptadores de entrada
├── {{DIR_DOMAIN_OR_CORE}}/     # Lógica de negocio pura, casos de uso y entidades (independiente de frameworks)
├── {{DIR_ADAPTERS_OR_INFRA}}/  # Clientes de base de datos, llamadas a servicios externos, mensajería
├── docs/                       # Documentación viva compilada con MkDocs (Diátaxis)
│   ├── tutorials/              # Tutoriales paso a paso para onboarding
│   ├── how-to/                 # Guías prácticas para tareas específicas
│   ├── reference/              # Especificación técnica de APIs y variables
│   ├── explanation/            # Explicación de arquitectura y decisiones
│   └── adr/                    # Architecture Decision Records inmutables
├── tests/                      # Suite de pruebas automatizadas (unitarias, integración, e2e)
├── mkdocs.yml                  # Configuración de MkDocs para Backstage TechDocs
└── README.md                   # Este archivo
```

---

## 🔐 Variables de Entorno

Copia el archivo `.env.example` a `.env` y configura los valores requeridos:

| Variable | Descripción | Valor por Defecto / Ejemplo | Obligatoria |
| :--- | :--- | :--- | :---: |
| `PORT` | Puerto de escucha del servidor HTTP | `8080` | No |
| `DATABASE_URL` | Cadena de conexión a la base de datos | `postgresql://user:pass@localhost:5432/db` | Sí |
| `LOG_LEVEL` | Nivel de verbosidad del logger | `INFO` | No |

---

## 🧪 Pruebas Automatizadas

```bash
# Ejecutar suite de pruebas unitarias
{{RUN_TESTS_COMMAND}} # ej: npm test / ./gradlew test / pytest

# Ejecutar pruebas con cobertura
{{RUN_COVERAGE_COMMAND}} # ej: npm run test:coverage / ./gradlew test jacocoTestReport
```

---

## 📖 Documentación Completa y MkDocs

La documentación completa del proyecto está organizada bajo el framework **Diátaxis**:

* **Tutorial de Onboarding:** Consulta [`docs/tutorials/`](docs/tutorials/).
* **Guías How-To:** Consulta [`docs/how-to/`](docs/how-to/).
* **Referencia de API:** Consulta [`docs/reference/api.md`](docs/reference/api.md).
* **Decisiones de Arquitectura (ADRs):** Consulta [`docs/adr/`](docs/adr/).

Para previsualizar localmente el sitio de MkDocs:
```bash
pip install mkdocs-material mkdocs-techdocs-core
mkdocs serve
```
Disponible en `http://127.0.0.1:8000`.
