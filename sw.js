/* ════════════════════════════════════════════════════════════════════
   Coordo'DF — Service Worker (v1.4.0)
   Fichier GÉNÉRÉ par dev/build.py à partir de dev/src/sw.js : ne pas le
   modifier à la main. L'application lit cette ligne d'en-tête pour savoir
   si une version plus récente est en ligne.
   ════════════════════════════════════════════════════════════════════ */
const CACHE_NAME = 'coordodf-v1-4-0';
const PRECACHE_URLS = ['./', 'index.html', 'manifest.json'];

self.addEventListener('install', event => {
  event.waitUntil(caches.open(CACHE_NAME)
    .then(cache => Promise.all(PRECACHE_URLS.map(u => cache.add(u).catch(() => null))))
    .then(() => self.skipWaiting()));
});
self.addEventListener('activate', event => {
  event.waitUntil(caches.keys()
    .then(keys => Promise.all(keys.filter(k => k !== CACHE_NAME).map(k => caches.delete(k))))
    .then(() => self.clients.claim()));
});
// Stale-while-revalidate sur les GET de même origine ; le contrôle de version (?maj=) passe toujours par le réseau.
self.addEventListener('fetch', event => {
  const req = event.request;
  if (req.method !== 'GET') return;
  const url = new URL(req.url);
  if (url.origin !== self.location.origin || url.searchParams.has('maj')) return;
  event.respondWith(caches.match(req).then(cached => {
    const fetched = fetch(req).then(res => {
      if (res && res.status === 200) { const copy = res.clone(); caches.open(CACHE_NAME).then(c => c.put(req, copy)); }
      return res;
    }).catch(() => null);
    return cached || fetched;
  }));
});
