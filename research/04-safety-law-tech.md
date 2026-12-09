# 04 — Safety, kanoon (India), privacy, aur tech (PWA/reminder/RAG/cost)
Date: 2026-12-09
⚠️ **Disclaimer:** Ye research jaankari hai, **kanooni salah (legal advice) nahi hai.** Launch se pehle India ke healthcare lawyer + registered pharmacist se confirm karna zaroori hai. Har claim ke saath source URL. Pakka na mile to **not verified**.

## A. SAFETY AUR MEDICINE KANOON

### 1. Schedule H / H1 / X — bina parcha dawai nahi
- **Schedule H** = prescription-only dawaiyon ki list. Label par "Rx" ke saath bina registered doctor ke parcha ke supply nahi hota. Sources: https://vitels.in/glossary/schedule-h aur Drugs Rules text: https://indiankanoon.org/doc/81088286
- **Schedule H1** par laal rang mein "Rx" left-top corner par hona chahiye, aur supply ka register alag rakhna padta hai. Source (PIB, Govt of India): https://pib.gov.in/newsite/PrintRelease.aspx?lang=2&reg=48&relid=101251
- **Schedule X** (✅ Round 2 mein pakka hua): bina valid prescription ke OTC nahi mil sakti; list mein barbiturate/stimulant jaisi dawaiyan hain (TN Drugs Control sarkari list) aur sale ka alag register rakhna padta hai (CDSCO Rules PDF). Sources: https://drugscontrol.tn.gov.in/pages/application_forms/schedule_X.pdf , https://cdsco.gov.in/opencms/resources/UploadCDSCOWeb/2022/drug_rules/Drugs%20Rules,%201945%20(1).pdf — detail file 06 mein hai.

### 2. OTC (bina parcha milne wali dawai) India mein
- ✅ **Round 2 mein pakka hua (peer-reviewed, khud padha):** India mein "OTC" shabd ki kanooni paribhasha nahi hai, OTC ki alag category nahi hai — technically dawai OTC hai jab tak wo prescription schedule (H/H1/X) mein khaas taur par na likhi ho. Schedule K mein kuch ghar-baithe kaam ki dawaiyan (paracetamol aadi) hain. Source: https://pmc.ncbi.nlm.nih.gov/articles/PMC6970327
- **Isiliye app ko khud "ye OTC hai le lo" nahi kehna chahiye** — kanoon mein aisi list hi pakki category ke roop mein nahi hai, ye khatra hai. Recent (2024–26) badlav lawyer se check baaki hai.

### 3. CDSCO software-as-medical-device (SaMD)
- India mein Medical Device Rules, 2017 ke tehet software bhi regulated ho sakta hai; risk classes **A (sabse kam) se D (sabse zyada)**. Sources: https://cdsco.gov.in/opencms/opencms/en/Acts-and-rules/Medical-Devices-Rules/ , https://www.emergobyul.com/news/india-cdsco-finalizes-guidance-medical-device-software
- CDSCO ne medical device software par guidance final ki hai jisme SaMD (akela software) aur SiMD (device ke andar software) ka fark hai, aur "inform clinical management" vs "drive clinical management" par class badalti hai. Sources: https://pureglobal.com/news/india-cdsco-medical-device-software-guidance-2026 , https://asiaactual.com/blog/india-medical-device-software-guidance , https://thehindu.com/news/national/cdsco-issues-guidance-clarifying-regulatory-pathway-for-ai-software-based-medical-devices/article71281400.ece
- **Inference (recommendation):** Agar MedExpert sirf "tumhare ghar par kya hai, kab khatm hoga" bataye — ye zyaada tar organizer hai. Lekin agar app **bimari pehchane, dawai suggest kare, ya dose tay kare** — to wo SaMD ki taraf ja sakta hai, licence/register ki zaroorat pad sakti hai. **Ye line kahan kheenchi jayegi — lawyer/CDSCO se confirm: not verified.**

### 4. AI safety ke design patterns
- Galat dawai/galat dose ka nuksaan bacchon-buzurgon par sabse zyada hota hai (03 file mein loose-pill misidentification: 3/14 galat, source: https://link.springer.com/article/10.1007/s40264-017-0544-z).
- Isliye safety rules (neeche CAN DO / MUST NOT DO) mein ye shart rakhi gayi hain: **uncertainty dikhao, red-flag lakshan par turant doctor/112 bolo, allergy/interaction ka "safe hai" wala pakka dawa kabhi mat karo.**

### 5. ⭐ CAN DO / MUST NOT DO LIST (owner ne specifically manga tha)

#### ✅ CAN DO (consumer app ke liye safe disha)
1. User jo dawai khud jod de (photo + confirm) uska **record rakhna**: naam, strength, batch, expiry, kahan se li, kitni bachi.
2. **Expiry reminder** aur "khatm hone wali hai" alert (user ke diye date par).
3. **Dose-time reminder** — time/quantity **jo label ya parcha par likha hai wahi**, user confirm karke jode. AI khud dose na tay kare.
4. Apne data se jawab: "Sar dard — ghar par ___ hai, ___ bachi hain, expiry ___ hai" (sirf **apna record** padhna).
5. Label/parcha/report ka **summary** original photo ke saath, confidence ke saath ("pakka nahi hai, mila lo").
6. **Allergy/condition jo user ne khud likhi** use dikhana, aur nayi dawai jodne par "tumne allergy likhi thi X ki — dhyaan do" jaisa **yaad dilana** (bina "safe/khatarnak" pakka faisla kiye).
7. **1-tap 112 call** + emergency contacts + Medical ID screen (user likha data). Source: https://112.gov.in/faq
8. Family share with **user ki ijazat** (DPDP consent — neeche point 6).
9. Red-flag lakshan (jaise seene mein dard, saans rukna, behoshi) par **seedha bolo: doctor/112 ko dikhao**, app dawai nahi batayega. (Ye design rule hai; lakshan-list doctor se confirm hogi — **list khud banana not verified**.)

#### 🔴 MUST NOT DO (kabhi nahi)
1. **Diagnosis mat karo** — "tumhe ___ bimari hai" kabhi nahi.
2. **Dose mat batao** — kitni goli, kitni baar, kitne din — khaas taur par bacche/buzurg ke liye symptom dekh kar kabhi nahi.
3. **Schedule H/H1/X dawai "le lo" mat bolo** bina parcha ke (upar point 1 sources).
4. **Loose goli pehchan kar "ye wahi dawai hai" mat bolo** (03 file: galati pakki mumkin hai).
5. **Expired dawai ko "chalegi" mat bolo** — expiry khatm matlab khatm.
6. **Allergy/interaction par "safe hai" ki guarantee mat do** — verified database + pharmacist confirmation ke bina nahi, aur v1 mein to bilkul nahi.
7. Report dekh kar **treatment/ilaaj bhi mat batao** — sirf "report mein ye likha hai" tak.
8. Bacche ki dawai/dose ka **khud hisaab mat lagao** (vazan-aayu wala dose AI se kabhi nahi).

#### ⚠️ GREY AREA (lawyer/pharmacist se pehle confirm)
1. **"Pharmacist se is type ki dawai maango"** — ye bolna (bina naam/dose ke) grey hai. Safer v1: sirf "ghar par kya hai" batao, type-suggestion baad mein socho.
2. Symptom par **OTC type ka ishara** — OTC list hi pakki nahi (point 2 upar).
3. Report summary ko "iska matlab ye hai" tak le jana.
4. Pharmacy mode (dukaan walo ke liye) — alag licence/category pad sakta hai.

## B. PRIVACY AUR TECH

### 6. DPDP Act 2023 (India ka data kanoon)
- Act ko rashtrapati ki manzoori **11 August 2023** ko mili. Source (MeitY PDF): https://meity.gov.in/static/uploads/2024/02/177897517eb68c21f247bc3247a2f506.pdf
- **Bacche ka data:** 18 saal se kam ke liye **parent/guardian ki pakki ijazat (verifiable consent)** chahiye, aur bacche ko track/target karna mana hai. Sources: https://legal500.com/intelligence/india/food-drugs-healthcare-life-sciences/health-data-&-the-dpdp-act%E2%80%94navigating-india's-healthcare-privacy-frontier , https://law.asia/childrens-data-protection-dpdp-act/
- Matlab MedExpert ke liye: bacche ka profile parent hi banaye, consent record rakho, data chori ho to duty hai — poora compliance Phase 2 security plan mein aayega.
- ✅ **Round 2 update:** DPDP Rules, 2025 **14 November 2025 ko notify ho gaye** (PIB/MeitY), 18-month rollout ke saath; bacche ke data par parent/guardian ki verifiable consent ki baat PIB release mein saaf hai. Sources: https://pib.gov.in/PressReleasePage.aspx?PRID=2190655 , https://www.meity.gov.in/documents/act-and-policies/digital-personal-data-protection-rules-2025-gDOxUjMtQWa — detail file 06 mein.

### 7. Play Store health policy (Android baad mein aayega, PWA pehle hai)
- Health apps ko **Health apps declaration form** bharna padta hai. Source: https://support.google.com/googleplay/android-developer/answer/13996367
- Symptom checker, SaMD type apps ko "medical apps" maana gaya hai. Source: https://support.google.com/googleplay/android-developer/answer/13996367
- Best practice jo Google khud kehta hai: app ka maksad, khatre, aur **"doctor se salah lo" disclaimer saaf likho**. Source wahi upar wala.

### 8. Gemini API aur health data — Google official docs kya kehte hain
- **Paid (billing wale) projects:** Logs aapke hi Google Cloud project ke private hote hain; **default roop se prompts/responses product improvement ke liye use nahi hote.** Source (official, khud fetch kiya): https://ai.google.dev/gemini-api/docs/logs-policy
- Logs **default max 55 din** rakhe jate hain, 7/14/28 din par badla ja sakta hai. Source wahi: https://ai.google.dev/gemini-api/docs/logs-policy
- **Agar aap khud dataset share kar do** to wo data training/improvement mein use ho sakta hai aur human reviewer padh sakte hain — **isliye health data wali logs kabhi share mat karo.** Source wahi.
- Contributor Tier par saaf likha hai: **"don't submit sensitive or personal information"**. Source wahi page.
- **Free/unpaid tier** mein data use ke niyam alag hain (official terms page). Source: https://ai.google.dev/gemini-api/docs/terms — **MedExpert ko paid tier hi use karna chahiye (recommendation).**
- Fir bhi: report/parcha bhejme se pehle user ki **saaf ijazat (consent screen)** lo ki data AI ko jayega.

### 9. Tech: PWA vs Android, reminder, RAG, offline, cost
- **PWA ki seema (official web.dev):** Push notification aur kuch APIs (Bluetooth/NFC) sab jagah nahi milte; iOS par push ke liye home-screen install (16.4+) chahiye hota hai. Sources: https://web.dev/learn/pwa/progressive-web-apps , https://web.dev/articles/push-notifications-how-push-works
- **Background kaam:** PWA lambey background kaam nahi kar sakta — isiliye dose reminder phone band/browser band ho to miss ho sakta hai (02 file ki Maharashtra study mein bhi Android background-killing se alarm fail hua tha: https://pmc.ncbi.nlm.nih.gov/articles/PMC12348747).
- **Owner ne PWA pehle chuna hai — research warning:** PWA pehle theek hai photo/record/chat ke liye, lekin **bhrosemand dose-alarm ke liye Android app (ya PWA+SMS/WhatsApp fallback) baad mein zaroor sochna padega.** Fallback ki cost/reliability **not verified** — Phase 2 mein naapenge.
- **RAG design (recommendation):** Pehle saadharan database search (dawai naam, expiry, stock — ye sab structured hai), embeddings sirf reports ke text sawalon ke liye. "Personal RAG" matlab pehle apna data, AI baad mein.
- **Offline:** Dawai list/expiry offline dikhna chahiye (PWA cache) — ye design decision hai, koi source claim nahi.
- **Cost per user:** Gemini pricing badalta hai — official page: https://ai.google.dev/gemini-api/docs/pricing. Koi pakka ₹/user number is research mein **not verified** (andaza Phase 2 mein usage maan kar hoga, saaf "estimate" likh kar).

## Sources
Har bullet ke saath URL diya hai. "not verified" wali jagah par koi claim nahi kiya gaya.
