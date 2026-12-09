# Round5 Agent 12 (cleaned)

Numbers pakke sources se verify kar raha hoon — LASI, ICMR, NSS, UNFPA alag-alag, har claim ke saath saal + URL.
LASI Wave-1 aur ICMR mil gaye; ab NSS 2025 ke age-wise smartphone numbers primary report se cross-check kar raha hoon, IHDS se mila mat dunga.
# MedExpert: Persona Validation + Anti-Persona Report

**Note:** Har study ke numbers alag rakhe gaye hain; definitions/age-groups alag hone par unhe joda nahi gaya.

## 1. Primary Caregiver Persona Validation

### A. Vriddh jansankhya
- India me 60+ aabadi **149 million, kul aabadi ka 10.5% (2022)** thi; 2050 tak **347 million, 20.8%** projection hai. Source: UNFPA India Ageing Report 2023, UN World Population Prospects 2022 par aadharit. https://india.unfpa.org/sites/default/files/pub-pdf/20230926_india_ageing_report_2023_web_version_.pdf

### B. Diabetes aur Hypertension — LASI Wave-1 (2017-18), 60+
- Self-reported diagnosed hypertension **32.0%**, diabetes mellitus **14.2%** thi. https://www.iipsindia.ac.in/sites/default/files/LASI_India_Executive_Summary.pdf
- Direct measurement par high blood pressure **37%** thi; 60+ me undiagnosed hypertension **22%** thi. Ye self-report se alag measure hai. https://www.iipsindia.ac.in/sites/default/files/LASI_India_Executive_Summary.pdf

### C. Diabetes aur Hypertension — ICMR-INDIAB (20+, 2008-2020 survey; 2023 publication)
- Overall diabetes **11.4%**, prediabetes **15.3%**, hypertension **35.5%** thi. Ye 20+ vayu-group hai, isliye LASI ke 60+ numbers se equate nahi kiya gaya. https://www.thelancet.com/journals/landia/article/PIIS2213-8587(23)00119-5/fulltext

### D. Polypharmacy
- 27 Indian studies ke systematic review/meta-analysis (search up to Sept 2020) me pooled polypharmacy **49% (95% CI 42-56)** aur hyperpolypharmacy **31% (21-40)** mili. https://www.frontiersin.org/journals/pharmacology/articles/10.3389/fphar.2021.685518/full
- Alag study: 6 Indian cities ke 600 urban 60+ adults (Nov 2022-Jan 2024) me polypharmacy **33.7%** mili. Setting aur definition alag hai. https://www.nature.com/articles/s41598-024-84627-2

### E. Smartphone/Internet Access — Age-wise
- NSS 80th Round CMS:Telecom 2025 (Jan-Mar 2025) ke Dey-Paul analysis me smartphone access: **18-49: 88.6%, 50-59: 57.9%, 60-69: 44.7%, 70+: 42%**; 60+ me lagbhag **2/5** hi internet use kar sakte hain. https://www.ideasforindia.in/topics/governance/making-indias-digital-public-infrastructure-work-for-older-citizens ; primary report: https://www.mospi.gov.in/sites/default/files/publication_reports/CMST_report_m.pdf
- Alag study: IHDS-III (2022-24) me 60+ ke **42.5%** ke paas koi mobile access aur sirf **9.4%** internet use karte hain. https://ndic.ncaer.org/wp-content/uploads/2026/06/NCAER_Report_June_26.pdf

### F. Akela / Spouse-only Rehna
- NSS 75th (2017-18): akela **4.2%**, spouse-only **14.1%**. NSS 71st (2014) me akela 4.1%, spouse-only 14.8% tha — short-term trend lagbhag flat hai. https://pmc.ncbi.nlm.nih.gov/articles/PMC7542572/
- LASI Wave-1 (2017-18) ka alag classification: 60+ me living alone **5.7%**, living with spouse and/or others **20.3%**. https://iipsindia.ac.in/sites/default/files/LASI_India_Report_2020_compressed.pdf

### G. Door Rehne Wale Bacche aur Care-Calling
- LASI 2017-18 secondary analysis (19,401 log, 60+): **36%** buzurgon ka kam se kam ek migrant child tha; **35% empty-nest** the. https://pmc.ncbi.nlm.nih.gov/articles/PMC10523011/
- Kerala ke 20 left-behind buzurgon (65+, migrant children) ki qualitative study (2025) me regular phone/video calls, doctor se baat karwana aur transport arrange karna door-se care ke cues mile. https://pmc.ncbi.nlm.nih.gov/articles/PMC12652767/
- Indian transnational families ki ethnography me frequent calling ko door se “good care” enact karne ka tareeka paya gaya; older adults health-apps ke bajaye generic phones use karte the. https://www.tandfonline.com/doi/full/10.1080/13648470.2024.2378726

## 2. ANTI-PERSONA — Kaun Bilkul Use Nahi Karega

### A. Akela rehne wala buzurg, bina smartphone
- 60+ me akela rehne ka share NSS me 4.2% aur LASI me 5.7% hai; 70+ smartphone access sirf 42% hai. https://pmc.ncbi.nlm.nih.gov/articles/PMC7542572/ https://www.ideasforindia.in/topics/governance/making-indias-digital-public-infrastructure-work-for-older-citizens
- **Inference:** App-first self-onboarding iske liye fail hoga; bina proxy caregiver, voice-call ya assisted setup ke regular use sambhav nahi.

### B. Kam padhi-likhi mahila, gaon me
- LASI me female literacy 60-75 me **31.8%** aur 75+ me **26.7%** thi. https://iipsindia.ac.in/sites/default/files/LASI_India_Report_2020_compressed.pdf
- NFHS-5 (2019-21, women 15-49 — alag age-group): rural women me mobile ownership **46.6%**, no-schooling women me **34.4%** thi. https://india.unfpa.org/sites/default/files/pub-pdf/analytical_paper_6_-_asset_ownership_among_women_in_india_-_insights_from_nfhs_data_-_final_1.pdf
- **Inference:** English/text-heavy app is segment ko exclude karega; voice, icons aur local bhasha zaroori hogi.

### C. Sirf expired-check chahne wala casual user
- Indian transnational-family ethnography me older adults health-focused smartphone apps zyada use nahi karte the; ve generic phone/calling par nirbhar the. https://www.tandfonline.com/doi/full/10.1080/13648470.2024.2378726
- **Inference:** Sirf “expiry check karo” wale user ka retention/subscription weak hoga; use tabhi bachega jab family reminder/adherence loop jude.
- Direct Indian elderly expiry-check behaviour study: **not verified**.

## 3. Persona-wise Onboarding, Language, Payment

Elderly economic dependence ka base: NSS 75th me **47.0%** buzurg fully dependent the; mahilaon me **67.1%**. https://pmc.ncbi.nlm.nih.gov/articles/PMC7542572/

| Persona | Onboarding | Language | Payment |
|---|---|---|---|
| **Door wala adult-child caregiver** | **Inference:** Khud karega; adult age-groups me smartphone access zyada hai (§1E). | English + parents ki regional bhasha/voice notes. | **Inference:** Zyadatar khud pay karega, kyunki buzurgon ka bada hissa financially dependent hai. |
| **Saath rehne wala caregiver/spouse** | **Inference:** Caregiver setup karega, buzurg sirf reminders/dekhna karega. | Simple Hindi/regional voice, bade font, icons. | **Inference:** Household/buzurg ke paiso se ya child support se — exact split **not verified**. |
| **Anti-A: akela, bina smartphone** | **Inference:** Khud nahi; door child, neighbour, pharmacy/ASHA-type local help chahiye hogi — assisted model **not verified**. | Spoken regional language, call/IVR. | **Inference:** Paid plan mushkil; free tier ya child-paid model hoga, warna churn. |
| **Anti-B: kam padhi mahila, gaon** | **Inference:** Parivar ka koi padha-likha sadasya setup karega. | Local spoken bhasha, voice/photo-led, text minimal. | **Inference:** Household payer hoga; iski direct willingness **not verified**. |
| **Anti-C: sirf expiry-check casual** | **Inference:** Bina account, 30-second self-onboarding hi chalega. | Pictorial/minimal language. | **Inference:** Subscription nahi dega; free utility hona chahiye — **not verified**. |

## Open Questions
- LASI Wave-2 ke updated national numbers: **not verified** (Wave-1 hi pakka source mila).
- Caregiver ki actual paying capacity/willingness MedExpert category me: **not verified**.
- Photo se expiry-check karne wale Indian users ka repeat-use rate: **not verified**.
