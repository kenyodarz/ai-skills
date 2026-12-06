# Cómo previsualizar este portal en local

Si quieres editar o previsualizar la documentación de `ai-skills` antes de hacer push, puedes levantar el servidor local de **Material for MkDocs**.

---

## Requisitos

- Python 3.9+

## Pasos

1. Instala `mkdocs-material`:

```bash
pip install mkdocs-material
```

2. Inicia el servidor local apuntando a `mkdocs.gh-pages.yml`:

```bash
mkdocs serve -f mkdocs.gh-pages.yml
```

3. Abre tu navegador en `http://127.0.0.1:8000` para ver los cambios en vivo con recarga automática.
