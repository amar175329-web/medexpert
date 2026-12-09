# MedExpert HANDOFF — Ek File (naye chat ke liye)
Purani chat ID: ses_da4df9832ffedX0ApW4fe20DjA
Jawab simple Hinglish me dena. Har medical/kanooni claim ke saath source, jo pakka na ho use "not verified" likhna. Number mat ghadao.

## Product
MedExpert = Parivaar ke liye Ghar ki Dawai-Almari (Family Home Medicine Cabinet), India-first, Hindi-first, PWA-first, caregiver-first.
Primary user: door wala beta/beti (32–45, editor/account holder) maa-baap (65–72) ki dawai manage karta hai. Buzurg khud app nahi chalayege. Secondary: saath rehne wali caregiver (45–58).

## V1 me hai
Strip/box photo + manual confirm se dawaj jodna; printed + opened expiry, traffic-light alerts; stock took-one FEFO (+undo); dose reminder (user/doctor-set time, routine window, snooze notification par hi, taken ke baad silence); taken/skipped log + PDF report; family profiles owner/editor/viewer + audit log + missed-pattern caregiver alert; bada 112 button + Medical ID (user-likhit allergy/condition/contacts); parcha/report upload → summary original photo ke saath; symptom sawal ka jawab sirf apne record se (hai/kitne/expiry) + expired warning; JSON/PDF export hamesha free; Hindi default + English toggle, bade font/button; offline-first (local pehle, sync optional baad me).

## V1 me bilkul nahi
Diagnosis; dawai/dose suggestion; interaction "safe hai" guarantee; loose-goli pehchan; dawai bechna/pharmacy mode; ABHA linking; symptom-to-medicine. AI kabhi counsel/prescribe nahi karega (Telemedicine §5.4, final salah sirf RMP).

## Paisa
Zaroori free kabhi band nahi: dose reminder+logging, ~15 dawaiyan, manual entry, expiry alerts, basic history, basic export, 1 patient + 1 caregiver alert. Advanced paid: AI scan limits ke upar, unlimited profiles/cabinets/places, multi-place shared family cabinet, PDF doctor reports, cloud sync, zyada family members. Lifetime option rakho. Launch se free/paid list public; baad me free→paid mat karo (grandfather + notice + export hamesha free).

## AI / Tech (pakke facts)
Gemini sirf PAID tier use hoga (free tier me content improve me use ho sakta hai). Logs share kabhi nahi; paid logs default max 55 din. Gemini strip/parcha accuracy ka koi pakka % nahi mila — apna test (50–100 asli Indian strips/reports, field-wise) banana padega. PWA me bina server exact-time local reminder documented nahi (Chrome Notification Triggers band); server push bhi exact nahi (doze delay). Production me native Android exact-alarm plan tay hoga. ML Kit web par not verified. WhatsApp alert sirf opt-in + pre-approved template se.

## Kanoon (legal advice nahi, research hai)
CDSCO MDSW Guidance final 21 July 2026 (CDSCO/MD/GD/MDSW/01/2026): Inform vs Drive vs Treat/Diagnose par class A–D badalta hai; intended-use wording (label, Play Store, website) hi class tay karti hai. Exact class CDSCO se confirm hoga — not verified. Schedule H/H1/X bina parcha mana hai. India me OTC ki alag kanooni category nahi hai. DPDP Rules 2025 (14 Nov 2025 notified, phased): bacche (18 se kam) ke data se pehle parent/guardian ka verifiable consent (Rule 10 flow), tracking/targeted ads mana. Play Store health declaration Android aane par bharna hoga.

## Data licence (saar)
V1 user ke apne confirmed data par hi. openFDA CC0 (US data, commercial OK); RxNorm names public-domain-type par full download ke liye free UMLS licence, proprietary hisso par extra permission; PMBI/CDSCO material bina permission reproduce mana; DrugBank commercial = paid licence; WHO ATC commercial copying mana; MIMS written permission lazmi. Bina permission kisi ka data mat uthao.

## Files (isi machine par)
- Research summary: /home/ubuntu/work/medexpert/research/00-summary.md
- Round 4 poori report: /home/ubuntu/work/medexpert/research/09-full-report-12-agents.md
- Round 5 detail + faisla: /home/ubuntu/work/medexpert/research/10-detail-decision-report.md
- Phase 2 short plan: /home/ubuntu/work/medexpert/research/11-phase2-plan.md
- Baaki research: /home/ubuntu/work/medexpert/research/01,02,03,04,06,07,08 files + raw agent reports /home/ubuntu/work/medexpert/research2/
- App prototype: /home/ubuntu/work/medexpert/app/index.html — chalane ke liye: cd /home/ubuntu/work/medexpert/app && python3 -m http.server 8091 (data sirf browser localStorage me, Gemini/backend abhi nahi juda)
- Project rules: /home/ubuntu/work/medexpert/AGENTS.md, test: bash /home/ubuntu/work/medexpert/tests/smoke.sh

## Skills / Model note
Installed skills: deep-research, market-research, competitor-profiling, research, find-skills, frontend-design, web-design-guidelines, webapp-testing. Config (~/.config/opencode/opencode.json) aur agent files (~/brain/opencode/agents/*.md) ab muse-ember-1.1-free par hain, backups liye gaye hain — OpenCode restart ke baad agents naye model par chalenge. Purane deepseek/mimo free quota par fail hote the.

## Agla step (naye chat ko ye karna hai)
Research dobara mat karo. Upar ki files padhkar poora proper plan banao: PRD, TRD, user flow, screen-by-screen flow, data model, API spec, security/threat model, test plan, risk list. Har point par research file ka hawala do. Phir RUK jao, plan dikhao — bina approval ke code mat likho, bada faisla lene se pehle poochh lena.
