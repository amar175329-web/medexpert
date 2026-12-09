# 02 — TRD: Tech Plan (prototype se production)
Basis: (source: research/10 §5, research/11 TRD, research/09 §4/§5/§6). Legal advice nahi.

## 1. Abhi prototype (Phase-2 se pehle wala haqiqat)
- Single-file PWA `app/index.html`, no build step; data browser `localStorage` key `medexpert_v1` me (fields: profiles, meds, medId, log) (source: AGENTS.md, app/index.html `seed()`).
- Photo sirf preview hai — AI padhna **nahi** juda, naam/expiry haath se confirm hota hai (source: app/index.html footer, HANDOFF.md).
- Dose due sirf app khuli ho tab dikhta hai; Notification permission par `setInterval` se check hota hai — band app me pakka nahi (source: app/index.html lines 224-240).

**Phase-2a update (2026-12-09, Bj approval ke baad prototype me joda):** batch/FEFO stock (printed+opened expiry, took-one pehle-expire pack se + undo snapshot), snooze 30 min, taken/skipped alag status, audit log section. Baaki abhi bhi baaki: viewer server-side block backend ke saath aayega, PDF sirf print hai (JSON export free hai), Gemini/backend nahi juda.

## 2. Production architecture (sifarish, Bj approval baaki)
- **PWA-first, offline-first:** list/cache service-worker + IndexedDB me pehle save, sync baad me optional — cloud-first kabhi nahi (source: research/10 §1 Dosecast seekh, research/11 TRD).
- **Backend kab aayega:** family sharing, multi-device sync, caregiver alert, server push ke liye backend API lazmi hoga (auth, CRUD, scan, export) — spec 04 me (source: research/11 TRD).
- **Photo scan path:** phone camera (getUserMedia, HTTPS+permission lazmi) → server par Gemini **paid tier** → draft fields wapas → user confirm screen → save (source: research/10 §5, research/11 TRD).
  - ML Kit web/PWA par direct use **not verified** (official page nahi mila) — isliye server-side hi plan (source: research/10 §5).
  - Browser fallback Tesseract.js test karke hi rakha jayega; Indian strips par accuracy **not verified** (source: research/10 §5).

## 2b. Local OCR Option (2026-12-09 Bj ke sawal par — sabse safe, data bahar nahi)
- **Browser-local Tesseract.js** prototype me joda gaya: photo device par hi padhi jati hai, koi server/third-party ko nahi jati, koi data training me istemal nahi hota. Ye sirf **draft** banata hai (naam/expiry/batch guess), user confirm karega tabhi save hoga.
- Accuracy Indian strips par **not verified** hai (research/10 §5) — apna test bina daava nahi. Isliye local OCR + confirm = V1 safe tareeka; zyada accuracy chahiye to baad me apne server par self-hosted vision model (data tumhare control me) ya paid zero-retention cloud socha jayega.
- **Improve karne ke liye data:** dusre users ka health data bina unki saaf consent (opt-in) ke kabhi training/improve ke liye istemal nahi hoga — ye DPDP consent rule hai. Apne personal use/test strips (bina asal patient data) se app improve karna theek hai.

## 3. Gemini rule (pakka)
- Sirf **PAID tier**. Free/unpaid tier me content improve me use ho sakta hai, human reviewers dekh sakte hain — health data free tier par **kabhi nahi** (source: research/09 §6, research/11 TRD).
- Paid par bhi logs default **max 55 din** reh sakte hain (7/14/28/55 choose kar sakte ho); logs share kabhi nahi; guaranteed zero-retention ke liye Vertex AI sochna padega (source: research/09 §6).
- Consent screen ke baad hi photo server jayegi (source: research/11 TRD).

## 4. OCR accuracy imaandari (daava = 0 jab tak apna test na ho)
- Published ek pakka % nahi mila — MIRAGE zero-shot bahut kam, RxScribe me alag score, fine-tuned lab data par hi zyada (source: research/09 §4). Isliye:
- Apni test-list: **50–100 asli Indian strips/reports, alag strata** (roshni, mudna, cut strip, haath-parcha) par field-wise exact-match + hallucination alag gino (source: research/09 §4, research/11 TRD).
- Test bina koi accuracy number app/marketing me **nahi** likhega. Har scan ke baad confirm screen lazmi (source: research/10 §1).

## 5. Reminder — sabse bada tech risk, imaandari se
- **PWA me bina server exact-time local reminder documented support nahi mila**; Chrome Notification Triggers band hai; server push bhi exact nahi (network/doze delay) (source: research/10 §5, research/11 TRD).
- Isliye production raasta: **(a)** pehle pichle server Web Push + in-app due list (app khuli ho to pakka dikhega), **(b)** native Android exact-alarm app Phase-2b me jab reliability test ho jaye (source: research/11 TRD).
  - Android 14 exact-alarm permission chahiye; pehli baar test-wizard: DND, battery-unrestricted, exact-alarm permission check (sabse important bola gaya hai) (source: research/10 §1, §5).
- iOS PWA push sirf home-screen installed PWA (16.4+) par, permission user gesture ke baad (source: research/10 §5).
- WhatsApp alert sirf **opt-in + pre-approved template** se (24h window rule); free-form proactive msg nahi jata (source: research/10 §5, research/11 TRD). SMS India DLT rules is round me **not verified** (source: research/10 §5).
- Design rule: snooze/taken **notification par hi** (app kholna mandatory nahi), zyada se zyada 1 repeat, taken ke baad pura silence (source: research/10 §1/§3).

## 6. Storage / offline tech
- IndexedDB + service-worker cache offline kaam karega, lekin default storage **best-effort/evictable** hai — browser pressure par pura origin delete ho sakta hai; `navigator.storage.persist()` apply karna hoga, guarantee Chrome criteria par hai (source: research/10 §5, research2/round5/clean09).
- Isliye: roz auto-local backup + ek-tap JSON export hamesha free (source: research/10 §1).

## 7. Kanoon-tech seam (wording = intended-use)
- App wording rakho: "aapke likhe record ki yaad-dilana / ghar ke stock ki list / parcha ki copy" — "manage karega/bachaega/sahi dawai batayega" wali bhasha CDSCO zone badal sakti hai (source: research/11 TRD, research/10 §4).
- Exact MDSW class CDSCO se confirm hoga — abhi **not verified** guess hi hai (source: research/09 §5, research/10 §4).
- Play Store health declaration Android aane par bharna hoga; privacy policy app + console dono jagah (source: research/09 §6).
