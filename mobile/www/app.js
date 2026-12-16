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
