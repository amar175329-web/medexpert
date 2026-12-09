# 11 — Phase 2 Plan (PRD/TRD short) — MedExpert V1
Date: 2026-12-09 · Basis: research/09 + 10 (12+12 agents). Ye legal advice nahi hai.

## PRD (V1 scope — ek category)
**Category:** Parivaar ke liye Ghar ki Dawai-Almari (Family Home Medicine Cabinet) — buzurg maa-baap ki dawai sambhalne wale adult caregiver ke liye.
**Primary user:** Door wala beta/beti (32–45, account/editor), maa-baap (65–72) viewer/user. Secondary: saath rehne wali caregiver.
**V1 me hai:** photo strip/box + manual confirm se dawaj jodna, printed + opened expiry, stock (took-one FEFO + undo), expiry traffic-light alerts, dose-time reminder (user/doctor-set time, routine window), taken/skipped log, family profiles (owner/editor/viewer + audit), missed-pattern caregiver alert, bada 112 + Medical ID (user-likhit allergy/condition), parcha/report upload → summary me original photo ke saath, symptom sawal ka jawab sirf apne record se (hai/kitne/expiry), JSON/PDF export hamesha free, Hindi default + English toggle, offline-first.
**V1 me bilkul nahi:** diagnosis, dawai/dose suggestion, interaction "safe hai" guarantee, loose-goli pehchan, dawai bechna/pharmacy mode, ABHA linking, symptom-to-medicine.
**Paisa:** Zaroori features free (reminder, logging, ~15 meds, expiry, 1 caregiver alert, export). Advanced paid: AI scan limits ke upar, unlimited profiles/cabinets, multi-place shared cabinet, cloud sync, PDF reports, zyada family members. Lifetime option rakho. Launch se free/paid list public; baad me free→paid mat karo (grandfather).

## TRD / Tech
- **PWA prototype abhi:** single-file app, localStorage. Production me: PWA + backend API (auth, family sharing, sync), Gemini **paid tier** se photo/read + report summary (consent screen ke baad; logs share kabhi nahi; free tier bilkul nahi — health data).
- **Reminder imaandari:** PWA me exact-time local reminder documented support nahi (Chrome Notification Triggers band); server push exact nahi (doze delay). Isliye production plan: pehle server Web Push + in-app due list, aur **native Android exact-alarm app phase-2b** jab reminder reliability test ho jaye. WhatsApp alert sirf opt-in + pre-approved template se (24h window rule).
- **OCR plan:** pehle apni test-list (50–100 asli Indian strips/reports, alag strata: roshni, mudna, cut strip) par field-wise accuracy naapo; bina test ke accuracy daava nahi. ML Kit web par not verified — PWA me ya to server OCR (Gemini paid) ya Tesseract.js fallback test karke.
- **Data model:** profiles(id,name,role,relation), medicines(id,brand,salt,strength,purpose,memberId,location,source,qty,expiry,openedDate,openedExpiry,batch,photoRef,times[]), doses(medId,timestamp,status,takenBy), medicalId(allergy,conditions,emergencyContacts), audit(actor,action,time), consents(user,purpose,time).
- **API (production me):** POST /medicines/scan (Gemini paid, consent), CRUD /medicines, POST /doses, GET /search?q= (sirf apna data), GET /export, family invite/revoke endpoints. Har mark/edit audit-logged.
- **Security:** DPDP consent (bacche ke liye parent verifiable consent Rule 10 flow), password kabhi share nahi — alag account per person, location default OFF, data encryption in transit + at rest (production), export hamesha free. Play Store health declaration Android aane par.
- **Kanoon line:** app wording "aapke likhe record ki yaad-dilana / ghar ke stock ki list / parcha ki copy" rakho. "Manage karega/bachaega/batayega" wali bhasha CDSCO zone badal sakti hai — exact MDSW class CDSCO se confirm hoga. AI kabhi counsel/prescribe nahi (Telemedicine §5.4).

## Flow (page/screen)
Home (aaj ki dawai + expiry warnings + bada 112) → Almari (sadi traffic-light list, member/location filter) → Dawai jodo (photo → confirm form → save) → Dawai detail (stock took-one FEFO, taken log, reminder times) → Sawal poochho (symptom → apne data se jawab + expired warning + disclaimer) → Family (profiles, roles, invite/revoke) → Medical ID (allergy/condition/contacts) → Settings (language, notifications test, export).

## Test plan
Cut-strip photo, dhundli photo, opened syrup, insulin fridge note, took-one undo, viewer role edit-block, symptom search expired-vs-valid, notification permission denied state, offline reload, screens 360px + desktop bada text, contrast 4.5:1+ check.

## Risks (top)
PWA alarm miss (upar), AI galat padhna (confirm screen + test-list), kanoon class, buzurg khud use na kar paye (caregiver-first), bahar ka medicine data licence (v1 user data hi).
