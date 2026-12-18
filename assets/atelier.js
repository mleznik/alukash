// Local previews need an explicit filename. Hosted pages use the directory URL.
if (location.protocol === 'file:') {
  for (const link of document.querySelectorAll('.languages a')) {
    link.href += 'index.html';
  }
} else if (location.pathname.endsWith('/index.html')) {
  const home = new URL(location.href);
  home.pathname = home.pathname.slice(0, -'index.html'.length);
  history.replaceState(history.state, '', home);
}

const language = document.documentElement.lang;
const russian = language === 'ru';
const materials = russian
  ? { canvas: 'Холст, масло', hardboard: 'Оргалит, масло', cardboard: 'Картон, масло' }
  : { canvas: 'Oil on canvas', hardboard: 'Oil on hardboard', cardboard: 'Oil on cardboard' };

const images = new URL('../images/', document.currentScript.src);
const gallery = document.querySelector('#gallery');
const filters = document.querySelectorAll('[data-group]');
const viewer = document.querySelector('dialog');
const original = document.querySelector('#original');
const image = original.querySelector('img');
let visible = paintings;
let sequence = paintings;
let position = 0;

function full(work) {
  return new URL('full/' + encodeURIComponent(work.file), images).href;
}

function card(work) {
  const link = document.createElement('a');
  link.href = full(work);
  link.dataset.id = work.id;
  const preview = new Image(work.width, work.height);
  preview.loading = 'lazy';
  preview.src = new URL('atelier/' + work.id + '.webp', images).href;
  preview.alt = '';
  const caption = document.createElement('small');
  caption.textContent = work.year + '  /  ' + materials[work.support];
  link.append(preview, work[language], caption);
  return link;
}

function filter(group) {
  for (const button of filters) {
    button.setAttribute('aria-pressed', button.dataset.group === group);
  }
  visible = paintings.filter(work => group === 'all' || group === work.group);
  gallery.replaceChildren(...visible.map(card));
}

filters.forEach(button => button.onclick = () => filter(button.dataset.group));
filter('all');

function show(index) {
  position = (index + sequence.length) % sequence.length;
  const work = sequence[position];
  original.href = full(work);
  image.src = original.href;
  image.alt = work[language];
  document.querySelector('#title').textContent = image.alt;
  document.querySelector('#details').textContent = [
    work.year, materials[work.support], work.size + (russian ? ' см' : ' cm')
  ].join(' · ');
}

document.querySelector('main').addEventListener('click', event => {
  const link = event.target.closest('a[data-id]');
  if (!link || event.metaKey || event.ctrlKey || event.shiftKey || event.altKey || !viewer.showModal) return;
  event.preventDefault();
  sequence = gallery.contains(link) ? visible : paintings;
  show(sequence.findIndex(work => work.id === Number(link.dataset.id)));
  viewer.showModal();
});

document.querySelector('#prev').onclick = () => show(position - 1);
document.querySelector('#next').onclick = () => show(position + 1);
viewer.addEventListener('keydown', event => {
  if (event.key === 'ArrowLeft') show(position - 1);
  if (event.key === 'ArrowRight') show(position + 1);
});

let start;
original.addEventListener('touchstart', event => {
  start = event.touches.length === 1 ? event.touches[0] : null;
});
original.addEventListener('touchend', event => {
  if (!start) return;
  const dx = event.changedTouches[0].clientX - start.clientX;
  const dy = event.changedTouches[0].clientY - start.clientY;
  if (Math.abs(dx) > Math.max(50, Math.abs(dy))) {
    event.preventDefault();
    show(position + (dx < 0 ? 1 : -1));
  }
});
