/* MedExpert offline cache: pehli baar net par khule to app phone me cache ho jata hai,
   baad me net band ho tab bhi almari dikhegi. Data localStorage me hi rehta hai. */
const CACHE='medexpert-v1';
self.addEventListener('install',e=>{e.waitUntil(caches.open(CACHE).then(c=>c.addAll(['./','./index.html'])).then(()=>self.skipWaiting()).catch(()=>{}));});
self.addEventListener('activate',e=>{e.waitUntil(clients.claim());});
self.addEventListener('fetch',e=>{
  if(e.request.method!=='GET') return;
  e.respondWith(fetch(e.request).then(res=>{const copy=res.clone(); caches.open(CACHE).then(c=>c.put(e.request,copy)).catch(()=>{}); return res;}).catch(()=>caches.match(e.request)));
});
