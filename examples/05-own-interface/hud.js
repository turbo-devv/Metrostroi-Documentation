const $ = id => document.getElementById(id);
const say = (a, b) => ru ? a : b;
const MAX = 90;                                   // конец шкалы, км/ч
const pen = $('dial').getContext('2d');
let shown = 0, target = 0, limit = null, start = null;

$('menu').textContent = say('Меню', 'Menu');
$('menu').addEventListener('click', () => page.send('menu'));

// угол стрелки: шкала идёт от 135 до 405 градусов
const angle = v => (135 + 270 * Math.min(v, MAX) / MAX) * Math.PI / 180;

function dial() {
  pen.clearRect(0, 0, 150, 150);
  for (let v = 0; v <= MAX; v += 10) {
    const a = angle(v), long = v % 30 === 0;
    pen.strokeStyle = limit !== null && v > limit ? '#e53935' : '#a4abb3';
    pen.lineWidth = long ? 3 : 2;
    pen.beginPath();
    pen.moveTo(75 + Math.cos(a) * (long ? 54 : 60), 75 + Math.sin(a) * (long ? 54 : 60));
    pen.lineTo(75 + Math.cos(a) * 68, 75 + Math.sin(a) * 68);
    pen.stroke();
  }
  const a = angle(shown);
  pen.strokeStyle = '#e53935';
  pen.lineWidth = 4;
  pen.beginPath();
  pen.moveTo(75 + Math.cos(a) * 26, 75 + Math.sin(a) * 26);
  pen.lineTo(75 + Math.cos(a) * 56, 75 + Math.sin(a) * 56);
  pen.stroke();
  pen.fillStyle = limit !== null && shown > limit + 1 ? '#e53935' : '#f1f3f5';
  pen.textAlign = 'center';
  pen.font = '800 26px Montserrat';
  pen.fillText(Math.round(shown), 75, 84);
  pen.fillStyle = '#a4abb3';
  pen.font = '600 12px Montserrat';
  pen.fillText(say('км/ч', 'km/h'), 75, 126);
}

function frame() {
  if (Math.abs(target - shown) > 0.05) {
    shown += (target - shown) * 0.2;              // стрелка идёт плавно
    dial();
  }
  requestAnimationFrame(frame);
}

function lamp(id, text, kind) {
  $(id).textContent = text;
  $(id).className = 'lamp ' + kind;
}

page.on('state', s => {
  $('time').textContent = s.time;
  $('desk').hidden = !s.driving;
  $('train').textContent = s.name ?? '';
  target = s.speed;
  lamp('doors', s.doors ? say('Двери открыты', 'Doors open') : say('Двери закрыты', 'Doors closed'), s.doors ? 'warn' : '');
});

page.on('ahead', a => {
  if (limit !== (a.limit ?? null)) {
    limit = a.limit ?? null;
    dial();
  }
  $('next').textContent = a.at ?? a.next ?? say('Конечная', 'The last one');
  if (a.at || !a.distance) {
    start = null;
    $('way').style.width = '100%';
    $('left').textContent = a.at ? say('Стоянка', 'At the platform') : '';
  } else {
    start = Math.max(start ?? a.distance, a.distance);
    $('way').style.width = Math.round(100 * (1 - a.distance / start)) + '%';
    $('left').textContent = a.distance > 1000 ? (a.distance / 1000).toFixed(1) + say(' км', ' km') : a.distance + say(' м', ' m');
  }
  $('people').textContent = say('Людей: ', 'People: ') + (a.people ?? 0);
  lamp('signal', a.red ? say('Красный', 'Red') + (a.signal ? ', ' + a.signal + say(' м', ' m') : '') : say('Путь свободен', 'All clear'), a.red ? 'bad' : 'good');
});

dial();
requestAnimationFrame(frame);
