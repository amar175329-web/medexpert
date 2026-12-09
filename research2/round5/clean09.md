# Round5 Agent 09 (cleaned)

Tech feasibility research chalu — official docs (web.dev, MDN, Apple, ML Kit, caniuse) se har claim verify karke ~1000 words ki report dunga, file nahi likhunga.
Kuch searches rate-limited hue, to ab official pages direct fetch karke verify karta hoon — MDN/caniuse/Chrome docs.
Background Sync aur fallback ke official issues mil gaye. Ab caniuse support numbers aur web-OCR option check karta hoon.
# MedExpert — TECH FEASIBILITY (PWA) Report

## Verdict
PWA-first feasible hai: offline medicine list, camera scan aur Android Chrome push chal sakte hain. Lekin **bina server ke exact-time dose reminder PWA me documented shipping support nahi mila**. Server Web Push timing bhi guaranteed-exact nahi hai, isliye reminder ko critical feature manna hai to native fallback plan shuru se rakho.

## 1. PWA Push Notifications
**Android Chrome/Web Push flow:** User gesture par permission → Push API subscription (VAPID public key) → browser push-service endpoint+keys deta hai, app use server par store karta hai → server encrypted/signed Web Push request push-service ko bhejta hai → device par service worker `push` event wake hota hai → `showNotification()` se notification dikhta hai. Device offline ho to push-service TTL tak queue karta hai. Browsers abhi silent push allow nahi karte — notification dikhana zaroori hai. Source: https://web.dev/articles/push-notifications-overview

**iOS limit:** iOS/iPadOS 16.4+ par Web Push sirf **Home Screen web app** (standalone add kiya hua) ke liye hai; Safari tab se nahi. Permission user interaction ke baad hi mangna hai, aur notification turant dikhana padta hai — nahi dikhaya to Safari permission revoke kar sakta hai. Sources: https://developer.apple.com/documentation/usernotifications/sending-web-push-notifications-in-web-apps-and-browsers , https://webkit.org/blog/13878/web-push-for-web-apps-on-ios-and-ipados/

## 2. Bina Server Local Dose Reminder?
**Shipping PWA me reliable nahi — not verified nahi, documented negative hai.** Chrome ka Notification Triggers API (`showTrigger`/`TimestampTrigger`) bilkul isi kaam ke liye tha, lekin Chrome ne development **end** kar diya; status table me Launch = "Not started", sirf experimental flag/origin-trial raha. Sources: https://developer.chrome.com/docs/web-platform/notification-triggers

MDN ke anusar page se banayi gayi non-persistent notification page lifetime se bandhi hoti hai; service-worker persistent notification page band hone ke baad bhi rehti hai, lekin use **future time par schedule** karne ka shipping API documented nahi mila. Source: https://developer.mozilla.org/en-US/docs/Web/API/Notifications_API

Chrome khud likhta hai: Push API time/location condition ke liye reliable nahi, network/doze delay kar sakta hai. Yahi wajah hai ki server-push dose reminder "exact" promise nahi de sakta. Source: https://developer.chrome.com/docs/web-platform/notification-triggers

## 3. Background Sync / Periodic Sync ki Haqiqat
**One-off Background Sync:** failed request ko IndexedDB outbox me daal kar connectivity return hone par retry; retry par exponential backoff. Support Chromium-side hai — Chrome 49+, Safari/iOS aur Firefox me nahi (caniuse). Sources: https://developer.chrome.com/blog/background-sync , https://caniuse.com/background-sync

**Periodic Background Sync:** Sirf **installed + launched** PWA me, engagement score > 0 par; Chrome timing decide karta hai (developer ka `minInterval` sirf minimum hai), power/connectivity aur pehle-used network bhi control karta hai. Isliye isey minute-accurate dose trigger nahi mana ja sakta. Source: https://developer.chrome.com/docs/capabilities/periodic-background-sync

## 4. Offline Storage (IndexedDB / SW Cache)
Service worker + Cache Storage API se app assets offline cache hote hain; IndexedDB se structured data (medicine list) offline store hota hai. Sources: https://web.dev/articles/service-workers-cache-storage , https://developer.mozilla.org/en-US/docs/Web/API/IndexedDB_API/Using_IndexedDB

Seemaen (MDN quotas page): quota browser/device dependent hai — Chromium origins ko total disk ka ~60% tak, Safari browser-app ~60%, embedded WebKit ~15%, Firefox best-effort me 10% disk ya 10 GiB group limit. Default storage **best-effort/evictable** hai: storage-pressure par browser least-recently-used origin ka data poora delete kar sakta hai. `navigator.storage.persist()` se persistent mil sakta hai, lekin Chromium history dekh kar auto approve/deny karta hai, Firefox popup dikhata hai. Safari me tracking-prevention on ho to 7 din bina interaction par script-data evict hota hai. Private browsing me data aam taur par session end par delete hota hai. Source: https://developer.mozilla.org/en-US/docs/Web/API/Storage_API/Storage_quotas_and_eviction_criteria

## 5. Camera Scan + Barcode
`getUserMedia()` widely available hai, lekin **HTTPS secure context + user permission** lazmi hai; rear camera ke liye `facingMode: "environment"` use hota hai. Source: https://developer.mozilla.org/en-US/docs/Web/API/MediaDevices/getUserMedia

`BarcodeDetector` Chrome 83+ me launched hai, Android par Google Play Services chahiye, formats `getSupportedFormats()` se check hote hain. Lekin MDN isey experimental/limited availability kehta hai; caniuse ke anusar Chrome Android par supported, Firefox/Safari/iOS par not supported ya disabled-by-default hai. Chrome khud kehta hai API har user par guaranteed nahi — JS-library fallback rakho. Sources: https://developer.chrome.com/docs/capabilities/shape-detection , https://developer.mozilla.org/en-US/docs/Web/API/BarcodeDetector , https://caniuse.com/mdn-api_barcodedetector

## 6. On-device OCR — ML Kit
Google ke official page ke anusar ML Kit **free/no-cost** hai, poora processing on-device/offline hota hai. Text Recognition v2 par **sirf iOS aur Android tabs** hain — web/PWA version official page par nahi mila, isliye **ML Kit PWA me direct use not verified**. Ek fayda: v2 Devanagari script support karta hai. Sources: https://developers.google.com/ml-kit/guides , https://developers.google.com/ml-kit/vision/text-recognition/v2

Browser-OCR fallback option: Tesseract.js — pure-JS port, browser me chalta hai, 100+ languages ka daava karta hai. Indian medicine strips par iski accuracy/perf **not verified** (test chahiye). Source: https://tesseract.projectnaptha.com/

## 7. Fallback Options (sirf documented limitations)
**Native Android app:** `AlarmManager` exact alarm precise time par de sakta hai, lekin Android 12+ par permission chahiye; Android 13+ target fresh installs par `SCHEDULE_EXACT_ALARM` default-denied hai, user ko Settings me grant karna padega, revoke hone par saare alarms cancel ho jate hain. Sources: https://developer.android.com/develop/background-work/services/alarms , https://developer.android.com/about/versions/14/changes/schedule-exact-alarms

**WhatsApp (Meta official):** User opt-in lazmi hai. Free-form service message sirf 24-hour customer-service window (user ke message/call se reset) me ja sakta hai; window band ho to sirf **pre-approved template message** ja sakta hai. Dose reminder proactive hai, isliye aam free-form rasta nahi chalega — template approval flow lagega. Sources: https://developers.facebook.com/documentation/business-messaging/whatsapp/messages/send-messages , https://developers.facebook.com/documentation/business-messaging/whatsapp/templates/overview

**SMS (India):** DLT/registration, cost, delivery rules — is research me official source se **not verified**; koi andaza nahi lagaya gaya.

## Open Questions (next step se pehle)
1. Target users Android-Chrome kitne hain vs iOS? iOS par Home-Screen install friction accept hoga?
2. Server-push dose reminder ki real-device latency/doze-delay test bina — "exact time" claim risky hai.
3. Indian medicine strips par BarcodeDetector (Chrome Android) aur Tesseract.js ki asal accuracy — device test chahiye.
4. Agar reminder miss hona unacceptable hai, to native Android exact-alarm app kab plan me aayega?
