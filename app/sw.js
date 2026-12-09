/* MedExpert offline cache v2: pehli baar net par khule to app phone me cache ho jata hai,
   baad me net band ho tab bhi almari dikhegi. Data localStorage me hi rehta hai.
   v2 isliye: purani cache wali copy phone me atak gayi thi to use saaf karne ke liye naya naam. */
const CACHE='medexpert-v2';
self.addEventListener('install',e=>{e.waitUntil(caches.open(CACHE).then(c=>c.addAll(['./','./index.html'])).then(()=>self.skipWaiting()).catch(()=>{}));});
self.addEventListener('activate',e=>{e.waitUntil(caches.keys().then(keys=>Promise.all(keys.filter(k=>k!==CACHE).map(k=>caches.delete(k)))).then(()=>clients.claim()));});
self.addEventListener('fetch',e=>{
  if(e.request.method!=='GET') return;
  e.respondWith(fetch(e.request).then(res=>{const copy=res.clone(); caches.open(CACHE).then(c=>c.put(e.request,copy)).catch(()=>{}); return res;}).catch(()=>caches.match(e.request)));
});
