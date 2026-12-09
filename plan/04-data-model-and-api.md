# 04 — Data Model + API Spec
Basis: (source: research/11 TRD data model + API, research/10 §1). Ye **spec hai, code nahi** — backend approval ke baad banega. Prototype ka data sirf `localStorage medexpert_v1` me hai (source: AGENTS.md, HANDOFF.md).

## 1. Entities (production target)
Har entity par `id` (unique), `createdAt`, `updatedAt` hoga. Time ISO format me save hoga.

### user / profile
`id, name, phone, role (owner/editor/viewer), relation (main/maa/papa/caregiver), isChild (<18?), consentStatus`
- Bacche ke liye: parentConsent record bina profile nahi banega (source: research/10 §1 DPDP Rule 10).

### cabinet / place
`id, name (Almari upar, fridge...), ownerId`
- Jagah tag har dawai par; location (GPS) **default OFF**, kabhi permission bina nahi (source: research/10 §1).

### medicine
`id, brandName, salt, strength, purpose (user likha), memberId (kiske liye), placeId, source (local chemist / doctor prescription / hospital / online / ghar par banayi), category (dawai / home-remedy), photoRef`
- Card par brand bada salt chhota dikhega isiliye dono alag field (source: research/10 §2).
- Source label safety ke liye alag rakha jayega: "chemist ne di" doctor-verified se alag (source: research/10 §2).
- Home-remedy ke liye printed expiry nahi hota — `banayiDate` alag field (source: research/10 §2).

### batch / stock-pack (FEFO isiliye alag entity hai)
`id, medicineId, batchNo, qty, qtyUnit (goli/strip/ml), printedExpiry, openedDate, openedExpiry`
- Asal expiry = printed aur opened me jo pehle aaye (source: research/10 §1).
- **FEFO rule:** "took one" dabane par sabse pehli expiry wale pack se qty −1; pack 0 ho to agli pack; low-stock threshold par shopping list me jaye. Undo = pichhla pack qty wapas + log me "undo" entry (source: research/10 §1).
- Prototype me abhi ek dawai = ek qty hai, pack-model nahi — production upgrade yehi hai (dekho 02 §1).

### dose schedule + intake log
`schedule: id, medicineId, memberId, times[] (HH:MM ya routine-window preset), intervalHours (optional), cyclicBreaks (optional)`
`doseLog: id, medicineId, memberId, scheduledAt, status (taken/skipped/missed/unknown), markedBy, markedAt`
- No-action = "maloom nahi", seedha missed nahi (phone band ho sakta hai) (source: research/10 §1).
- "Taken" ke baad us slot ka reminder band; snooze notification par hi, app kholna mandatory nahi — doseLog me snooze count/event bhi record hoga (source: research/10 §1/§3).

### medicalId
`profileId, allergyText (user likhi), conditionsText (user likhi), emergencyContactName, emergencyPhone`
- Jo likha wahi dikhega; app isse "ye mat lena" salah khud nahi banayega V1 me (source: research/10 §4, app/index.html).

### family / sharing
`cabinetShare: id, cabinetId, userId, role (editor/viewer), invitedBy, invitedAt, revokedAt?, consentGiven`
- Invite phone/WhatsApp OTP se, buzurg (owner) ki consent lazmi, kabhi bhi revoke; shared password kabhi nahi (source: research/10 §1).
- Doctor-view: time-bound, view-only, expiry ke baad band (source: research/10 §1 table).

### audit log
`id, actorId, action (create/edit/delete/took-one/undo/export/invite...), targetType, targetId, at, before/after summary`
- Har mark/edit audit-logged hoga (source: research/11 TRD). Prototype me sirf sadharan log hai — production me ye badhega.

### consent + parcha/report
`consent: id, userId, purpose (photo-scan/health-data/share), givenAt, revokedAt?`
`reportUpload: id, profileId, photoRef, summaryText, uncertaintyNotes, uploadedAt`
- Summary hamesha original photo ke saath dikhegi (source: research/11 PRD).

### refill / shopping
`id, medicineId, lowQtyThreshold, autoAddedAt, boughtAt?` — low-stock par auto list, WhatsApp share ho sake (source: research/10 §1).

## 2. localStorage (prototype) → server migration path
1. Prototype export JSON (`medexpert-data.json`) hi migration source hoga — ek-tap export hamesha free rakha hai taaki user data kabhi band na ho (source: research/10 §1, app/index.html exportBtn).
2. Production me pehli login par purana JSON import option aayega: profiles/meds → upar wale entities me map, qty → ek batch bana kar (printedExpiry = expiry, openedExpiry = openExp).
3. Sync offline-first rahega: local IndexedDB pehle save, background me server sync; conflict par audit-logged "last edit wins + dono versions history me" — cloud-first kabhi nahi (source: research/10 §1 §5 storage evictable risk, isliye roz local backup).

## 3. API spec (production ke liye list — abhi backend nahi hai)
Base rule: har request par login lazmi (alag account per person), role check server par (viewer kabhi write nahi), bacche ke data par parent-consent check.

| Method + Path | Kaam | Access |
|---|---|---|
| `POST /auth/otp, /auth/verify` | login (phone OTP, shared password nahi) | sab |
| `POST /medicines/scan` | photo → Gemini paid-tier draft fields | editor/owner, consent ke baad |
| `CREAD /medicines, /medicines/:id` | cabinet CRUD (batch ke saath) | owner/editor write, viewer read |
| `POST /medicines/:id/took-one`, `/undo` | FEFO stock kam/undo | editor/owner |
| `POST /doses, /doses/:id/mark` | schedule + taken/skipped/snooze record | editor/owner |
| `GET /search?q=` | symptom sawal — **sirf apne record se** jawab | cabinet members |
| `GET /export?format=json\|pdf` | poora data export (hamesha free) | owner/editor |
| `POST /family/invite, /family/revoke` | sharing manage | sirf owner |
| `POST /reports/upload` | parcha/report photo + summary | editor/owner |
| `GET /audit-log` | kisne kab kya badla | owner (editor apna hissa) |

Response shape ka rule: galti par saaf code + Hindi message ("OTP galat hai, dobara bhejo") — sirf English error code user ko kabhi nahi dikhega. Dose/diagnosis wala field koi endpoint nahi dega (source: research/11 PRD out-list).

## 4. Data licence seam (is model par asar)
- V1 source of truth = **user ka apna confirmed data** hi (source: research/10 §7).
- Bahar ka data (openFDA CC0 commercial OK on US data; RxNorm UMLS licence; DrugBank paid; PMBI/CDSCO bina permission mana; WHO ATC/MIMS mana) bina licence check add **nahi** hoga (source: research/09 §6, research/10 §7).
