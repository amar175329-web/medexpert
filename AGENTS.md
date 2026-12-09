# MedExpert
Personal family medicine cabinet PWA (India-first, caregiver-first, Hindi-first).

## Stack
- Single-file PWA prototype: `app/index.html` (HTML/CSS/JS, no build step)
- Data: browser localStorage (offline-first v1 prototype; backend/Gemini Phase-2 ke baad)

## Run
```bash
cd /home/ubuntu/work/medexpert/app && python3 -m http.server 8091
# Browser: http://localhost:8091/
```

## Test
```bash
bash /home/ubuntu/work/medexpert/tests/smoke.sh
```

## Definition of done (v1 prototype)
- [x] Medicine add (photo preview + manual confirm fields), list with expiry traffic-light
- [x] Stock "took one" with undo, opened-expiry support
- [x] Dose times: due list + browser Notification (permission par)
- [x] Symptom search answers only from user's own entered data + expiry/count, no dose advice
- [x] Family profiles + Viewer role (no edit), Medical ID + big 112 call button
- [x] Hindi default UI, large text/buttons, works offline after first load (prototype)
- [x] Research basis: `research/09-full-report-12-agents.md`, `research/10-detail-decision-report.md`
