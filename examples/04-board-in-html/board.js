import { words } from './words.js';

const $ = id => document.getElementById(id);
const w = words[ru ? 'ru' : 'en'];
const history = new Map();          // номер поезда -> последние скорости
let trains = [], chosen = null;

[$('h1').textContent, $('h2').textContent, $('h3').textContent] = [w.train, w.speed, w.place];

function draw() {
  const q = $('find').value.toLowerCase();
  const list = trains.filter(t => `${t.id} ${t.name} ${t.station}`.toLowerCase().includes(q));
  $('count').textContent = `${w.trains}: ${list.length}`;
  $('rows').replaceChildren(...list.map(t => {
    const tr = document.createElement('tr');
    tr.classList.toggle('on', t.id === chosen);
    for (const v of [t.id, t.name, t.speed, t.station || w.way]) {
      const td = document.createElement('td');
      td.textContent = v;
      tr.append(td);
    }
    tr.onclick = () => { chosen = t.id; draw(); };
    return tr;
  }));
  const t = trains.find(t => t.id === chosen);
  $('more').hidden = !t;
  if (t) {
    $('who').textContent = t.name;
    chart(history.get(t.id) ?? []);
  }
}

function chart(l) {
  const c = $('chart').getContext('2d');
  c.clearRect(0, 0, 240, 90);
  c.strokeStyle = '#2b5d8a';
  c.lineWidth = 2;
  c.beginPath();
  l.forEach((v, i) => c.lineTo(i * 4, 85 - v));
  c.stroke();
}

net.on('trains', list => {
  trains = list ?? [];
  for (const t of trains) {
    const l = history.get(t.id) ?? [];
    l.push(t.speed);
    history.set(t.id, l.slice(-60));
  }
  draw();
});
$('find').addEventListener('input', draw);
$('form').addEventListener('submit', async e => {
  e.preventDefault();
  const text = new FormData(e.target).get('text');
  const r = await net.request('say', chosen, text);
  $('note').textContent = r === 'ok' ? w.sent : w.no;
  if (r === 'ok') e.target.reset();
});
draw();
