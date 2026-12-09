# 05 — Security, Threat Model, Test Plan, Risks
Basis: (source: research/11 TRD Security/Test/Risks, research/09 §5/§6, research/10 §3/§4/§5). Legal advice nahi hai.

## 1. Privacy / kanoon rules jo design me pakke hain
- **Baccha (<18) profile:** pehle parent/guardian ka *verifiable consent* (age-declare → parent identify → adult/identifiable check → consent record), tabhi profile bane; tracking/behavioural monitoring/targeted ads mana (DPDP Rule 10) (source: research/10 §1, research/09 §6).
- DPDP Rules 2025 phased hain (Rule 10 sahit kai rules lagbhag 18 mahine baad, ~May 2027) — launch time par timeline dobara verify hoga (source: research/09 §6).
- **Password kabhi share nahi** — har insaan ka alag account; shared-password Dependent model IGNORE (source: research/10 §1, research/11 TRD).
- Location default **OFF**; har ~90 din permission review reminder (sifarish) (source: research/10 §1).
- Gemini paid tier hi; logs share kabhi nahi; paid logs default max 55 din (source: research/09 §6). Free tier par health data **kabhi nahi** bheja jayega.
- Play Store: health declaration bharna hoga, privacy policy app + console dono jagah; teesri AI integration par bhi developer hi responsible hai (source: research/09 §6).
- Data encryption in transit + at rest (production backend par) (source: research/11 TRD).
- **Wording = intended-use:** Play Store/website par "record ki yaad-dilana, stock ki list, parcha ki copy" — kabhi "bchayega/manage karega/sahi dawai batayega" nahi. Exact CDSCO class confirm hone tak koi feature aage nahi badega jo zone badal sake (source: research/10 §4, research/11 TRD).
- AI counsel/prescribe kabhi nahi — sirf RMP (Telemedicine §5.4) (source: research/09 §5).

## 2. Threats (kya galat ho sakta hai) + bachav
| Threat | Asar | Bachav (plan) |
|---|---|---|
|_shared password / galat haath me phone_ | doosra edit kar de | alag account per person, role server-side check, audit log me kisne-kab dikhe (source: research/10 §1) |
|_Phone khoya / browser data ud gaya_ | poora hisaab gaya | best-effort storage evict hota hai (source: research/10 §5) → roz local backup + free JSON export + persistent storage apply |
|_AI galat strip padhe (galat expiry)_ | expired dawai chal jaye | draft-confirm lazmi, guess kabhi nahi, apna test bina launch nahi (source: research/10 §1, research/09 §4) |
|_Reminder miss (PWA limit)_ | dose miss | imaandari se dua-state dikhao; native Android exact-alarm Phase-2b (source: research/02-trd §5) |
|_Expired dawai ko search me "hai" bol diya_ | galat istamaal | search me expired alag laal warning, valid se kabhi mix nahi (source: app/index.html search logic) |
|_Caregiver alert pahuncha hi nahi_ | missed chhup gaya | delivery confirmation + pattern alert (3 din me 2 miss), har miss par spam nahi (source: research/10 §1/§3) |
|_Bahar ka dawai data bina licence_ | kanooni risk | V1 sirf user data; bahar ka data licence pakka hone ke baad hi (source: research/10 §7) |
|_Achanak paywall / core band_ | bharosa gaya, uninstall | free core kabhi band nahi, grandfather, export free (source: research/10 §3) |

## 3. Test plan
**Prototype (abhi):**
- `bash /home/ubuntu/work/medexpert/tests/smoke.sh` pass (source: AGENTS.md).
- Manual checklist (AGENTS.md DoD): medicine add (photo+manual), expiry traffic-light, took-one+undo, due list+Notification permission-denied state, symptom search expired-vs-valid, viewer edit-block, Medical ID+112, offline reload, 360px + desktop bada text, contrast 4.5:1 check (source: research/11 Test plan, AGENTS.md).
- Edge cases: cut-strip photo, dhundli photo, khuli hui syrup (opened expiry), insulin fridge note, qty 0 par took-one (prototype me guard hai), tithi khali dawai (source: research/11 Test).

**Production se pehle (lazmi gate):**
- **Gemini test-list:** 50–100 asli Indian strips/reports, strata alag (roshni, mudna, cut strip, printed report, haath-parcha), field-wise exact match + hallucination alag count. Bina iske accuracy daava **nahi** (accuracy % abhi **not verified**) (source: research/09 §4, research/11 TRD).
- Reminder reliability test: server push delay + native exact-alarm dono naapo; PWA exact-time support **not verified** (source: research/10 §5).
- Role test: viewer API se bhi write na kar sake (sirf UI band kaafi nahi) (source: AGENTS.md + research/10 §1).
- 5–7 buzurg/caregiver user test (font size, button size jaanch) (source: research/09 §10).

## 4. Top risks (research se)
1. PWA alarm miss — dawai miss ho sakta hai (source: research/00 risks, research/10 §5).
2. AI galat padhna — confirm screen + test-list ke bina launch nahi (source: research/00 risks).
3. Kanoon class — lawyer/CDSCO confirm bina symptom/dose feature nahi (source: research/00 risks, research/09 §5).
4. Verified dawai-database licence pakka nahi — V1 user ke apne data par hi (source: research/00 risks).
5. Buzurg khud use na kar paye — caregiver-first design (source: research/00 risks, research/09 §8).
6. Data eviction (best-effort storage) — backup/export lifeline (source: research/10 §5).

## 5. Bj se poochhne wale sawal (approval se pehle jawab chahiye)
1. **Kanoon path:** exact CDSCO MDSW class confirm karne lawyer/CDSCO approach kab lein? (class abhi **not verified**) (source: research/09 §10)
2. **Reminder budget:** PWA-only shuru + baad me native Android, ya pehle se native exact-alarm plan pakka rakhein? (source: research/11 TRD)
3. **Gemini test kharcha:** 50–100 strips wali apni test-list banane ka time/kharcha OK hai? (source: research/11 TRD)
4. **Paisa final:** ~₹149–199/mo, ~₹999–1,999/yr, lifetime ~₹999–2,499 sifarish par chalun, ya pehle store checkout se asli India price confirm karke tab pakka karein? Abhi INR **not verified** (source: research/09 §7, research/10 §6).
5. **Data licence:** V1 sirf user ke apne confirmed data par hi rakhein (bahar ka data baad me licence ke saath)? (source: research/10 §7)

## Gate
**In 5 sawalon ke jawab + is poore plan par Bj ka "haan" mile bina code nahi likha jayega.** Ye plan research par hai, legal advice nahi (source: research/11 line 2).
