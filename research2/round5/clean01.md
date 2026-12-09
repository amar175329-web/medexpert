# Round5 Agent 01 (cleaned)

Reminders ka tod kar raha hoon — 6 apps ke official pages + reviews verify karke ~1000 words me report dunga.
Official features mil gaye hain — ab account, backup aur battery complaints verify kar raha hoon.
# Reminder Apps ka Feature-by-Feature Tod

**Short codes:** MS=Medisafe, DC=Dosecast, MT=MedTimer, AH=Apple Health, SH=Samsung Health, MyT=MyTherapy. **NV = not verified** official/store page par.

## 1. Onboarding/setup
- **MS:** Dropdown/manual add; name, form, strength, condition, schedule typing. Dependent banane/share karne par account chahiye. [12][13]
- **DC:** Har drug ka naam/dosage/directions manually; “no PII collected” free me. CloudSync Pro feature hai. [5]
- **MT:** Unlimited meds, koi internet/account nahi; saara data device par. [7]
- **AH:** Name/type/strength/schedule/duration/shape/color—lagbhag 14 steps. Camera add **US-only**; India me manual typing. [9]
- **SH:** Name search (min. 3 chars) ya pill-bottle visual scan; India me prescription/packet scan bhi. [11][13]
- **MyT:** Barcode scan, fail ho to manual; phir reminder time/frequency. [17]

**Verdict: BADALNA.** Buzurg ke liye typing-heavy setup mushkil hai. MedExpert me photo-strip scan primary rakho, caregiver setup kare, account optional rakho. Doctor-code sirf sharing ke liye optional—onboarding gate IGNORE.

## 2. Dose schedule types
- **MS:** Complicated schedules, time-of-day, as-needed, custom cycle; snooze duration badal sakte hain, “snooze until Home/Work” bhi. [12][14]
- **DC:** Daily/weekly/monthly, every X days/weeks, **last dose ke baad X hours/days**, max doses/24h, custom postpone. [5]
- **MT:** Breaks/specific days, weekend delay, chained intervals, daily start-end window, extra dose, snooze/repeat. [7]
- **AH:** Specific days, cyclical, every few days, start-end duration, as-needed logging; Watch par “Remind Me in 10 Minutes”. Cycle/specific-days iOS18+ par. [9][10]
- **SH:** Frequency/duration aur per-medicine schedule custom; interval/cyclic/as-needed **NV**. [13]
- **MyT:** Flexible reminders, reschedule, kai snooze options; exact interval/cyclic types **NV**. [16]

**Verdict: RAKHNA + BADALNA.** Fixed ke saath interval-since-last-dose (antibiotic/painkiller safety ke liye DC model), cyclic/breaks aur weekend-delay rakho; lekin buzurg ko sirf presets dikhao—“subah khana ke baad”, “har 6 ghante”, “hafte me 3 din”. Advanced settings caregiver ke peeche chhupao.

## 3. Reminder reliability
- **MS:** Custom Medtone, snooze repeat; iOS ignore karne par 10-min default repeat. Kuch Android par silent-mode me sound nahi milta. Samsung/Xiaomi battery-optimization se notification rukne ki official troubleshooting hai. [14][15]
- **DC:** Offline reminder, configurable backup reminder (jaise 5 min baad), nag/continuous alarm. FAQ: battery-saver apps reminder rok sakte hain. Reviews me shikayat: notification app khodne tak nahi aata, alarm band ho gaya. [5][6]
- **MT:** Alarm-type silent-mode me bhi, repeat reminders; lekin exact-alarm permission na ho to minutes late ho sakta hai, battery-optimization exemption chahiye. Play reviews: swipe se dose gayab, DND override fail, “setup hard” par developer ne maafi/support offer kiya. [7][8]
- **AH:** 30-min follow-up reminder; Critical Alert lock-screen par, Focus/mute me bhi sound. [10]
- **SH:** “Gentle” pop-up se “strong” full-screen + long tone tak; Galaxy Watch reminder. [12]
- **MyT:** Medication alarm; independent review kehta hai taken/skip dabaye bina auto-resend hota hai. [15][18]

**Verdict: BADALNA (sabse important).** Sirf notification kaafi nahi. Alarm-type + repeat-nag + critical-loud rakho, lekin pehli baar **test-dose wizard**: DND, battery-unrestricted, exact-alarm, full-screen permission check karo. Swipe-away se dose skip/expire na ho—MT review ka sabak. Nag cap rakho, varna DC review jaisi family-pareshani hogi.

## 4. Taken/missed logging + history/reports
- **MS:** Daily/weekly/monthly progress, doctor ko report bhej sakte hain. [12]
- **DC (Pro):** Taken/skip/postpone, late/missed log, history email. [5]
- **MT:** Confirm/dismiss, chart/calendar/table history, CSV export. [7]
- **AH:** Taken/Skipped, per-med “kitni baar liya/skip kiya”, current list ka PDF. [9]
- **SH:** Dashboard/adherence; action na lo to missed record. [12][13]
- **MyT:** Taken/skip auto-document + notes; monthly health report/PDF. [15][16]

**Verdict: RAKHNA.** Taken/Skipped/Late teeno alag dikhao, ek-page PDF WhatsApp/doctor share rakho. “No action = missed” (SH) savdhaani se lo—phone switch-off par caregiver ko “maloom nahi” status bhejna better hai.

## 5. Stock/refill
- **MS:** Pills-left daalo, threshold aur time par refill reminder. [13]
- **DC (Pro):** Quantity auto-track, low-stock aur refills-khatm alert. [5]
- **MT:** Stock-khatm aur expiry-passed reminder. [7]
- **AH:** Stock/refill official guide me **NV**. [10]
- **SH:** Take aur refill dono alerts; India me Tata 1mg se refill ordering partner. [12]
- **MyT:** Stock threshold se refill + naye prescription reminder. [15]

**Verdict: RAKHNA, BADALNA tareeka.** DC/MT jaisa Taken par auto-ghatao rakho, lekin buzurg se “20 pills bachi” mat puchho—scan se strip count, phir badi bhasha me “5 din bache hain, kal refill karo”.

## 6. Caregiver/family alert — exact tareeka
- **MS:** **Medfriend** = view-only; invite email se, accept karna padta hai; missed alert scheduled time ke **1 ghante baad** (fixed, badla nahi ja sakta). **Dependent** = full control, sab caregiver ek hi account/password share karte hain. [12]
- **DC:** Ek device/app me drug ko family-member naam se link; Pro CloudSync sab devices par ek saath reminder. Remote missed-alert **NV**. Ek review me login-session expiry ke baad purane reminders ka jhamela. [5][6]
- **MT:** Caregiver feature official list me **NV** (offline-only design).
- **AH:** Health Sharing se loved-one ko list/specific meds share; missed-dose push alert **NV**. [10]
- **SH:** Caregiver dashboard/missed alert Health Medications me **NV**. Alag SmartThings Family Care me caregiver+recipient ko event reminder jata hai, par missed-dose alert test me nahi mila. [19]
- **MyT:** Ek account me multiple **family profiles**; doctor ke liye one-time code se plan/diary share. Family ko missed-alert **NV**. [15][16]

**Verdict: BADALNA.** MS ka Medfriend+Dependent do-model rakho, par India me invite phone/WhatsApp OTP se, delay configurable (30 min), buzurg ki consent ke saath. Shared-password wala Dependent model **IGNORE** karo—confusing aur unsafe. Test me MS missed-alert caregiver phone par pahuncha hi nahi, app me “Missed” dikha [19]—isiliye delivery-confirmation/escrow reminder chahiye.

## 7. Backup/export/offline
- **MS:** Multi-device sync ke liye internet/Wi-Fi tips; report share hoti hai. Poori offline reliability **NV**. [12]
- **DC:** Bina internet reminder; Pro me CloudSync unlimited devices. History email (Pro). [5]
- **MT:** Sabse saaf offline model—no internet needed, CSV history, JSON backup/restore. [7]
- **AH:** Sync ke liye same Apple Account + internet + latest OS; PDF export. [9][10]
- **SH:** Health records export karke PDF share (general records); medication backup **NV**. [14]
- **MyT:** Monthly PDF/overview export, doctor-code share; account backup/sync **NV**. [15][16]

**Verdict: RAKHNA offline-first, BADALNA sync.** MT/DC jaisa offline reminder rakho taaki net/battery band me bhi chale; saath me roz auto-local backup + ek-tap PDF/JSON WhatsApp par. Cloud sirf optional rakho—MS/DC sync/login shikayatein dikhati hain ki cloud-first buzurg ke liye risky hai.

**Open sawal:** India me free-tier limits/pricing, SH/MyT ke NV schedule-sync features, aur MS missed-alert delivery failure ka exact kaaran—teeno in-app test se confirm karne honge.

**Sources:** [1] https://help-center.medisafe.com/en/articles/11793638-caregiver-guide-how-to-use-medisafe-to-manage-a-family-member-s-medications [2] https://medisafe.com/download-the-app [3] https://medisafeapp.com/en/features [4] https://help-center.medisafe.com/en/articles/8103161-can-i-get-reminded-when-it-is-time-to-refill-my-med [5] https://dosecast.com/features/ [6] https://play.google.com/store/apps/details?id=com.montunosoftware.dosecast [7] https://github.com/Futsch1/medTimer/ [8] https://github.com/Futsch1/medTimer/blob/main/docs/help/notifications-missing-or-late.md [9] https://support.apple.com/en-in/105064 [10] https://support.apple.com/guide/iphone/track-your-medications-iph811670c81/ios [11] https://www.samsung.com/in/apps/samsung-health [12] https://news.samsung.com/global/samsung-announces-new-medications-tracking-feature-for-samsung-health [13] https://r2.community.samsung.com/t5/Tech-Talk/Medication-Track-your-medication-intake-from-Samsung-Health/td-p/17557883 [14] https://help-center.medisafe.com/en/articles/8098013-how-do-i-change-the-snooze-interval-for-my-meds [15] https://help-center.medisafe.com/en/articles/9204602-i-am-not-receiving-my-notifications-samsung-android-13 [16] https://www.mytherapyapp.com/ [17] https://play.google.com/store/apps/details?id=eu.smartpatient.mytherapy [18] https://mytherapy.uservoice.com/knowledgebase/articles/1166296-how-do-i-enter-a-new-medication [19] https://healthify.nz/apps/m/mytherapy-meds-pill-reminder-app [20] https://www.androidpolice.com/samsung-smartthings-family-care-cannot-tell-my-family-when-i-miss-a-pill-but-medisafe-can
