# MedExpert — Phase 2 Plan Index
Date: 2026-12-09 · Basis research dobara nahi ki gayi — sirf ye files istemal hui: `research/00-summary.md`, `09-full-report-12-agents.md`, `10-detail-decision-report.md`, `11-phase2-plan.md` (+ zarurat par 01–08).
Ye legal advice nahi hai, research par bana plan hai (source: research/11-phase2-plan.md line 2).

## Approval gate (sabse zaroori)
- **Is plan par Bj ki approval mile bina code nahi likha jayega.** Pehle ye 6 files padhkar batao: pakka hai / change karo / kisi point par aur research.
- Bada faisla (paisa-model, reminder tech, backend, data licence) lene se pehle Bj se poochha jayega — khud decide nahi hoga.

## Is folder me kya hai
| File | Kya cover karta hai |
|---|---|
| `01-prd.md` | Product, users, V1 andar/bahar, free-vs-paid list, jo test hosake valid success criteria |
| `02-trd.md` | PWA/offline tech, prototype se production tak rasta, Gemini paid-tier rule, reminder ki imaandari, native Android kab |
| `03-user-flow-and-screens.md` | Screen-by-screen flow: har screen ka purpose, kya input lega, states (khali/galti/loading), Hindi copy, bade font/button |
| `04-data-model-and-api.md` | Data model (entities/fields/rishton), FEFO+undo rule, localStorage se server migration, API spec ki list |
| `05-security-threat-test-risk.md` | DPDP/privacy, threats, test plan, risk list, Bj se poochhne wale sawal |
| `06-design-redesign-plan.md` | Design diagnosis + naya design system/nav/screens plan (code se pehle approval) |

## Ek line me product
MedExpert = Parivaar ke liye Ghar ki Dawai-Almari (Family Home Medicine Cabinet), India-first, Hindi-first, PWA-first, caregiver-first (source: research/11-phase2-plan.md, research/09 §9).

## Prototype ki hona-abhi-haqiqat (plan isse shuru hota hai)
- Abhi `app/index.html` single-file prototype hai, data sirf browser `localStorage` me hai, backend/Gemini nahi juda (source: HANDOFF.md, AGENTS.md).
- Chalane ke liye: `cd /home/ubuntu/work/medexpert/app && python3 -m http.server 8091`, test: `bash /home/ubuntu/work/medexpert/tests/smoke.sh` (source: AGENTS.md).

## Bj se poochhne wale bade faisle (detail 05 me)
1. Exact CDSCO MDSW class confirm karne lawyer/CDSCO se path kab? Class bina wording lock nahi hogi (source: research/09 §5, §10).
2. Reminder reliability: sirf PWA/server push se shuru karein, ya pehle se native Android exact-alarm plan budget me rakhein? (source: research/10 §5, research/11 TRD)
3. Gemini photo-read ke liye paid tier + apni test-list (50–100 asli Indian strips/parche) banane ka kharcha/time OK hai? Accuracy % abhi **not verified** hai (source: research/00 line 12, research/09 §4).
4. Paisa: sifarish monthly ~₹149–199 / yearly ~₹999–1,999 / lifetime ~₹999–2,499 hai, lekin India store INR amounts is round me **not verified** — checkout se confirm karke hi pakka karenge (source: research/09 §7, research/10 §6).
5. Bahar ka dawai database (PMBI/CDSCO/DrugBank/WHO/MIMS) bina licence reuse **nahi** hoga — V1 sirf user ke apne confirmed data par rakhein? (source: research/09 §6, research/10 §7)

## Abhi not verified (koi number/daava nahi banega)
- Gemini strip/parcha accuracy ka ek pakka % — apna field-wise test mandatory (source: research/09 §4, §10).
- MedExpert ka exact CDSCO MDSW class A/B/C/D (source: research/09 §10).
- India store par exact price (source: research/10 §6).
- WhatsApp use ka national representative % (source: research/10 §2).
- Buzurgon ke liye Indic script ka ideal font size — 5–7 user test baaki (source: research/09 §10).
