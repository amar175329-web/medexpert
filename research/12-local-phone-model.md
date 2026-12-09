# 12 — Phone par Local Model: Research + Faisla
Date: 2026-12-09 · Sawal: ek aisa model jo phone par bina dikkat download ho jaye, photo phone se bahar na jaye, aur strip sahi se padhe. Dono gadbadiyan (privacy + accuracy) ek saath theek hon.

## 3 Options (tulna)

### Option A — PP-OCRv6 tiny (RapidOCR/PaddleOCR, ONNX Runtime Web) ⭐ SAHI RAHA
- **Kya hai:** do chhote model — detector (text kahan hai) + recognizer (text kya hai). Ye "samajhne wala AI" nahi, sirf **padhne wala OCR** hai — dawai ka naam/expiry invent nahi karta, jo chhapa hai wahi deta hai. Isiliye dawai ke liye sabse safe.
- **Size:** models ~6.2–6.4 MB (det 1.88 MB + rec 4.53 MB), runtime WASM ~14 MB. Kul pehli baar ~20 MB, **sirf tab download hoga jab user "Photo se padho" dabayega**, phir cache me rahega. Sources: textdet.com guide 2026-09-19 (PP-OCRv6 tiny det/rec sizes, runtime sizes), DEV techi article 2026-10-13 (PP-OCRv5 mobile browser ~20 MB, pehle istemal par hi download, 30 din cache).
- **Phone photo par:** ek test me Tesseract phone photo par "unusable" raha jabke PaddleOCR neural detector ne tilted/shadow wali photo bhi padhi (character error ~10–14% phone photo par, saaf scan par ~1%) — ye developer ka apna chhota test hai, benchmark nahi, apna test-list hamesha lazmi (source: DEV article 2026-10-13). Dawai strip ki accuracy abhi bhi **not verified** — 50–100 asli strips par field-wise test integration ke baad hoga.
- **Privacy:** image browser tab me hi decode/box/read hoti hai, koi request photo ko kahin nahi bhejti (source: textdet.com). Data training me istemal ka sawal hi nahi uthta.
- **Licence:** models + code Apache-2.0 (source: RapidOCR GitHub, PaddleOCR). Commercial istemal theek.
- **Browser SDK:** `ppu-paddle-ocr` (MIT, browser entry `ppu-paddle-ocr/web`, teen call: initialize → recognize → destroy) ya official `@paddleocr/paddleocr-js`. Integration me import-map/bundler ki taiyaari chahiye hogi — isliye ye agla build step hai, is research me install nahi kiya.
- **Kami:** Tesseract se zyada kaam hai (runtime bada 14 MB, WebGPU wala 27.8 MB — hum WASM wala halka raasta lenge). Puraane phone par single-thread WASM me page bhar OCR kuch second lega — theek hai.

### Option B — SmolVLM-256M (vision AI, Transformers.js browser me)
- **Size:** sabse chhota vision-language model, phir bhi **180 MB (WebGPU) / 248 MB (WASM)** download phone par (source: localmodel.run SmolVLM-256M-Instruct page). Ye "bina dikkat" nahi hai aam/first-time user ke phone ke liye.
- **Khatra dawai me:** ye text *samajhkar jawab* banata hai — naam/expiry galat "andaaz" se bhar sakta hai (hallucination). Dawai-expiry jaise mamle me invent karna khatarnak hai. OCR (Option A) invent nahi karta, isliye pehle OCR hi sahi hai.
- **Kab sochna:** agar kal ko photo se *samajhna* ho (jaise puri shelf dekhkar), tab bada model. Abhi nahi.

### Option C — ML Kit Text Recognition v2 (native Android app me)
- **Size:** bundled ~4 MB per script per architecture app me; unbundled Play Services se dynamic download (~260 KB app badhta hai) (source: Google ML Kit docs).
- **Khaas baat:** **Devanagari (Hindi) script officially supported** hai, Latin ke saath dono milenge (source: Google ML Kit languages page). Real-time perform karta hai Latin par zyadatar phone par.
- **Kami:** ye **Android native app** me chalta hai, browser PWA me nahi. Hamari production me native Android waise bhi aana hai exact-alarm reminder ke liye (plan/02) — tab ML Kit sabse aasan aur tez raasta hoga.
- **Privacy:** on-device, photo app se bahar nahi jati (source: Google docs, Play Services model download ek baar hota hai).

## Hamara maujuda Tesseract (already code me hai)
- Size ~7 MB pehli baar (core ~3.9 MB + eng data ~2.95 MB), saaf scan/document par theek, phone photo (tedhi/roshni) par kamzor (source: textdet.com tulna table, DEV article).
- Isliye Tesseract ko **fallback** rakhenge jab tak PP-OCR phone par asli strip test me pass na ho jaye.

## FAISLA (sifarish)
1. **Abhi (PWA prototype): Option A — PP-OCRv6 tiny ONNX (WASM wala ~20 MB kul)** Tesseract ke saath fallback ke roop me. Photo phone se bahar nahi, invent nahi karta, Apache-2.0, aam phone par download chalega.
2. **Baad me (native Android): Option C — ML Kit (Latin+Devanagari)** jab exact-alarm wala native app banega.
3. **SmolVLM abhi nahi** — 180 MB + hallucination risk dawai-expiry ke liye theek nahi.

## Integration ke steps (approval ke baad, agla build)
1. `ppu-paddle-ocr/web` (ya official `@paddleocr/paddleocr-js`) ko import-map/CDN se load karo, models `PP-OCRv6 tiny` det+rec (~6.4 MB) + WASM runtime (~14 MB) sirf OCR button dabane par lazy-load karo, cache headers `immutable` rakho.
2. `recognize(photo)` → text lines → wahi `parseDraft` (naam/expiry/batch) jo abhi Tesseract ke liye hai → confirm form.
3. Real strip test: 50–100 asli Indian strips (roshni/tedhi/mudi/cut alag-alag) par field-wise naapo — naam, expiry (MM/YY), batch alag gino. Bina test ke accuracy daava nahi.
4. Phone test: low-end Android Chrome par download time + ek scan ka time naapo; 20 MB se zyada lage to WebGPU off, WASM hi rakho.
5. Fail ho to Tesseract fallback + manual entry hamesha khuli rahegi (plan/03 Screen 4).

## Trust note
Ye research web sources par hai (Google ML Kit docs official, RapidOCR/PaddleOCR official GitHub Apache-2.0, textdet.com aur DEV developer tests). `ppu-paddle-ocr` ek third-party SDK hai — install karne se pehle uska package audit (size, repo, licence, koi tracking nahi) dekhkar hi lenge; tab tak code me kuch nahi badla gaya.

## Integration update (2026-12-09)
- Bj ne best option (PP-OCRv6 tiny) par aage badhne ko bola. `app/index.html` me primary local OCR PP-OCR joda gaya: `ppu-paddle-ocr@6.11.0/web` jsDelivr CDN + import-map (onnxruntime-web 1.26.0), WASM-only provider (WebGPU wala bada binary nahi), sirf button dabane par lazy download, service cache karke reuse. Fail ho to purana Tesseract fallback, phir manual entry.
- Verify: dono script blocks ka JS syntax OK, smoke test pass, CDN URLs HTTP 200, local server par page served. **Asli phone/strip par scan test abhi baaki hai** — accuracy abhi bhi not verified jab tak 50-100 strips par naapa na jaye.
