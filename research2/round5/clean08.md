# Round5 Agent 08 (cleaned)

Research report bana raha hoon — CDSCO MDSW 2026 aur Telemedicine §5.4 primary PDFs dhoondh kar features map karunga.
CDSCO PDF aur Telemedicine §5.4 mil gaya — ab wellness exclusion aur intended-use labelling ki exact lines verify kar raha hoon.
# MedExpert — Kanoon ka Decision-Tree (Research Report)

**Disclaimer: Ye legal advice nahi hai, sirf primary-source research hai. Har feature ka exact class CDSCO (CLA) se confirm hoga.**

## 1. CDSCO MDSW Guidance 2026 ka decision-tree

**Step 1 — Kya ye medical device software hai?** Guidance §4.9: software medical device hai agar manufacturer use specially is maksad se banaye — *diagnosis, prevention, monitoring, treatment ya alleviation of disease/disorder; injury/disability ki diagnosis/monitoring/treatment; anatomy/physiology ki investigation/support; life support* aadi. §4.10: "medical purposes" = yahi §4.9 wale purposes, aur mitigation/prediction/alleviation bhi medical purpose mana gaya hai. (§2 Scope, §4.9–4.10) [CDSCO PDF](https://cdsco.gov.in/opencms/export/sites/CDSCO_WEB/Pdf-documents/Guidance-document-on-Medical-Device-Software-under-MDR-2017.pdf)

**Step 2 — Agar medical purpose nahi, to MDR-2017 se bahar (§5.2 illustrations):** sirf data transfer/storage/archive/convert/communication/simple search; HIS/CIS jo sirf patient data manage/store/transfer kare; communication systems jo prescription/records transfer karein. **General wellness** bhi bahar hai — lekin note (i): wellness claim me *disease/disorder/pathological condition ka reference nahi* ho sakta; note (ii): jo software screening, diagnosis, monitoring, alerting ya management of disease ke liye physiologic values measure/report kare, wo wellness *nahi* mana jayega. [CDSCO PDF](https://cdsco.gov.in/opencms/export/sites/CDSCO_WEB/Pdf-documents/Guidance-document-on-Medical-Device-Software-under-MDR-2017.pdf)

**Step 3 — Agar MDSW hai, to class = significance × situation (§7.1).** Teen significance diya gaya hai:

- **Treat/Diagnose:** information turant/near-term action ke liye — treat/prevent/mitigate (therapy se jodkar) ya diagnose/screen/detect.
- **Drive clinical management:** treatment/diagnosis me aid, triage/early signs, next diagnostics/treatment ki guidance — isme shaamil hai *"enhanced support to safe and effective use of medicinal products."*
- **Inform clinical management:** koi immediate action trigger nahi; sirf treatment/diagnosis/prevention options ki jankari, ya clinical information aggregate karna (disease, drugs, devices, population aadi ka data ekatha karna).

Table 1 (§7): Class A = low risk, B = low-moderate, C = moderate-high, D = high risk. [CDSCO PDF](https://cdsco.gov.in/opencms/export/sites/CDSCO_WEB/Pdf-documents/Guidance-document-on-Medical-Device-Software-under-MDR-2017.pdf)

**Table 2 — Standalone MDSW risk classification (§7.1, exact):**

| Situation \ Significance | Treat/Diagnose | Drive | Inform |
|---|---|---|---|
| Critical | D | C | B |
| Serious | C | B | A |
| Non-serious | B | A | A |

Note: non-clinical users ke liye, bina specialized professional support ke, "serious" situation "critical" mani ja sakti hai — matlab ek row upar. Agar ek se zyada rule lage, strictest (higher) class lagega. Risk class CDSCO (CLA) review karke confirm karega; dynamic classified-device list CDSCO MD-online portal par hai. [CDSCO PDF](https://cdsco.gov.in/opencms/export/sites/CDSCO_WEB/Pdf-documents/Guidance-document-on-Medical-Device-Software-under-MDR-2017.pdf)

## 2. Telemedicine Guidelines §5.4 — exact text

"**Technology platforms based on Artificial Intelligence/Machine Learning are not allowed to counsel the patients or prescribe any medicines to a patient. Only a RMP is entitled to counsel or prescribe and has to directly communicate with the patient in this regard. While new technologies such as Artificial Intelligence, Internet of Things, advanced data science-based decision support systems etc. could assist and support a RMP on patient evaluation, diagnosis or management, the final prescription or counseling has to be directly delivered by the RMP.**" — §5.4 [MoHFW PDF](https://esanjeevani.mohfw.gov.in/assets/guidelines/Telemedicine_Practice_Guidelines.pdf)

Scope-sim (guess/analysis): §5 ka preamble kehta hai ye section un platforms par hai jo RMP network ke through patient–doctor consult enable karte hain. MedExpert agar sirf family manager hai (koi RMP consult nahi), to §5.4 ka direct telemedicine-platform applicability *not verified* hai — lekin "symptom par jawab = counseling/prescription" wali positioning is hadd ko trigger karegi. [MoHFW PDF](https://esanjeevani.mohfw.gov.in/assets/guidelines/Telemedicine_Practice_Guidelines.pdf)

## 3. Feature-wise zone guess (sab GUESS hain, exact class not verified)

| Feature | Zone guess | Kyun / seema |
|---|---|---|
| **Expiry alert** (user-entered expiry par reminder) | Not-MDSW ya Class A se neeche — **guess** | Sirf user data par reminder = storage-ish (§5.2). Lekin "galat/expired dawa se bachaega" jaisi claim medical purpose (prevention) ka daava ban sakti hai (§4.9(i)). Consumer medicine-expiry ka verbatim listing guidance me nahi mila — **not verified, CDSCO se confirm hoga**. [CDSCO](https://cdsco.gov.in/opencms/export/sites/CDSCO_WEB/Pdf-documents/Guidance-document-on-Medical-Device-Software-under-MDR-2017.pdf) |
| **User-set dose-time reminder** | Pure timer = Not-MDSW/A **guess**; disease-adherence management ki claim = Inform/Drive → A–B **guess** | App dose decide nahi karta, sirf user/doctor-set time par yaad dilata hai. Lekin Drive me *"safe and effective use of medicinal products"* support shaamil hai (§7.1) — positioning par zone badlega. [CDSCO](https://cdsco.gov.in/opencms/export/sites/CDSCO_WEB/Pdf-documents/Guidance-document-on-Medical-Device-Software-under-MDR-2017.pdf) |
| **"Took one" stock update** | Not-MDSW — **guess** | Sirf inventory ghatana = storage (§5.2). Agar app bole "missed dose lo / double lo" to Drive/Treat zone me jayega. [CDSCO](https://cdsco.gov.in/opencms/export/sites/CDSCO_WEB/Pdf-documents/Guidance-document-on-Medical-Device-Software-under-MDR-2017.pdf) |
| **Parcha/report summary** | Copy/OCR/store = Not-MDSW (§5.2 HIS/communication transfer) **guess**; meaning interpret karna = Inform (A non-serious/serious, B critical) **guess**; abnormal highlight karke next test/treatment sujhaya = Drive **guess** | HIS/CIS note: additional medical function (aid in diagnosis, clinical decision ke liye quantification) aate hi device ban sakta hai. [CDSCO](https://cdsco.gov.in/opencms/export/sites/CDSCO_WEB/Pdf-documents/Guidance-document-on-Medical-Device-Software-under-MDR-2017.pdf) |
| **Allergy yaad-dilana (user-likhit)** | Sirf user text display = Not-MDSW/A **guess**; active alert "ye mat lena" = Drive → B–C **guess** | Guidance intended-use me "contraindications" alag element hai (§6(f)). Serious allergy anaphylaxis-type situation ho to non-clinical-user note se critical row lag sakta hai. [CDSCO](https://cdsco.gov.in/opencms/export/sites/CDSCO_WEB/Pdf-documents/Guidance-document-on-Medical-Device-Software-under-MDR-2017.pdf) |
| **Interaction information** | General info aggregate karna = Inform → A (non-serious/serious) ya B (critical) **guess**; patient-specific "ye combo avoid karo / dose badlo" = Drive → A–C **guess** | Inform ki paribhasha me hi *"aggregating relevant information (…drugs…)"* hai (§7.1(iii)). Personalized rok/tok Drive ki taraf jayega. [CDSCO](https://cdsco.gov.in/opencms/export/sites/CDSCO_WEB/Pdf-documents/Guidance-document-on-Medical-Device-Software-under-MDR-2017.pdf) |
| **Symptom sawal par "ghar par kya hai" jawab** | Sirf inventory dikhana = Not-MDSW/Inform **guess**; "apke paas X hai, ye lo" = Treat/Diagnose → B–D **guess** + §5.4 red flag | Symptom context me triage = Drive ki paribhasha me hai; treatment recommendation = Treat column. Agar jawab counseling/prescription ki tarah pahunche to §5.4 kehta hai final counseling/prescription sirf RMP directly de. [CDSCO](https://cdsco.gov.in/opencms/export/sites/CDSCO_WEB/Pdf-documents/Guidance-document-on-Medical-Device-Software-under-MDR-2017.pdf) · [MoHFW](https://esanjeevani.mohfw.gov.in/assets/guidelines/Telemedicine_Practice_Guidelines.pdf) |

## 4. Kaunsi wording intended-use badal deti hai

§4.7: **"Intended use"** = woh use jo manufacturer labelling, instructions/e-IFU ya promotional material me bataye. §7: risk class fundamentally intended use par hai, jo labelling, IFU manuals, **websites, promotional material** sab me reflect hota hai. §6(I) labelling me product brochure aur promotional material shaamil hai, aur app-store screenshot par regulatory jaankari dikhane ki baat bhi hai. Matlab Play Store description, screenshots, landing page — sab intended-use evidence hain. [CDSCO](https://cdsco.gov.in/opencms/export/sites/CDSCO_WEB/Pdf-documents/Guidance-document-on-Medical-Device-Software-under-MDR-2017.pdf)

**Zone badalne wali wording (guidance-se):**
- Bimariyon ke naam lekar daava ("BP/糖尿病/shugar manage karega") — wellness note (i) todta hai, §5.2 se bahar (§5.2) [CDSCO](https://cdsco.gov.in/opencms/export/sites/CDSCO_WEB/Pdf-documents/Guidance-document-on-Medical-Device-Software-under-MDR-2017.pdf)
- "diagnose karega / sahi dawa batayega / doctor ki salah dega / prescription suggest karega" — §6(g)(ii) outputs me diagnosis, prescription, recommended treatment MDSW ke clinical output mane gaye hain; §5.4 se bhi takrayega [CDSCO](https://cdsco.gov.in/opencms/export/sites/CDSCO_WEB/Pdf-documents/Guidance-document-on-Medical-Device-Software-under-MDR-2017.pdf) · [MoHFW](https://esanjeevani.mohfw.gov.in/assets/guidelines/Telemedicine_Practice_Guidelines.pdf)
- "expired dawa rokega / interaction se bachaega / sahi dose yaad dilayega" — prevention/safe-use ka daava, medical purpose ki taraf (§4.9, §7.1 Drive) [CDSCO](https://cdsco.gov.in/opencms/export/sites/CDSCO_WEB/Pdf-documents/Guidance-document-on-Medical-Device-Software-under-MDR-2017.pdf)

**Safer framing (sirf wording, class ki guarantee nahi):** "aapke likhe record ki yaad-dilana", "ghar ke stock ki list", "doctor ke parcha ki copy/OCR" — ye storage/transfer wali bhasha §5.2 ke kareeb hai. Analysis note: sirf "wellness only" likhne se function nahi badlega, kyunki §5.2(ii) function dekhkar wellness mana karta hai — ye mera *inference* hai, guidance-verbatim nahi.

## 5. Open questions (CDSCO/CLA se confirm hoga)

1. Expiry alert, user-set reminder, "took one" — kya ye teeno Not-MDSW mane jayenge, ya koi Class A listing hai CDSCO ki dynamic list me? **Not verified.**
2. Parcha AI-summary ki seema kahan tak "store/transfer" hai aur kahan se "Inform"? **Not verified.**
3. Interaction/allergy active alerts ke liye exact class (B ya C)? **Not verified — CDSCO se confirm hoga.**
4. Family (non-clinical) users par "serious → critical" escalation har feature par lagega? **Not verified.**
5. Bina RMP-network ke MedExpert par Telemedicine §5.4 kitna lagu hota hai? **Not verified.**

**Sources:**
- CDSCO Guidance MDSW (CDSCO/MD/GD/MDSW/01/2026): https://cdsco.gov.in/opencms/export/sites/CDSCO_WEB/Pdf-documents/Guidance-document-on-Medical-Device-Software-under-MDR-2017.pdf
- Telemedicine Practice Guidelines (MoHFW, 25 Mar 2020): https://esanjeevani.mohfw.gov.in/assets/guidelines/Telemedicine_Practice_Guidelines.pdf
