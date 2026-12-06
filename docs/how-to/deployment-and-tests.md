# Cómo publicar en GitHub Pages y validar Skills

## 1. Publicación automática en GitHub Pages

El repositorio incluye el workflow [`.github/workflows/docs-pages.yml`](https://github.com/kenyodarz/ai-skills/blob/main/.github/workflows/docs-pages.yml) que compila `docs/` usando `mkdocs.gh-pages.yml` cada vez que se hace push a `main`.

Para activarlo por primera vez en GitHub:

1. Ve a **Settings → Pages** en el repositorio `kenyodarz/ai-skills`.
2. En **Build and deployment → Source**, selecciona **GitHub Actions**.
3. En el siguiente push a `main` (o ejecutando manualmente el workflow `Publish Docs (GitHub Pages)` desde la pestaña **Actions**), el sitio quedará publicado en:
   `https://kenyodarz.github.io/ai-skills/`

---

## 2. Validación de compilación estricta

Para comprobar localmente que no hay enlaces rotos ni errores de sintaxis en `docs/`:

```bash
mkdocs build -f mkdocs.gh-pages.yml --strict --site-dir site
```
