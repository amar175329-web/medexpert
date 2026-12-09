# Agent 12 report (cleaned)

Research kar raha hoon — buzurg population, bimariyan, phone access aur caregiver pattern ke liye sourced data dhundh raha hoon.
Pehla data mila — ab LASI polypharmacy, akela rehne wale buzurg aur language (Indic users) ke specific numbers verify kar raha hoon.
# MedExpert — Target User Research Report

## 1) Buzurg population aur bimariyan

- 2024 me India me 60+ population 156.7 million, kul population ka 11% thi; ye share 2050 tak 21% hone ka projection hai. Source: https://cdn.who.int/media/docs/default-source/searo/ageing-and-health/fact-sheets-2024/india---facts-and-figures---healthy-ageing.pdf
- UNFPA India Ageing Report 2023 ke anusar 60+ population 2022 ke 149 million se badhkar 2050 me 347 million, yani 20.8% ho sakti hai. Source: https://india.unfpa.org/en/news/india-ageing-elderly-make-20-population-2050-unfpa-report
- LASI Wave-1 (2017–18) me 60+ ke beech self-reported diagnosed hypertension 32.0% aur diabetes 14.2% mili; CVDs kul 34.6% report hue. Source: https://iipsindia.ac.in/sites/default/files/LASI_India_Executive_Summary.pdf
- ICMR-INDIAB study (2008–2020 data, 2023 published) me adults ≥20 me diabetes 11.4% (101 million) aur hypertension 35.5% (315 million) mila; zyadatar metabolic NCDs urban me rural se zyada frequent thi. Source: https://www.thelancet.com/journals/landia/article/PIIS2213-8587(23)00119-5/fulltext
- HelpAge India 2024 (20 Tier-I/II cities, SEC B/C, 5,169 elders) me 48% hypertension, 43% diabetes aur 54% ko 2+ NCDs report hue. Ye national estimate nahi hai, city sample hai. Source: https://www.helpageindia.org/news/weaad-2024-press-release/
- Polypharmacy (≥5 medicines) ka pooled prevalence older Indians me ek meta-analysis me 49% mila, lekin studies heterogeneous thi. Source: https://www.frontiersin.org/journals/pharmacology/articles/10.3389/fphar.2021.685518/full
- Ek 2025 urban multi-city study me 70.5% older adults ko 3+ comorbidities aur 33.7% ko polypharmacy mila. Source: https://www.nature.com/articles/s41598-024-84627-2

**Matlab:** Stickiness wala user single-disease wala nahi hai — inference hai ki use daily, multiple-time dawai + refill + BP/sugar jaisi chronic condition management chahiye hogi.

## 2) Buzurg ke paas smartphone hai ya nahi?

- NSS CMS:Telecom 2025 ke analysis ke anusar smartphone access 50–59 umr me 57.9%, 60–69 me 44.7% aur 70+ me 42% hai, jabki 18–49 me 88.6% hai; 60+ me sirf lagbhag 2/5 log internet khud use karne ki ability report karte hain. Source: https://www.ideasforindia.in/topics/governance/making-indias-digital-public-infrastructure-work-for-older-citizens
- HelpAge 2024 me 41% elders ke paas koi digital device, 39% ke paas smartphone access tha; sirf 1/5 comfortable user the, aur 80+ me koi device access 26% reh gaya. Source: https://www.helpageindia.org/news/weaad-2024-press-release/
- Gender/gaon gap bada hai: NSS 2025 me rural women 15+ me 51.6% ke paas personal mobile phone hi nahi tha; urban women me ownership 71.8% thi. Source: https://www.business-standard.com/india-news/digital-india-divide-nso-rural-women-mobile-phone-ownership-gap-125052901804_1.html
- Household me smartphone hona (85.5% households) personal ownership/ability prove nahi karta. Source: https://www.mospi.gov.in/sites/default/files/press_release/Final_press%20release_CMS_T.pdf

**Matlab:** Elder-only self-service app risky hai. Family/caregiver-operated setup zyada realistic hai — inference.

## 3) Door se manage karne wala adult child pattern

- Indian transnational families par ethnography (Kerala–Oman, 33 families) me door rehne wale adult children frequent calling ko trust aur care ka tareeka banate hain; in-person visits bhi important rehte hain, hybrid care optimal mana gaya. Source: https://www.tandfonline.com/doi/full/10.1080/13648470.2024.2378726
- Kerala migrant households ke 2025 qualitative study (20 older adults, 65+, child out-migration ke baad alone/spouse ke saath) me distance se anxiety, loneliness aur care gaps report hue. Source: https://www.mdpi.com/1660-4601/22/11/1745
- WHO ke anusar zyadatar older log abhi children ke saath rehte hain, lekin alone ya sirf spouse ke saath rehne ka proportion badh raha hai. Source: https://cdn.who.int/media/docs/default-source/searo/ageing-and-health/fact-sheets-2024/india---facts-and-figures---healthy-ageing.pdf
- India me “app se remote dawai adherence manage karna” par strong study/news evidence: **not verified**. Upar wale studies phone-calling/door-care pattern dikhate hain, medicine-app adherence prove nahi karte.

## 4) Metro vs Tier-2/small city vs gaon; language

- NSS 2025 household data me smartphone-owning households rural 82.1% aur urban 91.3%, internet-access households rural 83.3% aur urban 91.6% mile. Source: https://www.thehindu.com/opinion/op-ed/peering-into-indias-digital-divide/article69789013.ece
- IAMAI-Kantar 2024 me rural India total internet users ka 55% (488M) tha, lekin 630M non-internet users me 500M rural the. Source: https://www.iamai.in/sites/default/files/research/Kantar_%20IAMAI%20report_2024_.pdf
- Language: 2024 me 98% internet users ne Indic-language content access kiya; urban users me 57% Indic preference rahi. English-only assumption galat hogi. Source: https://www.iamai.in/sites/default/files/research/Kantar_%20IAMAI%20report_2024_.pdf
- Elderly-specific Tier-1 vs Tier-2 vs rural smartphone percentage aur elderly language preference ka clean national breakdown: **not verified**. HelpAge city sample Tier-I/II SEC B/C tak seemit hai. Source: https://www.helpageindia.org/news/weaad-2024-press-release/

## 5) Persona — inference clearly marked

### Primary: “Door wala beta/beti” — patient maa-baap (65–72), account holder child (32–45)

- Umr/rishta: Parents 65–72, ek ya dono ko diabetes+hypertension — Inference, base LASI/ICMR prevalence: https://iipsindia.ac.in/sites/default/files/LASI_India_Executive_Summary.pdf
- Sheher: Parents Tier-2/small city ya hometown me spouse-only/alone; child metro/abroad me kaam karta hai — Inference, door-care/isolation evidence: https://www.mdpi.com/1660-4601/22/11/1745
- Phone: Child ke paas own smartphone; parents family/shared Android ya father ke phone par dependent, maa ke paas personal smartphone hona guaranteed nahi — Inference, gender/age gap: https://www.business-standard.com/india-news/digital-india-divide-nso-rural-women-mobile-phone-ownership-gap-125052901804_1.html
- Language: Child English/Hinglish dashboard; parents ke liye regional-language voice/reminder (Hindi/Malayalam/Tamil/Telugu etc.) — Inference, Indic preference: https://www.iamai.in/sites/default/files/research/Kantar_%20IAMAI%20report_2024_.pdf
- Roz dawai: 4–6 medicines, 2–3 time slots, refill har mahine — Inference, polypharmacy pattern: https://www.frontiersin.org/journals/pharmacology/articles/10.3389/fphar.2021.685518/full
- Kyun chipkega: Child roz confirm kar sakega “dawai li ya nahi”, missed dose par call, doctor ko saaf list, refill miss nahi hoga — ye guilt/anxiety wala daily loop hai. Inference; door-care calling pattern: https://www.tandfonline.com/doi/full/10.1080/13648470.2024.2378726

### Secondary: “Ghar ki caregiver bahu/beti” — saath rehne wali joint-family caregiver (45–58)

- Umr/rishta: Caregiver 45–58, sas-sasur/parents 68–78 usi ghar me — Inference.
- Sheher: Tier-2/small city, joint family; metro me bhi possible — Inference.
- Phone: Ek family smartphone, caregiver hi app chalati hai; elders khud comfortable user nahi — Inference, sirf 1/5 elders comfortable: https://www.helpageindia.org/news/weaad-2024-press-release/
- Language: Hindi/regional, bade font, voice prompts, English labels kam — Inference, Indic use: https://www.iamai.in/sites/default/files/research/Kantar_%20IAMAI%20report_2024_.pdf
- Roz dawai: Do elders milakar 6–10 medicines, alag-alag time/tablets — Inference, multimorbidity/polypharmacy: https://www.nature.com/articles/s41598-024-84627-2
- Kyun chipkegi: App ghar ka “dawai register” banega — kaunsi goli kab, khatm kab hogi, doctor visit par list ready. Bina app ke confusion daily badhega — Inference.

## Open questions / not verified

1. Tier-2 elderly ka alag smartphone/ability % national source me nahi mila — **not verified**.
2. India me remote medicine-app use se adherence actually badhta hai ya nahi — **not verified**.
3. Elderly khud app chalaye ya family phone par caregiver mode first hona chahiye — data caregiver mode support karta hai, lekin willingness-to-pay **not verified** hai.

**Ek line me target:** Sabse pakka stuck user buzurg khud nahi, uska door ya paas wala adult caregiver hai jo roz maa-baap ki 4+ dawaiyan confirm, track aur refill manage karta hai.
