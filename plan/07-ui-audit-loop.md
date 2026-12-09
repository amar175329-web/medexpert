# 07 — UI Audit Loop Log (Playwright screenshots)
Date: 2026-12-09 · Tareeka: Playwright (system Chrome) se har screen ki full-page tasveer (mobile 390px + desktop 1280px), tasveer dekhkar kami list, fix, dobara tasveer. Har round ke baad jsdom test (11 PASS) + smoke test.

## Round 1 — audit (tasveerein: loop/r1)
Mili kamiyan:
1. Emoji har jagah dabbe (tofu) dikhte the — header, 112, greeting, bottom-nav icons.
2. Dose card tuta hua: buttons text ke upar chipke, member "( )" khali dikhta tha (code me `d.member` galat tha, sahi `d.m.member`).
3. "Demo dawaiyan bharo" button Almari ke sabse upar chipka tha — production app me ajeeb.
4. Header me ek hi line do baar ("Ghar ki dawai-almari" duplicate).
5. File input purana English "Choose File" wala, aur sirf image accept karta tha (gallery/PDF nahi jud sakta tha).
6. Footer (Safety paragraph) har screen ke neeche latka dikhta tha.
7. Tareekhein code-wali (2026-12-12, ISO timestamps) dikhti thi.
8. Expired dawai par bhi "Ek goli li" button chalu tha.
Fixes: SVG icons + logo, dose-card naya structure (time pill, member line, stacked actions, expired par sirf Skip), demo button Settings me, duplicate header line hata di, custom upload button (image + PDF, file naam chip, PDF pehla page canvas OCR ke liye), footer Parivaar screen me, `fmtDate`/`fmtDT` (Intl en-IN), expired par took-one disabled "Expired hai — pehle hatao".

## Round 2 — audit (tasveerein: loop/r2)
Mili kamiyan:
1. Expired Cough Syrup shopping-list me bhi aa raha tha ("3 din chalegi") — galat salah jaisa.
2. "Aaj ki dawai" heading do line me toot-ti thi, Reminder button neeche latka tha.
3. Search placeholder aadha kat jata tha.
4. Family naam likhne wala dabba dab gaya tha (placeholder kata hua).
5. Overall look abhi saada tha — premium hierarchy kam thi.
Fixes: low-list se expired hata diya, stats strip (Aaj ki dawai / Jaldi expiry / Kam stock counts), header par active-profile pill, Noto Serif Devanagari headings + Noto Sans body (Google Fonts, offline par fallback), Almari me dawai search box, Sawal screen me example chips + "Ye kaise kaam karta hai" card, medicine card par took-one bada full-width primary, audit/log ki tareekhein saaf (9 Dec, 04:35 pm).

## Round 3 — audit (tasveerein: loop/r3)
Mili kamiyan:
1. Jodo step-3 par "Saaf karo" button akele second line me latka tha.
2. Desktop sidebar me "Jodo" item hamesha hari dikhti thi — chuni hui screen jaisi lagti thi.
Fixes: Saaf karo halka ghost text-button right-aligned; desktop par Jodo item transparent (sirf gol + icon hari), chuni hui screen alag halki hari background se dikhegi.

## Round 4 — verify (tasveerein: loop/r4)
- Mobile + desktop, saari 5 screens (Aaj, Almari, Jodo 3 steps, Sawal, Parivaar) dobara dekhi gayi.
- Koi page error nahi, koi toota layout nahi, koi kata hua text nahi mila jo is round me fix karna pade.
- jsdom functional test: 11/11 PASS (nav, demo, edit/wizard, font, expiry search). Smoke test pass.
- File upload asal Chrome me test: image PASS, PDF PASS (chip dikha).
Loop yahan roka gaya kyunke round 4 ki tasveerein saaf/professional lagi — 10 ke 10 round zabardasti nahi chalaye, par har round me asli tasveer dekhkar fix hua hai.

## Round 5 — Apple-design skill ke saath professional pass (tasveerein: loop/r5)
Skills check: `dickwu/apple-design-skill` (21.5K installs, 7.3K stars, skills.sh audits sab Pass) download karke SkillSpector se jaancha — skill me chalane wala code nahi hai (sirf Apple HIG markdown, 129 files), flag wali lines jhooti nikli (Apple ke apne docs me "display" shabd aur zero-width character). Isi liye adopt karke designer ko joda gaya (`design-apple-design`, ~/.agents/skills me bhi copy). `pbakaus/impeccable` (473K installs, 124K stars) ke skills.sh audit me **Snyk Fail + Socket Warn** aaya, isliye gate ke hisaab se install nahi kiya — uske anti-slop usool (side-stripe border, gradient, template cards) padhkar manually lagu kiye, binary nahi chalaya.
Mili AI-look wali jagahen aur fixes:
1. Gradient header → flat solid deep-green.
2. Har heading ke niche haldi underline (template tell) → hata diya.
3. Cards ke left me moti patti (side-stripe) → poori border, dose card halki hari background se alag.
4. Serif display har heading par → saaf sans, hierarchy weight/size se.
5. Bottom-nav me beech wala ubhra hua gol FAB → baaki tabs jaisa saaf tab (Apple tab-bar usool: tabs navigate karte hain, act nahi; chuna hua tab halki hari pill se dikhta hai).
6. Smoke test me ab AI-tell checks hain: gradient header, side-stripe (6px/7px), serif-everywhere — mile to FAIL.
Round 5 ki tasveerein (mobile Aaj/Almari, desktop) saaf lagi: koi kata hua text nahi, koi toota layout nahi, page errors zero, jsdom 11/11 PASS.

## Baaki (aage ke rounds me)
- Asli parcha-PDF par OCR accuracy test (abhi code hai, asli file par naapa nahi).
- Asli strip photo par PP-OCR accuracy (50–100 strips test-list, plan/02).
- Font CDN net bina fallback (system Devanagari) par bhi design theek rehta hai — screenshots usi par the (headless me webfont load hua tha to farak check baaki).
