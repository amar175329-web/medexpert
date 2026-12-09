# Agent 10 report (cleaned)

Privacy + licence research chal raha hai — official PIB/MeitY, Google AI, FDA aur Play Store sources check karke ~900 words ki report dunga, koi file nahi banaunga.
Gemini free/paid aur RxNorm/openFDA ke official terms mil gaye. Ab PMBI, CDSCO, WHO ATC, MIMS ke licence aur DPDP ke phased dates verify kar raha hoon.
# MedExpert — Privacy + Data Licence Report

## 1) DPDP Act 2023 aur Rules 2025

- DPDP Act ko Presidential assent **11 August 2023** ko mila. https://www.pib.gov.in/PressReleasePage.aspx?PRID=2190014&lang=1&reg=3
- DPDP Rules, 2025 Gazette me **13 November 2025** ko notify hue; PIB release **14 November 2025** ki hai. https://www.meity.gov.in/static/uploads/2025/11/53450e6e5dc0bfa85ebd78686cadad39.pdf
- Rule 1 ke hisaab se phased commencement hai: Rules 1, 2 aur 17–21 publication par; Rule 4 ek saal baad; Rules 3, 5–16, 22–23 **18 months baad** laagu honge. Gazette date se calculation: **13 Nov 2025 → 13 Nov 2026 → 13 May 2027**. PIB bhi 18-month phased compliance kehta hai. https://www.pib.gov.in/PressReleasePage.aspx?PRID=2190014&lang=1&reg=3

**Section 9 — baccho ka data:** “Child” matlab 18 saal se kam umar ka vyakti. Section 9(1) me child ka data process karne se pehle parent/lawful guardian ka **verifiable consent** zaroori hai. Section 9(2) child ki well-being ko detrimental processing mana karta hai. Section 9(3) tracking, behavioural monitoring aur targeted advertising mana karta hai. https://egazette.gov.in/WriteReadData/2023/248045.pdf

Rules 2025 Rule 10 parent verifiable-consent ke technical/organisational measures batata hai; Rule 12 aur Fourth Schedule kuch prescribed classes/purposes ko limited exemptions dete hain. https://www.meity.gov.in/static/uploads/2025/11/53450e6e5dc0bfa85ebd78686cadad39.pdf

**MedExpert implication:** Agar app me child profile/reminder hai, toh parent-consent flow design karna hoga. App ko healthcare exemption automatically milega — **not verified / permission nahi mili**.

## 2) Gemini API — free vs paid data use + retention

| Tier | Official data-use rule |
|---|---|
| **Unpaid/Free** | Google submitted content aur responses ko products/ML improve karne ke liye use kar sakta hai. Human reviewers API input/output dekh, annotate kar sakte hain. Google kehta hai sensitive, confidential ya personal information Unpaid Services me submit na karein. https://ai.google.dev/gemini-api/terms |
| **Paid** | Billing-enabled project Paid Service hota hai. Google prompts/responses ko products improve karne ke liye use nahi karta; Data Processing Addendum apply hota hai. Prompts/responses limited period ke liye sirf Prohibited Use Policy violations detect karne aur legal disclosures ke liye log hote hain. https://ai.google.dev/gemini-api/terms |

Paid developer logs ka default maximum retention **55 days** hai; project setting se 7, 14, 28 ya 55 days chuna ja sakta hai. Datasets me share kiye gaye logs ki set retention period nahi hoti aur woh Unpaid data-use terms se process hote hain. https://ai.google.dev/gemini-api/docs/logs-policy

Paid ka matlab guaranteed zero retention nahi hai. Google kehta hai guaranteed ZDR ya enterprise DPA chahiye toh Vertex AI use karein; Grounding with Google Search prompts/output **30 days** store karta hai. https://ai.google.dev/gemini-api/docs/zdr

**MedExpert implication:** Prescription, medicine schedule ya health notes sirf isliye free tier par na bhejein kyunki app free hai. Manual legal/privacy review bina paid/Vertex decision **not verified** hai.

## 3) Medicine data sources — licence status

| Source | Licence / commercial verdict |
|---|---|
| **RxNorm / UMLS (NLM)** | NLM-created normalized names/codes, jaise RXCUI, public domain hain aur freely distribute/copy kiye ja sakte hain; acknowledgement requested hai. Full RxNorm download ke liye free UMLS licence chahiye. Proprietary source vocabularies par Source Restriction Level limits lag sakti hain; unke liye source provider se alag permission/cost ho sakta hai. https://www.nlm.nih.gov/research/umls/rxnorm/docs/termsofservice.html https://www.nlm.nih.gov/research/umls/rxnorm/faq.html |
| **openFDA** | Unless otherwise noted, data **CC0 1.0** hai: copy, modify, distribute aur commercial use bina permission allowed hai. Attribution legally required nahi, lekin requested hai. Marked third-party/GMDN content is CC0 exception hai. https://open.fda.gov/terms/ https://open.fda.gov/license/ |
| **PMBI Jan Aushadhi list** | Official Product & MRP list public hai, lekin PMBI copyright policy kehti hai material reproduce karne se pehle proper permission mail se leni hogi, source prominently acknowledge karna hoga, aur third-party copyright material excluded hai. https://www.pmbi.co.in/copyright.aspx Commercial reuse ke liye **permission nahi mili / not verified**. |
| **CDSCO approved lists** | CDSCO approved-new-drugs lists official site par hain, lekin Copyright Policy kehti hai website contents due permission ke bina partially/full reproduce nahi kiye ja sakte; source acknowledge karna hoga. https://cdsco.gov.in/opencms/opencms/en/Copyright-Policy Commercial reuse ke liye **permission nahi mili / not verified**. |
| **DrugBank** | Full database free terms sirf educational/scientific/non-commercial research ke liye hain; commercial product/internal commercial development ke liye paid commercial licence chahiye. Kuchh “Open Data” datasets CC0 hain aur sirf un subsets ke liye commercial use stated hai. https://trust.drugbank.com/drugbank-trust-center/terms-of-use https://dev.drugbank.com/guides/faqs https://portal.drugbank.com/releases/latest |
| **WHO ATC / WHOCC** | Official disclaimer: use ke liye WHO Collaborating Centre ka reference zaroori hai; **copying/distribution for commercial purposes is not allowed** aur material change/manipulate karna allowed nahi hai. https://atcddd.fhi.no/copyright_disclaimer/ Paid index purchase se commercial app licence milega — **not verified**. |
| **MIMS India** | MIMS terms site/content copy, download, store, reuse, republish ya redistribute karne se pehle express written permission maangte hain; sell/distribute ke liye prior written consent chahiye. https://www.mims.com/terms-of-use Commercial reuse ke liye **permission nahi mili / not verified**. |

## 4) Play Store health apps declaration

Sabhi published developers ko Play Console ke App content page par **Health apps declaration** complete karna hoga; health feature na ho toh bhi form me “no health features” certify karna hoga, system/private apps excluded hain. https://support.google.com/googleplay/android-developer/answer/14738291

Health/medical apps ke liye privacy policy Play Console field aur app ke andar dono jagah deni hogi; URL active, publicly accessible, non-geofenced, non-PDF aur data practices comprehensively disclose karne wala hona chahiye. Third-party AI integrations par bhi developer responsible rehta hai. https://support.google.com/googleplay/android-developer/answer/16679511 https://support.google.com/googleplay/android-developer/answer/18265346

Regulated medical-device apps ko authority approval/clearance/certification maange jaane par dena hoga; dusri health apps ko “not a medical device” disclaimer aur healthcare professional consult karne ki baat dikhani hogi. https://support.google.com/googleplay/android-developer/answer/17190352

## Open questions

1. Kya MedExpert child accounts support karega, aur Section 9/Rule 10 consent flow kaise implement hoga?
2. PMBI aur CDSCO se data reuse ki written permission milegi kya?
3. WHO ATC index purchase ke terms commercial app embedding allow karte hain kya?
4. RxNorm me kaunsi proprietary vocabularies use hongi, aur har ek ka SRL/restriction kya hai?
5. Gemini paid tier, Vertex AI, ya koi aur processor DPDP Data Processor contract ke saath final hoga?
