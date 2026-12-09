# MedExpert — Ghar ki Dawai Almari

Parivaar ke liye ghar ki dawai-almari (Family Home Medicine Cabinet), India-first, Hindi-first, caregiver-first PWA prototype.

## App chalana (local)
```bash
cd app && python3 -m http.server 8091
# Browser: http://localhost:8091/
```

## Live URL
GitHub repo: https://github.com/amar175329-web/medexpert — root kholne par app (`app/`) par redirect hota hai. Vercel production URL deploy ke baad yahan joda jayega.

## Is repo me kya hai
- `app/index.html` — single-file PWA prototype (no build step), data browser `localStorage` me
  - medicine add (photo preview + local PP-OCRv6 tiny draft, Tesseract fallback, manual confirm lazmi)
  - expiry traffic-light (printed + opened expiry), batch/FEFO stock "took one" + undo
  - dose due list, snooze 30 min, taken/skipped log, low-stock shopping list
  - symptom search sirf apne record se (dose salah kabhi nahi)
  - family profiles + viewer role, Medical ID + bada 112 button, audit log
  - JSON/CSV export hamesha free, Hindi default + English toggle, offline service worker
- `plan/` — Phase-2 plan: PRD, TRD, screen flow, data model/API, security/test/risk
- `research/` + `research2/` — poori research (12+12 agents), local phone-model faisla `research/12-local-phone-model.md`
- `tests/smoke.sh` — `bash tests/smoke.sh`

## Rules (plan se)
- Diagnosis/dose salah/interaction "safe hai" guarantee kabhi nahi — AI sirf record yaad dilata hai, final salah RMP ki.
- Photo phone par hi padhi jati hai (local OCR), kahin bheji nahi jati.
- Zaroori features free, advanced paid + lifetime option (launch se list public).
