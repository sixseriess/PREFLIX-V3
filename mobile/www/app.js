import { Browser } from '@capacitor/browser';

const platforms = [
  {name:'Tubi',desc:'Free movies and television',url:'https://tubitv.com/',tag:'FREE',icon:'T',style:'tubi',categories:['movies','shows']},
  {name:'Pluto TV',desc:'Live channels and on-demand',url:'https://pluto.tv/',tag:'FREE',icon:'P',style:'pluto',categories:['movies','shows','live']},
  {name:'Plex',desc:'Free streaming and media library',url:'https://watch.plex.tv/',tag:'FREE',icon:'P',style:'plex',categories:['movies','shows','live']},
  {name:'CBC Gem',desc:'Canadian shows and originals',url:'https://gem.cbc.ca/',tag:'CANADA',icon:'G',style:'cbc',categories:['movies','shows','live']},
  {name:'NFB',desc:'Films and documentaries',url:'https://www.nfb.ca/film/',tag:'FREE',icon:'N',style:'nfb',categories:['movies']},
  {name:'YouTube',desc:'Videos, music and creators',url:'https://www.youtube.com/',tag:'VIDEO',icon:'▶',style:'youtube',categories:['movies','shows','anime','music']},
  {name:'YouTube Music',desc:'Music, mixes and playlists',url:'https://music.youtube.com/',tag:'MUSIC',icon:'♫',style:'youtube',categories:['music']},
  {name:'Netflix',desc:'Subscription streaming',url:'https://www.netflix.com/',tag:'SUBSCRIPTION',icon:'N',style:'netflix',categories:['movies','shows','anime']},
  {name:'Crunchyroll',desc:'Anime streaming platform',url:'https://www.crunchyroll.com/',tag:'SERVICE',icon:'C',style:'crunchy',categories:['anime']},
  {name:'Apple TV',desc:'Apple shows and movies',url:'https://tv.apple.com/',tag:'SUBSCRIPTION',icon:'TV',style:'apple',categories:['movies','shows']}
];

const list = document.querySelector('#platform-list');
const search = document.querySelector('#search');
const empty = document.querySelector('#empty');
const count = document.querySelector('#result-count');
const title = document.querySelector('#list-title');
let activeCategory = 'all';

function render() {
  const term = search.value.trim().toLowerCase();
  const filtered = platforms.filter(item => {
    const categoryMatch = activeCategory === 'all' || item.categories.includes(activeCategory);
    const textMatch = [item.name,item.desc,item.tag].join(' ').toLowerCase().includes(term);
    return categoryMatch && textMatch;
  });
  list.innerHTML = filtered.map(item => `
    <button class="platform-card" data-url="${item.url}" aria-label="Open ${item.name}">
      <span class="platform-icon ${item.style}">${item.icon}</span>
      <span class="platform-info"><strong>${item.name}</strong><small>${item.desc}</small></span>
      <span class="platform-tag">${item.tag}</span><span class="platform-arrow">↗</span>
    </button>`).join('');
  empty.classList.toggle('hidden',filtered.length !== 0);
  count.textContent = filtered.length + (filtered.length === 1 ? ' PLATFORM' : ' PLATFORMS');
  title.textContent = activeCategory === 'all' ? 'Popular platforms' : activeCategory[0].toUpperCase()+activeCategory.slice(1);
}

async function openUrl(url) {
  if (!/^https:\/\//i.test(url)) return;
  try { await Browser.open({url,presentationStyle:'fullscreen'}); }
  catch { window.open(url,'_blank','noopener'); }
}

document.addEventListener('click',event => {
  const link = event.target.closest('[data-url]');
  if (link) openUrl(link.dataset.url);
  const category = event.target.closest('[data-category]');
  if (category) {
    activeCategory = category.dataset.category;
    document.querySelectorAll('[data-category]').forEach(button => button.classList.toggle('active',button === category));
    document.querySelectorAll('[data-tab]').forEach(button => button.classList.toggle('active',button.dataset.tab === activeCategory || (activeCategory === 'all' && button.dataset.tab === 'home')));
    render();
  }
  const tab = event.target.closest('[data-tab]');
  if (tab) {
    const next = tab.dataset.tab;
    activeCategory = next === 'home' ? 'all' : next;
    document.querySelectorAll('[data-tab]').forEach(button => button.classList.toggle('active',button === tab));
    document.querySelectorAll('[data-category]').forEach(button => button.classList.toggle('active',button.dataset.category === activeCategory));
    render();
    window.scrollTo({top:0,behavior:'smooth'});
  }
});
search.addEventListener('input',render);
render();


// Tiny, low-contrast snowfall: intentionally subtle for small phone screens.
function startSnowfall() {
  const canvas = document.querySelector('#snowfall');
  if (!canvas || window.matchMedia('(prefers-reduced-motion: reduce)').matches) return;
  const context = canvas.getContext('2d', { alpha: true });
  if (!context) return;

  let width = 0;
  let height = 0;
  let flakes = [];
  let frame = 0;
  let paused = document.hidden;

  function resize() {
    const ratio = Math.min(window.devicePixelRatio || 1, 1.5);
    width = window.innerWidth;
    height = window.innerHeight;
    canvas.width = Math.round(width * ratio);
    canvas.height = Math.round(height * ratio);
    context.setTransform(ratio, 0, 0, ratio, 0, 0);
    const amount = Math.max(16, Math.min(34, Math.round(width / 13)));
    flakes = Array.from({ length: amount }, () => ({
      x: Math.random() * width,
      y: Math.random() * height,
      radius: 0.45 + Math.random() * 0.75,
      speed: 0.22 + Math.random() * 0.38,
      drift: (Math.random() - 0.5) * 0.18,
      alpha: 0.16 + Math.random() * 0.28
    }));
  }

  function draw() {
    if (paused) return;
    context.clearRect(0, 0, width, height);
    for (const flake of flakes) {
      context.beginPath();
      context.arc(flake.x, flake.y, flake.radius, 0, Math.PI * 2);
      context.fillStyle = 'rgba(238,244,255,' + flake.alpha + ')';
      context.fill();
      flake.y += flake.speed;
      flake.x += flake.drift;
      if (flake.y > height + 3) {
        flake.y = -3;
        flake.x = Math.random() * width;
      }
      if (flake.x < -3) flake.x = width + 3;
      if (flake.x > width + 3) flake.x = -3;
    }
    frame = window.requestAnimationFrame(draw);
  }

  function setPaused() {
    paused = document.hidden;
    if (paused) {
      window.cancelAnimationFrame(frame);
      context.clearRect(0, 0, width, height);
    } else {
      draw();
    }
  }

  resize();
  draw();
  window.addEventListener('resize', resize, { passive: true });
  document.addEventListener('visibilitychange', setPaused);
}

startSnowfall();
