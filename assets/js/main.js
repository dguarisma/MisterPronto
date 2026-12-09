/* =========================================================
   Mr. Pronto, S.A. — Configuración y funciones del sitio
   ========================================================= */

/* ---------- EDITAR AQUÍ ----------
   whatsapp: número con código de país, solo dígitos (507 = Panamá) */
const CONFIG = {
  whatsapp: '50760000000',
};

(function () {
  'use strict';

  const waLink = (msg) =>
    `https://wa.me/${CONFIG.whatsapp}?text=${encodeURIComponent(msg)}`;

  const openWa = (msg) => window.open(waLink(msg), '_blank', 'noopener');

  /* Enlaces de WhatsApp (data-msg) */
  document.querySelectorAll('.js-wa').forEach((el) => {
    el.href = waLink(el.dataset.msg || 'Hola Mr. Pronto, quiero información.');
    el.target = '_blank';
    el.rel = 'noopener';
  });

  /* Botones "Cotizar este equipo" */
  document.querySelectorAll('.js-quote').forEach((btn) => {
    btn.addEventListener('click', () =>
      openWa(`Hola Mr. Pronto, quiero cotizar: ${btn.dataset.product}.`)
    );
  });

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
  nav.querySelectorAll('a').forEach((a) => a.addEventListener('click', () => setMenu(false)));
  document.addEventListener('keydown', (e) => { if (e.key === 'Escape') setMenu(false); });

  /* Sombra del encabezado al hacer scroll */
  const header = document.querySelector('.site-header');
  const onScroll = () => header.classList.toggle('is-scrolled', window.scrollY > 10);
  window.addEventListener('scroll', onScroll, { passive: true });
  onScroll();

  /* Animaciones de aparición + menú activo */
  if ('IntersectionObserver' in window) {
    const io = new IntersectionObserver((entries) => {
      entries.forEach((en) => {
        if (en.isIntersecting) { en.target.classList.add('is-visible'); io.unobserve(en.target); }
      });
    }, { threshold: 0.12, rootMargin: '0px 0px -40px 0px' });
    document.querySelectorAll('.reveal').forEach((el) => io.observe(el));

    const links = [...document.querySelectorAll('.nav ul a')];
    const spy = new IntersectionObserver((entries) => {
      entries.forEach((en) => {
        if (!en.isIntersecting) return;
        links.forEach((l) => l.classList.toggle('is-active', l.getAttribute('href') === `#${en.target.id}`));
      });
    }, { rootMargin: '-45% 0px -50% 0px' });
    links.forEach((l) => { const s = document.querySelector(l.getAttribute('href')); if (s) spy.observe(s); });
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
      noteEl.textContent = 'Ingrese el área en m²';
      return;
    }
    const fit = SIZES.find((s) => s >= btu);
    if (fit) {
      recommended = fit;
      valueEl.textContent = `${fmt(fit)} BTU`;
      noteEl.textContent = `Estimado: ${fmt(btu)} BTU · ${(fit / 12000).toFixed(1).replace('.0', '')} TR`;
    } else {
      recommended = btu;
      valueEl.textContent = `${fmt(btu)} BTU`;
      noteEl.textContent = 'Proyecto grande: le recomendamos VRF, Rooftop o Chiller';
    }
  }
  f.addEventListener('input', calcBtu);
  f.addEventListener('submit', (e) => e.preventDefault());
  calcBtu();

  document.getElementById('btu-quote').addEventListener('click', () => {
    const msg = `Hola Mr. Pronto, usé la calculadora de su web: espacio de ${f.area.value} m², ` +
      `${f.personas.value} persona(s). Me recomienda ${fmt(recommended)} BTU. ¿Me pueden cotizar?`;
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
      `Hola Mr. Pronto, mi nombre es ${name}.`,
      `Me interesa: ${tipo}`,
      `Marca: ${q.marca.value}`,
      `Proyecto: ${q.segmento.value}`,
    ];
    if (q.detalle.value.trim()) lines.push(`Detalles: ${q.detalle.value.trim()}`);
    openWa(lines.join('\n'));
  });

  /* Año del pie de página */
  document.getElementById('year').textContent = new Date().getFullYear();
})();
