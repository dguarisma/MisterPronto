# Sitio web Mr. Pronto, S.A.

Sitio de una sola página, sin instalaciones ni programas especiales: solo HTML, CSS y JavaScript.
Funciona en celular, tablet y computadora.

## Estructura

```
index.html              ← todo el contenido (textos, productos, preguntas)
assets/css/styles.css   ← colores y diseño
assets/js/main.js       ← número de WhatsApp, calculadora y formulario
assets/img/             ← logo, íconos e ilustraciones
robots.txt, sitemap.xml, site.webmanifest  ← SEO
```

## Antes de publicar (OBLIGATORIO)

Use "Buscar y reemplazar en todos los archivos" de su editor (por ejemplo VS Code: Cmd+Shift+H):

| Buscar | Reemplazar por | Dónde |
|---|---|---|
| `50760000000` | número real de WhatsApp (507 + número, solo dígitos) | `main.js`, `index.html` |
| `6000-0000` | teléfono real (formato visible) | `index.html` |
| `https://www.mrpronto.com.pa` | dominio real | `index.html`, `robots.txt`, `sitemap.xml` |

También revise el **horario** en `index.html` (busque `EDITAR: horario`) y en el bloque `openingHoursSpecification`.

## Tareas comunes

- **Agregar un equipo:** en `index.html`, copie un bloque `<article class="card reveal">…</article>` de la sección `#equipos` y cambie imagen, título, texto y `data-product`.
- **Agregar un material:** copie un bloque `<article class="mat reveal">…</article>` de `#materiales`.
- **Cambiar colores:** edite las variables al inicio de `styles.css` (`--navy`, `--orange`…).
- **Cambiar una imagen:** reemplace el archivo en `assets/img/ilustraciones/` con el mismo nombre, o cambie el `src`.
  Use solo fotos propias o con licencia comercial. Las ilustraciones incluidas son originales y de uso libre para Mr. Pronto.
- **Agregar pregunta frecuente:** copie un `<details>` en `#preguntas` y agréguela también al bloque `FAQPage` del `<head>` (mismo texto).

## Probar en su computadora

```bash
python3 -m http.server 8080
```
y abra http://localhost:8080

## Publicar

Suba la carpeta completa a cualquier hosting (Netlify, Vercel, GitHub Pages, Hostinger, cPanel).
Después:
1. Registre el sitio en **Google Search Console** y envíe `sitemap.xml`.
2. Cree o reclame el **Perfil de Empresa en Google** (Google Maps) con la misma dirección y teléfono.

## Derechos de autor

- Las ilustraciones (`assets/img/ilustraciones/*.svg`) fueron creadas para este sitio; no provienen de bancos de imágenes.
- LG, Hisense y Royal se mencionan solo como texto; no se usan sus logotipos. Si desea mostrar sus logos oficiales, pídalos al distribuidor/fabricante con autorización de uso.
