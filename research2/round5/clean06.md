# Round5 Agent 06 (cleaned)

Sticky research shuru — medication adherence, reminder design, notification fatigue aur caregiver loop par published studies dhundh raha hoon, har claim ke saath source URL ke saath.
Pehle teen topics par strong RCT/meta-analysis mile hain; caregiver aur churn wale searches rate-limited hue — ek-ek karke dubara check kar raha hoon.
Caregiver RCT aur churn reviews mil gaye hain. India-specific family-loop evidence bhi ek baar check kar raha hoon — nahi mila to clearly “not verified” likhunga.
# MedExpert — Stickiness Research Report

## 1. Retention / roz app kholna

- **Study (meta-analysis, 9 RCTs, 1,159 log):** medication apps se self-reported adherence zyada mila (OR 2.12), lekin kaunsi specific technique kaam karti hai, meta-regression me significant association nahi mila. Matlab: “reminder app kaam karta hai” ≠ “streak/snooze proven hai”. Source: https://pmc.ncbi.nlm.nih.gov/articles/PMC7045248/
- **Study (prospective, 136 AF patients):** roz kam se kam ek baar app activate karne wala retention 1 mahine me 48%, 3 mahine me 36%, 6 mahine me 27% tha. Source: https://doi.org/10.2196/30807
- **Study (real-world data, 1,799 users):** 69% ek din se zyada use kiye; 60+ age me mean use 103.9 din, <21 age me 23.3 din; zyada dawai wale users roz zyada use karte the (3.71 vs 1.87 uses/day). Source: https://journals.plos.org/plosone/article?id=10.1371%2Fjournal.pone.0116980
- **Study (retrospective, 2,309 asthma/COPD):** jis din app khola, usi din controller medicine lene ke odds zyada the (asthma OR 2.08, COPD OR 1.61) — ye association hai, causation nahi. Source: https://www.nature.com/articles/s41598-021-03827-2
- **Study (observational, Perx app, 65+ users):** median retention 595.5 din, roz average 6 logins; streak tracking se engagement 26.5% users me dikha. Lekin ye selected, gamified app ka observational data hai — streak se adherence badha, ye proven nahi. Source: https://www.frontiersin.org/journals/digital-health/articles/10.3389/fdgth.2026.1716880/full
- Public DAU figures for medication reminder apps: **not verified** (published study me nahi mile).

## 2. Reminder design — kya adherence badhata hai?

- **Study (229 apps + 1,012 reviews, CHI 2014):** sirf 17% apps me snooze tha; users ne likha phone alarm better hai kyunki snooze milta hai, isliye app uninstall kiya. Kuch users ko “pill icon tab tak dikhe jab tak Taken confirm na ho” pasand aaya. Source: https://dl.acm.org/doi/10.1145/2556288.2557079
- **Study (qualitative interviews, n=22 older adults):** 91% log dawai routine window me lete the (jaise subah coffee ke saath), sirf 14% exact-time reminder use karte the; pehle hi dawai lene ke baad reminder aaye to notification fatigue hua. Source: https://doi.org/10.1145/3636534.3698116
- **Study (meta-analysis, 29 RCTs, 2,684 log):** interactive strategies, context-aware reminders aur data-sharing subgroups me zyada effect dikha, lekin heterogeneity bahut high thi — isliye kisi ek feature ko “best” kehna mushkil hai. Source: https://doi.org/10.1007/s10916-024-02135-2
- **Review (Mayo Clinic Proceedings: Digital Health):** zyada tar systems dawai li ho ya na li ho, reminder bhejte rehte hain; isse alert fatigue hota hai aur log alerts ignore/off kar dete hain. Manual “taken” recording lambi habit ke liye bojh ban sakta hai. Source: https://doi.org/10.1016/j.mcpdig.2023.11.008
- **Study (India, rural Maharashtra, n=60 elderly, 3 months):** repeated alarms se irritation, users ne “fewer alarms” manga; alarm tone kamzor/confusing thi, kuch phones me background killing se alarm malfunction hua; 40% ko family ki madad chahiye thi app use karne me. Source: https://pmc.ncbi.nlm.nih.gov/articles/PMC12348747/
- Snooze duration, repeat-nagging count, streak ka isolated RCT effect: **not verified** — koi feature-isolating RCT nahi mila.

## 3. Notification fatigue — saboot

- **Study (cohort, 428,242 adults, Kaiser Permanente):** saal me 20+ text messages paane walon me opt-out ke odds <2 messages walon ke muqable 3.58× zyada the. Source: https://pmc.ncbi.nlm.nih.gov/articles/PMC7998073/
- **Study (JIT intervention, n=54, 8 weeks):** repetitive/monotonous interventions se boredom aur habituation, galat time par alarm se irritation, aur phir alarms ignore karna — ye disengagement ke 4 main factors mile. Source: https://doi.org/10.1145/3596240
- Maharashtra study me bhi repeated alarms par irritation aur “fewer alarms” ki maang India-specific saboot hai. Source: https://pmc.ncbi.nlm.nih.gov/articles/PMC12348747/

## 4. Caregiver loop (door beta/beti) — stickiness banata hai?

- **Study (RCT, 179 statin users, 6 months):** automated alert arm me adherence 52.9% vs control 36.0% (+17.0%, significant); partner (caregiver) alone 43.2% (+7.2%, **not significant**, p=0.25); partner+alert 54.5%, lekin treatment arms ke beech significant difference nahi mila. Matlab: missed-dose alert kaam karta dikha, caregiver loop ka extra fayda is RCT me proven nahi. Source: https://pmc.ncbi.nlm.nih.gov/articles/PMC6109000/
- **Study (quasi-experimental, diabetes, n=98):** support person involve karne walon me adherence zyada sudhra, khaas kar distressed patients me — lekin log khud support person choose karte the (self-selection), isliye weak evidence hai. Source: https://doi.org/10.1007/s11606-014-3101-9
- **Study (RCT, China rural, n=82):** family-involved smart system se MMAS-8 aur family support scores 8 aur 24 hafte me behtar mile, lekin system multicomponent tha — sirf caregiver notification ka hissa alag nahi kiya ja sakta. Source: https://pmc.ncbi.nlm.nih.gov/articles/PMC9666174/
- India me door caregiver loop se retention/DAU badha — **not verified** (koi published data nahi mila).

## 5. Health apps me churn ki aam wajahen

- **Study (scoping review, 18 studies, 525,824 participants):** median 70% users 100 din ke andar app chhod dete the; wajahen 6 categories me thi — technical issues, privacy, poor user experience, content/features, time/financial cost, evolving needs. Source: https://www.jmir.org/2024/1/e56897/
- **Study (US national survey, 1,604 phone users):** 45.7% ne health app band kar diya tha; wajahen — data entry bojh (44.5%), interest khatm (40.5%), hidden costs (36.1%), confusing app (32.8%). Source: https://mhealth.jmir.org/2015/4/e101
- **Study (meta-analysis, chronic disease apps):** pooled dropout 43% (95% CI 29–57), studies me bahut zyada variation thi. Source: https://pmc.ncbi.nlm.nih.gov/articles/PMC7556375/

## MedExpert ke 5 stickiness rules

1. **Taken/Snooze notification par hi, app kholna mandatory nahi** — 1-tap “liya” aur snooze option do; sirf 17% apps me snooze tha aur users is wajah se uninstall karte the. Source: https://dl.acm.org/doi/10.1145/2556288.2557079
2. **Exact time nahi, routine window do** (e.g. “subah nashta ke baad”) + zyada se zyada ek repeat nag — 91% elderly routine-based lete hain, exact-time reminders fatigue karte hain. Source: https://doi.org/10.1145/3636534.3698116
3. **“Taken” ke baad pura silence** us dose ke liye — dawai lene ke baad bhi reminder bhejne se fatigue hota hai. Source: https://doi.org/10.1016/j.mcpdig.2023.11.008
4. **Caregiver alert har miss par nahi, pattern par** (jaise pichle 3 din me 2 miss) — RCT me yehi threshold wala automated alert effective tha, partner alone nahi. Source: https://pmc.ncbi.nlm.nih.gov/articles/PMC6109000/
5. **Pehle 100 din critical hain — data entry bojh rakho zero ke paas** — 70% users pehle hi 100 din me chhod dete hain, aur data-entry burden churn ki #1 wajah hai. Source: https://www.jmir.org/2024/1/e56897/ aur https://mhealth.jmir.org/2015/4/e101

## Open questions

- India me door-caregiver (beta/beti) loop ka retention par asar: **not verified**
- Snooze kitne minute, repeat nag kitni baar optimal hai: **not verified**
- Streak/gamification ka causal adherence effect: **not verified** (sirf engagement observational data hai)
- WhatsApp caregiver alert vs in-app notification ka opt-out rate India me: **not verified**

Note: Is report me koi blog use nahi kiya gaya — saare sources studies/reviews/meta-analysis hain, jaise upar label kiya hai.
