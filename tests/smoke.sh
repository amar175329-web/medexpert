#!/usr/bin/env bash
# Smoke test: app file exists, key features present, docs present
set -u
APP=/home/ubuntu/work/medexpert/app/index.html
fail=0
check(){ if grep -q "$1" "$APP"; then echo "OK: $2"; else echo "FAIL: $2"; fail=1; fi }
[ -f "$APP" ] || { echo "FAIL: app missing"; exit 1; }
check "tel:112" "112 emergency button"
check "localStorage" "offline local storage"
check "took one" "stock took-one"
check "EXPIRED" "expiry traffic light"
check "Notification" "reminder notification code"
check "medexpert-data.json" "export"
check "Viewer" "viewer role"
check "Snooze 30 min" "snooze on notification/list"
check "Skip — nahi li" "skipped status separate"
check "auditList" "audit log section"
check "FEFO" "FEFO took-one pack logic"
check "batches" "batch stock model (printed+opened expiry)"
check "Tesseract" "local OCR draft reader (photo device par hi)"
check "ppu-paddle-ocr@6.11.0" "PP-OCRv6 tiny primary local model (lazy load)"
check "runTesseractDraft" "Tesseract fallback when PP-OCR fails"
check "data-edit" "medicine edit button"
check "lowList" "low-stock shopping list"
check "logList" "taken/skipped history view"
check "exportCsvBtn" "CSV export"
check "serviceWorker.register" "offline service worker register"
check "bottomnav" "bottom navigation (5 tabs)"
check "screen-almari" "screen routing almari"
check "wstep2" "jodo wizard step 2"
check "fontSel" "font size setting"
check "application/pdf" "file upload accepts PDF parcha"
check "uploadBtn" "custom upload button (no native choose file)"
check "fileToCanvas" "PDF first-page to canvas for OCR"
check "dose-actions" "dose card structured actions"
check "d.m.member" "due card shows member (bug fix)"
check "statStrip" "home summary stats strip"
check "medSearch" "almari medicine search"
check "fmtDate" "human date formatting"
for f in /home/ubuntu/work/medexpert/research/09-full-report-12-agents.md /home/ubuntu/work/medexpert/research/10-detail-decision-report.md /home/ubuntu/work/medexpert/research/11-phase2-plan.md; do
  [ -f "$f" ] && echo "OK: doc $f" || { echo "FAIL: doc $f"; fail=1; }
done
exit $fail
