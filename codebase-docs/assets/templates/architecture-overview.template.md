# 🏛️ Visión General de Arquitectura y Stack Tecnológico

> **Cuadrante Diátaxis:** Explicación (*Orientado al entendimiento conceptual de la arquitectura, topología y flujos del sistema*)

---

## 1. Propósito del Componente

<Describe en 2–3 líneas contundentes qué problema de negocio resuelve este proyecto y qué rol ocupa dentro del ecosistema.>

---

## 2. Topología de Arquitectura y Stack (`stack-diagram`)

El siguiente diagrama ilustra las tecnologías, servicios externos, infraestructura y flujo principal de datos del sistema (generado con **stack-diagram** y logos oficiales):

<picture>
  <source media="(prefers-color-scheme: dark)" srcset="../diagrams/stack-architecture-dark.png">
  <img src="../diagrams/stack-architecture.png" alt="Diagrama de Arquitectura y Stack Tecnológico" width="100%">
</picture>

> 🌐 **[Abrir diagrama interactivo autocontenido (`stack-architecture.html`)](../diagrams/stack-architecture.html)** *(funciona 100% offline con soporte claro/oscuro)*.

---

## 3. Arquitectura Interna por Capas (`Archify`)

<Explica en 1 párrafo conciso dónde vive el dominio/lógica de negocio, dónde los puntos de entrada y dónde los adaptadores de infraestructura.>

* 🏗️ **[Capas Internas Interactivas (`architecture_layers.html`)](../diagrams/architecture_layers.html)**

---

## 4. Flujos y Secuencias Interactivas (`Archify`)

| Flujo / Proceso | Tipo de Diagrama | Estado | Enlace Interactivo |
| :--- | :--- | :---: | :--- |
| **Transacción Principal** | Secuencia (`sequence`) | 🟢 Generado | [sequence_main.html](../diagrams/sequence_main.html) |
| **Flujo de Decisión y Reglas** | Workflow (`workflow`) | 🟢 Generado | [workflow_main.html](../diagrams/workflow_main.html) |
| **Flujo Secundario (ejemplo)** | Secuencia (`sequence`) | 🟡 Disponible bajo demanda | Solicitar generación con `codebase-docs` |

---

## 5. Decisiones Arquitectónicas Relacionadas (ADRs)

Consulta el registro histórico de decisiones en [Índice de ADRs](../adr/index.md).
