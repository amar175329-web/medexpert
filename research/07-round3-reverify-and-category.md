# 07 — Round 3: Bache hue "not verified" points dobara verify + Apni Category (niche) kahan hai?
Date: 2026-12-09 · Tareeka: har bacha hua point dobara primary/official source se check. Jo nahi mila use seedha "not verified" rakha hai — number ya licence banaya nahi hai.
Note: Sub-agents ka free-quota khatm hai (dobara try par wahi error), isliye ye kaam bhi Orchestrator ne khud kiya hai.

## A. RE-VERIFICATION — kya pakka hua, kya ab bhi not verified hai

| # | Point | Round 3 nateeja | Source |
|---|---|---|---|
| 1 | iOS PWA push notifications | ✅ **PAKKA (Apple official):** iOS 16.4+ mein **home-screen web apps** mein web push add ho sakta hai; macOS Safari 16+ mein webpages par bhi. Seedha Apple Developer docs khola gaya | https://developer.apple.com/documentation/usernotifications/sending-web-push-notifications-in-web-apps-and-browsers |
| 2 | Cough syrup bina-parcha wala purana rule | ✅ **PAKKA — rule badal gaya:** Health Ministry ne Drugs Rules amendment notify ki (29 Dec 2025, Gazette me 30 Dec 2025) jisme Schedule K se "Syrup" shabd hata diya — matlab syrup/cough-syrup formulations ab bina-parcha OTC exemption mein nahi rahi, prescription chahiye. PIB release + kai news reports ek hi notification ki pushti karte hain | https://pib.gov.in/PressReleasePage.aspx?PRID=2273373 , https://ndtv.com/health/centre-bans-over-the-counter-sale-of-syrup-medicines-doctors-prescription-now-mandatory-11642683 |
| 3 | Jan Aushadhi (PMBI) list ka licence | ⚠️ **Permission nahi mili:** PMBI ki official Terms page khud padhi — usme list reuse ki koi ijazat (licence grant) nahi hai, sirf dispute/jurisdiction ki baat hai; saath mein alag Copyright Policy link hai. Matlab: **reuse licence = not verified; bina likhit ijazat ke mat uthao** | https://www.pmbi.co.in/termsConditions.aspx , https://www.pmbi.co.in/ProductList.aspx |
| 4 | Tata 1mg data ka licence | ⚠️ **Reuse mana lagta hai:** 1mg Terms ke snippets kehte hain materials modify/copy/reproduce/distribute nahi kar sakte, aur automated scraping banned hai. Matlab: **licence = not verified (permission nahi mili), data mat uthao** | https://1mg.com/Tnc , https://csc.1mg.com/Tnc |
| 5 | Gemini strip/parcha accuracy % | ⚠️ **Ab bhi koi ek pakka number nahi — lekin ab samajh saaf hai kyun:** MIRAGE paper (Indian prescriptions, arXiv 2410.09729) mein fine-tuned models ne simulated records par 82% medication name+dosage extraction paya, jabki bina fine-tune general models (Gemini 1.5 Pro aadi) ka strict extraction score paper ki table mein bahut kam aaya. Chhote 2026 papers 95%/90% jaise daave bhi karte hain lekin dataset/method ki gunvatta kamzor hai. **Matlab: accuracy task aur test-set par depend karti hai — apna test banana HI padega, koi % pehle se maan kar chaloge to gadbad hogi** | https://arxiv.org/abs/2410.09729 |
| 6 | India mein Android share % | ⚠️ **Exact % ab bhi primary source se not verified.** Secondary sites 90%+ ka daava karte hain lekin is research mein official/primary number confirm nahi hua. (Disha saaf hai ki Android bada hai, exact number mat likho bina source ke.) | Secondary example (bharosemand nahi): https://demandsage.com/android-statistics/ |
| 7 | Ghar par dawai store karna (India) | ✅ **Thoda aur pakka:** Pune (urban households) study ke snippet ke hisaab se 65% bina sahi labelling store, 33.49% bacchon ki pahunch mein. Ek Belgian pilot (48 ghar) mein 2/3 gharon mein expired dawai mili, 38% dawai bacchon ki pahunch mein, ~30% mein dawai ka indication hi yaad nahi tha. Garmi/nami ka exact asar India par quantified — **not verified** | https://njcmindia.com/index.php/file/article/view/3449 , https://pmc.ncbi.nlm.nih.gov/articles/PMC6164397 |
| 8 | Bacchon ke liye India-specific UX study | ⚠️ **Ab bhi not verified** — koi solid India study nahi mili. Design bacche ke liye nahi, caregiver ke liye hoga (DPDP bhi parent consent mangta hai) | — |

## B. APNI CATEGORY KAHA HAI? (Owner ka sawal: ek category par stand lo)

### Kya mila — "Home Medicine Cabinet" category asal mein hai, par chhoti hai
Round 3 mein exact wale chhote apps mile jo MedExpert ke sabse nazdeek hain:

1. **MedBox (Spain, Google Play):** Ghar ki almari ka hisaab — kitna bacha, kab expire hogi, expiry traffic-light (expired/expiring soon/good), offline, bina account, box par chhapa National Code scan karke naam official CIMA database se. **50+ downloads** (Play page par khuda dekha). Disclaimer: "doctor/pharmacist ki salah ki jagah nahi." Source: https://play.google.com/store/apps/details?hl=en_US&id=com.devaro.medbox
2. **DavaKosh (India — Gurgaon developer, Google Play):** **Sabse nazdeek Indian competitor.** Camera se box scan → expiry auto-read, family cabinet (har member ki dawai alag), expiry alerts, monthly report family/doctor ko share, "camera images never uploaded" privacy daava, in-app purchases. **50+ downloads.** Updated Nov 2026. Source: https://play.google.com/store/apps/details?id=com.dudeja.davakosh
3. **MedCabinet (Google Play):** Pack scan → draft confirm → cabinet mein jodna, box-level stock, expiry/low-stock alerts, local dose reminders, invited family ke saath shared cabinet. Saaf disclaimer: "diagnose nahi karta, medical advice nahi deta." **10+ downloads.** Source: https://play.google.com/store/apps/details?id=com.medcabinet.app
4. **DawaiSmart (India, iOS+Android):** Scan + **drug-drug interaction screening** + expiry + refill alerts ka daava karta hai. ⚠️ Interaction wala daava hi is category ka sabse risky hissa hai (hum v1 mein ye **nahi** karenge — file 04 ki MUST NOT list dekho). Source: https://dawaismart.com , https://play.google.com/store/apps/details?id=com.dawaismart.app
5. **Medlet aadi (App Store snippets):** Free mein scan limits (mahine ke X scans, 2 jagah, 2 log), Pro mein unlimited + shared family. Pattern: **limits par paywall** — Medisafe wale gusse (file 06) ko dekhte hue hum ye galti nahi karenge.

### Category ka naksha (kaun kahan khada hai)
| Category | Bade khiladi | Kamzori / khaali jagah |
|---|---|---|
| Reminder app | Medisafe | "Ghar par kitna bacha + expiry" almari wala hisaab center nahi; India/Hindi par focus nahi (inference) |
| Pharmacy (bechna) | 1mg, PharmEasy | Dukaan hai, ghar ka hisaab nahi |
| Health record locker | ABHA app | Report store hai, dawai-stock nahi |
| Symptom/dose batana | (koi bhi bada Indian app pakka nahi mila) | Kanoon ka sabse bada khatra — is category mein mat ghuso |
| **Home Medicine Cabinet** | **MedBox, DavaKosh, MedCabinet (sab 50+/10+ downloads)** | **Koi bada winner nahi; India ke liye Hindi + buzurg + caregiver wala tayaar product nahi mila** |

### ⭐ Hamari ek category (recommendation — faisla owner ka)
**"Parivaar ke liye Ghar ki Dawai-Almari (Family Home Medicine Cabinet) — khaas taur par buzurg maa-baap ki dawai sambhalne wale bacchon ke liye."**

Is ek category par stand lene se scope saaf ho jata hai:
- ✅ **Andar hai:** Photo-strip scan + confirm, stock kitna bacha, expiry alerts, kis member ki dawai, kab li/kahan se li, dose-time reminder (label/parcha ke hisaab se), bada 112 button + allergy/condition Medical ID, family share.
- ❌ **Bahar hai (v1 mein bilkul nahi):** Bimari pehchanna, dawai/dose suggest karna, interaction "safe hai" bolna, dawai bechna (pharmacy mode baad mein), poora PHR locker (ABHA ka kaam hai).
- **Kyun ye jagah sahi hai (sources se):** Ghar ki almari ki problem asal hai (2/3 gharon mein expired dawai — PMC6164397 upar; TN study 36.8% gharon mein bachi dawai — file 02); chhote apps (50+ downloads) dikhate hain maang hai par bada khiladi nahi hai (Play pages upar); buzurg khud app nahi chala payenge isliye caregiver-first design zaroori hai (Maharashtra study — file 02).

## C. KAUN SA MODEL? (owner ka sawal: achha + free)
Is machine par free models (`opencode models` se list, aaj hi check ki):
`big-pickle, deepseek-v4.1-flash-free, flint-40b-free, hy4-flash-free, iceman-free, mimo-v2.6-flash-free, muse-ember-1.1-free, nemotron-3.5-lightning-free, nemotron-3.5-super-vl-free, seaglass-alpha-free, subq-savant-1.4-free, tidepool-alpha-free, tinsel-alpha-free` — sab `opencode/` free wale hain.
- **Saboot wala fact:** Configured sub-agent models **deepseek-v4.1-flash-free** (bada) aur **mimo-v2.6-flash-free** (chhota) hain, aur sub-agents baar-baar **"Free usage limit reached"** par fail hue — is research mein 5 baar.
- **Jo model abhi chal raha hai:** Usi par ye poori gehri research (Round 1–3) safaltapoorvak hui hai — yaani kaam ke liye is waqt yahi **saboot se sahi** hai.
- Baaki free models ki quality is research mein **test nahi ki gayi — not verified.** Unke baare mein achha/bura daava nahi kar raha.
- **Sifarish:** (1) Abhi ke liye research/build isi chalte hue model par, main khud karunga (quota wali problem nahi hogi). (2) Agar sub-agents wapas chahiye to inka model bhi isi par badalkar ek chhota test kar sakte hain — **config badalne se pehle tumhara OK lunga.** (3) Dusre free models ko bina test achha mat samjho.

## Sources
Har bullet ke saath URL hai. Jahan "not verified" likha hai wahan koi claim nahi kiya gaya.
