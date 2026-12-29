#!/usr/bin/env python3
"""Genera index.html y assets/js/promociones.js a partir de data/*.json.

Uso:  python3 herramientas/construir.py
Solo usa la biblioteca estándar de Python.
"""
import hashlib
import html
import json
import re
import sys
import urllib.parse
from pathlib import Path

RAIZ = Path(__file__).resolve().parent.parent
SITIO = "https://dguarisma.github.io/MisterPronto/"


def leer(ruta):
    return (RAIZ / ruta).read_text(encoding="utf-8")


def e(valor):
    """Texto seguro para HTML (lo escribe el cliente desde el panel)."""
    return html.escape(str(valor or "").strip(), quote=True).replace("{", "&#123;").replace("}", "&#125;")


def rico(valor):
    """Permite **negrita** y [texto](#seccion o https://...) en las respuestas."""
    t = e(valor)
    t = re.sub(r"\*\*(.+?)\*\*", r"<strong>\1</strong>", t)
    return re.sub(r"\[([^\]]+)\]\(((?:#|https://)[^)\s]*)\)", r'<a href="\2">\1</a>', t)


def plano(valor):
    t = re.sub(r"\*\*(.+?)\*\*", r"\1", str(valor or ""))
    return re.sub(r"\[([^\]]+)\]\([^)]*\)", r"\1", t)


def version(ruta):
    return hashlib.sha1((RAIZ / ruta).read_bytes()).hexdigest()[:8]


def hora(hhmm):
    h, m = (int(x) for x in hhmm.split(":"))
    return f"{(h % 12) or 12}:{m:02d} {'a. m.' if h < 12 else 'p. m.'}"


def lista_es(nombres):
    return nombres[0] if len(nombres) == 1 else ", ".join(nombres[:-1]) + " y " + nombres[-1]


def imagen(ruta, texto, clase_foto=True):
    clase = ' class="card__photo"' if clase_foto and not str(ruta).endswith(".svg") else ""
    return f'<img{clase} src="{e(ruta)}" alt="{e(texto)}" width="240" height="180" loading="lazy">'


def equipos(eq):
    filas = []
    for p in eq["productos"]:
        etiqueta = f'\n              <span class="card__badge">{e(p["etiqueta"])}</span>' if p.get("etiqueta") else ""
        cot = e(p.get("nombre_cotizacion") or p["nombre"])
        filas.append(f'''          <article class="card reveal">
            <div class="card__media">{imagen(p["foto"], p.get("texto_foto") or p["nombre"])}</div>
            <div class="card__body">{etiqueta}
              <h3>{e(p["nombre"])}</h3>
              <p>{e(p["descripcion"])}</p>
              <button class="card__cta js-quote" data-product="{cot}">Agregar a cotización</button>
            </div>
          </article>''')
    filas.append(f'''          <article class="card card--promo reveal">
            <div class="card__body">
              <h3>{e(eq["ayuda_titulo"])}</h3>
              <p>{e(eq["ayuda_texto"])}</p>
              <a class="btn btn--primary js-wa" data-msg="Hola Mr. Pronto, necesito asesoría para elegir un aire acondicionado." href="#contacto">Pedir asesoría</a>
            </div>
          </article>''')
    return "\n".join(filas)


def materiales(mt):
    return "\n".join(f'''          <article class="mat reveal">
            {imagen(p["foto"], p.get("texto_foto") or p["nombre"], False)}
            <h3>{e(p["nombre"])}</h3><p>{e(p["descripcion"])}</p>
            <button class="mat__add js-quote" data-product="{e(p.get("nombre_cotizacion") or p["nombre"])}">+ Agregar</button>
          </article>''' for p in mt["productos"])


def marcas(lista):
    filas = []
    for m in lista:
        slug = re.sub(r"[^a-z0-9]+", "-", m["nombre"].lower()).strip("-")
        filas.append(f'          <li class="brand-chip brand-chip--{slug}"><img src="{e(m["logo"])}" alt="{e(m["nombre"])}"></li>')
    return "\n".join(filas)


def preguntas(lista):
    return "\n".join(f'''          <details class="reveal"{" open" if i == 0 else ""}>
            <summary>{e(q["pregunta"])}</summary>
            <p>{rico(q["respuesta"])}</p>
          </details>''' for i, q in enumerate(lista))


def opciones(c):
    def grupo(titulo, productos):
        ops = "\n".join(f'                <option>{e(p.get("nombre_cotizacion") or p["nombre"])}</option>' for p in productos)
        return f'              <optgroup label="{titulo}">\n{ops}\n              </optgroup>'
    return grupo("Aires acondicionados", c["equipos"]["productos"]) + "\n" + grupo("Materiales", c["materiales"]["productos"])


def datos_estructurados(c):
    ct, seo = c["contacto"], c["seo"]

    def ofertas(nombre, productos):
        return {"@type": "OfferCatalog", "name": nombre, "itemListElement": [
            {"@type": "Offer", "itemOffered": {"@type": "Product", "name": p["nombre"]}} for p in productos]}

    negocio = {
        "@context": "https://schema.org", "@type": "HVACBusiness", "@id": SITIO + "#negocio",
        "name": "Mr. Pronto, S.A.", "slogan": "La forma más rápida de climatizar tu espacio",
        "description": seo["descripcion"], "url": SITIO,
        "logo": SITIO + "assets/img/marca/logo-completo.png", "image": SITIO + "assets/img/og-mrpronto.jpg",
        "telephone": "+" + ct["whatsapp"], "email": ct["correo"],
        "sameAs": [f'https://www.instagram.com/{ct["instagram"]}/'], "priceRange": "$$",
        "address": {"@type": "PostalAddress", "streetAddress": f'{ct["local"]}, {ct["sector"]}',
                    "addressLocality": ct["ciudad"], "addressRegion": ct["provincia"], "addressCountry": "PA"},
        "areaServed": [ct["ciudad"], ct["provincia"], "Panamá", "Caribe"],
        "brand": [{"@type": "Brand", "name": m["nombre"]} for m in c["marcas"]],
        "openingHoursSpecification": [
            {"@type": "OpeningHoursSpecification", "dayOfWeek": ["Monday", "Tuesday", "Wednesday", "Thursday", "Friday"],
             "opens": ct["semana_abre"], "closes": ct["semana_cierra"]},
            {"@type": "OpeningHoursSpecification", "dayOfWeek": "Saturday", "opens": ct["sabado_abre"], "closes": ct["sabado_cierra"]}],
        "hasOfferCatalog": {"@type": "OfferCatalog", "name": "Portafolio de productos", "itemListElement": [
            ofertas("Aires acondicionados", c["equipos"]["productos"]),
            ofertas("Materiales de aire acondicionado y refrigeración", c["materiales"]["productos"])]},
    }
    faq = {"@context": "https://schema.org", "@type": "FAQPage", "mainEntity": [
        {"@type": "Question", "name": q["pregunta"], "acceptedAnswer": {"@type": "Answer", "text": plano(q["respuesta"])}}
        for q in c["preguntas"]]}
    bloques = []
    for d in (negocio, faq):
        # "<" escapado para que ningún texto pueda cerrar la etiqueta <script>
        cuerpo = json.dumps(d, ensure_ascii=False, indent=2).replace("<", "\\u003c")
        bloques.append(f'  <script type="application/ld+json">\n{cuerpo}\n  </script>')
    return "\n".join(bloques)


def construir():
    c = json.loads(leer("data/contenido.json"))
    promos = json.loads(leer("data/promociones.json"))
    ct = c["contacto"]
    if not re.fullmatch(r"\d{10,15}", ct.get("whatsapp", "")):
        sys.exit("ERROR: el WhatsApp debe ser solo dígitos, con 507 delante (ej. 50761567802).")

    js = ("/* ARCHIVO GENERADO: no lo edite. Cambie data/promociones.json o use el panel. */\n"
          f"window.SITIO = {json.dumps({'whatsapp': ct['whatsapp']})};\n"
          f"window.PROMOCIONES = {json.dumps(promos, ensure_ascii=False, indent=2)};\n")
    (RAIZ / "assets/js/promociones.js").write_text(js, encoding="utf-8")

    valores = {
        "equipos_tarjetas": equipos(c["equipos"]),
        "materiales_tarjetas": materiales(c["materiales"]),
        "marcas_lista": marcas(c["marcas"]),
        "marcas_texto": e(lista_es([m["nombre"] for m in c["marcas"]])),
        "opciones_marcas": "\n".join(f'              <option>{e(m["nombre"])}</option>' for m in c["marcas"]),
        "opciones_productos": opciones(c),
        "preguntas_lista": preguntas(c["preguntas"]),
        "caribe_puntos": "\n".join(f"            <li>{e(p)}</li>" for p in c["caribe"]["puntos"]),
        "datos_estructurados": datos_estructurados(c),
        "mapa_url": urllib.parse.quote(ct["mapa"]),
        "horario": (f'Lunes a viernes {hora(ct["semana_abre"])} – {hora(ct["semana_cierra"])}<br>'
                    f'Sábado {hora(ct["sabado_abre"])} – {hora(ct["sabado_cierra"])}'),
        "v.css": version("assets/css/styles.css"),
        "v.promos": version("assets/js/promociones.js"),
        "v.main": version("assets/js/main.js"),
    }

    def valor(m):
        clave = m.group(1)
        if clave in valores:
            return valores[clave]
        dato = c
        for parte in clave.split("."):
            if parte not in dato:
                sys.exit(f"ERROR: falta '{clave}' en data/contenido.json")
            dato = dato[parte]
        return e(dato)

    pagina = re.sub(r"\{\{([a-z0-9_.]+)\}\}", valor, leer("plantilla/pagina.tpl"))
    (RAIZ / "index.html").write_text(pagina, encoding="utf-8")
    print("Listo: index.html y assets/js/promociones.js generados.")


if __name__ == "__main__":
    construir()
