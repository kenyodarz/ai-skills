# Guía Operativa de `stack-diagram` (Arquitectura, Topología y Stack con Logos Oficiales)

Esta guía adapta el motor de [`caru-ini/stack-diagram`](https://github.com/caru-ini/stack-diagram) para generar diagramas de arquitectura estilo ingeniería dentro de la skill unificada **`codebase-docs`**.

> ⚠️ **POLÍTICA DE SEGURIDAD (OBLIGATORIA):**
> El módulo de subida a galería pública (`share.py` / `stacks.caru.moe`) ha sido **eliminado deliberadamente**. Prohibido publicar o compartir diagramas de sistemas internos fuera del repositorio del proyecto.

---

## 1. Requisitos

* **Python 3.9+** (librería estándar únicamente para `fetch_icons.py` y `build.py`).
* **Acceso a red** al momento de descargar logos oficiales (svgl, devicon, gilbarbara/logos, AWS, GCP, Azure, Kubernetes, CNCF, Databricks). Una vez compilado, el HTML resultante es **100% autocontenido y funciona offline**.
* **Playwright + Chromium (Opcional, solo para exportar PNG Light/Dark):**
  ```bash
  pip install playwright && python3 -m playwright install --with-deps chromium
  ```

---

## 2. Flujo de Generación en 5 Pasos

### Paso 1 — Definir Nodos, Grupos y Aristas
* **Nodos:** Cada tecnología o servicio del proyecto = 1 nodo (`nombre` + rol corto en minúsculas, ej. `webflux api`, `postgres db`, `event broker`).
* **Grupos:** Cajas alrededor de servicios que comparten runtime, nube o repositorio (máximo 1 nivel de anidamiento).
* **Tipos de Aristas:**
  * Sólida acentuada (`accent`): flujo principal de petición/datos.
  * Sólida neutra: conexiones internas secundarias.
  * Discontinua neutra: relaciones de CI/CD, despliegue o herramientas de desarrollo.

### Paso 2 — Descargar Logos Oficiales (`fetch_icons.py`)
Usa un directorio temporal (fuera de `docs/`) para no ensuciar el repositorio:
```bash
python3 <SKILL_DIR>/scripts/stack-diagram/fetch_icons.py <tmp-icons-dir> \
  java springboot postgresql kafka \
  "aws:aws/AWS-Cloud-logo" "eks:aws/eks" "rds:aws/rds"
```
**Formatos soportados:**
* `name` o `name:slug` (busca en orden: `svgl` -> `devicon` -> `gilbarbara/logos`).
* `name:aws/<Name>`, `name:gcp/<Product>`, `name:azure/<Name>`, `name:k8s/<Resource>`, `name:cncf/<Project>`, `name:databricks/<Product>`.
* `name=URL` (URL directa de logo oficial).
* Íconos genéricos offline incluidos en `<SKILL_DIR>/assets/stack-diagram/generic/`: `user.svg`, `browser.svg`, `device.svg`, `internet.svg`, `server.svg`.

### Paso 3 — Planear Coordenadas y Redactar el Borrador HTML
* Consulta [`stack-diagram-geometry.md`](stack-diagram-geometry.md) para las reglas exactas de cuadrícula, márgenes, enrutamiento ortogonal y prevención de cruces de flechas sobre texto.
* Parte siempre de `<SKILL_DIR>/assets/stack-diagram/template.html` usando los tokens `%%FONT_DISPLAY%%`, `%%FONT_JBM%%` y `%%ICON_<name>%%`.

### Paso 4 — Compilar el HTML Autocontenido (`build.py`)
```bash
python3 <SKILL_DIR>/scripts/stack-diagram/build.py \
  <tmp-draft.html> \
  <tmp-icons-dir> \
  docs/diagrams/stack-architecture.html \
  --fonts <SKILL_DIR>/assets/stack-diagram/fonts
```
`build.py` incrusta las fuentes (`Geist.woff2`, `JetBrainsMono.woff2`) y todos los logos en Base64. Falla explícitamente si queda algún token `%%...%%` sin resolver.

### Paso 5 — Exportar PNGs Light & Dark (`render_png.py`) e Incrustar en Diátaxis
Si Playwright está disponible en el entorno:
```bash
python3 <SKILL_DIR>/scripts/stack-diagram/render_png.py \
  docs/diagrams/stack-architecture.html \
  docs/diagrams/stack-architecture.png \
  --scale 2
```
Esto genera automáticamente `docs/diagrams/stack-architecture.png` (modo claro) y `docs/diagrams/stack-architecture-dark.png` (modo oscuro).

Incrústalos en `docs/explanation/architecture-overview.md` con soporte nativo claro/oscuro:
```html
<picture>
  <source media="(prefers-color-scheme: dark)" srcset="../diagrams/stack-architecture-dark.png">
  <img src="../diagrams/stack-architecture.png" alt="Diagrama de Arquitectura y Stack Tecnológico" width="100%">
</picture>
```
*(Si Playwright no está disponible, omite el bloque `<picture>` y enlaza directamente `../diagrams/stack-architecture.html`).*
