/* =========================================================
   PROMOCIONES DEL MES  —  ¡Edite solo este archivo cada mes!
   ---------------------------------------------------------
   • banners: diapositivas grandes del carrusel (máx. 5 recomendado)
   • ofertas: tarjetas de productos en oferta
   • precio / precioAntes: escriba números (ej. 499) o null si
     prefiere mostrar "Precio especial, consúltenos".
   • stock: 'pocas' | 'disponible' | 'agotado'
   • imagen: archivo de assets/img/ilustraciones/, o una ruta
     completa (ej. 'assets/img/marca/equipo-cassette.webp')
   • alt: descripción de la imagen para Google y lectores de
     pantalla (qué se ve en ella, en una frase corta)
   • color del banner: 'navy' | 'naranja' | 'azul'
   IMPORTANTE: el contenido actual es de EJEMPLO. Confirme
   precios y condiciones antes de publicar.
   ========================================================= */
window.PROMOCIONES = {
  mes: 'Diciembre',
  vigencia: 'Válido hasta el 31 de diciembre de 2026 o hasta agotar existencias.',

  /* Texto de la franja superior */
  franja: 'Promociones de diciembre en aires acondicionados y materiales',

  banners: [
    {
      etiqueta: 'Promo del mes',
      titulo: 'La forma más rápida de climatizar tu espacio',
      texto: 'Equipos LG, Hisense y Royal de 9,000 a 24,000 BTU. Frescura y ahorro de energía para tu hogar u oficina.',
      boton: 'Quiero esta promo',
      mensaje: 'Hola Mr. Pronto, me interesa la promoción de Mini Split Inverter de este mes.',
      imagen: 'assets/img/marca/equipo-split.webp',
      alt: 'Unidad interior de aire acondicionado split de pared',
      color: 'navy',
    },
    {
      etiqueta: 'Combo instalador',
      titulo: 'Todo para tu instalación en un solo pedido',
      texto: 'Tubería de cobre, aislante, soportería y refrigerante. Pide tu combo completo y ahorra tiempo en obra.',
      boton: 'Cotizar combo',
      mensaje: 'Hola Mr. Pronto, quiero cotizar el combo instalador (cobre + aislante + soportería + refrigerante).',
      imagen: 'tuberia-cobre.svg',
      alt: 'Rollo de tubería de cobre para instalación de aire acondicionado',
      color: 'naranja',
    },
    {
      etiqueta: 'Nuevo · Exportación',
      titulo: 'Despachamos a las islas del Caribe',
      texto: 'Equipos y materiales de refrigeración desde Panamá para contratistas y distribuidores del Caribe.',
      boton: 'Cotizar envío',
      mensaje: 'Hola Mr. Pronto, quiero cotizar equipos/materiales con envío al Caribe. Isla/país:',
      imagen: 'caribe.svg',
      alt: 'Ruta de envío marítimo y aéreo desde Panamá hacia las islas del Caribe',
      color: 'azul',
    },
  ],

  ofertas: [
    {
      nombre: 'Mini Split Inverter 12,000 BTU',
      marca: 'LG',
      descripcion: 'Ideal para habitaciones de hasta 20 m².',
      imagen: 'assets/img/marca/equipo-split.webp',
      precio: null,
      precioAntes: null,
      etiqueta: 'Más vendido',
      stock: 'pocas',
    },
    {
      nombre: 'Mini Split Inverter 18,000 BTU',
      marca: 'Hisense',
      descripcion: 'Para salas y oficinas medianas.',
      imagen: 'assets/img/marca/equipo-split.webp',
      precio: null,
      precioAntes: null,
      etiqueta: 'Oferta',
      stock: 'disponible',
    },
    {
      nombre: 'Multi Split 2 o 3 ambientes',
      marca: 'Royal',
      descripcion: 'Una condensadora para varias habitaciones.',
      imagen: 'multi-split.svg',
      precio: null,
      precioAntes: null,
      etiqueta: 'Oferta',
      stock: 'disponible',
    },
    {
      nombre: 'Combo instalador',
      marca: 'Materiales',
      descripcion: 'Cobre ASTM B280 + aislante + soportería.',
      imagen: 'tuberia-cobre.svg',
      precio: null,
      precioAntes: null,
      etiqueta: 'Combo',
      stock: 'disponible',
    },
    {
      nombre: 'Refrigerante R-410A / R-32',
      marca: 'Materiales',
      descripcion: 'Cilindros para carga y mantenimiento.',
      imagen: 'refrigerantes.svg',
      precio: null,
      precioAntes: null,
      etiqueta: 'Oferta',
      stock: 'pocas',
    },
  ],
};
