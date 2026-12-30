const $ = id => document.getElementById(id);
const say = (a, b) => ru ? a : b;
const title = r => ru ? r.name : r.en;
let data = null, tab = 'me';

const TABS = { me: say('Обо мне', 'About me'), ranks: say('Звания', 'Ranks'), top: say('Рекорды', 'Records') };
for (const [id, text] of Object.entries(TABS)) {
  const b = document.createElement('button');
  b.textContent = text;
  b.dataset.id = id;
  b.addEventListener('click', () => { tab = id; draw(); });
  $('tabs').append(b);
}

// строит элемент: el('td', { class: 'n' }, 'текст', другойЭлемент)
function el(tag, attrs = {}, ...kids) {
  const e = document.createElement(tag);
  for (const [k, v] of Object.entries(attrs)) e.setAttribute(k, v);
  e.append(...kids.map(k => typeof k === 'object' ? k : String(k)));
  return e;
}
const card = (value, text) => el('div', { class: 'card' }, el('b', {}, value), el('small', {}, text));

const VIEW = {
  me({ me }) {
    const hours = Math.floor(me.seconds / 3600), minutes = Math.floor(me.seconds % 3600 / 60);
    return el('div', { class: 'cards' },
      card(me.stations, say('станций', 'stations')),
      card(me.km.toFixed(1), say('километров', 'kilometres')),
      card(`${hours}:${String(minutes).padStart(2, '0')}`, say('время в пути', 'time on the way')),
      card(me.reds, say('проездов красного', 'red signals passed')));
  },
  ranks({ ranks, rank }) {
    return el('table', {}, ...ranks.map((r, i) => el('tr', { class: i + 1 === rank ? 'me' : '' },
      el('td', {}, title(r)), el('td', {}, el('small', {}, say('вагонов до ', 'cars up to ') + r.cars)), el('td', { class: 'n' }, r.need))));
  },
  top({ top, me, ranks }) {
    return el('table', {}, ...top.map((p, i) => el('tr', { class: p.name === me.name ? 'me' : '' },
      el('td', {}, i + 1), el('td', {}, p.name), el('td', {}, el('small', {}, title(ranks[p.rank - 1]))), el('td', { class: 'n' }, p.xp))));
  },
};

function draw() {
  for (const b of $('tabs').children) b.classList.toggle('on', b.dataset.id === tab);
  if (data) $('body').replaceChildren(VIEW[tab](data));
}

page.on('show', (d, fresh) => {
  if (!d) return;
  data = d;
  const now = d.ranks[d.rank - 1], next = d.ranks[d.rank];
  $('badge').textContent = d.rank;
  $('badge').classList.toggle('new', Boolean(fresh));
  $('rank').textContent = title(now);
  $('done').style.width = (next ? 100 * (d.me.xp - now.need) / (next.need - now.need) : 100) + '%';
  $('next').textContent = next ? `${say('Опыт', 'Experience')}: ${d.me.xp} / ${next.need}` : `${say('Опыт', 'Experience')}: ${d.me.xp}`;
  draw();
});
draw();
