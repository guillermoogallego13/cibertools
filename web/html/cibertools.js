// cibertools.js - Tabla periódica y CRUD contra la API /api/herramientas
const API = '/api/herramientas';
const FAMILIAS = {
  reconocimiento: ['Reconocimiento', '#7fd3ff'], web: ['Auditoría web', '#ffd166'],
  explotacion: ['Explotación', '#ff8fa3'], contrasenas: ['Contraseñas', '#c3a6ff'],
  inalambricas: ['Inalámbricas', '#9ef0c8'], red: ['Análisis de red', '#a0c4ff'],
  deteccion: ['Detección (IDS/SIEM)', '#ffb38a'], forense: ['Forense y reversing', '#e0e0e0'],
  bastionado: ['Bastionado', '#b8f27c'], cripto: ['Criptografía y VPN', '#f7a8f0'],
};
let herramientas = [];
let actual = null;            // número de la herramienta abierta (null = nueva)
const ocultas = new Set();    // familias desactivadas en la leyenda

const $ = (s) => document.querySelector(s);
const form = $('#formulario');

async function cargar() {
  const r = await fetch(API);
  herramientas = await r.json();
  pintar();
  $('#estado').textContent = herramientas.length + ' herramientas en la base de datos';
}

function pintar() {
  const tabla = $('#tabla');
  tabla.innerHTML = '';
  const casillas = {};
  herramientas.forEach((h) => { casillas[h.periodo + '-' + h.grupo] = h; });
  const maxPeriodo = Math.max(4, ...herramientas.map((h) => h.periodo));
  for (let p = 1; p <= maxPeriodo; p++) {
    for (let g = 1; g <= 18; g++) {
      const h = casillas[p + '-' + g];
      const div = document.createElement('div');
      if (!h) { div.className = 'celda vacia'; tabla.appendChild(div); continue; }
      div.className = 'celda' + (ocultas.has(h.familia) ? ' apagada' : '');
      div.style.background = (FAMILIAS[h.familia] || ['', '#ccc'])[1];
      div.title = h.nombre + ' · ' + (FAMILIAS[h.familia] || [h.familia])[0];
      div.innerHTML = '<span class="num"></span><span class="sim"></span><span class="nom"></span>';
      div.querySelector('.num').textContent = h.numero;
      div.querySelector('.sim').textContent = h.simbolo;
      div.querySelector('.nom').textContent = h.nombre;
      div.onclick = () => abrir(h);
      tabla.appendChild(div);
    }
  }
  const ley = $('#leyenda');
  ley.innerHTML = '';
  Object.entries(FAMILIAS).forEach(([clave, [texto, color]]) => {
    const li = document.createElement('li');
    li.textContent = texto;
    li.style.background = color;
    if (ocultas.has(clave)) li.className = 'inactiva';
    li.onclick = () => { ocultas.has(clave) ? ocultas.delete(clave) : ocultas.add(clave); pintar(); };
    ley.appendChild(li);
  });
}

function abrir(h) {
  form.reset();
  $('#error').textContent = '';
  actual = h ? h.numero : null;
  $('#ficha-titulo').textContent = h ? h.nombre : 'Nueva herramienta';
  $('#btn-borrar').style.display = h ? '' : 'none';
  if (h) Object.keys(h).forEach((k) => { if (form.elements[k]) form.elements[k].value = h[k] ?? ''; });
  else form.elements.numero.value = Math.max(0, ...herramientas.map((x) => x.numero)) + 1;
  $('#ficha').showModal();
}

async function guardar(ev) {
  ev.preventDefault();
  const datos = Object.fromEntries(new FormData(form).entries());
  const r = await fetch(actual === null ? API : API + '/' + actual, {
    method: actual === null ? 'POST' : 'PUT',
    headers: { 'Content-Type': 'application/json' },
    body: JSON.stringify(datos),
  });
  if (!r.ok) { $('#error').textContent = (await r.json()).error; return; }
  $('#ficha').close();
  cargar();
}

async function borrar() {
  if (actual === null || !confirm('¿Borrar esta herramienta?')) return;
  await fetch(API + '/' + actual, { method: 'DELETE' });
  $('#ficha').close();
  cargar();
}

Object.entries(FAMILIAS).forEach(([clave, [texto]]) => form.elements.familia.add(new Option(texto, clave)));
form.addEventListener('submit', guardar);
$('#btn-nueva').onclick = () => abrir(null);
$('#btn-cerrar').onclick = () => $('#ficha').close();
$('#btn-borrar').onclick = borrar;
cargar();
