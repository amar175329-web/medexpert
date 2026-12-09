# 03 — User Flow + Screen-by-Screen Spec
Basis: (source: research/11 Flow line 21, research/10 §1/§8, research/09 §3). Prototype `app/index.html` ki maujuda screens ko production spec me badha gaya hai — jahan prototype me feature nahi hai wahan **"abhi nahi, Phase-2 me"** likha hai.

## Common rules (har screen par lagu)
- Hindi (Devanagari) default, English toggle; dawai naam/salt English me, baaki nirdesh apni bhasha me (source: research/10 §2).
- Bade font/button: kam se kam ~18pt bada option / 200% resize wala option, contrast ≥4.5:1 (critical jaankari ke liye 7:1 aim) (source: research/09 §3) — India-specific ideal font size **not verified**, 5–7 buzurg user test baaki (source: research/09 §10).
- Voice input rakho, par button fallback hamesha (dialect/pause par voice fail hota hai) (source: research/09 §3).
- Brand naam bada, salt chhota card par (source: research/10 §2).
- Backdrop par ads kabhi nahi, khaas kar reminder/confirm screen par (source: research/10 §3).
- Galti/error par saaf Hindi me kaaran + aage kya karein, kabhi blank screen nahi.

## Flow map (ek nazar)
Onboarding → Home/Aaj ki Dawai → Almari → Dawai Jodo (photo → confirm → save) → Dawai Detail (took-one, log) → Sawal Poochho → Family → Medical ID → Settings/Export (source: research/11 Flow).

---

### Screen 1: Onboarding
- **Purpose:** pehli baar — kaun use karega (caregiver khud account banayega), doctor-code gate **nahi**, kam typing (source: research/10 §1 Care4Today seekh).
- **Input:** caregiver naam + mobile/OTP (shared-password kabhi nahi, alag account per person) (source: research/10 §1).
- **States:** OTP galat → retry; net nahi → "baad me bina account bhi dekh sakte ho, data sirf is phone me rahega" (offline copy).
- **Khali nahi:** pehli screen par hi "ek dawai jodo" bada button.

### Screen 2: Home — Aaj ki Dawai
- **Purpose:** aaj ki due dawaiyan + expiry warnings + sabse upar bada 112 button (prototype me aisa hi hai) (source: app/index.html).
- **Elements:** due list (samay + naam + "✓ Li hai" bada button), snooze button (notification/list par hi — **production me judna hai, prototype me abhi nahi**) (source: research/10 §1).
- **States:** koi due nahi → "Abhi koi dawai lene ka samay nahi aaya" (prototype copy); notification permission denied → saaf message "upar wali list dekho, reminder ON karo button".
- **Rule:** "taken" dabane ke baad us slot ka reminder pura band, dobara nag nahi (source: research/10 §3).

### Screen 3: Almari (list)
- **Purpose:** sab dawaiyan traffic-light rang ke saath, member + jagah filter (source: research/11 Flow, research/10 §1).
- **Card par:** brand bada, salt chhota, expiry date, bachi qty, kis ke liye, kahan rakhi, source label (chemist/doctor-parcha alag dikhe — safety) (source: research/10 §2).
- **States:** expired card par laal "EXPIRED — mat lena"; date nahi daali to grey "Date nahi"; list khali → "Abhi koi dawai nahi hai. Neeche se pehli dawai jodo..." (prototype copy).

### Screen 4: Dawai Jodo (photo → confirm → save)
- **Purpose:** photo scan draft banaye, aadmi confirm kare, tabhi save (source: research/10 §1, AGENTS.md).
- **Steps:** (1) strip/box photo lo — preview dikhe, (2) AI draft fields (naam/strength/batch/expiry) bhare hue aayein — user ek-ek sahi kare, (3) printed expiry + khulne-wali expiry alag field, qty, member, jagah, source, roz ke samay, (4) "Almari me rakho" save.
- **States:** photo dhundli → "Photo saaf nahi dikhi, dobara lo ya haath se bharo"; EXP nahi dikha → guess kabhi nahi, manual date puchho (cut-strip me expiry corner se kat sakta hai) (source: research/10 §2); scan fail → manual entry hamesha khuli rahe (source: research/10 §1).
- **Consent note:** pehli baar Gemini paid-tier par photo bhejne se pehle consent screen (source: research/11 TRD).

### Screen 5: Dawai Detail
- **Purpose:** ek dawai ka poora hisaab: stock, expiry, taken log.
- **Actions:** "✓ Ek goli li (took one)" — pehle-expire pack se kam (FEFO), pack khatam to agli pack par, undo button turant baad me (source: research/10 §1); delete par confirm puchho (prototype me aisa hi hai).
- **Shows:** ginti ke bajaye "5 din bache"-jaisa style bhi rakho — "kitni bachi" puchhna IGNORE hai (source: research/10 §1); taken/skipped log list (source: research/11 PRD).

### Screen 6: Sawal Poochho (symptom search)
- **Purpose:** "sar dard ki dawai hai?" ka jawab **sirf apne record se** (hai/kitni/expiry/jagah) (source: research/00 line 27, app/index.html search).
- **Rule (hard):** kaunsi dawai kitni leni hai — jawab me kabhi nahi; footer disclaimer: "doctor/pharmacist se poochho" (source: app/index.html, AGENTS.md).
- **States:** valid dawai mili → list; sirf expired mili → laal warning "ye expired hain, mat lena"; kuch nahi mila → "tumhari list me is naam ki valid dawai nahi mili".

### Screen 7: Family (profiles + roles)
- **Purpose:** owner/editor/viewer manage, invite/revoke buzurg ki consent se (source: research/10 §1 table).
- Owner: sab invite/revoke; Editor (caregiver): add/edit/mark, har kaam audit me dikhe; Viewer: sirf dekhe, missed alert mile, edit button disable **aur server block** (source: research/10 §1, AGENTS.md).
- **Bacche ka profile** ho to: age-declare → parent identify → adult check → consent record → tabhi profile bane; tracking/ads mana (DPDP Rule 10) (source: research/10 §1).
- Prototype me abhi role sirf top-right select se badalta hai — production me asli account/role hoga.

### Screen 8: Medical ID
- **Purpose:** emergency me kaam aane wali jaankari — jo user likhe wahi dikhe (source: app/index.html Medical ID).
- Fields: naam, allergy, bimari (BP/sugar aadi), emergency number; bada call link (source: app/index.html).
- Rule: app khud allergy decide karke "ye mat lena" **nahi** bolega V1 me (wording zone) (source: research/10 §4).

### Screen 9: Settings / Export
- Language toggle, notification test wizard (DND/battery/exact-alarm check — production/native me) (source: research/10 §1).
- Export: JSON download (prototype me hai) + PDF print/doctor report (paid advanced list me — lekin basic export hamesha free) (source: research/11 PRD, research/09 §7).
- Khali/galti states: export fail ho to retry button; data hi nahi hai to "pehle dawai jodo" message.
