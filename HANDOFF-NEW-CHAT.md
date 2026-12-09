# HANDOFF — MedExpert (naye chat me ye poora paste kar do)
Purani chat session ID: ses_da4df9832ffedX0ApW4fe20DjA

---
## COPY-PASTE SHURU (ye wala hissa naye chat me bhejo)

Main MedExpert bana raha hoon — personal medicine manager app (India, family-shared, PWA-first, Hindi-first, caregiver-first). Meri ab tak ki saari research is folder me hai: /home/ubuntu/work/medexpert/research/
Pehle ye files padho, phir wahi se aage badho — kuch dobara research mat karo jab tak main na bolun:
1. 00-summary.md — poori summary ek jagah
2. 09-full-report-12-agents.md — 12 agents wali poori app report
3. 10-detail-decision-report.md — kya rakhein/ignore karein/kiske liye/kase — final faisla table
4. 11-phase2-plan.md — PRD/TRD short plan

**Product pakka ho chuka hai:**
- Category: Parivaar ke liye Ghar ki Dawai-Almari (Family Home Medicine Cabinet) — buzurg maa-baap ki dawai sambhalne wale adult caregiver (beta/beti 32–45) ke liye. Buzurg khud app nahi chalayege, caregiver setup karega.
- V1 me: strip/box photo + manual confirm se dawai jodna, expiry (printed+opened) traffic-light, stock took-one FEFO, dose reminder (user-set time), family profiles (owner/editor/viewer), bada 112 button + Medical ID, symptom sawal ka jawab sirf apne record se (hai/kitne/expiry) — dose/diagnosis kabhi nahi.
- V1 me bilkul nahi: diagnosis, dawai/dose suggestion, interaction "safe hai" guarantee, loose-goli pehchan, dawai bechna/pharmacy mode, ABHA linking.
- Paisa: zaroori features free, sirf advanced par paid, lifetime option. Launch se free/paid list saaf likhna.
- AI: Gemini API paid tier hi use hoga (free tier me health data use ho sakta hai — kabhi nahi). Gemini ki strip-accuracy ka koi pakka % nahi mila — apna test banana padega.
- Kanoon: CDSCO SaMD + Telemedicine §5.4 (AI counsel/prescribe nahi kar sakta). Exact MDSW class CDSCO se confirm hoga. "OTC hai le lo" kabhi nahi bolna — India me OTC ki alag kanooni category hi nahi hai.
- PWA limit: bina server exact-time reminder PWA me nahi chalta — production me native Android exact-alarm wala plan Phase 2 me tay hoga.

**Ab tak bana hua app (prototype):** /home/ubuntu/work/medexpert/app/index.html — single-file PWA, localStorage me data, Hindi UI, demo button se test ho sakta hai. Server: cd app && python3 -m http.server 8091. Abhi Gemini/backend nahi juda hai, data sirf browser me hai.

**Skills/models note:** Research skills installed hain (~/.agents/skills/ me deep-research, market-research, competitor-profiling, research). Config aur agent files ab muse-ember-1.1-free model par hain (backups liye gaye hain) — OpenCode restart ke baad agents naye model par chalenge. Purane models (deepseek/mimo free) quota par fail hote the.

**Agla step (jo tumhe karna hai):** Research use karke poora proper plan banao — PRD, TRD, user flow, screen flow, data model, API spec, security/threat model, test plan. Phir ruk kar mujhe dikhao, bina mere approval ke code mat likhna. Jawab simple Hinglish me dena, har biological/medical claim ke saath source hona chahiye, jo pakka na ho use "not verified" likhna.

## COPY-PASTE KHATAM
---

## Files ki list (sab isi machine par hain)
- research/00-summary.md — entry point
- research/01-competitors.md, 02-india-users-ux.md, 03-photo-gemini-data.md, 04-safety-law-tech.md — Round 1
- research/06-deep-verification-round2.md, 07-round3-reverify-and-category.md, 08-dawaismart-check.md — Round 2-3
- research/09-full-report-12-agents.md — Round 4 (12 agents)
- research/10-detail-decision-report.md — Round 5 (detail + faisla)
- research/11-phase2-plan.md — plan short
- research2/clean01-12.md + research2/round5/clean01-12.md — raw agent reports
- app/index.html — chalta PWA prototype (server port 8091)
- AGENTS.md, tests/smoke.sh, context/README.md
