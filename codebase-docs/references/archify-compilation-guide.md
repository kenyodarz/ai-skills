# Guía de Compilación y Validación de Diagramas Archify

Esta guía establece el estándar para generar y compilar diagramas HTML interactivos mediante **Archify**, garantizando calidad *Showcase* (0 errores y 0 advertencias).

---

## 🛠️ Resolución Portable del CLI de Archify

Para evitar rutas quemadas que fallen en máquinas de otros desarrolladores o pipelines de integración continua, el agente debe localizar el ejecutable de Archify utilizando el siguiente orden de precedencia:

1. **Variable de Entorno `ARCHIFY_BIN`:**
   Si está configurada, usar `$ARCHIFY_BIN`.
2. **Skill Global de Archify:**
   - En Windows: `"$HOME\.gemini\config\skills\archify\bin\archify.mjs"`
   - En Linux / macOS: `"$HOME/.gemini/config/skills/archify/bin/archify.mjs"`
3. **Paquete NPM Local o Global:**
   `npx archify` o `node ./node_modules/.bin/archify`

### Comando de Detección Dinámica (PowerShell)
```powershell
$archifyPath = if ($env:ARCHIFY_BIN) { $env:ARCHIFY_BIN } else { Join-Path $HOME ".gemini\config\skills\archify\bin\archify.mjs" }
```

### Comando de Detección Dinámica (Bash)
```bash
ARCHIFY_BIN="${ARCHIFY_BIN:-$HOME/.gemini/config/skills/archify/bin/archify.mjs}"
```

---

## 📊 Los 3 Tipos de Diagramas Base

| Tipo | Schema | Entrada (.json) | Salida (.html) | Objetivo Visual |
| :--- | :--- | :--- | :--- | :--- |
| **`architecture`** | v1 | `docs/diagrams/architecture.json` | `docs/diagrams/architecture.html` | Topología de clientes, capas internas, almacenamiento y servicios externos. |
| **`sequence`** | v1 | `docs/diagrams/sequence_main.json` | `docs/diagrams/sequence_main.html` | Cronología del caso de uso principal (actores, participantes, llamadas y retornos). |
| **`workflow`** | v2 | `docs/diagrams/workflow_main.json` | `docs/diagrams/workflow_main.html` | Diagrama de flujo con compuertas de decisión, bifurcaciones de error y éxito. |

---

## ⚡ Protocolo de Compilación Canónico

Para cada diagrama, el agente debe compilar con el flag `--quality showcase` y validar la salida en formato JSON:

```bash
node "$ARCHIFY_BIN" deliver architecture docs/diagrams/architecture.json docs/diagrams/architecture.html --quality showcase --json
node "$ARCHIFY_BIN" deliver sequence docs/diagrams/sequence_main.json docs/diagrams/sequence_main.html --quality showcase --json
node "$ARCHIFY_BIN" deliver workflow docs/diagrams/workflow_main.json docs/diagrams/workflow_main.html --quality showcase --json
```

### Regla Inquebrantable de Aceptación:
* El resultado del comando DEBE mostrar:
  ```json
  "status": "pass",
  "errors": [],
  "warnings": []
  ```
* Si se reportan errores o advertencias (por ejemplo contraste insuficiente, nodos huérfanos o sintaxis de conexión inválida), el agente **DEBE corregir el archivo `.json` de especificación y recompilar** hasta lograr 100% de cumplimiento.

---

## 🎨 Paleta de Paleta de Colores Personalizada (`IA_CATALOG_COLORS`)

Para mantener coherencia visual con Backstage (`ia-catalog`) y MkDocs TechDocs, cualquier hoja de estilos, badge o diagrama complementario generado en `docs/` debe respetar estos tokens oficiales:

| Token | Hex | Uso Semántico |
| :--- | :---: | :--- |
| `primaryYellow` | `#FDDA24` | Color primario de marca y acento de navegación |
| `primaryGreen` | `#00C389` | Estado `ok` (éxito, flujos completados, validaciones aprobadas) |
| `primaryPurple` | `#9063CD` | Componentes de arquitectura, orquestación y ejemplos |
| `primaryOrange` | `#FF7F41` | Estado `warning` (advertencias, degradación controlada, reintentos) |
| `primaryPink` | `#F5B6CD` | Estado `error` (errores, compuertas bloqueantes Fail-Closed, rechazos) |
| `primaryBlue` | `#59CBE8` | Estado `info` (información contextual, contratos y consultas) |
| `textDark` | `#2c2a29` | Superficie de cabecera y texto principal corporativo |
| `textLight` | `#ffffff` | Texto claro sobre superficies oscuras |
| `textMuted` | `#b0b0b0` | Estado `secondary` (metadatos, bordes y texto auxiliar) |

