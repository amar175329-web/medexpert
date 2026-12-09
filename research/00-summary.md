# MedExpert — Research Summary (Phase 1)
Date: 2026-12-09 · Files: 01-competitors.md · 02-india-users-ux.md · 03-photo-gemini-data.md · 04-safety-law-tech.md
Note: 4 parallel sub-agents free-usage-limit ki wajah se fail ho gaye the, isliye ye research Orchestrator ne khud kiya. Har claim ke saath source URL hai, jo pakka nahi mila use "not verified" likha hai.

## Ek line mein jawab
**Kya MedExpert jaisa already hai?** Aadha hai, poora nahi. Medisafe reminder+family hai, 1mg/PharmEasy dukaan hai, ABHA locker hai — lekin **"ghar ki dawaiyon ka hisaab (stock+expiry) + photo se strip padhna + apne data par sawal"** wala mix kisi bade app mein core nahi mila (01 file).

## 5 badi findings
1. **Buzurgon ki asal problem alarm nahi, setup hai.** Maharashtra study: 40% buzurgon ko app chalane mein family ki madad lagi; Android background-setting se alarm fail hue. (02 file, source PMC)
2. **Expiry koi nahi dekhta.** TN study: 40% expiry check nahi karte, 36.8% gharon mein bachi dawai padi hai, chhota font + language barrier. (02 file, source Cureus)
3. **Strip photo safe disha hai, loose goli risky hai.** Loose-pill pehchan mein published galti 3/14 (21.4%) mili. (03 file, sources Wiley/Springer)
4. **Gemini ki dawai-strip accuracy ka koi published number nahi mila — not verified.** Launch se pehle apni test-list se naapna padega. (03 file)
5. **Symptom se dawai/Dose batana = kanoon ka khatra.** Schedule H/H1 parcha-zaroori hai; symptom/dose wala app CDSCO SaMD ki taraf ja sakta hai. Isiliye CAN DO / MUST NOT DO list 04 file mein di hai. (04 file, sources CDSCO/PIB)

## CAN DO / MUST NOT DO (short version — poori list 04 file mein)
- ✅ Kar sakte ho: apni dawaiyon ka record, expiry/stock reminder, label-parcha summary (photo ke saath), "ghar par kya hai kitna hai" jawab, 1-tap 112, family share (consent se)
- 🔴 Kabhi nahi: diagnosis, dose batana, bina-parcha H/H1 dawai "le lo" bolna, loose goli pakki pehchanna, expired ko chalega bolna, "allergy/interaction safe hai" guarantee
- ⚠️ Grey: "pharmacist se is type ki dawai maango" — lawyer/pharmacist confirm ke baad hi

## Recommended V1 scope (sifarf, faisla tumhara)
1. **Family-shared PWA** (owner choice) — buzurg ke liye bada UI, caregiver setup karega.
2. **Hindi + simple Hinglish pehle** (research: dono India studies mein local language hi kaam ki).
3. **Dawai jodna:** Strip/box photo auto-read (naam/strength/batch/expiry) + **confirm screen** + manual sahi. Loose goli pehchan **nahi**.
4. **Report/parcha upload:** summary + original photo saath, uncertainty dikhao. Haath-likhai par khaas dhyaan (accuracy test baaki).
5. **Reminder:** expiry + low-stock pakke; dose-time reminder label/parcha ke hisaab se (user confirm). **Warning:** PWA mein alarm miss ho sakta hai — Android app ya fallback Phase 2 mein tay hoga.
6. **Emergency:** Bada 112 button + Medical ID (allergy/condition/contacts jo user likhe).
7. **Sawal-jawab (RAG):** Sirf apne record se — "ghar par hai? kitni? expired?" — **bimari/dose ka jawab nahi.**
8. **ABHA:** V1 mein nahi (locker baad mein).
9. **Paisa:** Zaroori features free; recharge sirf advanced features par (Medisafe pattern). Pharmacy mode baad mein.
10. **Data:** Gemini **paid tier**, logs share nahi, consent screen. Bacche ke liye parent consent (DPDP).

## Sabse bade risks
1. PWA reminder reliability (alarm miss = dawai miss) — 02/04 files
2. AI galat padhe (strip/report) — confirm screen + test-list ke bina launch nahi (03)
3. Kanoon line (SaMD/Schedule) — lawyer confirm bina symptom-feature nahi (04)
4. Verified dawai-database ka licence pakka nahi — v1 user ke apne data par hi (03)
5. Buzurg khud use na kar paye — caregiver-first design (02)

## Round 2 update (deep verification — file 06)
Owner ke kehne par har "not verified" point dobara primary sources se check kiya gaya. Badlav:
- ✅ **OTC:** India mein OTC ki alag kanooni category nahi hai (peer-reviewed source) — isiliye app "OTC hai le lo" nahi bol sakta.
- ✅ **Schedule X:** Pakka hua — bina parcha nahi, alag register rule (TN Drugs Control + CDSCO).
- ✅ **DPDP Rules 2025:** 14 Nov 2025 notify (PIB/MeitY); bacche ke liye parent consent pakka.
- ✅ **openFDA licence sudhaara:** CC0 public domain, commercial use allowed (pehle galat tareeke se "not verified" likha tha — sudhaar file 06 mein).
- ✅ **Gemini free vs paid:** Free tier mein data improve mein use hota hai, Paid mein nahi (official pricing page) + per-1M token rates mile.
- ✅ **Medisafe Reddit sabak:** Basic dawai-ginti par paywall (2 dawai limit) se users bahut naraz — owner ka "zaroori free, advanced par paisa" wala rule sahi nikla.
- ⚠️ **Gemini strip-accuracy % ab bhi not verified** — dobara dhoondha, nahi mila. Apna test banana padega, number bana kar nahi likha.
Poori detail: `06-deep-verification-round2.md`

## Round 3 update (re-verify + category — file 07)
- ✅ iOS PWA push Apple-official pakka; cough-syrup OTC exemption Dec 2025 amendment se khatm (PIB) pakka.
- ⚠️ PMBI/1mg data licence: permission nahi mili — bina likhit ijazat reuse nahi.
- ⚠️ Gemini accuracy %: ab bhi koi ek pakka number nahi (MIRAGE paper: fine-tune 82%, zero-shot bahut kam) — apna test mandatory.
- ⭐ **Category mili:** "Home Medicine Cabinet" mein chhote apps hain (MedBox/DavaKosh/MedCabinet, 50+/10+ downloads) — **koi bada Indian/Hindi winner nahi.** Hamari stand: *Parivaar ke liye Ghar ki Dawai-Almari, buzurgon ke liye caregiver-first.* Poori detail file 07 mein.
- 🤖 **Model:** Sub-agent models (deepseek/mimo free) quota par fail; abhi jo model chal raha hai usi par Round 1–3 safal hue — sifarish file 07-C mein, config badalne se pehle tumhara OK.

## Round 4 update (12 agents — poori file 09)
Owner ke kehne par **12 research agents** fresh naye model par chalaye gaye (4+4+4 batches, sab safal, koi quota error nahi). Poori merged report: **09-full-report-12-agents.md** (raw: ../research2/clean01–12.md).
- Har app (reminder, cabinet, pharmacy, sarkari, failed) ke features, problem-solve ka tareeka, failure/gap aur paisa model table me hai.
- ⭐ **Pakka target user mila:** buzurg khud nahi — **door wala beta/beti (32–45) jo maa-baap (65–72) ki 4–6 dawaiyan roz confirm/track/refill karta hai**; dusra: saath rehne wali caregiver.
- ⚠️ **Correction:** Cough-syrup rule — Dec 2025 draft tha, final G.S.R. 477(E) 9 June 2026 se Schedule K exemption hata; "har syrup par parcha" wali baat PIB se not verified. File 09 section 5 dekho.
- CDSCO final MDSW guidance 21 July 2026 mila; Telemedicine §5.4: AI counsel/prescribe nahi kar sakta.

## Round 5 update (detail tod — file 10)
12 aur agents (feature-tod, Indian user, fail-wajah, stickiness, caregiver-permission, kanoon decision-tree, PWA tech, price, persona). Poori faisla-report: **10-detail-decision-report.md** (raw: ../research2/round5/clean01–09,11,12.md; licence agent r10 do baar tool-error par atka — pichle round ki clean10 licence report hi use hui, naya daava nahi).
- **KEEP:** photo-scan+draft-confirm, FEFO stock, printed+opened expiry, snooze notification par, routine-window reminder, caregiver viewer/editor + audit, offline-first + free export, Hindi default, brand bada+salt chhota.
- **IGNORE:** doctor-code gate, shared-password sharing, cloud-first, shelf-scan abhi, reminder screen ads, core paywall, loose-goli pehchan, symptom se dawai/dose.
- **PWA haqiqat:** bina server exact-time local reminder documented support nahi mila (Chrome Notification Triggers band); server push bhi exact nahi; ML Kit web par not verified. Native Android exact-alarm Phase 2 me tay hoga.
- **Price imaandari:** is round me India store pages se INR amounts fetch hi nahi hue (sab not verified) — pichle round ki range ko pakka mat maano, checkout se confirm hoga.
- **Kanoon decision-tree:** har feature ka zone guess file 10 section 4 me (sab guess, exact class CDSCO se confirm).

## Ab ruk raha hoon
**Phase 1 (Round 1–5) khatm. Tumhare approval ke bina Phase 2 (PRD/TRD/plan) shuru nahi hoga.** Bolo: (A) Sab pakka hai, plan banao (B) Kuch change karo pehle (C) Kisi point par aur research karo.
