<!doctype html>
<html lang="es-PA">
<!-- ARCHIVO GENERADO: no lo edite. Cambie data/*.json (o use el panel) y plantilla/pagina.tpl -->
<head>
  <meta charset="utf-8">
  <meta name="viewport" content="width=device-width, initial-scale=1">
  <script>document.documentElement.classList.add('js')</script>

  <!-- ============ SEO BÁSICO ============ -->
  <title>{{seo.titulo}}</title>
  <meta name="description" content="{{seo.descripcion}}">
  <meta name="keywords" content="aire acondicionado La Chorrera, mini split Panamá, materiales de refrigeración, tubería de cobre, refrigerante R-410A, R-32, VRF, chiller, fan coil, LG, Hisense, Royal, Costa Verde, exportación Caribe, HVAC Caribbean">
  <meta name="author" content="Mr. Pronto, S.A.">
  <meta name="robots" content="index, follow, max-image-preview:large">
  <!-- EDITAR: dirección temporal de GitHub Pages. Cuando tenga el dominio propio, reemplace
       https://dguarisma.github.io/MisterPronto/ en este archivo, sitemap.xml y robots.txt -->
  <link rel="canonical" href="https://dguarisma.github.io/MisterPronto/">
  <meta name="theme-color" content="#071131">

  <!-- Geo / negocio local -->
  <meta name="geo.region" content="PA-10">
  <meta name="geo.placename" content="La Chorrera, Panamá Oeste">

  <!-- Open Graph (Facebook, WhatsApp) -->
  <meta property="og:type" content="website">
  <meta property="og:locale" content="es_PA">
  <meta property="og:site_name" content="Mr. Pronto, S.A.">
  <meta property="og:title" content="{{seo.titulo_compartir}}">
  <meta property="og:description" content="{{seo.descripcion}}">
  <meta property="og:url" content="https://dguarisma.github.io/MisterPronto/">
  <meta property="og:image" content="https://dguarisma.github.io/MisterPronto/assets/img/og-mrpronto.jpg?v=2">
  <meta property="og:image:type" content="image/jpeg">
  <meta property="og:image:alt" content="Logo de Mr. Pronto, soluciones de climatización">
  <meta property="og:image:width" content="1200">
  <meta property="og:image:height" content="630">
  <meta name="twitter:card" content="summary_large_image">
  <meta name="twitter:title" content="{{seo.titulo_compartir}}">
  <meta name="twitter:description" content="{{seo.descripcion}}">
  <meta name="twitter:image" content="https://dguarisma.github.io/MisterPronto/assets/img/og-mrpronto.jpg?v=2">

  <!-- Íconos -->
  <link rel="icon" href="favicon.ico" sizes="48x48">
  <link rel="icon" href="assets/img/icon-32.png" type="image/png" sizes="32x32">
  <link rel="apple-touch-icon" href="assets/img/icon-180.png">
  <link rel="manifest" href="site.webmanifest">

  <!-- Fuentes -->
  <link rel="preconnect" href="https://fonts.googleapis.com">
  <link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>
  <link href="https://fonts.googleapis.com/css2?family=DM+Sans:ital,opsz,wght@0,9..40,400..900;1,9..40,400..900&family=Fira+Sans+Condensed:ital,wght@0,700;0,900;1,700;1,900&display=swap" rel="stylesheet">

  <link rel="preload" as="image" href="assets/img/marca/fondo-velocidad.webp">
  <!-- Si cambia el CSS o el JS, suba el número ?v= para que los visitantes vean la versión nueva -->
  <link rel="stylesheet" href="assets/css/styles.css?v={{v.css}}">

  <!-- Datos estructurados (Google) -->
{{datos_estructurados}}
</head>
<body>
  <a class="skip-link" href="#contenido">{{textos.encabezado.saltar_al_contenido}}</a>

  <!-- ============ ENCABEZADO ============ -->
  <header class="site-header" id="top">
    <a class="promo-strip" href="#ofertas">
      <span class="promo-strip__fire" aria-hidden="true">%</span>
      <span id="promo-strip-text">Promociones del mes en aires acondicionados y materiales</span>
      <span class="promo-strip__go">{{textos.encabezado.ver_ofertas}}</span>
    </a>
    <div class="container nav-wrap">
      <a class="brand" href="#inicio" aria-label="Mr. Pronto, soluciones de climatización – Inicio">
        <img class="brand__logo brand__logo--full" src="assets/img/marca/logo-azul.webp" alt="" width="600" height="258">
        <img class="brand__logo brand__logo--compact" src="assets/img/marca/logo-horizontal-azul.webp" alt="" width="600" height="93">
        <span class="brand__text">
          <span class="brand__name">{{textos.encabezado.soluciones_de}}<br>{{textos.encabezado.climatizacion}}</span>
          <span class="brand__slogan">{{textos.encabezado.la_forma_mas_rapida}}</span>
        </span>
      </a>

      <div class="header-right">
        <!-- EDITAR: teléfono, correo y dominio visibles -->
        <ul class="contact-bar">
          <li><a href="tel:+{{contacto.whatsapp}}"><span class="contact-bar__ico"><svg aria-hidden="true" viewBox="0 0 24 24"><path d="M6.6 10.8a15.1 15.1 0 0 0 6.6 6.6l2.2-2.2a1 1 0 0 1 1-.25 11.4 11.4 0 0 0 3.6.57 1 1 0 0 1 1 1V20a1 1 0 0 1-1 1A17 17 0 0 1 3 4a1 1 0 0 1 1-1h3.5a1 1 0 0 1 1 1c0 1.25.2 2.45.57 3.57a1 1 0 0 1-.25 1Z"/></svg></span>{{contacto.telefono}}</a></li>
          <li><a href="mailto:{{contacto.correo}}"><span class="contact-bar__ico"><svg aria-hidden="true" viewBox="0 0 24 24"><path d="M3 5h18a1 1 0 0 1 1 1v12a1 1 0 0 1-1 1H3a1 1 0 0 1-1-1V6a1 1 0 0 1 1-1Zm1 2.4V17h16V7.4l-8 5.3Zm.9-.4L12 11.7 19.1 7Z"/></svg></span>{{contacto.correo}}</a></li>
          <li><a href="https://www.instagram.com/{{contacto.instagram}}/" target="_blank" rel="noopener"><span class="contact-bar__ico"><svg aria-hidden="true" viewBox="0 0 24 24"><path d="M12 2a10 10 0 1 0 0 20 10 10 0 0 0 0-20Zm6.9 6h-2.8a15.7 15.7 0 0 0-1.3-3.7A8 8 0 0 1 18.9 8ZM12 4a13.9 13.9 0 0 1 1.9 4h-3.8A13.9 13.9 0 0 1 12 4ZM4.3 14a8.2 8.2 0 0 1 0-4h3.2a16.5 16.5 0 0 0 0 4Zm.8 2h2.8a15.7 15.7 0 0 0 1.3 3.7A8 8 0 0 1 5.1 16Zm2.8-8H5.1a8 8 0 0 1 4.1-3.7A15.7 15.7 0 0 0 7.9 8ZM12 20a13.9 13.9 0 0 1-1.9-4h3.8A13.9 13.9 0 0 1 12 20Zm2.3-6H9.7a14.6 14.6 0 0 1 0-4h4.6a14.6 14.6 0 0 1 0 4Zm.5 5.7a15.7 15.7 0 0 0 1.3-3.7h2.8a8 8 0 0 1-4.1 3.7Zm1.7-5.7a16.5 16.5 0 0 0 0-4h3.2a8.2 8.2 0 0 1 0 4Z"/></svg></span>@{{contacto.instagram}}</a></li>
        </ul>

        <div class="header-actions">
          <nav class="nav" id="menu" aria-label="Principal">
            <ul>
              <li><a href="#inicio" class="is-active">{{textos.encabezado.inicio}}</a></li>
              <li><a href="#nosotros">{{textos.encabezado.nosotros}}</a></li>
              <li class="has-sub">
                <button class="nav__sub-toggle" type="button" aria-expanded="false">{{textos.encabezado.productos}} <svg aria-hidden="true" viewBox="0 0 24 24"><path d="m6 9 6 6 6-6" fill="none" stroke="currentColor" stroke-width="2.5" stroke-linecap="round" stroke-linejoin="round"/></svg></button>
                <ul class="nav__sub">
                  <li><a href="#ofertas" class="nav__hot">{{textos.encabezado.promociones_del_mes}}</a></li>
                  <li><a href="#equipos">{{textos.encabezado.aires_acondicionados}}</a></li>
                  <li><a href="#materiales">{{textos.encabezado.materiales_y_accesorios}}</a></li>
                </ul>
              </li>
              <li class="has-sub">
                <button class="nav__sub-toggle" type="button" aria-expanded="false">{{textos.encabezado.servicios}} <svg aria-hidden="true" viewBox="0 0 24 24"><path d="m6 9 6 6 6-6" fill="none" stroke="currentColor" stroke-width="2.5" stroke-linecap="round" stroke-linejoin="round"/></svg></button>
                <ul class="nav__sub">
                  <li><a href="#calculadora">{{textos.encabezado.calculadora_btu}}</a></li>
                  <li><a href="#caribe">{{textos.encabezado.exportacion_al_caribe}}</a></li>
                  <li><a href="#preguntas">{{textos.encabezado.preguntas_frecuentes}}</a></li>
                </ul>
              </li>
              <li><a href="#contacto">{{textos.encabezado.contacto}}</a></li>
            </ul>
            <a class="btn btn--wa js-wa nav__cta" data-msg="{{textos.encabezado.hola_mr_pronto_quiero}}" href="#contacto">
              <svg aria-hidden="true" viewBox="0 0 24 24"><use href="#i-wa"/></svg> {{textos.encabezado.cotizar_por_whatsapp}}
            </a>
          </nav>
          <button class="cart-btn" type="button" aria-controls="cart" aria-label="Mi cotización, 0 productos">
            <svg aria-hidden="true" viewBox="0 0 24 24"><path fill-rule="evenodd" fill="currentColor" d="M9 2h6a1 1 0 0 1 1 1v1h2a2 2 0 0 1 2 2v14a2 2 0 0 1-2 2H6a2 2 0 0 1-2-2V6a2 2 0 0 1 2-2h2V3a1 1 0 0 1 1-1Zm1 2v2h4V4ZM7 10v2h2v-2Zm4 0v2h6v-2Zm-4 4v2h2v-2Zm4 0v2h6v-2Z"/></svg>
            <span class="cart-btn__label">{{textos.encabezado.mi_cotizacion}}</span>
            <span class="cart-btn__count" aria-hidden="true">0</span>
          </button>
          <button class="nav-toggle" aria-expanded="false" aria-controls="menu" aria-label="Abrir menú">
            <span></span><span></span><span></span>
          </button>
        </div>
      </div>
    </div>
  </header>

  <main id="contenido">

    <!-- ============ HERO ============ -->
    <section class="hero" id="inicio">
      <div class="hero__bg" aria-hidden="true"></div>
      <div class="container hero__inner">
        <div class="hero__grid">
          <div class="hero__text">
            <p class="hero__kicker">{{portada.antetitulo}}</p>
            <h1>{{portada.titulo}} <em>{{portada.titulo_destacado}}</em><span class="sr-only"> {{textos.portada.en_la_chorrera_panama}}</span></h1>
            <p class="hero__ribbon">{{portada.cinta}}</p>
            <p class="hero__lead">{{portada.texto}}</p>
            <div class="hero__cta">
              <a class="btn btn--primary btn--lg js-wa" data-msg="{{textos.portada.hola_mr_pronto_quiero}}" href="#contacto">
                <svg aria-hidden="true" viewBox="0 0 24 24"><use href="#i-wa"/></svg> {{textos.portada.cotizar_por_whatsapp}}
              </a>
              <a class="btn btn--ghost btn--lg" href="#equipos">{{textos.portada.ver_productos}}</a>
            </div>
          </div>
          {{portada_slider}}
        </div>

        <ul class="services" aria-label="Por qué Mr. Pronto">
          <li><a class="service" href="#equipos">
            <svg aria-hidden="true" viewBox="0 0 48 48"><rect x="10" y="4" width="28" height="40" rx="2"/><circle cx="24" cy="15" r="7"/><circle cx="24" cy="33" r="7"/><path d="M24 10v10M19 15h10M24 28v10M19 33h10"/></svg>
            <span>{{portada.tarjetas.equipos}}</span></a></li>
          <li><a class="service js-wa" data-msg="{{textos.portada.hola_mr_pronto_necesito}}" href="#contacto">
            <svg aria-hidden="true" viewBox="0 0 48 48"><circle cx="26" cy="16" r="9"/><circle cx="26" cy="16" r="3"/><path d="M26 3v4M26 25v4M13 16h4M35 16h4M17 7l3 3M32 22l3 3M35 7l-3 3M20 22l-3 3"/><path d="M4 36h8l8-3h9a3 3 0 0 1 0 6h-8M29 39l13-5a3 3 0 0 1 2 5l-16 7-16-4H4"/></svg>
            <span>{{portada.tarjetas.asesoria}}</span></a></li>
          <li><a class="service js-wa" data-msg="{{textos.portada.hola_mr_pronto_quiero_2}}" href="#contacto">
            <svg aria-hidden="true" viewBox="0 0 48 48"><circle cx="22" cy="23" r="18"/><path d="M22 12v11h-9"/><circle cx="35" cy="34" r="9" fill="#fff"/><path d="m31 34 3 3 5-6"/></svg>
            <span>{{portada.tarjetas.entrega}}</span></a></li>
          <li><a class="service" href="#marcas">
            <svg aria-hidden="true" viewBox="0 0 48 48"><rect x="6" y="6" width="36" height="10" rx="3"/><rect x="6" y="19" width="36" height="10" rx="3"/><rect x="6" y="32" width="36" height="10" rx="3"/></svg>
            <span>{{portada.tarjetas.marcas}}</span></a></li>
        </ul>
      </div>
    </section>

    <!-- ============ PROMOCIONES DEL MES ============
         El contenido se edita en assets/js/promociones.js -->
    <section class="promos" id="ofertas" aria-labelledby="ofertas-titulo">
      <div class="container">
        <header class="promos__head">
          <div>
            <p class="tag">{{textos.promociones.ofertas_por_tiempo_limitado}}</p>
            <h2 id="ofertas-titulo">{{textos.promociones.promociones_del_mes}}</h2>
          </div>
          <p class="promos__validity" id="promo-vigencia"></p>
        </header>

        <div class="carousel" aria-roledescription="carrusel" aria-label="Promociones del mes">
          <div class="carousel__track" id="promo-track" tabindex="0"></div>
          <button class="carousel__arrow carousel__arrow--prev" type="button" aria-label="Promoción anterior">‹</button>
          <button class="carousel__arrow carousel__arrow--next" type="button" aria-label="Promoción siguiente">›</button>
          <div class="carousel__dots" id="promo-dots"></div>
        </div>

        <div class="offers" id="promo-offers"></div>
        <noscript><p>{{textos.promociones.vea_nuestras_promociones_escribiendonos}}</p></noscript>
      </div>
    </section>

    <!-- ============ MARCAS ============ -->
    <section class="brands" id="marcas" aria-labelledby="marcas-titulo">
      <div class="container brands__inner">
        <h2 id="marcas-titulo" class="brands__title">{{textos.marcas.marcas_que_distribuimos}}</h2>
        <ul class="brands__list">
{{marcas_lista}}
</ul>
      </div>
    </section>

    <!-- ============ EQUIPOS ============ -->
    <section class="section" id="equipos" aria-labelledby="equipos-titulo">
      <div class="container">
        <header class="section__head reveal">
          <p class="tag">{{textos.equipos.portafolio_de_productos}}</p>
          <h2 id="equipos-titulo">{{textos.equipos.aires_acondicionados}}</h2>
          <p>{{textos.equipos.desde_un_cuarto_hasta}}</p>
        </header>

        <!-- Para agregar un equipo: copie un bloque <article class="card"> completo y cambie imagen, título y texto -->
        <div class="grid grid--cards">
{{equipos_tarjetas}}
        </div>
      </div>
    </section>

    <!-- ============ MATERIALES ============ -->
    <section class="section section--tint" id="materiales" aria-labelledby="materiales-titulo">
      <div class="container">
        <header class="section__head reveal">
          <p class="tag">{{textos.materiales.para_instaladores_y_contratistas}}</p>
          <h2 id="materiales-titulo">{{textos.materiales.materiales_de_aire_acondicionado}}</h2>
          <p>{{textos.materiales.todo_lo_que_tu}}</p>
        </header>

        <div class="grid grid--materials">
{{materiales_tarjetas}}
        </div>
        <div class="center reveal">
          <a class="btn btn--primary btn--lg js-wa" data-msg="{{textos.materiales.hola_mr_pronto_quiero}}" href="#contacto">
            <svg aria-hidden="true" viewBox="0 0 24 24"><use href="#i-wa"/></svg> {{textos.materiales.enviar_mi_lista_de}}
          </a>
        </div>
      </div>
    </section>

    <!-- ============ BENEFICIOS ============ -->
    <section class="benefits" aria-label="Por qué elegirnos">
      <div class="container">
        <ul class="benefits__list">
          <li class="reveal"><svg aria-hidden="true" viewBox="0 0 48 48"><circle cx="24" cy="20" r="13" fill="none" stroke="currentColor" stroke-width="3"/><path d="m18 20 4 4 8-8" fill="none" stroke="#e49c24" stroke-width="3.5" stroke-linecap="round" stroke-linejoin="round"/><path d="m16 31-4 12 7-3 4 6 3-11m6-4 4 12-7-3-4 6" fill="none" stroke="currentColor" stroke-width="3" stroke-linejoin="round"/></svg><strong>{{textos.beneficios.productos_de_calidad}}</strong><span>{{textos.beneficios.marcas_reconocidas_y_materiales}}</span></li>
          <li class="reveal"><svg aria-hidden="true" viewBox="0 0 48 48"><path d="M24 4 6 13v22l18 9 18-9V13Z M6 13l18 9 18-9 M24 22v22" fill="none" stroke="currentColor" stroke-width="3" stroke-linejoin="round"/><path d="m15 8.5 18 9" stroke="#e49c24" stroke-width="3"/></svg><strong>{{textos.beneficios.amplio_inventario}}</strong><span>{{textos.beneficios.equipos_y_materiales_disponibles}}</span></li>
          <li class="reveal"><svg aria-hidden="true" viewBox="0 0 48 48"><path d="M14 12h20v20H14zM34 18h7l5 7v7H34" fill="none" stroke="currentColor" stroke-width="3" stroke-linejoin="round"/><circle cx="19" cy="35" r="4" fill="#fff" stroke="currentColor" stroke-width="3"/><circle cx="38" cy="35" r="4" fill="#fff" stroke="currentColor" stroke-width="3"/><path d="M2 16h8M4 22h7M2 28h8" stroke="#e49c24" stroke-width="3" stroke-linecap="round"/></svg><strong>{{textos.beneficios.suministro_agil}}</strong><span>{{textos.beneficios.despachamos_rapido_para_que}}</span></li>
          <li class="reveal"><svg aria-hidden="true" viewBox="0 0 48 48"><path d="M4 22 14 12l8 4 6-4 16 10-14 14a3 3 0 0 1-4 0L12 26" fill="none" stroke="currentColor" stroke-width="3" stroke-linejoin="round"/><path d="m22 16-6 6a3 3 0 0 0 4 4l6-5 10 9" fill="none" stroke="#e49c24" stroke-width="3" stroke-linecap="round" stroke-linejoin="round"/></svg><strong>{{textos.beneficios.asesoria_tecnica}}</strong><span>{{textos.beneficios.te_ayudamos_a_calcular}}</span></li>
          <li class="reveal"><svg aria-hidden="true" viewBox="0 0 48 48"><path d="M4 30h40l-5 10H10Z" fill="none" stroke="currentColor" stroke-width="3" stroke-linejoin="round"/><path d="M12 30V20h24v10M18 20v-8h12v8" fill="none" stroke="currentColor" stroke-width="3" stroke-linejoin="round"/><path d="M2 45c4 0 4-2 8-2s4 2 8 2 4-2 8-2 4 2 8 2 4-2 8-2" fill="none" stroke="#e49c24" stroke-width="3" stroke-linecap="round"/></svg><strong>{{textos.beneficios.despacho_local_e_internacional}}</strong><span>{{textos.beneficios.panama_oeste_todo_el}}</span></li>
        </ul>
      </div>
    </section>

    <!-- ============ CALCULADORA BTU ============ -->
    <section class="section" id="calculadora" aria-labelledby="calc-titulo">
      <div class="container calc">
        <div class="calc__intro reveal">
          <p class="tag">{{textos.calculadora.herramienta_gratuita}}</p>
          <h2 id="calc-titulo">{{textos.calculadora.cuantos_btu_necesita_tu}}</h2>
          <p>{{textos.calculadora.obten_una_estimacion_en}}</p>
          <ul class="checks">
            <li>{{textos.calculadora.evita_equipos_pequenos_que}}</li>
            <li>{{textos.calculadora.evita_pagar_de_mas}}</li>
            <li>{{textos.calculadora.ahorra_energia_con_la}}</li>
          </ul>
        </div>
        <form class="calc__box reveal" id="btu-form" novalidate>
          <div class="field">
            <label for="area">{{textos.calculadora.area_del_espacio_m2}}</label>
            <input id="area" name="area" type="number" inputmode="decimal" min="4" max="500" step="1" value="16" required>
          </div>
          <div class="field">
            <label for="personas">{{textos.calculadora.personas_que_ocupan_el}}</label>
            <input id="personas" name="personas" type="number" inputmode="numeric" min="1" max="50" value="2" required>
          </div>
          <div class="field">
            <label for="sol">{{textos.calculadora.exposicion_al_sol}}</label>
            <select id="sol" name="sol">
              <option value="0.9">{{textos.calculadora.poca_sombra_la_mayor}}</option>
              <option value="1" selected>{{textos.calculadora.normal}}</option>
              <option value="1.15">{{textos.calculadora.mucha_sol_directo_techo}}</option>
            </select>
          </div>
          <div class="field field--check">
            <input id="cocina" name="cocina" type="checkbox">
            <label for="cocina">{{textos.calculadora.es_cocina_o_tiene}}</label>
          </div>
          <output class="calc__result" id="btu-result" for="area personas sol cocina" aria-live="polite">
            <span class="calc__label">{{textos.calculadora.capacidad_recomendada}}</span>
            <span class="calc__value" id="btu-value">12,000 BTU</span>
            <span class="calc__note" id="btu-note">Estimado: 9,600 BTU</span>
          </output>
          <button type="button" class="btn btn--primary btn--block" id="btu-quote">
            <svg aria-hidden="true" viewBox="0 0 24 24"><use href="#i-wa"/></svg> {{textos.calculadora.cotizar_este_equipo}}
          </button>
          <p class="fine">{{textos.calculadora.valor_orientativo_la_capacidad}}</p>
        </form>
      </div>
    </section>

    <!-- ============ SEGMENTOS / NOSOTROS ============ -->
    <section class="section section--dark" id="nosotros" aria-labelledby="nosotros-titulo">
      <div class="container">
        <header class="section__head section__head--light reveal">
          <p class="tag tag--light">{{textos.nosotros.nosotros}}</p>
          <h2 id="nosotros-titulo">{{nosotros.titulo}}</h2>
          <p>{{nosotros.texto}}</p>
        </header>
        <div class="about">
          <article class="segment reveal">
            <h3>{{textos.nosotros.mision}}</h3>
            <p>{{nosotros.mision}}</p>
          </article>
          <article class="segment reveal">
            <h3>{{textos.nosotros.vision}}</h3>
            <p>{{nosotros.vision}}</p>
          </article>
          <article class="segment reveal">
            <h3>{{textos.nosotros.personalidad}}</h3>
            <p>{{nosotros.personalidad}}</p>
          </article>
        </div>
      </div>
    </section>

    <!-- ============ FRASE DE MARCA ============ -->
    <section class="claim" aria-labelledby="claim-titulo">
      <div class="container">
        <h2 id="claim-titulo">{{frase.linea1}}<br>{{frase.linea2}}</h2>
        <a class="btn btn--lg js-wa" data-msg="{{textos.frase.hola_mr_pronto_que}}" href="#contacto">
          <svg aria-hidden="true" viewBox="0 0 24 24"><use href="#i-wa"/></svg> {{frase.boton}}
        </a>
      </div>
    </section>

    <!-- ============ EXPORTACIÓN AL CARIBE ============ -->
    <section class="section caribe" id="caribe" aria-labelledby="caribe-titulo">
      <div class="container caribe__grid">
        <div class="caribe__art reveal">
          <img src="assets/img/ilustraciones/caribe.svg" alt="{{textos.caribe.ilustracion_de_ruta_de}}" width="480" height="320" loading="lazy">
        </div>
        <div class="caribe__text reveal">
          <p class="tag">{{textos.caribe.exportacion}}</p>
          <h2 id="caribe-titulo">{{caribe.titulo}}</h2>
          <p class="caribe__lead">{{caribe.texto}}</p>
          <p class="caribe__en" lang="en">{{caribe.texto_ingles}}</p>
          <ul class="checks">
{{caribe_puntos}}
          </ul>
          <a class="btn btn--primary btn--lg js-wa" data-msg="{{textos.caribe.hola_mr_pronto_quiero}}" href="#contacto">
            <svg aria-hidden="true" viewBox="0 0 24 24"><use href="#i-wa"/></svg> {{textos.caribe.cotizar_envio_al_caribe}}
          </a>
        </div>
      </div>
    </section>

    <!-- ============ PREGUNTAS FRECUENTES ============ -->
    <section class="section" id="preguntas" aria-labelledby="faq-titulo">
      <div class="container container--narrow">
        <header class="section__head reveal">
          <p class="tag">{{textos.preguntas.resolvemos_tus_dudas}}</p>
          <h2 id="faq-titulo">{{textos.preguntas.preguntas_frecuentes}}</h2>
        </header>
        <div class="faq">
{{preguntas_lista}}
        </div>
      </div>
    </section>

    <!-- ============ CONTACTO ============ -->
    <section class="section section--tint" id="contacto" aria-labelledby="contacto-titulo">
      <div class="container contact">
        <div class="contact__info store reveal">
          <p class="tag">{{textos.contacto.hablemos}}</p>
          <h2 id="contacto-titulo">{{textos.contacto.solicita_tu_cotizacion_hoy}}</h2>
          <p>{{textos.contacto.respondemos_rapido_por_whatsapp}}</p>
          <img src="assets/img/marca/fachada.webp" alt="{{textos.contacto.fachada_del_local_de}}" width="900" height="990" loading="lazy">
          <ul class="contact__list">
            <li>
              <svg aria-hidden="true" viewBox="0 0 24 24"><path d="M12 2a7 7 0 0 0-7 7c0 5 7 13 7 13s7-8 7-13a7 7 0 0 0-7-7Zm0 9.5A2.5 2.5 0 1 1 12 6.5a2.5 2.5 0 0 1 0 5Z"/></svg>
              <address>{{contacto.local}} <br>{{contacto.sector}}, {{contacto.ciudad}} <br>{{contacto.provincia}}</address>
            </li>
            <li>
              <svg aria-hidden="true" viewBox="0 0 24 24"><path d="M6.6 10.8a15.1 15.1 0 0 0 6.6 6.6l2.2-2.2a1 1 0 0 1 1-.25 11.4 11.4 0 0 0 3.6.57 1 1 0 0 1 1 1V20a1 1 0 0 1-1 1A17 17 0 0 1 3 4a1 1 0 0 1 1-1h3.5a1 1 0 0 1 1 1c0 1.25.2 2.45.57 3.57a1 1 0 0 1-.25 1Z"/></svg>
              <!-- EDITAR: teléfono -->
              <a href="tel:+{{contacto.whatsapp}}">{{contacto.telefono}}</a>
            </li>
            <li>
              <svg aria-hidden="true" viewBox="0 0 24 24"><path d="M12 2a10 10 0 1 0 10 10A10 10 0 0 0 12 2Zm1 10.4 3.6 2.1-.8 1.3L11 13V6.5h2Z"/></svg>
              <!-- EDITAR: horario -->
              <span>{{horario}}</span>
            </li>
          </ul>
          <div class="map">
            <iframe title="Mapa: {{contacto.local}}, {{contacto.sector}}, {{contacto.ciudad}}" src="https://maps.google.com/maps?q={{mapa_url}}&z=16&output=embed" loading="lazy" referrerpolicy="no-referrer-when-downgrade"></iframe>
          </div>
        </div>

        <form class="quote reveal" id="quote-form" novalidate>
          <h3>{{textos.contacto.formulario_de_cotizacion}}</h3>
          <p class="fine">{{textos.contacto.al_enviar_se_abrira}}</p>
          <div class="field">
            <label for="q-nombre">{{textos.contacto.nombre}}</label>
            <input id="q-nombre" name="nombre" type="text" autocomplete="name" required>
          </div>
          <div class="field">
            <label for="q-tipo">{{textos.contacto.me_interesa}}</label>
            <select id="q-tipo" name="tipo" required>
              <option value="">{{textos.contacto.seleccione}}</option>
{{opciones_productos}}
<option>{{textos.contacto.asesoria_tecnica}}</option>
            </select>
          </div>
          <div class="field">
            <label for="q-marca">{{textos.contacto.marca_preferida}}</label>
            <select id="q-marca" name="marca">
              <option>{{textos.contacto.sin_preferencia}}</option>
{{opciones_marcas}}
</select>
          </div>
          <div class="field">
            <label for="q-tipo-cliente">{{textos.contacto.tipo_de_proyecto}}</label>
            <select id="q-tipo-cliente" name="segmento">
              <option>{{textos.contacto.residencial}}</option>
              <option>{{textos.contacto.comercial}}</option>
              <option>{{textos.contacto.industrial}}</option>
              <option>{{textos.contacto.soy_instalador_contratista}}</option>
            </select>
          </div>
          <div class="field">
            <label for="q-detalle">{{textos.contacto.detalles_capacidad_cantidades_ubicacion}}</label>
            <textarea id="q-detalle" name="detalle" rows="4"></textarea>
          </div>
          <p class="form-error" id="q-error" role="alert" hidden>{{textos.contacto.por_favor_indica_tu}}</p>
          <button class="btn btn--wa btn--block btn--lg" type="submit">
            <svg aria-hidden="true" viewBox="0 0 24 24"><use href="#i-wa"/></svg> {{textos.contacto.enviar_por_whatsapp}}
          </button>
        </form>
      </div>
    </section>
  </main>

  <!-- ============ PIE DE PÁGINA ============ -->
  <footer class="footer">
    <div class="container footer__grid">
      <div>
        <img class="footer__logo" src="assets/img/marca/logo-amarillo.webp" alt="{{textos.pie.mr_pronto}}" width="600" height="258" loading="lazy">
        <p>{{textos.pie.la_forma_mas_rapida}}<br><a href="https://www.instagram.com/{{contacto.instagram}}/" target="_blank" rel="noopener">{{textos.pie.instagram}}{{contacto.instagram}}</a></p>
      </div>
      <nav aria-label="Pie de página">
        <p class="footer__title">{{textos.pie.productos}}</p>
        <ul>
          <li><a href="#equipos">{{textos.pie.aires_acondicionados}}</a></li>
          <li><a href="#materiales">{{textos.pie.materiales_de_refrigeracion}}</a></li>
          <li><a href="#calculadora">{{textos.pie.calculadora_btu}}</a></li>
          <li><a href="#preguntas">{{textos.pie.preguntas_frecuentes}}</a></li>
        </ul>
      </nav>
      <div>
        <p class="footer__title">{{textos.pie.visitanos}}</p>
        <p>{{contacto.local}} <br>{{contacto.sector}}, {{contacto.ciudad}} <br>{{contacto.provincia}}</p>
        <p><a href="tel:+{{contacto.whatsapp}}">{{contacto.telefono}}</a></p>
      </div>
    </div>
    <div class="container footer__legal">
      <p>© <span id="year">2026</span> {{textos.pie.mr_pronto_s_a}}</p>
      <p>{{marcas_texto}} {{textos.pie.son_marcas_registradas_de}}</p>
    </div>
  </footer>

  <!-- Mi cotización (carrito) -->
  <div class="cart-backdrop" hidden></div>
  <aside class="cart" id="cart" aria-label="Mi cotización" aria-hidden="true">
    <div class="cart__head">
      <h2>{{textos.cotizacion.mi_cotizacion}}</h2>
      <button class="cart__close" type="button" aria-label="Cerrar">×</button>
    </div>
    <ul class="cart__list" id="cart-list"></ul>
    <p class="cart__empty" id="cart-empty">{{textos.cotizacion.aun_no_has_agregado}}</p>
    <div class="cart__foot">
      <button class="btn btn--wa btn--block btn--lg" type="button" id="cart-send">
        <svg aria-hidden="true" viewBox="0 0 24 24"><use href="#i-wa"/></svg> {{textos.cotizacion.enviar_cotizacion_por_whatsapp}}
      </button>
      <button class="cart__clear" type="button" id="cart-clear">{{textos.cotizacion.vaciar_lista}}</button>
    </div>
  </aside>
  <div class="toast" id="toast" role="status" aria-live="polite"></div>

  <!-- Botón flotante de WhatsApp -->
  <a class="wa-float js-wa" data-msg="{{textos.cotizacion.hola_mr_pronto_quiero}}" href="#contacto" aria-label="Escríbenos por WhatsApp">
    <svg aria-hidden="true" viewBox="0 0 24 24"><use href="#i-wa"/></svg>
  </a>

  <!-- Ícono reutilizable de WhatsApp -->
  <svg width="0" height="0" style="position:absolute" aria-hidden="true">
    <symbol id="i-wa" viewBox="0 0 24 24"><path fill="currentColor" d="M12.04 2a9.9 9.9 0 0 0-8.5 14.98L2 22l5.17-1.5A9.9 9.9 0 1 0 12.04 2Zm0 18.1a8.2 8.2 0 0 1-4.2-1.15l-.3-.18-3.07.9.92-3-.2-.31a8.2 8.2 0 1 1 6.85 3.74Zm4.5-6.14c-.25-.12-1.46-.72-1.69-.8s-.39-.12-.55.12-.63.8-.78.96-.29.19-.53.06a6.7 6.7 0 0 1-3.34-2.92c-.25-.43.25-.4.72-1.33a.45.45 0 0 0-.02-.43c-.06-.12-.55-1.33-.76-1.82s-.4-.41-.55-.42h-.47a.9.9 0 0 0-.65.3 2.74 2.74 0 0 0-.86 2.04 4.77 4.77 0 0 0 1 2.53 10.9 10.9 0 0 0 4.17 3.69c1.55.67 2.16.73 2.94.61a2.5 2.5 0 0 0 1.65-1.16 2.04 2.04 0 0 0 .14-1.16c-.06-.1-.22-.16-.47-.28Z"/></symbol>
  </svg>

  <script src="assets/js/promociones.js?v={{v.promos}}" defer></script>
  <script src="assets/js/main.js?v={{v.main}}" defer></script>
</body>
</html>
