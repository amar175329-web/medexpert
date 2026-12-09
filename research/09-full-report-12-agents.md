# 09 — POORI REPORT (12 Agents): Har app, uske features, problem kaise solve ki, kahan fail hua + Hamara user
Date: 2026-12-09
Tareeka: 12 research agents batch-wise (4+4+4) fresh naye model (`opencode/muse-ember-1.1-free`) par chalaye gaye — teeno batches safal, koi quota error nahi. Raw reports: `../research2/clean01.md` … `clean12.md`. Har claim ke saath source URL un files mein hai; yahan main nateeje hain. Jahan "not verified" hai wahan claim nahi kiya gaya.
Restart note: Is chat session ko restart karne par session katega, isliye agents fresh process (`opencode run --model ...`) se chalaye gaye — naya model wahan kaam karta saboot ke saath mila. OpenCode UI restart karne par in-chat sub-agents bhi naye model par chalenge (config + agent files badal diye gaye hain, backups ke saath).

---

## 1. HAR APP — kaunsi problem, kaise solve ki, kahan fail hua

### A. Reminder wale bade apps (global)
| App | Problem → Solve kaise | Kahan fail / gap | Paisa |
|---|---|---|---|
| **Medisafe** | Bhoolna + complex dose → multi-drug schedule, as-needed, refill/appointment reminder, aur **Medfriend family alert** missed dose par. Sources clean01 me | Stock count galat/zero ki shikayat; **2026 me US-bahar fully paid** ho gaya ($4.99/mo, $39.99/yr; India store ₹299–499/mo variants) — purane free users me backlash (file 04/11) | Free US me, bahar paid; Premium = unlimited meds/Medfriends/dependents |
| **Dosecast** | Interval schedule mushkil → every-X-hours, late dose par agla reminder auto-adjust, bedtime silent. Users ne isi ko sabse strong bataya | UI clunky/slow, CloudSync atakne ki shikayat | Free core; Pro CloudSync $2.99/mo — stock/history/multi-person/photos paywall par |
| **MedTimer** | Privacy + complex schedule → offline, unlimited meds, cyclic/weekend mode, stock reminder, CSV/JSON backup. F-Droid par free, koi paywall nahi | Notifications miss/late (Android exact-alarm/battery settings) — developer docs khud kehte hain | Free, ads-free |
| **Apple Health** | iPhone par dawai track → schedule, taken/skipped log, PDF share, US me interactions | Reminders jaldi ruk jaane, **stock/refill tracking nahi** ki shikayat. Sirf Apple users | Free built-in |
| **Samsung Health** | Family dawai track → prescription/OTC list, refill alerts, bottle scan 2024 update, India me 1mg jod announced | Region/update par Medications tile gayab hone ki complaints; missed-dose par family alert official **not verified** | Free download, alag paywall not verified |
| **MyTherapy** | Long treatment + symptom diary → reminders, refill, injection-site, reports, multi family profiles. Abhi live hai (Dec 2026 listing) | Setup mushkil (panel feedback), ads ki shikayat; Plus me exactly kya hai **not verified** | Core free + ads; ad-free $0.99/$9.99, lifetime $49.99 store par |

**Common seekh:** Reminder sab karte hain. Users jahan phanse: **alarm miss/late, stock galat, setup mushkil, paywall par achanak band.** Expiry-specific tracking bade reminder apps me verified nahi mili (clean01).

### B. Home Medicine Cabinet wale apps (hamari category — sab chhote)
| App | Problem → Solve kaise | Kahan fail / gap | Downloads (store page se) |
|---|---|---|---|
| **MedBox** (Spain) | Ghar ka stock/expiry ek nazar → quantity+expiry inventory, traffic-light grouping, box code scan se Spain CIMA database naam lookup, offline leaflet, bina account | Dose reminder/family sharing nahi; India naam-lookup kaam nahi karega (inference) | 50+ |
| **DavaKosh** (India, Gurgaon) | Expired dawai kabhi nahi → camera se box/strip/bottle expiry auto-read, har family member alag list, expiry alerts, monthly report doctor/family ko share | Listing me dose-reminder/stock-count detail saaf nahi; Hindi UI saboot listing me **not verified**; scanner Indian strips par accuracy **not verified** | 50+ |
| **MedCabinet** | Real ghar use → pack scan (barcode+photo), **draft confirm karke save**, box-level stock, expiry/low-stock, dose reminders, invited family shared cabinet. Saaf disclaimer: diagnose/medical advice nahi | Sirf English/Arabic (Hindi nahi); naya app, India accuracy test nahi | 10+ |
| **MyPilly** | Drawer organizer → ek photo me 8 dawaiyan AI se padhna, expiry notification, dose reminders, category list | Family-sharing/low-stock ka zikr nahi; India fit **not verified** | 50+ |
| **Medlet** (iPhone only) | Shelf scan → poori shelf ek saath, naam/strength/expiry AI, 2D code se lot/date, "took one" dabate hi count kam (pehle expire pehle use), places+member tags, "khulne ke baad expiry" | **Sirf iPhone** — Android India ke liye bada gap; Hindi nahi | Ratings not verified |
| **Pharma Pal** | Ghar inventory + Hindi → quantity, low-stock, colour expiry, family profiles+notes, per-member reminders, cloud sync, 9 bhashaon me **Hindi shaamil (listing claim)** | Photo sirf pehchan ke liye — AI expiry-scan nahi; reminders "simple", dose-schedule detail kam; Hindi asal me chalti hai ya listing claim — **not verified** | 500+ (Android) |
| **Home Med Cabinet** | Detailed info → photo se prescription auto-extract+link, dawai jankari (use/side-effects/interactions/storage), accessibility features mazboot | Khud disclaimer: **dose manage nahi karta**; data Spain/France/Switzerland/Poland — India nahi | iOS 1 rating |
| **My Home Medicine Box** | Manual hisaab → quantity/expiry/category/dashboard/shopping list | Photo-scan, dose reminder, family — teeno nahi; sab manual typing | 10+ |
| **Medtsy** | First-aid kits → home/car/travel kits, photo expiry-scan, low-stock alerts, family ko viewer/editor link | Dose reminder nahi; sirf English | 50+ |
| **Venxora** (feature-king) | Sabse zyada features → har box alag record, DataMatrix scan, on-device text-read, aaj ki dose widget/lockscreen/watch, "took treat sheet PDF import", doctor PDF/QR sheet | Sirf Apple, sirf English/Spanish, data Spain AEMPS se | Not verified |
| **MunnaX** | Emergency me jaldi dhundhna → local OCR+barcode, "kis cheez ke liye hai" ailment tag, custom expiry alerts, data device par | Dose reminder/family sync nahi | 10+ |

**Cabinet category ka verdict (clean02):** Koi app teeno ek saath verified nahi deta — **Indian strip sahi padhna + Hindi + Android family-sharing + dose lene par stock auto-kam.** Downloads sab 10+–500+ par hain. Koi bada khiladi nahi hai.

### C. India pharmacy/health apps (bechna hai, hisaab nahi)
| App | Problem → Solve kaise | Kahan fail / gap |
|---|---|---|
| **Tata 1mg** | Dawai ghar tak + info/lab/consult → Play par dose reminder verified, parcha upload, reports. FY24 dawai sale = revenue ka 81.3% | Delivery/prescription/delay complaints (Reddit URLs clean03 me). Ghar-inventory/expiry/dose-log pharmacy-neutral **not verified** |
| **PharmEasy** | Monthly refill → parcha upload+pharmacist verify, reorder, tracking, free return, refill reminder | Refill = dobara kharidne ka reminder, dawai lene ka hisaab nahi. 5 din dispatch na hona, aadhi qty jaisi Play complaints |
| **Netmeds** | Restock reminder, medical records store, order track | Delivery date baar-baar badalna, tracking atakna — App Store reviews. Dose-time/expiry/interaction **not verified** |
| **DawaiSmart** | Safety/hisaab (bechna nahi) → drug-drug/drug-food interaction **information**, Indian context. Terms me saaf disclaimer: advice/diagnosis/prescribe nahi (file 08 me khud verify) | Scale bahut chhota (1K+ downloads clean03 ke hisaab se); dose/expiry/refill listing me **not verified**; interaction wala daava hi sabse nazuk hissa hai |
| **DavaIndia** | Sasti generic dawai → 2,000+ generic, salt/substitute search, pill reminders, reorder, multilingual claim | Delivery date/quantity complaints. Bahar ki dawai ka hisaab **not verified** |
| **Eka Care** | Record locker → parcha/report store, family profiles, doctor share; paisa doctor SaaS se (₹19,999/yr se plans) | Upload mushkil, insights kaam nahi — Play complaint. Strip/expiry/stock flow **not verified**; handwritten parcha test me nahi pada |
| **Tata Neu Health** | Alag app **not verified** — Neu super-app me 1mg section tha; sirf ~10% 1mg sales Neu se (clean03) | Heavy app shikayat; health isme "home" nahi, dukaan ka section hai |

### D. Sarkari apps (ABHA/112)
- **ABHA App:** 14-digit ABHA, records link/share (consent se), lab/parcha/CoWIN reports, hospital QR se OPD token. Free. **Dawai reminder/expiry official list me nahi mila — not verified.** (clean05)
- **Aarogya Setu 2.0:** Official ABDM page par **medication reminders listed hai** — matlab sirf reminder par farak mushkil hoga; expiry ka zikr nahi mila. Family profiles, Health Locker (DigiLocker), Scan & Register.
- **ABDM PHR partners:** Driefcase, Paytm, Bajaj Finserv Health, Plus91, Orbi Health, EkaCare aadi official partners list me (clean05 URLs). Har partner ka dawai/expiry feature **not verified** hai official page par.
- **112 India:** Panic/SOS + location, police/fire/health dispatch, SHOUT feature. Free. Dawai hisaab iska kaam nahi.

### E. Failed / band hue apps aur seekh (clean04)
| App | Kya hua (saboot ke saath) | Seekh |
|---|---|---|
| **Care4Today** (J&J) | Poora band hona **not verified**; 2025 paper kehta hai ab HCP-code wala Connect app hai, sirf ~2,000 estimated users (2020–24). Manual entry ka bojh users ne bola | Doctor-code gate + zyada typing = user atkega. India me bina doctor-code, kam typing ke saath onboarding |
| **PillPack.com** | Amazon official: orders **4 Dec 2026 se band**, account move last date 22 Dec 2026. Wajah Amazon page par **not verified** | Standalone service parent me merge hua. Data export + migration path hamesha rakho |
| **Mango Health / Round Health** | Oct 2026 check: dono store se gayab/mile nahi. Koi shutdown notice nahi mila — wajah/date **not verified** | Acquisition ke baad app gayab = users ka routine/data atka. Offline-first + export promise |
| **Medisafe paywall** | 1 Jan 2026 se US-bahar fully paid, 14-day trial ke baad lock ($4.99/mo). Trustpilot/Reddit par purane users ka gussa | Achanak hard paywall loyal users ko critic banata hai. Launch se free/paid saaf likho, grandfather/export do |
| **MyTherapy** | **Fail nahi — abhi live hai**, free+ads+partner model | Monetisation pehle din se clear rakho |

---

## 2. INDIA KI ASLI PROBLEMS (data — clean07)
- **Dawai bhoolna:** WHO-SAGE2 India (2023 analysis): 1+ NCD wale 2,840 adults me adherence sirf **51%**; multimorbid me sirf **37.5%**. India studies me non-adherence range **18.7%–74%** (design alag hai, ek number mat ghadao).
- **Self-medication:** Meta-analyses pooled ~54% (2020) aur ~64% (2024/25), lekin heterogeneity I²=99–100% — place/definition se number badalta hai. "India me X%" ek number **not verified** tareeke se mat likho.
- **Ghar me dawai:** Pune 2024: bina sahi labelling **65%**, bacchon ki reach me **33.49%**, dusron ko dawai share **42.45%**, garbage disposal **93.1%**. Delhi-NCR: 87% ghar me dawai store. Odisha slums: pharmacy return sirf 2.6%.
- **Bacche:** Hospital-based data me poisoning cases me dawaiyon ka hissa alag studies me 12.4%–33.7%; household ingestion prevalence ek study me 3.0% (0–5 saal). Population-wide risk **not verified**.
- **Ranking (inference, evidence par):** Pahunch ke hisaab se sabse badi = self-medication + ghar me bachi/expired dawai. Roz ke khatre ke hisaab se sabse important = **multimorbid buzurg ka dose miss karna.**

## 3. BUZURG UX + CAREGIVER (clean06)
- Do golden rules (40 studies review): **simplify** aur **buttons bade + door-door**. Font ka ek universal size nahi; 200% resize option ya ~18pt+ bada option (HK elderly guide). Contrast kam se kam 4.5:1 (WCAG), critical jaankari ke liye 7:1 target inference.
- Voice aasan hai (RCT) lekin voice ke saath **button fallback zaroor** — dialect/pause par fail hota hai.
- India data: HelpAge 2025 — 71% basic phone, sirf 41% smartphone; **66% "too confusing"**, 51% galti se darte hain. Family madad hi asal support hai (warm experts).
- Caregiver patterns: **Medfriend-model** (buzurg dose mark kare, caregiver ko ~1 ghante baad missed alert, edit nahi) aur **Dependent-profile model** (caregiver edit kar sake, par shared password wala purana tareeka). Hamara sahi raasta: alag account + buzurg ki consent/revoke ke saath dono mode (inference).
- App chhodne ki wajahen: chhota font, complex menu, chhote touch targets, bahut saare options, bina label icons, chhota timeout.

## 4. PHOTO/OCR ACCURACY — antim jawab (clean08)
- **Ek pakka % dena sahi nahi hoga.** Wahi MIRAGE dataset: Gemini 1.5 Pro zero-shot F1 **5.53%**; RxScribe (200 asli Indian parche, preprint): Gemini 3.1 Pro dawai-tables score **55.06%**, hallucination rate 14.75%. Lab report: character accuracy 95% lekin structured extraction F1 86%.
- MIRAGE fine-tuned models: dawai+dosage par F1 82% tak, **lekin simulated data par, aur lekhakon ne khud bola "in no way deployable."**
- Loose goli: top-1 sahi sirf 74–86% database-milan par; consumer photos par 78%; bina imprint 0%. **Loose goli pehchan v1 me nahi.**
- **Zaroori:** Apni test-list — Indian strips/boxes, printed reports, asli haath-parche alag-alag strata me; field-wise exact match + hallucination alag gino; user confirmation screen hamesha.

## 5. KANOON + SAFETY — antim (clean09, primary sources)
⚠️ **Correction note (meri Round-3 file 07 se sudhaar):** Cough-syrup wala maamla — Dec 2025 wala G.S.R. 927(E) **draft tha**; final **G.S.R. 477(E), 9 June 2026 (Drugs Fifth Amendment Rules)** se Schedule K item se "Syrups" shabd hata. PIB (16 June 2026) kehta hai: <1000 aabadi wale gaon me cough syrup ki sale-licence exemption khatm, ab sale sirf licensed pharmacy se. **"Har cough syrup par prescription zaroori" wali broader framing PIB text se not verified hai.** Gazette hi authoritative hai.
- **CDSCO MDSW Guidance final: 21 July 2026, Doc CDSCO/MD/GD/MDSW/01/2026** (draft 21 Oct 2025). Classes A–D: Critical/Treat-Diagnose = D, Serious/Drive = B, Non-serious/Inform = A (table file clean09 me). **"Hum sirf inform kar rahe hain" kehne se kaam nahi chalega — intended-use wording (label/website/promo) fundamental hai.** Guidance khud kehta hai ye awareness doc hai, naya control nahi; asal bandhan Act/MDR-2017/Drugs Rules se hai.
- **Telemedicine Guidelines §5.4 (primary): AI/ML platform patients ko counsel ya prescribe NAHI kar sakta** — sirf RMP karega. AI sirf RMP ki decision-support me assist kar sakta hai. Schedule X/NDPS telemedicine se kabhi nahi (Prohibited list).
- Schedule H/H1/X Rule 65(9)(a) + Rule 97 labelling; H1 register 3 saal; Schedule K exemption item-wise hai (Rule 123), blanket list nahi.
- **CAN DO:** Record/reminder/expiry/intake tracking, bina action-trigger general drug information (Inform), AI ko RMP-support banana.
- **MUST NOT DO:** AI se dawai/dose prescribe/counsel; H/H1/X bina parcha suggest/bechna; X/NDPS telemedicine prescription; purani cough-syrup gaon-exemption par bharosa.
- **GREY:** MedExpert ka exact MDSW class A/B/C/D **not verified** bina official classification ke. "Inform" kehkar dose options dikhana agar next-action trigger kare to Drive ban sakta hai — legal conclusion **not verified**.

## 6. PRIVACY + DATA LICENCE — antim (clean10)
- **DPDP Rules 2025:** Gazette **13 Nov 2025**, PIB 14 Nov 2025. Phased: kuch rules publication par, Rule 4 ek saal baad, Rules 3,5–16,22–23 **18 mahine baad** (lagbhag **13 May 2027**). Section 9: 18 se kam ke liye parent/guardian ka **verifiable consent**; tracking/targeted ads mana. Healthcare exemption automatic milega — **not verified**.
- **Gemini:** Free/Unpaid = content plan sudharne me use ho sakta hai, human reviewers dekh sakte hain — "sensitive info mat bhejo." Paid = improve me use nahi, DPA apply. Phir bhi logs default max **55 din** (7/14/28/55 choose kar sakte ho); guaranteed zero-retention ke liye Vertex AI. **Health data ke liye free tier bilkul nahi.**
- **Licence table ka saar:**
  - RxNorm/UMLS: NLM names/codes public-domain-type (freely distribute), full download ke liye free UMLS licence; proprietary vocabularies par extra permission/cost ho sakta hai.
  - openFDA: **CC0 1.0** — copy/modify/commercial bina permission allowed (GMDN jaisi marked third-party cheezein exception).
  - PMBI Jan Aushadhi: copyright policy kehti hai material reproduce se pehle **proper permission mail se leni hogi** — commercial reuse **not verified (permission nahi mili).**
  - CDSCO lists: website content due permission bina reproduce nahi — **not verified.**
  - DrugBank: full database sirf non-commercial research; commercial ko paid licence. Kuch Open Data subsets CC0.
  - WHO ATC: **commercial copying/distribution allowed nahi** (official disclaimer); paid index se licence milega ya nahi **not verified.**
  - MIMS India: bina express written permission copy/reuse/sell mana.
- **Play Store:** Health declaration form sabko bharna hoga; privacy policy app me + console dono jagah; teesri AI integration par bhi developer hi responsible.

## 7. PAISA MODEL — antim sifarish (clean11)
- **Medisafe:** Jan 2026 se US-bahar fully paid (India samet): 14-day trial ke baad lock, $4.99/mo / $39.99/yr; India App Store variants ₹299–499/mo, ₹2,499–3,999/yr. Exact free cap official page par **not verified** (user reports me 2-medications cap aaya tha).
- **Cabinet apps ka pattern:** Free me chhota real cabinet (Medlet: 15 packs, 15 AI scans/month, 2 places, 2 log); Pro me unlimited + shared family + PDF/CSV export + course reminders. Lifetime one-time option bhi market me hai.
- **India price range store par verified:** ₹199–499/month, ₹699–3,999/year (Medisafe, MyCabinet ₹499/₹3,999, MyMeds ₹199/₹1,299 aadi).
- **Backlash ka trigger:** achanak basic feature band, "basic par monthly subscription," purane users ko grandfather na karna.
- **Hamari line (sifarish):**
  - **Free kabhi band nahi:** dose reminder + taken/missed log, kam se kam ~10–15 dawaiyan, manual entry, maujooda packs ki expiry alert, basic history/export, 1 patient + 1 caregiver missed-alert.
  - **Paid (advanced):** AI scan limits ke upar, unlimited profiles/cabinets/places, multi-place shared family cabinet, PDF doctor reports, cloud sync/backup, zyada family members.
  - **Price sifarish:** monthly ~₹149–199, yearly ~₹999–1,999, **lifetime ~₹999–2,499 option zaroor** (monthly-for-basic wala backlash isise kam hoga).
  - Trust: launch se free/paid list saaf, baad me free feature paid na karo — karo to grandfather + notice + export hamesha free.

## 8. TARGET USER — kaun pakka chipkega (clean12)
**Primary persona (Inference, base data ke saath): "Door wala beta/beti" — account holder umr 32–45 (metro/abroad), maa-baap 65–72 Tier-2/shahar me spouse ke saath ya akele.**
- Maa-baap ko diabetes+hypertension aam hai (LASI: 60+ me hypertension 32%, diabetes 14.2%; ICMR-INDIAB adults me diabetes 11.4%, hypertension 35.5%).
- Roz 4–6 dawaiyan, 2–3 time slots, mahine refill (inference, polypharmacy data: older Indians me ≥5 medicines pooled ~49% ek meta-analysis me, heterogeneous).
- Maa ke paas personal smartphone guaranteed nahi (NSS 2025: rural women 15+ me 51.6% ke paas personal phone hi nahi; 60–69 umr me smartphone access sirf 44.7%).
- Language: beta English/Hinglish dashboard; maa-baap ke liye regional voice/reminder (2024: 98% internet users ne Indic content access kiya).
- **Kyun chipkega:** Roz ka loop — "dawai li ya nahi" confirm, missed par call, doctor ke liye saaf list, refill miss nahi. Ye guilt/anxiety wala daily loop hai (inference; door-care calling pattern studies se).
**Secondary persona:** Saath rehne wali caregiver (45–58, joint family, Tier-2) — do buzurgon milakar 6–10 dawaiyan; app ghar ka "dawai register" banega.
**Ek line:** Sabse pakka stuck user buzurg khud nahi hai — **uska adult caregiver hai.**

## 9. FINAL STAND — hamari category aur V1 scope
**Category: Parivaar ke liye Ghar ki Dawai-Almari (Family Home Medicine Cabinet) — buzurg maa-baap ki dawai sambhalne wale adult caregiver ke liye, India-first, Hindi-first.**
Is category me 10+ chhote apps hain (50+–500+ downloads), koi bada Indian/Hindi/Android winner nahi mila. Bade khiladi alag categories me hain: reminder (Medisafe), pharmacy (1mg/PharmEasy), locker (ABHA/Eka), sarkari record (Aarogya Setu).
**V1 andar:** strip/box photo scan + draft confirm, stock kitna bacha (took-one par auto-kam), expiry traffic-light alerts, har member ki dawai, dose reminder (label/parcha hisaab se, user-confirmed), missed par caregiver alert, bada 112 + Medical ID (allergy/condition jo user likhe), parcha/report upload → summary original photo ke saath, family share (consent + revoke), data export hamesha free.
**V1 bahar:** diagnosis, dawai/dose suggestion, interaction "safe hai" guarantee, loose-goli pehchan, dawai bechna/pharmacy mode, ABHA linking, symptom-to-medicine.
**Paisa:** Zaroori free (upar), advanced paid, lifetime option. Launch se free/paid list public.

## 10. AB BHI NOT VERIFIED (imaandari wali list)
1. Gemini strip/parcha ki ek pakki accuracy % — apna test banana padega (field-wise, Indian data par).
2. PMBI/CDSCO/WHO-ATC/MIMS/DrugBank data ka commercial licence — permission nahi mili; v1 user ke apne confirmed data par.
3. MedExpert ka exact CDSCO MDSW class (A/B/C/D) — official classification bina not verified.
4. India me remote medicine-app se adherence sach me badhta hai ya nahi — strong study **not verified**.
5. Pharma Pal ki Hindi asal me kaam karti hai ya listing claim — test baaki. DavaKosh/MedCabinet ke free limits/prices store par saaf nahi — install karke dekhna hoga.
6. Buzurgon ke liye Indic scripts ka ideal font size — India-specific tested standard **not verified**; 5–7 user tests zaroori hain.

---
**Phase 1 antim. Ab ruk raha hoon — tumhare approval ke bina Phase 2 (PRD/TRD/plan) shuru nahi hoga.**
