# 01 — Competitors: Kya pehle se hai? (India + Global)
Date: 2026-12-09 · Tareeka: Orchestrator ne khud web search/fetch kiya (sub-agents free-usage-limit ki wajah se fail ho gaye the — ye imaandari se note kiya gaya hai)
Skills padhe gaye: deep-research, market-research, competitor-profiling (SKILL.md). Har claim ke saath source URL hai. Jo pakka nahi mila: **not verified**.

## Summary table
| App / Service | Type | MedExpert se sambandh | Paisaa kaise? |
|---|---|---|---|
| Medisafe | Medicine reminder + caregiver | Sabse close competitor (reminder + Medfriend) | Free core, Premium subscription |
| Apple Health (Medications) | Phone mein built-in tracker | Family/doctor sharing ka pattern | Free (Apple ecosystem) |
| PharmEasy / Tata 1mg | Pharmacy (dawai bechna) | Reminder feature hai, par focus order bechna hai | Dawai/test/consult bech ke |
| ABHA App (Govt of India) | Health record locker | Reports/parche store+link, ABHA address | Free (sarkari) |
| 112 India App | Emergency SOS | 1-tap emergency ka sarkari tareeka | Free (sarkari) |
| MedSathi (study app, Maharashtra) | Pill reminder (pilot study) | Indian elderly ke liye banaya gaya reminder | Study project — **not verified** public pricing |
| Samsung Health + PharmEasy/1mg | Health app ke andar pharmacy | Ek app ke andar order/test/consult | Pharmacy bech ke |

## Per-competitor detail

### 1. Medisafe (Global — sabse nazdeek competitor)
- **Kya karta hai:** Dawai reminder, schedule, missed-dose par Medfriend (family/dost) ko khabar. Official help centre kehta hai: Medfriend ko missed dose ka reminder jata hai, aur aakhri reminder ke ~30 minute baad dobara notification jata hai. Source: https://help-center.medisafe.com/en/articles/8395236-all-about-medfriends
- **Caregiver mode:** Family member ke liye dusra tareeka bhi hai jo khud manage kare. Source: https://help-center.medisafe.com/en/articles/11793638-caregiver-guide-how-to-use-medisafe-to-manage-a-family-member-s-medications
- **Paisaa (Premium):** Official premium page par "Unlimited Medfriends" premium feature bataya gaya hai. Source: https://medisafeapp.com/en/welcome-to-medisafe-premium — Ek secondary source ke hisaab se Premium $4.99/month ya $39.99/year (Sept 2026, help centre ke hawale se). Source: https://doseanchor.com/blog/medisafe-app-review — **Note:** purane sources mein $3.99/$32.99 bhi mila (https://multiculturalcaregiving.com/medisafe-pill-reminder-medication-tracker-app-review-can-medisafe-help-seniors-and-caregivers). Price region/store se badalta hai — **exact India price: not verified.**
- **Users kya pasand karte hain (Observed):** App Store reviews mein "free app ke hisaab se features incredible" type feedback mila. Source: https://apps.apple.com/sg/app/573916946?see-all=reviews&platform=iphone
- **Users kya complain karte hain (Observed, Google Play review snippets):** Schedule save na hona / baar-baar save karna padna, timezone change par dose gadbad, app "unreliable" ho gaya. Source: https://play.google.com/store/apps/details/Pill_Reminder_Medication_Tracker_Medisafe?id=com.medisafe.android.client — Poori 1-star review list **not verified** (Play Store poora fetch nahi hua), sirf search snippet mein mile quotes upar diye hain.
- **Kya nahi karta (Observed/Inferred):** Ghar par kaunsi dawai kitni padi hai + expiry-stock hisaab + photo se strip padhna + apne reports par sawal-jawab (personal RAG) — inki official pages par **not observed**. (Inference: ye MedExpert ka gap hai, lekin trial karke confirm karna baaki hai.)

### 2. Apple Health — Medications (iPhone built-in)
- **Kya karta hai:** Dawai/vitamin/supplement track karo, aur jo health data family/doston ke saath share kiya usme medication bhi shaamil ho sakta hai. Sources: https://support.apple.com/en-us/105064 , https://support.apple.com/en-us/guide/iphone/iph5ede58c3d/16.0/ios/16.0
- **Sharing pattern:** User control karta hai kisko kya dikhe aur kab band kare. Source: https://support.apple.com/en-us/guide/iphone/iph5ede58c3d/16.0/ios/16.0
- **Gap for MedExpert:** India ke zyada tar users Android par hain (**not verified** — share percentage ka source is research mein nahi mila), aur Apple Health photo-strip/expiry-stock/RAG nahi deta (**not observed** on official pages above).

### 3. PharmEasy (India — pharmacy app)
- **Kya karta hai:** OTC dawai order, monthly dawai reorder, order tracking, free return. Source (Play Store): https://play.google.com/store/apps/details?hl=en_US&id=com.phonegap.rxpal
- **Reminder:** Unki app page par "Medicine Reminders" feature bataya gaya hai — jo dose bhoolte hain unke liye. Source: https://pharmeasy.in/mobile-apps
- **Paisaa (Inferred):** Dawai bechne se kamai, subscription se nahi — kyunki official page order/reorder par focused hai. Ye inference hai.
- **Gap:** Ye "ghar mein padi dawaiyon ka hisaab" wala app nahi hai — ye dukaan hai, almari nahi. (Inference, official pages ke basis par.)

### 4. Tata 1mg (India — pharmacy app)
- **Kya karta hai:** Dawai order, lab test, consult. Samsung Health ke saath partnership (Find Care) kehta hai: Samsung Health ke andar hi PharmEasy aur Tata 1mg se order/test/consult ho sakta hai. Source: https://moneycontrol.com/technology/samsung-health-introduces-find-care-in-india-here-s-what-it-offers-article-13836873.html
- **Reminder:** Ek secondary comparison list mein 1mg ke app features mein medicine reminder bhi listed mila. Source: https://mydawai.in/blog/best-medicine-reminder-app-india — Official 1mg page se is research mein confirm **not verified**.

### 5. ABHA App (Govt of India — ABDM)
- **Kya karta hai:** ABHA address (username@abdm) banao, 14-digit ABHA number se link karo, apne health records (lab reports, prescription, CoWIN vaccination) ek jagah dekho. Sources: https://play.google.com/store/apps/details?gl=IN&hl=en&id=in.ndhm.phr , https://pib.gov.in/PressReleaseDetail.aspx?PRID=2017129 , https://abdm.gov.in/strapicms/uploads/ABHA_App_8413f7c295.pdf
- **QR se OPD slip / record sharing** ka zikr PIB explainer mein hai. Source: https://www.pib.gov.in/PressReleaseDetail.aspx?PRID=2017129
- **Paisaa:** Free (sarkari app) — Play Store listing ke basis par.
- **Gap for MedExpert:** ABHA record locker hai; ghar ki dawaiyon ka stock/expiry + symptom par "ghar par kya hai" wala jawab iska kaam **not observed**. Owner ka faisla: ABHA linking v1 mein nahi, baad mein.

### 6. 112 India App (Emergency)
- **Kya karta hai:** Dial 112, ya app se panic/SOS — police/ambulance/fire tak. Sources: https://112.gov.in/faq , https://apps.apple.com/in/app/112-india/id1441951304
- Detail 02 wali file mein hai.

### 7. MedSathi (Maharashtra study — Indian elderly ke liye reminder app)
- **Kya karta tha:** Brand name, dose, frequency, formulation type, dawai ki photo, consumption record, custom alarm/notification. Source (peer-reviewed study): https://pmc.ncbi.nlm.nih.gov/articles/PMC12348747
- Ye koi commercial competitor nahi, ICMR study ka pilot tha. Detail 02 mein.

## MedExpert ke liye GAP (Recommendation — upar wale Observed facts se inference)
1. **"Ghar ki almari" wala hissa kisi bade app mein center nahi hai:** stock kitna bacha, expiry kab, kaunsi dawai kahan se aayi — Medisafe reminder hai, PharmEasy/1mg dukaan hai, ABHA locker hai. Teeno ka mix MedExpert hoga.
2. **Photo se strip/box padhna + manual sahi** — bada apps mein core feature **not observed**.
3. **Apne hi data par sawal** ("sar dard hai, ghar par kya hai, expired to nahi?") — personal RAG wala jawab kisi official page par **not observed**.
4. **Family-shared + buzurg-friendly Hindi** — Medisafe mein Medfriend hai lekin India-specific language/gaav ke buzurg par study MedSathi ne ki, commercial app ne nahi (study source upar).

## Paisaa kamane ke pattern (owner ne specifically pucha tha)
- **Medisafe model:** Core reminder **free**, paisa **Premium** par — unlimited Medfriends (family), dependents, extra trackers/reminder sounds. Sources: https://medisafeapp.com/en/welcome-to-medisafe-premium , https://cadencehealth.app/blog/medisafe-premium-worth-it
- **Pharmacy model (1mg/PharmEasy):** Dawai/test/consult bechna. Source: https://play.google.com/store/apps/details?hl=en_US&id=com.phonegap.rxpal
- **Sarkari model (ABHA/112):** Free.
- **MedExpert ke liye salah (owner ke rule ke hisaab se):** Zaroori cheezein (dawai jodna, expiry reminder, dose-time reminder, family dekhna) **free** rakho; recharge sirf advanced achhi cheezon par (jaise AI report-summary, zyada family members, unlimited photo-scan) — **ye recommendation hai, final paisa-model Phase 2 mein tay hoga.**

## Sources
Upar har bullet ke saath URL diya hai. Jahan URL nahi hai wahan "not verified" ya "inference" likha hai.
