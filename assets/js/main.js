/* =========================================================
   Mr. Pronto, S.A. — Configuración y funciones del sitio
   ========================================================= */

/* El número de WhatsApp se cambia en data/contenido.json (o desde el panel) */
const CONFIG = {
  whatsapp: (window.SITIO && window.SITIO.whatsapp) || '50761567802',
};

(function () {
  'use strict';

  // Textos editables desde el panel (data/textos.json)
  const TX = (window.SITIO && window.SITIO.textos) || {};
  const tx = (k) => TX[k] || '';

  const waLink = (msg) =>
    `https://wa.me/${CONFIG.whatsapp}?text=${encodeURIComponent(msg)}`;

  const openWa = (msg) => window.open(waLink(msg), '_blank', 'noopener');

  const esc = (t) => String(t ?? '').replace(/[&<>"']/g, (c) =>
    ({ '&': '&amp;', '<': '&lt;', '>': '&gt;', '"': '&quot;', "'": '&#39;' }[c]));
  const money = (n) => `$${Number(n).toLocaleString('en-US', { minimumFractionDigits: 2, maximumFractionDigits: 2 })}`;
  const IMG = 'assets/img/ilustraciones/';
  // Una ruta con "/" se usa tal cual (fotos de marca); si no, se busca en ilustraciones
  const src = (f) => (String(f).includes('/') ? f : IMG + f);

  /* ---------- Promociones del mes (assets/js/promociones.js) ---------- */
  const P = window.PROMOCIONES;
  const promoSection = document.getElementById('ofertas');
  if (!P) {
    if (promoSection) promoSection.hidden = true;
  } else {
    if (P.franja) document.getElementById('promo-strip-text').textContent = P.franja;
    document.getElementById('promo-vigencia').textContent = P.vigencia || '';

    const track = document.getElementById('promo-track');
    const dots = document.getElementById('promo-dots');
    const banners = P.banners || [];
    track.innerHTML = banners.map((b, i) => `
      <article class="slide slide--${esc(b.color || 'navy')}" role="group" aria-roledescription="diapositiva" aria-label="${i + 1} de ${banners.length}">
        <div class="slide__text">
          ${b.etiqueta ? `<span class="slide__tag">${esc(b.etiqueta)}</span>` : ''}
          <h3>${esc(b.titulo)}</h3>
          <p>${esc(b.texto)}</p>
          <a class="btn btn--lg js-wa" data-msg="${esc(b.mensaje || b.titulo)}" href="#contacto">
            <svg aria-hidden="true" viewBox="0 0 24 24"><use href="#i-wa"/></svg> ${esc(b.boton || 'Cotizar')}
          </a>
        </div>
        <div class="slide__art"><img src="${esc(src(b.imagen))}" alt="${esc(b.alt || b.titulo)}" width="380" height="285" ${i ? 'loading="lazy"' : ''}></div>
      </article>`).join('');
    dots.innerHTML = banners.map((_, i) =>
      `<button type="button" aria-label="Ver promoción ${i + 1}"${i ? '' : ' aria-current="true"'}></button>`).join('');

    let current = 0;
    const go = (i) => {
      current = (i + banners.length) % banners.length;
      track.scrollTo({ left: track.clientWidth * current });
    };
    track.addEventListener('scroll', () => {
      current = Math.round(track.scrollLeft / track.clientWidth);
      [...dots.children].forEach((d, k) =>
        k === current ? d.setAttribute('aria-current', 'true') : d.removeAttribute('aria-current'));
    }, { passive: true });
    dots.addEventListener('click', (e) => {
      const i = [...dots.children].indexOf(e.target);
      if (i >= 0) { go(i); restart(); }
    });
    document.querySelector('.carousel__arrow--prev').addEventListener('click', () => { go(current - 1); restart(); });
    document.querySelector('.carousel__arrow--next').addEventListener('click', () => { go(current + 1); restart(); });
    track.addEventListener('keydown', (e) => {
      if (e.key === 'ArrowRight') { go(current + 1); restart(); }
      if (e.key === 'ArrowLeft') { go(current - 1); restart(); }
    });

    // Avance automático (se pausa al pasar el mouse o tocar)
    const reduce = window.matchMedia('(prefers-reduced-motion: reduce)').matches;
    let timer = null;
    const stop = () => { clearInterval(timer); timer = null; };
    const start = () => { if (!reduce && banners.length > 1 && !timer) timer = setInterval(() => go(current + 1), 6000); };
    const restart = () => { stop(); start(); };
    const carousel = document.querySelector('.carousel');
    carousel.addEventListener('mouseenter', stop);
    carousel.addEventListener('mouseleave', start);
    carousel.addEventListener('focusin', stop);
    carousel.addEventListener('focusout', start);
    carousel.addEventListener('touchstart', stop, { passive: true });
    // Al levantar el dedo vuelve a avanzar solo
    carousel.addEventListener('touchend', () => setTimeout(start, 4000), { passive: true });
    start();

    const STOCK = { pocas: tx('pocas_unidades'), disponible: tx('disponible'), agotado: tx('agotado') };
    document.getElementById('promo-offers').innerHTML = (P.ofertas || []).map((o) => {
      const label = o.marca && o.marca !== 'Materiales' ? `${o.nombre} (${o.marca})` : o.nombre;
      const price = o.precio != null
        ? `<span class="offer__now">${money(o.precio)}</span>${o.precioAntes != null ? `<span class="offer__was">${money(o.precioAntes)}</span>` : ''}`
        : `<span class="offer__ask">${esc(tx('precio_consultar'))}</span>`;
      const sold = o.stock === 'agotado';
      return `
        <article class="offer">
          ${o.etiqueta ? `<span class="offer__badge">${esc(o.etiqueta)}</span>` : ''}
          <div class="offer__img"><img src="${esc(src(o.imagen))}" alt="${esc(o.alt || o.nombre)}" width="240" height="180" loading="lazy"></div>
          <span class="offer__brand">${esc(o.marca)}</span>
          <h3>${esc(o.nombre)}</h3>
          <p class="offer__desc">${esc(o.descripcion)}</p>
          <div class="offer__price">${price}</div>
          <span class="offer__stock offer__stock--${esc(o.stock || 'disponible')}">${STOCK[o.stock] || STOCK.disponible}</span>
          <button class="btn btn--primary js-quote" type="button" data-product="${esc(label)}"${sold ? ' disabled' : ''}>
            ${esc(sold ? tx('agotado') : tx('oferta_agregar'))}
          </button>
        </article>`;
    }).join('') + `
      <article class="offer offer--ask-card">
        <h3>${esc(tx('final_titulo'))}</h3>
        <p>${esc(tx('final_texto'))}</p>
        <a class="btn js-wa" data-msg="${esc(tx('final_mensaje'))}" href="#contacto">
          <svg aria-hidden="true" viewBox="0 0 24 24"><use href="#i-wa"/></svg> ${esc(tx('final_boton'))}
        </a>
      </article>`;
  }

  /* Slider de fotos del inicio */
  const hTrack = document.querySelector('.hero__track');
  const hDots = document.querySelector('.hero__dots');
  if (hTrack && hDots && hDots.children.length > 1) {
    const total = hDots.children.length;
    const index = () => Math.round(hTrack.scrollLeft / hTrack.clientWidth);
    const show = (i) => hTrack.scrollTo({ left: hTrack.clientWidth * ((i + total) % total) });
    hTrack.addEventListener('scroll', () => {
      [...hDots.children].forEach((d, k) => d.toggleAttribute('aria-current', k === index()));
    }, { passive: true });
    let timer = null;
    const stop = () => { clearInterval(timer); timer = null; };
    const start = () => {
      if (!timer && !window.matchMedia('(prefers-reduced-motion: reduce)').matches) {
        timer = setInterval(() => show(index() + 1), 4500);
      }
    };
    hDots.addEventListener('click', (e) => {
      const i = [...hDots.children].indexOf(e.target);
      if (i >= 0) { show(i); stop(); start(); }
    });
    const box = hTrack.parentElement;
    box.querySelectorAll('.hero__arrow').forEach((b) => b.addEventListener('click', () => {
      show(index() + (b.classList.contains('hero__arrow--next') ? 1 : -1));
      stop(); start();
    }));
    hTrack.addEventListener('touchstart', stop, { passive: true });
    hTrack.addEventListener('touchend', () => setTimeout(start, 4000), { passive: true });
    start();
  }

  /* En celular las ofertas son una fila deslizable: también avanza sola */
  const offers = document.getElementById('promo-offers');
  if (offers && offers.children.length > 1 && !window.matchMedia('(prefers-reduced-motion: reduce)').matches) {
    let pausedUntil = 0;
    const pause = () => { pausedUntil = Date.now() + 6000; };
    ['touchstart', 'touchend', 'pointerdown', 'focusin'].forEach((ev) => offers.addEventListener(ev, pause, { passive: true }));
    setInterval(() => {
      const end = offers.scrollWidth - offers.clientWidth;
      const box = offers.getBoundingClientRect();
      const visible = box.top < window.innerHeight && box.bottom > 0;
      if (end <= 4 || !visible || Date.now() < pausedUntil) return;
      const step = offers.children[1].offsetLeft - offers.children[0].offsetLeft;
      const next = offers.scrollLeft >= end - 4 ? 0 : offers.scrollLeft + step;
      offers.scrollTo({ left: next, behavior: 'smooth' });
    }, 3500);
  }

  /* Enlaces de WhatsApp (data-msg) */
  document.querySelectorAll('.js-wa').forEach((el) => {
    el.href = waLink(el.dataset.msg || tx('mensaje_general'));
    el.target = '_blank';
    el.rel = 'noopener';
  });

  /* ---------- Mi cotización (carrito que se envía por WhatsApp) ---------- */
  const KEY = 'mrpronto-cotizacion';
  let items = [];
  try { items = JSON.parse(localStorage.getItem(KEY)) || []; } catch (e) { items = []; }
  const save = () => { try { localStorage.setItem(KEY, JSON.stringify(items)); } catch (e) { /* sin almacenamiento */ } };

  const cart = document.getElementById('cart');
  const backdrop = document.querySelector('.cart-backdrop');
  const cartBtn = document.querySelector('.cart-btn');
  const list = document.getElementById('cart-list');
  const toastEl = document.getElementById('toast');
  let toastTimer;

  const toast = (msg) => {
    toastEl.textContent = msg;
    toastEl.classList.add('is-show');
    clearTimeout(toastTimer);
    toastTimer = setTimeout(() => toastEl.classList.remove('is-show'), 2600);
  };

  // La foto se toma de la tarjeta del producto, así también la tienen las listas ya guardadas
  const thumb = (name) => {
    const btn = [...document.querySelectorAll('.js-quote')].find((b) => b.dataset.product === name);
    const img = btn && btn.closest('.card, .mat, .offer')?.querySelector('img');
    return img ? img.getAttribute('src') : '';
  };

  const render = () => {
    const count = items.reduce((n, it) => n + it.qty, 0);
    cartBtn.querySelector('.cart-btn__count').textContent = count;
    cartBtn.setAttribute('aria-label', `Mi cotización, ${count} producto${count === 1 ? '' : 's'}`);
    document.getElementById('cart-empty').hidden = items.length > 0;
    document.getElementById('cart-send').disabled = !items.length;
    list.innerHTML = items.map((it, i) => `
      <li class="cart__item">
        ${thumb(it.name) ? `<img class="cart__img" src="${esc(thumb(it.name))}" alt="" width="56" height="56">` : ''}
        <span class="cart__name">${esc(it.name)}</span>
        <span class="qty">
          <button type="button" data-act="dec" data-i="${i}" aria-label="Quitar uno">−</button>
          <span>${it.qty}</span>
          <button type="button" data-act="inc" data-i="${i}" aria-label="Agregar uno">+</button>
        </span>
        <button class="cart__remove" type="button" data-act="del" data-i="${i}" aria-label="Eliminar ${esc(it.name)}">×</button>
      </li>`).join('');
  };

  const openCart = (open) => {
    cart.classList.toggle('is-open', open);
    cart.setAttribute('aria-hidden', String(!open));
    backdrop.hidden = !open;
    document.body.classList.toggle('no-scroll', open);
    if (open) cart.querySelector('.cart__close').focus();
  };

  const add = (name) => {
    const found = items.find((it) => it.name === name);
    if (found) found.qty += 1; else items.push({ name, qty: 1 });
    save(); render();
    cartBtn.classList.remove('bump'); void cartBtn.offsetWidth; cartBtn.classList.add('bump');
    toast(`✓ ${name} ${tx('aviso_agregado')}`);
  };

  document.addEventListener('click', (e) => {
    const q = e.target.closest('.js-quote');
    if (q && !q.disabled) add(q.dataset.product);
  });
  list.addEventListener('click', (e) => {
    const b = e.target.closest('button[data-act]');
    if (!b) return;
    const i = Number(b.dataset.i);
    if (b.dataset.act === 'inc') items[i].qty += 1;
    if (b.dataset.act === 'dec') items[i].qty = Math.max(1, items[i].qty - 1);
    if (b.dataset.act === 'del') items.splice(i, 1);
    save(); render();
  });
  cartBtn.addEventListener('click', () => openCart(true));
  cart.querySelector('.cart__close').addEventListener('click', () => openCart(false));
  backdrop.addEventListener('click', () => openCart(false));
  document.addEventListener('keydown', (e) => { if (e.key === 'Escape') openCart(false); });
  document.getElementById('cart-clear').addEventListener('click', () => { items = []; save(); render(); });
  document.getElementById('cart-send').addEventListener('click', () => {
    if (!items.length) return;
    const lines = items.map((it) => `• ${it.qty} x ${it.name}`);
    openWa(`${tx('cotizacion_saludo')}\n${lines.join('\n')}\n\n${tx('cotizacion_datos')}`);
  });
  render();

  /* Altura real del encabezado (menú móvil y anclas) */
  const headerEl = document.querySelector('.site-header');
  const syncHeader = () => {
    const h = headerEl.getBoundingClientRect().height;
    document.documentElement.style.setProperty('--nav-top', `${h}px`);
    document.documentElement.style.setProperty('--scroll-pad', `${h + 12}px`);
  };
  window.addEventListener('resize', syncHeader);
  syncHeader();

  /* Menú móvil */
  const toggle = document.querySelector('.nav-toggle');
  const nav = document.getElementById('menu');
  const setMenu = (open) => {
    toggle.setAttribute('aria-expanded', String(open));
    toggle.setAttribute('aria-label', open ? 'Cerrar menú' : 'Abrir menú');
    nav.classList.toggle('is-open', open);
  };
  toggle.addEventListener('click', () =>
    setMenu(toggle.getAttribute('aria-expanded') !== 'true')
  );
  const subToggles = [...nav.querySelectorAll('.nav__sub-toggle')];
  const closeSubs = (except) => subToggles.forEach((b) => { if (b !== except) b.setAttribute('aria-expanded', 'false'); });
  subToggles.forEach((b) => b.addEventListener('click', () => {
    const open = b.getAttribute('aria-expanded') !== 'true';
    closeSubs(b);
    b.setAttribute('aria-expanded', String(open));
  }));
  document.addEventListener('click', (e) => { if (!e.target.closest('.has-sub')) closeSubs(); });
  nav.querySelectorAll('a').forEach((a) => a.addEventListener('click', () => { setMenu(false); closeSubs(); a.blur(); }));
  document.addEventListener('keydown', (e) => { if (e.key === 'Escape') { setMenu(false); closeSubs(); } });

  /* Encabezado compacto al hacer scroll + menú activo según la sección visible */
  const header = headerEl;
  const links = [...nav.querySelectorAll('ul a')];
  const targets = links
    .map((l) => ({ link: l, sec: document.querySelector(l.getAttribute('href')) }))
    .filter((t) => t.sec)
    .sort((a, b) => (a.sec.compareDocumentPosition(b.sec) & Node.DOCUMENT_POSITION_FOLLOWING ? -1 : 1));
  let compact = false;
  let ticking = false;
  let fullHeight = 0;
  const keepSpace = () => {
    const lost = compact ? fullHeight - header.getBoundingClientRect().height : 0;
    header.style.marginBottom = lost > 0 ? `${lost}px` : '';
  };
  // El menú se achica con animación: el margen se ajusta en cada cuadro
  if ('ResizeObserver' in window) new ResizeObserver(keepSpace).observe(header);
  const update = () => {
    ticking = false;
    const y = window.scrollY;
    // El margen guarda el alto que el menú pierde al compactarse: así la página no salta.
    // Se compacta pasados 130px y vuelve arriba de 70px, antes de que ese hueco se vea.
    const next = compact ? y > 70 : y > 130;
    if (next !== compact) {
      compact = next;
      if (compact) fullHeight = header.getBoundingClientRect().height;
      header.classList.toggle('is-scrolled', compact);
      keepSpace();
      syncHeader();
    }
    // Sección activa: la última cuyo borde superior pasó la línea del 35% de la pantalla
    const line = header.getBoundingClientRect().height + window.innerHeight * 0.35;
    const atBottom = window.innerHeight + y >= document.documentElement.scrollHeight - 4;
    let current = null;
    targets.forEach((t) => { if (t.sec.getBoundingClientRect().top <= line) current = t; });
    if (atBottom) current = targets.reduce((a, b) => (b.sec.offsetTop > a.sec.offsetTop ? b : a));
    links.forEach((l) => l.classList.toggle('is-active', !!current && l === current.link));
    subToggles.forEach((b) => b.classList.toggle('is-active', !!b.parentElement.querySelector('.nav__sub a.is-active')));
  };
  const onScroll = () => { if (!ticking) { ticking = true; requestAnimationFrame(update); } };
  window.addEventListener('scroll', onScroll, { passive: true });
  // Si cambia el ancho (girar el celular), el alto del menú se vuelve a medir
  let lastWidth = window.innerWidth;
  window.addEventListener('resize', () => {
    if (window.innerWidth !== lastWidth) {
      lastWidth = window.innerWidth;
      compact = false;
      header.classList.remove('is-scrolled');
      keepSpace();
      syncHeader();
    }
    onScroll();
  });
  update();

  /* Animaciones de aparición */
  if ('IntersectionObserver' in window) {
    const io = new IntersectionObserver((entries) => {
      entries.forEach((en) => {
        if (en.isIntersecting) { en.target.classList.add('is-visible'); io.unobserve(en.target); }
      });
    }, { threshold: 0.12, rootMargin: '0px 0px -40px 0px' });
    document.querySelectorAll('.reveal').forEach((el) => io.observe(el));
  } else {
    document.querySelectorAll('.reveal').forEach((el) => el.classList.add('is-visible'));
  }

  /* Calculadora de BTU (estimación para clima tropical) */
  const SIZES = [9000, 12000, 18000, 24000, 36000, 48000, 60000];
  const fmt = (n) => n.toLocaleString('en-US');
  const f = document.getElementById('btu-form');
  let recommended = 12000;

  function calcBtu() {
    const area = Math.max(0, parseFloat(f.area.value) || 0);
    const people = Math.max(1, parseInt(f.personas.value, 10) || 1);
    const sun = parseFloat(f.sol.value) || 1;
    let btu = area * 600 * sun;          // ~600 BTU por m² en Panamá
    btu += Math.max(0, people - 2) * 600; // personas adicionales
    if (f.cocina.checked) btu += 4000;    // fuentes de calor
    btu = Math.round(btu / 100) * 100;

    const valueEl = document.getElementById('btu-value');
    const noteEl = document.getElementById('btu-note');
    if (!area) {
      valueEl.textContent = '—';
      noteEl.textContent = tx('calc_sin_area');
      return;
    }
    const fit = SIZES.find((s) => s >= btu);
    if (fit) {
      recommended = fit;
      valueEl.textContent = `${fmt(fit)} BTU`;
      noteEl.textContent = `${tx('calc_estimado')}: ${fmt(btu)} BTU · ${(fit / 12000).toFixed(1).replace('.0', '')} TR`;
    } else {
      recommended = btu;
      valueEl.textContent = `${fmt(btu)} BTU`;
      noteEl.textContent = tx('calc_grande');
    }
  }
  f.addEventListener('input', calcBtu);
  f.addEventListener('submit', (e) => e.preventDefault());
  calcBtu();

  document.getElementById('btu-quote').addEventListener('click', () => {
    const msg = tx('calc_mensaje').replace('{area}', f.area.value)
      .replace('{personas}', f.personas.value).replace('{btu}', fmt(recommended));
    openWa(msg);
  });

  /* Formulario de cotización → WhatsApp */
  const q = document.getElementById('quote-form');
  q.addEventListener('submit', (e) => {
    e.preventDefault();
    const name = q.nombre.value.trim();
    const tipo = q.tipo.value;
    q.nombre.setAttribute('aria-invalid', String(!name));
    q.tipo.setAttribute('aria-invalid', String(!tipo));
    const err = document.getElementById('q-error');
    if (!name || !tipo) { err.hidden = false; (name ? q.tipo : q.nombre).focus(); return; }
    err.hidden = true;
    const lines = [
      tx('form_saludo').replace('{nombre}', () => name),
      `${tx('form_interes')}: ${tipo}`,
      `${tx('form_marca')}: ${q.marca.value}`,
      `${tx('form_proyecto')}: ${q.segmento.value}`,
    ];
    if (q.detalle.value.trim()) lines.push(`${tx('form_detalles')}: ${q.detalle.value.trim()}`);
    openWa(lines.join('\n'));
  });

  /* Año del pie de página */
  document.getElementById('year').textContent = new Date().getFullYear();
})();
