# 06 — Deep Verification (Round 2): Jo pehle "not verified" tha, use dobara pakke sources se check kiya
Date: 2026-12-09 · Tareeka: mattpocock `research` skill (892K installs, audits: Gen Safe / Socket 0 / Snyk Low ✅) padhi — primary sources par jao, har claim wapas usi source tak follow karo.
Note: Ek background research agent dobara try kiya gaya tha — wahi free-usage-limit error aaya. Isliye ye verification Orchestrator ne khud primary sources se kiya hai. Koi gadbad na ho isliye har purane "not verified" ko ya to source se pakka kiya hai, ya ab bhi saaf "not verified" rakha hai.

## 1. OTC (bina-parcha dawai) India mein — AB PAKKA HUA ✅ (pehle not verified tha)
- Peer-reviewed review (J Postgrad Med 2020, KEM Mumbai ke authors): **"The term does not have a legal definition in India. Technically, drugs are OTC unless they are specifically stated as prescription only drugs."** Aur: **"There is no separate category allotted for OTC medicines in India"** — jo dawai prescription schedule (H/H1/X) mein nahi, wo aam taur par bina parcha bikti hai. Source (full paper khud padha): https://pmc.ncbi.nlm.nih.gov/articles/PMC6970327
- **Schedule K** mein kuch ghar baithe kaam ki dawaiyan (paracetamol, liquid paraffin, eucalyptus oil, tincture iodine, kuch cough/cold preparations) "household remedies" ke roop mein hain — ye potential OTC maani jati hain. Source wahi: https://pmc.ncbi.nlm.nih.gov/articles/PMC6970327
- Review ki search 2019 ki hai, isliye **2024–2026 ke badlav (jaise cough syrups par naye niyam ki news) build time par lawyer se dobara check** hoga. Is research mein aisi recent news search snippets mein mili (Tribune, Medical Dialogues) lekin official notification khud padhe bina pakka claim nahi kar raha — **recent badlav: not verified (lawyer check baaki).**
- **MedExpert ke liye matlab:** App "OTC hai, le lo" wali koi official list dekh kar nahi bol sakta, kyunki aisi list hi kanoon mein alag category ke roop mein nahi hai. V1 mein sirf apne ghar ke record par raho.

## 2. Schedule X — AB PAKKA HUA ✅ (pehle not verified tha)
- Schedule X ki dawaiyan **bina valid prescription ke over-the-counter nahi mil sakti**. List Drugs and Cosmetics Rules 1945 ke appendix mein hai. Secondary source: https://en.wikipedia.org/wiki/Schedule_X
- Sarkari list (Tamil Nadu Drugs Control): methylphenobarbital, cyclobarbital, pentobarbital, dexamphetamine, phencyclidine, ethclorvynol, phenometrazine, glutethimide, meprobamate, secobarbital, methamphetamine aadi naam listed hain. Source: https://drugscontrol.tn.gov.in/pages/application_forms/schedule_X.pdf
- Sale par **alag record/register** rakhna padta hai (name/address aadi). Source (CDSCO official Rules PDF): https://cdsco.gov.in/opencms/resources/UploadCDSCOWeb/2022/drug_rules/Drugs%20Rules,%201945%20(1).pdf
- **MedExpert:** Schedule X dawaiyon ko app sirf "parcha wali — doctor se poochho" tak rakhe. Poori list ka final version lawyer/pharmacist se confirm hoga.

## 3. DPDP Rules 2025 — AB PAKKA HUA ✅ (pehle "status not verified" tha)
- **DPDP Rules, 2025 ko 14 November 2025 ko notify kiya gaya**, 18-month rollout ke saath. Source (PIB, Govt of India): https://pib.gov.in/PressReleasePage.aspx?PRID=2190655 aur PIB PDF: https://static.pib.gov.in/WriteReadData/specificdocs/documents/2025/nov/doc20251117695301.pdf
- MeitY ki official document page par DPDP Rules 2025 listed hai: https://www.meity.gov.in/documents/act-and-policies/digital-personal-data-protection-rules-2025-gDOxUjMtQWa
- **Bacche (child) ke data par:** parent/guardian ki **verifiable consent** chahiye (PIB release mein saaf likha). Source wahi PIB link upar.
- **MedExpert ke liye:** Bacche ka profile parent hi banaye + consent record rakhe; rules ka rollout timeline Phase 2 compliance plan mein date-wise dalega.

## 4. openFDA licence — AB PAKKA HUA, pehle wali galti sudhaari ✅
- **Pehle file 03 mein maine openFDA licence "not verified" likha tha — wo ab sudhar gaya hai.** openFDA ki official licensing page (khud fetch karke padhi) kehti hai: data **public domain / CC0 1.0** hai, aap copy/modify/distribute **commercial kaam ke liye bhi bina ijazat** kar sakte ho. Kuch hisso par alag shartein (jaise GMDN trademark) ho sakti hain — wo page par listed hain. Source: https://open.fda.gov/license
- Lekin dhyaan: openFDA data **US FDA** ka hai (India ki dawaiyan nahi), aur khud openFDA kehta hai sab data clinical/production use ke liye validate nahi hua. Source: https://open.fda.gov/api
- RxNorm (US) ke liye pehle wala nateeja sahi nikla: full download ke liye **free UMLS licence sign-up** chahiye, kuch proprietary hisso ke liye extra licence. Sources: https://nlm.nih.gov/research/umls/rxnorm/docs/termsofservice.html , https://nlm.nih.gov/research/umls/rxnorm/faq.html

## 5. Indian sarkari dawai lists — kya mila, licence ab bhi not verified ⚠️
- **Jan Aushadhi (PMBI):** Official Product & MRP List page hai jahan search karke list PDF export hoti hai. Source: https://www.pmbi.co.in/ProductList.aspx — **is list ko commercial app mein uthane ka licence: not verified** (PMBI ne aisi ijazat is research mein nahi mili).
- **CDSCO approved new drugs:** Saal-dar-saal approved nayi dawaiyon ki official PDF lists hain (naam, indication, approval date). Source page: https://cdsco.gov.in/opencms/en/Approval_new/Approved-New-Drugs — ye sirf "approve hui ya nahi" check ke kaam ki hai, poora consumer database nahi. **Reuse licence: not verified.**
- **Tata 1mg:** Official page kehta hai medicine information dekho, dawai lo, lab test book karo, doctor consult karo; jaankari "experts dwara likhi/verified" batayi gayi hai. Sources: https://1mg.com/download , https://1mg.com/aboutUs — **Inki jaankari ko MedExpert mein reuse karne ka licence: not verified.** (Terms page generic substitution par doctor ki ijazat ki baat karta hai: https://1mg.com/Tnc)
- **Conclusion wahi hai:** V1 user ke apne confirmed data par; bahar ka data sirf licence pakka hone ke baad.

## 6. Gemini accuracy — dobara dhoondha, ab bhi koi pakka number nahi mila ⚠️ (imaandari se)
- Is round mein bhi **Indian medicine strip / parcha / report reading par Gemini ki published accuracy % nahi mili.**
- Jo mila wo ye hai (dhyaan se padho, mix mat karo):
  - Kuch blogs/third-party medico (Med-Gemini) ke **medical exam QA (MedQA)** scores milte hain — ye **parcha padhna nahi** hai, wo alag test hai. Usko strip-reading accuracy mat samajhna.
  - Reddit/parcha-OCR threads mein log printed parcha par bhi traditional OCR ki kamzori batate hain — ye anecdote hai, data nahi. Source example: https://www.reddit.com/r/LocalLLaMA/comments/1pxhxc7/prescription_ocr/
- **Isliye purana nateeja barkarar hai:** Apni 50–100 asli Indian strips/reports se test-list banakar accuracy naapna padega. Koi number pehle se maan kar chaloge to gadbad hogi.

## 7. Gemini pricing — AB OFFICIAL NUMBERS MILE ✅ (pehle sirf page ka link tha)
Official pricing page (khud fetch kiya): https://ai.google.dev/gemini-api/docs/pricing
- **Free tier:** Content products improve karne mein use ho sakta hai (page par "Used to improve: Yes").
- **Paid tier:** Content products improve mein use **nahi hota** ("No"). → Health data ke liye **paid tier hi sahi** — ye pehle wali sifarish official page se pakki ho gayi.
- **Rate examples (paid, per 1M tokens):** Gemini 3.5 Flash-Lite $0.30 input / $2.50 output; Gemini 3.6 Flash $0.75 / $3.75 (31 Dec 2026 tak, phir $1.50 / $7.50 ho jayega page ke hisaab se).
- **Per-user ₹ cost ab bhi pakka nahi** kyunki ye is par depend karega tum kitni photo/report/AI-jawab chalao ge — Phase 2 mein "ek user = itni scans" maan kar estimate banega, saaf "estimate" likh kar. Number banakar nahi likha hai yahan.

## 8. Competitors — Reddit wali asli awaaz (naya, Round 1 mein nahi tha)
- **Medisafe paywall par gussa:** Users ne likha ki achanak sirf **2 dawaiyon tak limit** karke paywall aa gaya, aur "Medisafe no longer free from 2026" jaise threads bane. Sources: https://www.reddit.com/r/ADHD/comments/1ggq8mi/ive_been_using_medisafe_for_years_and_now_theyre/ , https://www.reddit.com/r/androidapps/comments/1pfx7su/medisafe_no_longer_free_from_2026_best/
- **Medisafe bug complaints:** Numbers galat/zero ho jane ki shikayat. Source: https://www.reddit.com/r/androidapps/comments/ru307m/ive_been_using_medisafe_which_is_a_medication/
- **MedExpert ke liye sabak (seedha):** Owner ka rule bilkul sahi nikla — **zaroori cheez (dawai ginna, reminder) par paywall mat lagao**, warna users naraz honge. Recharge sirf advanced cheez par.

## 9. PWA limits — Round 2 confirmation
- web.dev (Google official): PWA mein kuch limits hain jaise push notifications har jagah nahi, Bluetooth/NFC jaisi APIs limited. Source: https://web.dev/learn/pwa/progressive-web-apps
- iOS par push sirf **home-screen installed PWA (iOS 16.4+)** par milta hai — ye secondary tech sources se consistent mila (https://progressivewebapps.com/guides/when-to-build, https://www.mobiloud.com/blog/progressive-web-apps-ios/), official Apple page is research mein alag se verify **not verified**. Dono tarah likha hai taki gadbad na ho.
- **Matlab barkarar:** PWA pehle theek hai record/photo ke liye; **bhrosemand dose-alarm ke liye Android app ya fallback sochna padega.**

## Round 2 ke baad kya badla (summary)
| Point | Pehle (Round 1) | Ab (Round 2) |
|---|---|---|
| OTC ka kanooni status | not verified | ✅ Pakka: India mein OTC ki alag kanooni category nahi; H/H1/X mein nahi to aam taur par bina parcha (peer-reviewed 2020) |
| Schedule X | not verified | ✅ Pakka: list + alag register rule (TN Drugs Control + CDSCO PDF) |
| DPDP Rules | status not verified | ✅ Pakka: Rules 2025, 14 Nov 2025 notify (PIB/MeitY), bacche par parent consent |
| openFDA licence | not verified | ✅ Sudhaar: CC0 public domain, commercial use allowed (openfda.gov/license) |
| Gemini data use | docs se | ✅ Official pricing page se pakka: Free = use hota hai, Paid = nahi |
| Gemini pricing numbers | sirf link | ✅ Official per-1M rates mile (model hisaab se) |
| Gemini strip accuracy % | not verified | ⚠️ Ab bhi not verified — dobara dhoondha, nahi mila. Apna test banana padega |
| Medisafe users ki asli shikayat | snippet | ✅ Reddit threads: paywall (2 dawai limit) par gussa, bug complaints |

## Sources
Har bullet ke saath URL hai. Jahan "not verified" hai wahan claim nahi kiya gaya.
