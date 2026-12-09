# Round5 Agent 03 (cleaned)

Deep data search kar raha hun — har point ke liye NSS/IAMAI/HelpAge aur generic/WhatsApp studies ke exact numbers + sources la raha hun.
Pehle batch me NSS 2025, IAMAI 2023 aur HelpAge 2025 ke numbers mile. Ab generic/Jan Aushadhi, language preference aur WhatsApp usage ke exact survey data dhund raha hun.
LocalCircles 2026 survey me pharmacist/prescription numbers mile, generic me branded vs trade ka farq saaf hua. Ab NSS 2025 press release aur IAMAI shared-device wala hissa verify kar raha hun — kahin misread na ho.
# MedExpert — Indian User Behaviour Report

**Note:** Har number ke saath study, saal aur denominator diya hai. Household access, personal ownership, internet use aur smartphone ownership alag-alag cheezein hain; inko milaya nahi gaya hai.

## 1. Smartphone/mobile access: umr, gender, gaon-sheher

- **NSS CMS Telecom 2025 (Jan–Mar 2025):** 85.5% households ke paas kam se kam ek smartphone tha — rural 82.1%*, urban 91.3%* (*published categories jodkar calculated). Ye household measure hai, vyakti ka apna phone nahi. Source: [NSS Report 593, MoSPI 2025](https://www.mospi.gov.in/sites/default/files/publication_reports/CMST_report_m.pdf)
- **Personal mobile ownership, 15+ varsh (koi bhi mobile, smartphone ho ya feature phone):** kul 70.2%; purush 83.9%, mahila 56.2%. Mahilaon me rural 48.4%, urban 71.8%; purushon me rural 80.7%, urban 90.0%. Source: [NSS 2025](https://www.mospi.gov.in/sites/default/files/publication_reports/CMST_report_m.pdf)
- **Mobile owners me smartphone hona:** 15+ mobile owners ka 81.9% smartphone rakhta hai (rural 77.9%, urban 88.0%). Denominator sirf mobile owners hain, poori jansankhya nahi. Source: [NSS 2025](https://www.mospi.gov.in/sites/default/files/publication_reports/CMST_report_m.pdf)
- **IAMAI-Kantar ICUBE 2023:** 821 million active internet users; rural 442 million, urban 378 million. Internet users me male:female ratio 54:46 (2015 me 71:29 tha). Source: [Internet in India 2023, IAMAI-Kantar](https://www.iamai.in/sites/default/files/research/INTERNET%20IN%20INDIA%202023.pdf)
- **Buzurg (60+):** HelpAge India 2025 (10 metro/non-metro cities, senior respondents) — 71% basic mobile use karte hain, sirf 41% smartphone; 66% technology ko confusing mante hain. Source: [HelpAge Intergenerational Report 2025](https://www.helpageindia.org/wp-content/uploads/2025/06/The-India-Intergenerational-Bonds-INBO-HelpAge-India-Report-2025.pdf)
  Alag study: HelpAge 2024 — 39% elders ko smartphone access; purush 47%, 60–69 varsh 43%; sirf 8% health ke liye digital use. Source: [HelpAge 2024 summary, The Hindu](https://www.thehindu.com/sci-tech/health/elders-are-ailing-alone-and-without-the-means-to-support-themselves-finds-helpage-india-study/article68308346.ece)

**MedExpert asar:** Ek hi account/phone assume mat karo. Household me phone hona = har member ka personal access nahi. Buzurg ke liye bada text, kam steps, call/voice-centric aur family-assisted flow rakho. Rural mahila user ke liye personal ownership sabse kam hai — shared-device design zaroori.

## 2. Family phone sharing

- **IAMAI-Kantar ICUBE 2023:** Kisi aur ke mobile se internet use karne wale users 2021 me 8% se badhkar 2023 me **18%** ho gaye. Shared-device users ki profile rural, female aur 35+ ki taraf jhuki hai. Source: [Internet in India 2023](https://www.iamai.in/sites/default/files/research/INTERNET%20IN%20INDIA%202023.pdf)
- **NSS 2025 definition:** Ek shared phone ki ownership "majority time use" se tay hoti hai; joint ownership count nahi hoti. Matlab officially "uska phone" ka matlab aksar sabse zyada use karne wala vyakti. Source: [NSS 2025](https://www.mospi.gov.in/sites/default/files/publication_reports/CMST_report_m.pdf)
- **Buzurgon ke digital guide:** HelpAge 2025 — children 54% aur grandchildren 52% elders ke digital learning/guide sources hain. Source: [HelpAge 2025](https://www.helpageindia.org/wp-content/uploads/2025/06/The-India-Intergenerational-Bonds-INBO-HelpAge-India-Report-2025.pdf)

**MedExpert asar:** Multi-profile family account rakho: ek phone par buzurg + caregiver profile, bina naye login ki pareshaani ke switch. Reminder buzurg ko jaaye, lekin photo/upload aur setup beta/beti ke phone se bhi ho sake. Privacy ke liye profile PIN option rakho, par default flow simple rakho.

## 3. WhatsApp par parcha/report/dawai ki photo

- **National representative % verified nahi mila — not verified.** Koi bhi credible national survey nahi mila jo bataye ki kitne % Indians doctor/chemist ko WhatsApp par parcha, report ya dawai ki photo bhejte hain.
- **Qualitative evidence hai:** Western India ke apex institute study (BMC Health Services Research, 2023) me doctors ne bataya ki ve patients se reports/photos WhatsApp par mangte hain, kyunki "most patients are comfortable with WhatsApp only." Source: [BMC 2023](https://link.springer.com/article/10.1186/s12913-022-09013-y)
- **Proxy survey:** LocalCircles nationwide survey (Sep 2026, 106,000+ responses, 327 districts; self-selected citizen survey, statistically representative sample nahi) — 24% log primarily phone/WhatsApp se local chemist ko order karke home delivery lete hain, 62% khud jaate hain ya kisi ko bhejte hain, 14% ePharmacy app use karte hain. Source: [India Today summary 2026](https://www.indiatoday.in/health/story/cctv-at-medical-stores-64-consumers-say-chemists-rarely-ask-for-doctors-prescription-2996732-2026-09-17)

**MedExpert asar:** Photo kheecho → auto dawai pehchan (OCR) wala import flow rakho, aur WhatsApp share/export bhi do. Lekin product/marketing me koi khaas % daava mat karo — woh data verified nahi hai. App install bina web/WhatsApp link par report dekhne ka option socho.

## 4. Pharmacist vs doctor — dawai lene ka asal tareeka

- **LocalCircles Sep 2026:** 86% log primarily local chemist se dawai lete hain (62% visit/bhejkar + 24% phone/WhatsApp delivery). Sirf 15% ne kaha chemist mostly/always prescription mangta hai; 64% ne kaha never/rarely manga. Sirf 31% ko qualified pharmacist ki madad mostly/always mili. Source: [India Today 2026](https://www.indiatoday.in/health/story/cctv-at-medical-stores-64-consumers-say-chemists-rarely-ask-for-doctors-prescription-2996732-2026-09-17)
- **UP community study 2024 (440 adults):** 64.4% respondents ne pharmacist ki recommendation par self-medication ki. Source: [SAGE Open Medicine 2024](https://journals.sagepub.com/doi/10.1177/20503121241240507)
- **Delhi qualitative study 2021 (72 consumers):** 88% ya to pharmacist ki salaah ya purane prescription se OTC dawai kharidte hain; subset me 54% pharmacist advice, 46% old-prescription based. Source: [Pharmacy Practice 2021](http://scielo.isciii.es/scielo.php?pid=S1885-642X2021000100013&script=sci_arttext)

**MedExpert asar:** User ka pehla "doctor" aksar chemist hoga. Isi liye MedExpert ko sirf prescription tracker mat banao — dawai ki strip photo, purana parcha aur "chemist ne di" wali entry bhi first-class banao. Safety warning rakho: pharmacist ki salaah par li gayi dawai ko doctor-verified se label alag rakho.

## 5. Brand vs generic (salt) dawai

- India me "generic" ke teen hisse alag rakho: branded generics, trade generics, aur unbranded (Jan Aushadhi). Inke shares value/volume dono me badalte hain.
- **Kotak analysis (Business Standard, Dec 2023):** Jan Aushadhi ka share total domestic volume ka 4–4.5%; Jan Aushadhi + trade generics milakar 20–22% volume. Trade generics branded generics se 50–60% sasti hoti hain. Source: [Business Standard 2023](https://www.business-standard.com/industry/news/trade-generics-growth-to-dent-value-expansion-of-domestic-drug-market-123122500460_1.html)
- **Glenmark Annual Report 2023-24 (PTI, Sep 2024):** Branded generics agle decade me bhi value ka 65–70% rehne ka anumaan; trade generics + Jan Aushadhi 10 saal me volume ka ~30% tak ja sakte hain (projection, current share nahi). Source: [Business Standard 2024](https://www.business-standard.com/industry/news/domestic-formulations-biz-expected-to-grow-9-10-over-next-decade-glenmark-124090800141_1.html)
- **User perception:** LocalCircles Aug 2023 survey (43,000+ responses) — sirf 7% log ok hain ki doctor sirf salt/generic naam likhe; 60% chahte hain brand naam + salt dono likhe jayein. Source: [LocalCircles 2023](https://www.localcircles.com/a/press/page/medical-corruption-survey)

**MedExpert asar:** Dawai card par **brand naam bada + salt chhota** dono dikhao; sirf salt dikhane se user confuse hoga. "Sasti dawai dhundho" feature me salt-based nayi dawai suggest karne se pehle clear warning do ki chemist/doctor se confirm karein. Jan Aushadhi pricing dikhana useful hai, par substitution auto mat karo.

## 6. Hindi/Indic language preference

- **IAMAI-Kantar ICUBE 2023 (Urban India):** 57% internet users Indic language prefer karte hain, 43% English. Hindi akeli 24% urban users me dikhi. Source: [Internet in India 2023](https://www.iamai.in/sites/default/files/research/INTERNET%20IN%20INDIA%202023.pdf)
- **IAMAI-Kantar 2024 update:** 2024 me 870 million users (98% internet users) ne Indic language me internet access kiya — ye "kabhi access kiya" hai, preference nahi. Urban preference phir 57% Indic batayi gayi. Source: [Internet in India 2024](https://www.iamai.in/sites/default/files/research/Kantar_%20IAMAI%20report_2024_.pdf)

**MedExpert asar:** English-only app mat banao. Hindi (Devanagari) default rakho, English toggle do; dawai ke naam/salt English me rakho, nirdesh ("subah-shaam khane ke baad") apni bhasha me do. Voice input rakhna bhi logical hai — padhne/likhne me kamzor user bolkar dawai dhoondh sake.

## Open questions (not verified)

1. WhatsApp par prescription/report photo bhejne wale Indians ka national % — verified survey nahi mila.
2. Rural buzurgon (60+) me apne smartphone ka % — HelpAge data sheher-based hai, rural national number alag se verified nahi mila.
3. Salt-based generic substitution ko asal kharid me kitne log maan lete hain — market volume data hai, vyakti-level acceptance ka solid survey nahi mila.
