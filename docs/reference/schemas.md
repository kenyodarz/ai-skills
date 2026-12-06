# Plantillas y Delimitadores

## Convención de Delimitadores en `AGENTS.md`

Cada skill que inyecta directivas en `AGENTS.md` utiliza un par único de marcadores HTML para garantizar actualizaciones idempotentes sin sobrescribir el contexto de negocio:

```markdown
<!-- AI:SKILL:java-devops-repo-kickstart:START -->
...
<!-- AI:SKILL:java-devops-repo-kickstart:END -->

<!-- AI:SKILL:java-sdd-workflow:START -->
...
<!-- AI:SKILL:java-sdd-workflow:END -->

<!-- AI:SKILL:java-api-to-mcp:START -->
...
<!-- AI:SKILL:java-api-to-mcp:END -->
```

---

## Estructura Estándar de una Skill

```text
<nombre-skill>/
├── SKILL.md        # Frontmatter YAML + instrucciones principales para el agente
├── README.md       # Resumen rápido para humanos
├── references/     # Reglas técnicas, guías y arquitectura detallada
├── assets/         # Plantillas, configuraciones y diagramas
├── scripts/        # Automatización idempotente (.ps1 y .sh)
└── evals/          # Casos de evaluación (evals.json)
```
