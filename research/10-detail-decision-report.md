# 10 — DETAIL REPORT (Round 5, 12 Agents): Kya Rakhein, Kya Ignore Karein, Kiske Liye, Kaise?
Date: 2026-12-09
Tareeka: 12 agents (4+4+4 batches, ek-ek karke retry ke saath). 11 agents ki poori reports mili — raw/cleaned: `../research2/round5/clean01–09,11,12.md`. Ek agent (licence wala, r10) do baar tool-error par atka — us topic par pichle round ki pakki report (`../research2/clean10.md`) hi istemal ki gayi hai, koi naya daava nahi banaya gaya. Price wala agent (r11b) INR amounts fetch kar hi nahi paya — neeche imaandari se likha hai.

---

## 1. FEATURE DECISION TABLE — Reminder + Cabinet (r01, r02)

### Setup / Dawaj jodna
| Feature | Faisla | Kaise / kiske liye | Wajah (evidence) |
|---|---|---|---|
| Photo strip scan primary | ✅ RAKHO | Caregiver setup kare; buzurg sirf confirm kare | Typing-heavy setup buzurgon ke liye mushkil (r01 verdict; Maharashtra study file 02) |
| Draft-confirm (scan ke baad sahi karo) | ✅ RAKHO (lazmi) | Har scan ke baad bada confirm screen | DavaKosh-jaisa seedha-save galat EXP ka risk (r02); OCR accuracy pakki nahi (file 08/09) |
| Manual entry fallback | ✅ RAKHO | Hamesha rahe, scan fail ho tab | Sab apps me manual hai; scan har photo par nahi chalega |
| Doctor-code/account onboarding gate | ❌ IGNORE | Account optional, doctor-code gate kabhi nahi | Care4Today seekh: code-gate + zyada typing se user atka (file 09) |
| Barcode/QR lookup | ⚠️ BADAL KE RAKHO | Sirf madad ke liye, core kabhi nahi | India me barcode aksar sirf number deta hai (r02 inference); Spain CIMA jaisi Indian DB kisi app me nahi mili |

### Dose schedule + Reminder
| Feature | Faisla | Kaise | Wajah |
|---|---|---|---|
| Fixed daily time presets | ✅ RAKHO | "Subah nashta ke baad", "raat khane ke baad" — routine window, exact minute nahi | 91% buzurg routine window me lete hain (r06 study) |
| Interval (har 6 ghante, last dose se) | ✅ RAKHO | Caregiver settings me; buzurg ko sirf preset dikhao | Dosecast ka sabse pasand feature (clean01); antibiotic/pain safety |
| Cyclic/breaks, weekend delay | ✅ RAKHO (caregiver peeche) | Advanced settings caregiver ke paas | MedTimer/Dosecast me hai; buzurg界面 par nahi |
| Snooze (notification par hi) | ✅ RAKHO (lazmi) | 1-tap "liya" + snooze, app kholna mandatory nahi | Sirf 17% apps me snooze tha, users is wajah se uninstall karte the (r06) |
| Repeat nagging | ⚠️ BADAL KE RAKHO | Zyada se zyada ek repeat; "taken" ke baad pura silence | Zyada nagging se log app delete karte hain (r05/r06 studies); Apple ke subtle reminder ki shikayat bhi hai — beech ka rasta persistent-but-capped |
| Alarm-type loud + test wizard | ✅ RAKHO (sabse important) | Pehli baar: DND, battery-unrestricted, exact-alarm, full-screen permission check wala wizard | Android battery-killing se alarm fail hua Maharashtra study me; MedTimer docs khud kehte hain |
| Swipe se dose gayab hona | ❌ IGNORE (kabhi nahi) | Swipe = snooze, skip kabhi nahi | MedTimer review seekh (r01) |

### Logging, Stock, Expiry
| Feature | Faisla | Kaise | Wajah |
|---|---|---|---|
| Taken/Skipped/Late teeno alag | ✅ RAKHO | Bade buttons; ek-page PDF doctor/WhatsApp share | Sab bade apps me hai; doctor report kaam ki hai |
| "No action = missed" | ⚠️ BADAL KE RAKHO | Phone band ho to caregiver ko "maloom nahi", missed nahi | Samsung model ki savdhaani (r01) |
| Stock auto-kam ("took one" → FEFO) | ✅ RAKHO | Pehle-expire pack se kam ho; undo hamesha mile | Medlet ka sabse pakka model (r02); bina undo ke galti hogi |
| "Kitni bachi hain" puchna | ❌ IGNORE | Buzurg se ginti mat puchho — scan/init count par chalo, phir "5 din bache" bolo | Dosecast/MedTimer reviews: stock galat/zero shikayat |
| Printed expiry + opened-after expiry dono | ✅ RAKHO | Jo pehle khatam ho wahi asal expiry; syrup/drops/insulin type-wise | Sirf Medlet/Venxora me opened-expiry saaf mila (r02); India Today paediatric + insulin sources (r04) |
| Expiry alert timing options | ✅ RAKHO | 90/30/7 din user choose kare | MunnaX custom 15/30/60; ek fixed time kaafi nahi (r02) |
| Shopping/refill list | ✅ RAKHO | Low-stock par auto list, WhatsApp share | Medlet/Medtsy pattern |
| Expiry traffic-light (laal/peela/hara) | ✅ RAKHO | Bade rang buzurg screen par | MedBox/Pharma Pal pattern; TN study: chhota font barrier (file 02) |

### Family / Caregiver (r07 permission model final)
| Role | Kya kar sakta hai | Nahi kar sakta |
|---|---|---|
| **Buzurg (owner)** | Apna profile, sabko invite/revoke, khud dose mark | — |
| **Caregiver-ek (editor)** | Med add/edit, taken/skipped mark, reminder setup; har kaam audit log (kisne kab) | Dusro ko invite bina owner permission |
| **Family-dusra (viewer)** | List/adherence dekhe, sirf missed-dose alert | Mark/edit/add nahi (Medfriend model) |
| **Doctor-view** | Time-bound view-only list + report | Edit nahi; access expiry ke baad band |
- Saaf seekhein: Medisafe **Medfriend (view-only) + Dependent (full control)** do-model rakho, par **shared-password wala Dependent IGNORE** (unsafe/confusing). Invite phone/WhatsApp OTP se, buzurg ki consent + kabhi bhi revoke. Missed alert configurable delay (30 min sifarish, Medisafe 1 ghanta fixed hai) + **delivery confirmation** (Medisafe test me alert pahuncha hi nahi tha — r01).
- **Pattern alert (r06 RCT):** har miss par alert nahi — pichle 3 din me 2 miss par alert wala threshold effective tha; partner alone ka extra fayda proven nahi.
- Location default OFF. Har 90 din permission review reminder (sifarish).
- Bacche ka profile: age-declare → parent identify → adult/identifiable check (registered details ya token/DigiLocker) → consent record → tabhi profile bane (DPDP Rule 10, r07). No ads/tracking.

### Backup / Offline / Sync
| Feature | Faisla | Kaise |
|---|---|---|
| Offline-first | ✅ RAKHO | Bina net dose list/reminder chale (MedTimer/DC model); sync optional baad me |
| Cloud-first | ❌ IGNORE | Dosecast sync-delay par app hi atak gaya (r05); buzurg ke liye risky |
| Ek-tap PDF/JSON export + WhatsApp share | ✅ RAKHO | Roz auto-local backup; export hamesha free (paywall backlash se sabak) |
| Shelf-scan (poori shelf ek saath) | ❌ ABHI IGNORE | Sirf Medlet me hai; pehle single-pack accuracy pakki karo (r02) |

---

## 2. INDIAN USER KI ASLIYAT — design is par bane (r03, r04, r12)
- **Phone hai, par buzurg ka apna nahi:** NSS 2025 — 85.5% households me smartphone, par 60–69 umr me access sirf 44.7%, 70+ me 42% (analysis source clean12 me). Personal mobile (15+): purush 83.9%, mahila 56.2%; rural mahilaon me sabse kam. **Matlab: shared-device design lazmi** — ek phone par buzurg+caregiver profile switch, bina naye login ki pareshaani.
- **Family hi guide hai:** HelpAge 2025 — 66% buzurg technology ko "too confusing" mante hain; children 54% aur grandchildren 52% unke digital guide hain. Setup caregiver karega.
- **Language:** 57% urban internet users Indic prefer (IAMAI 2023/24). **Hindi (Devanagari) default, English toggle;** dawai naam/salt English me, nirdesh apni bhasha me; voice input rakho.
- **WhatsApp %.** National representative % **not verified** — koi number mat likho. Qualitative evidence hai ki doctors reports WhatsApp par mangte hain. Design asar: photo import + WhatsApp share/export rakho.
- **Chemist hi pehla "doctor":** LocalCircles Sep 2026 (self-selected survey, representative nahi — dhyaan se): 86% primarily local chemist se lete hain, chemist rarely prescription mangta hai (64% ne kaha). **Matlab:** "chemist ne di" wali entry first-class banao; pharmacist-salah wali dawai ko doctor-verified se alag label rakho (safety).
- **Brand + salt dono:** Sirf 7% log chahte hain doctor sirf salt likhe; 60% brand+salt dono (LocalCircles 2023). **Card par brand bada, salt chhota.** Jan Aushadhi/trade generics volume ka hissa badh raha hai (Kotak: Jan Aushadhi 4–4.5% volume) — sasti dawai dikhana theek, substitution auto kabhi nahi.
- **Cut strip ki sachhai (r04):** Practice ek jaisi nahi hai — kuch chemists kaat dete hain, kuch nahi (PTI/news sources clean04-r05 me). All-India % **not verified.** Lekin expiry/batch aksar strip ke corner me print hota hai aur katne se gayab ho sakta hai (IIP director quote + AIOCD 2026 letter). **Design asar:** strip photo lena kharid ke turant baad caregiver ko sikhao; "EXP nahi dikha" par manual puchho, guess kabhi nahi.
- **Loose goliyan:** envelope/paper pouch me dene ki guideline hai (Telangana Pharmacy Council); prevalence **not verified**. Loose goli = naam/EXP verify nahi — sirf photo/color se pehchan risky, app me aise hi label karo.
- **Ayurvedic/ghar:** NSS Ayush survey — 46% rural, 53% urban ne pichhle saal Ayush use kiya. Packaged Ayurvedic dawaiyan almari me dawai ki tarah rakhi jati hain. **Home remedy ko alag category do:** "ghar par banaya — banane ki date, printed expiry nahi."
- **Chronic numbers:** LASI 60+: hypertension 32%, diabetes 14.2% (self-report); ICMR-INDIAB 20+: diabetes 11.4%, hypertension 35.5% — age-group alag hai, milao mat. Polypharmacy pooled ~49% ek meta me (heterogeneous), alag urban study me 33.7%. **"Sabse zyada chal rahi dawaiyon ki list" LASI se not verified hai** — guideline examples (Metformin, Amlodipine aadi ICMR se) hi likho, prevalence ranking nahi.

---

## 3. APPS FAIL KYUN HUE — wajahen (r05, r06)
1. **Achanak paywall:** Medisafe Jan 2026 fully-paid (US-bahar) — "ab sirf 2 dawaiyan manage kar sakta hoon" (Reddit quote clean05 me). 9 saal purane user ne app hataya. → Rule: core kabhi lock nahi, price launch se saaf, grandfather + export free.
2. **Sync-first gadbad:** Dosecast review — app khulne par 5–15 second network delay, phir "syncing data" par atak gaya, notifications unreliable. → Rule: offline-first, reminder local pehle, sync baad me.
3. **Reminder screen par ads:** MyTherapy 2025-end/2026 ads complaints, sound wale video ads reminder screen par. → Rule: zero ads on reminder/confirm screen.
4. **Reminder zyada halka:** Apple Health alerts subtle, lock screen par nahi rehte (2022 complaints; 2026 behavior **not verified**). → Rule: persistent reminder jab tak taken/skipped mark na ho, cap ke saath.
5. **Region par feature gayab:** Samsung Medications kuch countries/accounts par band. → Rule: core reminder region par kabhi band nahi.
6. **Research wali wajahen:** manual entry bojh (#1 churn wajah — 44.5% users ne ye kaha ek US survey me), nagging se deletion, repetitive alarm se boredom/habituation, technical issues, hidden costs (36.1%), confusing app (32.8%). Median 70% users 100 din ke andar chhod dete hain (scoping review).
7. **Stickiness rules (r06):** (1) taken/snooze notification par hi, app kholna mandatory nahi; (2) routine window + zyada se zyada ek repeat; (3) "taken" ke baad pura silence; (4) caregiver alert pattern par (3 din me 2 miss), har miss par nahi; (5) pehle 100 din critical — data-entry bojh zero ke paas. Snooze minutes/streak ka causal effect **not verified** hai.

## 4. KANOON — har feature ka zone (r08, sab GUESS hain, exact class CDSCO se confirm hoga)
| Feature | Zone guess | Seema |
|---|---|---|
| Expiry alert (user-entered date) | Not-MDSW ya A se neeche (guess) | "Expired se bachaega" claim medical purpose bana sakta hai |
| User-set dose-time reminder | Pure timer = Not-MDSW/A; disease-management claim = Inform/Drive A–B | App dose decide nahi karta, sirf yaad dilata hai — positioning par zone badlega |
| "Took one" stock update | Not-MDSW (guess) | "Missed dose lo/double lo" bole to Drive/Treat |
| Parcha/report copy/OCR/store | Not-MDSW (guess) | Matlab interpret = Inform; abnormal highlight + next test sujhaya = Drive |
| Allergy yaad-dilana (user-likhit) | Display = Not-MDSW/A; active "ye mat lena" = Drive B–C | Serious allergy par non-clinical-user note se class upar ja sakta hai |
| Interaction information | General aggregate = Inform A/B; patient-specific "ye avoid karo" = Drive A–C | Personalized rok/tok Drive ki taraf |
| Symptom par "ghar par kya hai" | Sirf inventory = Not-MDSW/Inform; "ye lo" = Treat/Diagnose B–D + Telemedicine §5.4 red flag | §5.4: AI counsel/prescribe nahi sakta, sirf RMP |
**Wording hi intended-use hai:** Play Store description, screenshots, landing page sab evidence hain. "BP manage karega / sahi dawai batayega / expired se bachaega" jaisi bhasha zone badal degi. Safer: "aapke likhe record ki yaad-dilana", "ghar ke stock ki list", "parcha ki copy/OCR". Sirf "wellness" likhne se function nahi badlega (r08 inference).

## 5. TECH — PWA ki haqiqat (r09, official docs se)
- **Verdict:** PWA-first feasible hai (offline list, camera scan, Android Chrome push) — lekin **bina server ke exact-time local dose reminder PWA me documented shipping support nahi mila.** Chrome ka Notification Triggers API isi ke liye tha, development band ho gayi (Launch = Not started). Server push bhi exact-time guaranteed nahi (network/doze delay, Chrome khud kehta hai).
- **Push:** Android Chrome flow Web Push se chalta hai; iOS par sirf home-screen installed PWA (16.4+), permission user gesture ke baad.
- **Background Sync:** one-off retry Chromium-only; periodic sync timing Chrome decide karta hai — minute-accurate trigger nahi mana ja sakta.
- **Offline storage:** IndexedDB + SW cache kaam karega, lekin default **best-effort/evictable** hai — browser pressure par data delete kar sakta hai. Persistent storage apply karna hoga, guarantee Chrome ke criteria par hai.
- **Scan:** getUserMedia HTTPS + permission lazmi. BarcodeDetector Chrome Android par hai, Safari/Firefox par nahi — JS fallback rakho.
- **OCR:** ML Kit free/on-device hai lekin **web/PWA version official page par nahi mila — PWA me direct use not verified.** Browser fallback Tesseract.js hai; Indian strips par accuracy **not verified** (device test chahiye). Agar exact OCR chahiye to server-side Gemini ya native app sochna padega (Phase 2 trade-off).
- **Fallback:** Native Android AlarmManager exact alarm de sakta hai (permission chahiye, Android 14 rules). WhatsApp par proactive reminder ke liye user opt-in + pre-approved template chahiye hoga (24h window ke bahar free-form nahi jata). SMS India DLT rules is round me **not verified**.

## 6. PRICE KI ASLIYAT (r11b — imaandari se)
Is round me 6 India App Store pages fetch kiye gaye — **kisi ke bhi INR amounts fetched text me nahi mile, sab not verified.** Jo pakka mila: Medlet free limits (15 packs, 15 AI scans/month, 2 places, 2 log) aur lifetime option ka zikr; baakiyon me sirf plan ke naam ("Unlimited Medications", "Premium removes ads").
Pichle round (clean11) ke agent ne store se range report ki thi (Medisafe India ₹299–499/mo variants aadi) — **wo is round me dobara verify nahi hua, isliye use pakka mat maano.** Price Phase 2 me checkout screen se hi confirm hoga.
**Phir bhi jo pattern pakka hai:** free me chhota real cabinet + limits (scans/places/log), paid me unlimited + sharing + export. Lifetime option market me hai. Hamari sifarish (pehle wali, evidence-based backlash par) barkarar: zaroori free, advanced paid, lifetime option rakho.

## 7. LICENCE (r10 agent fail — pichle round clean10 hi authoritative hai)
Wahi saar barkarar: openFDA CC0 (commercial OK, US data); RxNorm names public-domain-type + full download par free UMLS licence, proprietary hisso par extra permission; PMBI/CDSCO material bina permission reproduce mana (copyright policies); DrugBank commercial = paid licence; WHO ATC commercial copying mana; MIMS written permission lazmi. **V1 data strategy: user ka apna confirmed data hi source of truth, bahar ka data licence pakka hone ke baad hi.**

## 8. FINAL CHECKLIST — Phase 2 ke liye
**RAKHO (core):** photo-scan + draft-confirm, manual fallback, printed+opened expiry, FEFO stock auto-kam (undo ke saath), expiry traffic-light + age alerts, member+location tag, photo gallery, dose reminder (routine window + interval preset), snooze/taken notification par hi, taken ke baad silence, caregiver viewer/editor (audit log, revoke), missed pattern alert, 112 + Medical ID, offline-first + export hamesha free, Hindi default + voice, brand bada + salt chhota card, chemist-entry alag label, home-remedy alag category.
**IGNORE KARO:** doctor-code onboarding gate, shared-password sharing, cloud-first sync, shelf-scan (abhi), foreign barcode DB core, "kitni bachi" puchna, reminder screen par ads, core par paywall, loose-goli pehchan, interaction "safe hai" guarantee, symptom se dawai/dose, dawai bechna (pharmacy mode baad me), ABHA linking (baad me), kagazi "50% accurate" jaise daave.
**BADAL KE RAKHO:** caregiver alert (configurable delay + delivery confirmation), stock (ginti nahi, dinon me batao), expiry-first dose (pehle-expire pack pehle), permission (sabse kam pehle khule, location OFF), report summary (original photo ke saath, uncertainty dikhao), support (server push exact nahi — native Android exact-alarm plan Phase 2 me tay hoga).
**KISKE LIYE:** Primary = door wala beta/beti (32–45, paisa bhi wahi dega — inference, willingness **not verified**); setup bhi wahi, buzurg sirf dekhe/dabaye. Secondary = saath rehne wali caregiver (45–58). Anti-persona (akela buzurg bina smartphone, kam padhi gaon ki mahila, sirf-expiry casual user) ke liye app-first self-onboarding fail hoga — unke liye assisted/free utility hi sochna padega, core user nahi hain.

---
**Phase 1 antim (Round 5). Ab ruk raha hoon — tumhare approval ke bina Phase 2 shuru nahi hoga.**
Raw agent reports: `../research2/round5/clean01–09,11,12.md` (r10 fail — clean10 pichle round ki istemal hui).
