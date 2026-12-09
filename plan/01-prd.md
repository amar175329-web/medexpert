# 01 — PRD: MedExpert V1
Basis: (source: research/11-phase2-plan.md, research/09 §9, research/10 §8). Ye legal advice nahi hai.

## 1. Product ek line me
Parivaar ke liye Ghar ki Dawai-Almari: buzurg maa-baap ki dawaiyon ka stock + expiry + dose-yaad ka hisaab, jo unka adult caregiver sambhalta hai (source: research/00-summary.md, research/09 §9).

## 2. Users (research se pakke)
- **Primary: door wala beta/beti, umr 32–45, account/editor.** Maa-baap 65–72 ki roz 4–6 dawaiyan confirm/track/refill karta hai; paisa bhi yahi dega (inference; willingness-to-pay **not verified**) (source: research/09 §8, research/10 §8).
- Buzurg khud app nahi chalayege — setup caregiver karega, buzurg sirf dekhega/dabayega (source: research/11-phase2-plan.md, research/10 §2).
- **Secondary: saath rehne wali caregiver (45–58)**, do buzurgon ki 6–10 dawaiyan sambhalti hai; app ghar ka "dawai register" banega (source: research/09 §8).
- Anti-persona (akela buzurg bina smartphone aadi) ke liye self-onboarding fail hoga — core user nahi maane gaye (source: research/10 §8).

## 3. Problem (research evidence)
- Bhoolna: India me multimorbid buzurgon me adherence kam mila (source: research/09 §2).
- Expiry koi nahi dekhta: TN study me 40% expiry check nahi karte, chhota font + language barrier (source: research/00 line 10).
- Setup bojh #1 churn wajah hai; zyada typing se buzurg atakte hain (source: research/10 §3, research/09 §1E).

## 4. V1 me hai (in)
1. Dawai jodna: strip/box photo + **draft-confirm screen** (naam/strength/batch/expiry user sahi karega) + hamesha manual entry fallback (source: research/10 §1, research/11 PRD).
2. Printed expiry **aur** khulne ke baad wali expiry dono; jo pehle khatam ho wahi asal expiry (syrup/drops/insulin) (source: research/10 §1).
3. Expiry traffic-light (laal/peela/hara) + 90/30/7 din alert options user choose karega (source: research/10 §1).
4. Stock: "took one" dabate hi pehle-expire pack se auto-kam (FEFO), **undo hamesha** (source: research/10 §1, research/11 PRD).
5. Dose reminder: user/doctor-set time, routine-window preset ("nashta ke baad"), snooze notification par hi, "taken" ke baad pura silence (source: research/10 §1/§3, research/11 PRD).
6. Taken/skipped/alag log + ek-page PDF doctor report (export hamesha free) (source: research/10 §1).
7. Family profiles: owner/editor/viewer + har edit ka audit log; missed-pattern caregiver alert (har miss par nahi) (source: research/10 §1, research/11 PRD).
8. Bada 112 button + Medical ID (user ne jo likha: allergy/condition/contacts) (source: research/11 PRD).
9. Parcha/report upload → summary **original photo ke saath**, uncertainty dikhao (source: research/11 PRD, research/10 §4).
10. Symptom sawal ka jawab **sirf apne record se** (hai/kitne/expiry) + expired warning — dose/bimari ka jawab kabhi nahi (source: research/00 line 27, research/11 PRD).
11. Hindi default + English toggle, bade font/button, voice input, offline-first (source: research/10 §2/§8, research/11 PRD).

## 5. V1 me bilkul nahi (out)
- Diagnosis; dawai/dose suggestion; interaction "safe hai" guarantee; loose-goli pehchan; dawai bechna/pharmacy mode; ABHA linking; symptom-to-medicine (source: research/11 PRD, research/09 §9).
- AI kabhi counsel/prescribe nahi karega — final salah sirf RMP ki (Telemedicine §5.4) (source: research/09 §5).
- Shelf-scan (poori shelf ek saath), doctor-code onboarding gate, shared-password sharing, cloud-first, reminder screen par ads, "kitni bachi hain" ginti puchhna — sab IGNORE (source: research/10 §1/§8).

## 6. Paisa (recharge model) — launch se saaf public list
**Free, kabhi band nahi:** dose reminder + logging, ~10–15 dawaiyan, manual entry, expiry alerts, basic history, basic export (JSON/PDF hamesha free), 1 patient + 1 caregiver missed-alert (source: research/09 §7, research/11 PRD).
**Paid (advanced):** AI scan limits ke upar, unlimited profiles/cabinets/places, multi-place shared family cabinet, PDF doctor reports, cloud sync, zyada family members (source: research/11 PRD, research/09 §7).
**Lifetime option zaroor rakho.** Baad me free→paid mat karo; karo to grandfather + notice, export hamesha free (source: research/09 §7, research/10 §3). Achanak paywall hi Medisafe backlash ki wajah thi (source: research/10 §3).
Sifarish price ~₹149–199/month, ~₹999–1,999/year, ~₹999–2,499 lifetime — **lekin India store INR abhi not verified; checkout se confirm hoga** (source: research/09 §7, research/10 §6).

## 7. Success criteria (jo test ho sakein — pass/fail)
Prototype V1 (AGENTS.md definition of done) + production V1 dono ke liye:
- [ ] Photo add: photo preview dikhe, bina confirm save **na** ho; manual entry bina photo ke bhi save ho (source: AGENTS.md, research/10 §1).
- [ ] Expiry: printed aur opened dono dal sakein; list me sahi rang (expired=laal, ≤30 din=peela, zyada=hara, date nahi=grey) dikhe (source: app/index.html `statusOf`, AGENTS.md).
- [ ] Took-one: qty 1 kame ho, FEFO pack se kame ho, undo dabane par wapas badh jaye (source: research/10 §1).
- [ ] Dose due list: samay aane par dawai dikhe; taken dabane ke baad us slot ka reminder band (silence) ho (source: research/10 §3).
- [ ] Viewer role: viewer add/edit/mark **na** kar sake (buttons disabled + server par bhi block, sirf UI nahi) (source: AGENTS.md, research/10 §1).
- [ ] Symptom search: sirf user ke apne record se jawab aaye (hai/kitna/expiry), expired alag warning ke saath, dose salah **kahi na** aaye (source: AGENTS.md, research/00 line 27).
- [ ] 112 button aur Medical ID: ek tap me call, jo likha wahi dikhe (source: AGENTS.md).
- [ ] Offline: pehli load ke baad net band karke reload par data list dikhe (prototype: localStorage; production: IndexedDB+cache) (source: research/10 §5).
- [ ] Smoke test: `bash tests/smoke.sh` pass (source: AGENTS.md).
- [ ] Gemini test-list (production se pehle): 50–100 asli Indian strips/parche par field-wise accuracy naapi gayi ho, bina test ke koi accuracy daava public na ho — accuracy % abhi **not verified** hai (source: research/09 §4).
