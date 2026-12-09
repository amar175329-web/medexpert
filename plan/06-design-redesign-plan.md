# 06 — Design Redesign Plan (pehle plan, code baad me)
Date: 2026-12-09 · Status: **PLAN ONLY — Bj ki haan ke bina code nahi badlega.**
Tareeka: `frontend-design` skill (distinctive identity, templated default se bachna) + `web-design-guidelines` skill (accessibility/forms/navigation rules) + apni research (buzurg UX).
Mahol yaad rakho: ye koi SaaS dashboard nahi hai — ye **ghar ki dawai-almari** hai. Subject usi duniya ka hai: steel ki almari, dawai ki patti, haldi ka rang, subah-shaam ki routine. Design wahin se aayega, kisi generic template se nahi (frontend-design skill: subject matter se identity banao).

## 1. Current design ki diagnosis (kyun ajeeb/bekar laga)
Current `app/index.html` ek **lambi seedhi (single scroll)** hai jisme sab kuch ek ke baad ek pada hai. Asli problems:
1. **Navigation hai hi nahi.** Aaj ki dawai, Sawal, Almari, Dawai-jodo form, Medical ID, Family — sab ek page par, scroll karke dhundho. Roz ka sabse zaroori kaam (aaj ki dose) bhi bheed me chhupa hai.
2. **Sab cards ek jaise (SaaS-card kit).** frontend-design skill isko generic "AI tell" kehta hai: har section same rounded card, same halki shadow, same border — hierarchy khatam. Kaunsa hissa emergency hai, kaunsa roz ka, kaunsa kabhi-kabhi — sab barabar dikhta hai.
3. **Primary action ka pata nahi.** Header me brand, uske bagal me Language + Role (Editor/Viewer) selects — buzurg/caregiver ke liye ye technical shabd pehli nazar me ajeeb hain. Role select upar kone me hai jabki wo poori screen badal deta hai.
4. **Form darawna lamba hai.** "Nayi dawai jodo" me ek saath ~13 fields (naam, salt, kaam, expiry, opened, qty, jagah, member, source, samay, batch…) — setup bojh hi #1 churn wajah research me mili hai (source: research/10 §3). Caregiver pehli baar me hi thak jayega.
5. **Emergency 112 sabse upar pura laal patti hai** — zaroori hai, par permanent laal block poori screen ko "khatra" banata hai aur baaki hierarchy ko maar deta hai. Emergency ek shaant par pakka jagah maangti hai, ghuse laal nahi.
6. **Language toggle aadha hai.** Kuch labels Hindi/English badalte hain, kuch nahi (form ke kai labels sirf ek bhasha me) — mix dekhkar ajeeb lagta hai.
7. **Typography generic default hai.** System-ui font, ek hi size-ish hierarchy (h1 24 / h2 21 / body 18), dawai naam aur chhuti jaankari me zyada farak nahi. Brand bada + salt chhota wala research rule (source: research/10 §2) code me sirf h3 tak seemit hai.
8. **Button styles mishran hai.** Kuch outline, kuch solid, chips chhote (44px), form buttons bada — ek system nahi dikhta. Buzurg ke liye kam se kam 56px touch target hona chahiye (research/09 §3: bade button door-door).
9. **Footer safety text chhota gharelu-court jaisa paragraph hai** — padhne wala koi nahi. Safety jaankari chhoti, saaf lines me honi chahiye jahan kaam aaye (dose card par, search jawab par) — wahan kuch jagah pehle se hai, use system banao.
10. **Status sirf rang par zyada nirbhar hai.** Expiry badge me text hai (acha hai, rakhega), par poori list sirf laal/peela/hara rang se padhni padti hai — icon+text+rang teeno system banao, rang-andhe buzurg ke liye bhi kaam kare.

## 2. Design direction (3 line)
**"Almari kholi, dawai dikhi"** — shaant hariyali-greh (bottle-green) ki duniya, haldi-amber sirf expiry-warning ke liye, laal sirf asli khatre (expired/112) ke liye. Ek hi bold cheez: **expiry traffic-light system** (icon+text+rang) jo poori almari me ek nazar me samjha aaye. Baaki sab shaant, saaf, bade aksharon wala.
Isko generic default se alag rakha gaya hai: cream+terracotta SaaS look nahi chuna (frontend-design skill use "claude tell" kehta hai), na near-black+acid accent, na broadsheet. Hamara vernacular hai: bottle-green sheeshi + haldi + safed parda — seedha dawai-almari ki duniya se.

### Tokens (implementation par contrast tool se verify hoga — abhi values proposal hai)
| Token | Value | Kaam |
|---|---|---|
| `--ink` | `#1A2A24` | mukhya text (gahra hara-syaah) |
| `--paper` | `#F2F5F1` | page background (halki mint-grey) |
| `--surface` | `#FFFFFF` | card surface |
| `--brand` | `#14634A` | primary button, brand (safed text ispar) |
| `--brand-deep` | `#0E4A38` | header, daba hua button |
| `--haldi-bg` | `#FFF3D6` + text `--ink` | expiry-soon warning (haldi rang, sirf warning) |
| `--danger` | `#B3261E` + bg `#FDECEA` + ink `#7A1F1A` | expired, sirf asli khatra |
| `--ok-bg` | `#E3F2E9` + ink `#0E4A38` | theek hai |
| `--line` | `#D8E2DA` | border/divider |
Contrast ka pakka number implementation step par tool se naapkar likhenge (target: aam text ≥4.5:1, critical ≥7:1 — source: research/09 §3). Abhi koi number **daava nahi** hai.

### Typography
- Ek font family: Devanagari-first stack — `"Noto Sans Devanagari", system-ui, sans-serif` (Hindi akshar saaf padhen). Doosra display font abhi nahi (shaanti rakho).
- Scale: dawai naam (brand) 22–24px bold · salt/purpose 16px muted · body/labels 18px · chhoti jaankari 15px sirf secondary ke liye.
- **Brand bada, salt chhota** — har card par ye rule pakka (source: research/10 §2).
- Number/tithi columns me `tabular-nums` (web-design-guidelines: Typography).
- Line-length <80 character, headings par `text-wrap: balance`.

## 3. Navigation model (sabse bada badlav)
Lambi scroll khatam. Mobile-app jaisa **5-item bottom navigation** (phone par), desktop par wahi items left sidebar me:
```
[ Aaj ] [ Almari ] [  + Jodo  ] [ Sawal ] [ Parivaar ]
   🏠        🗄️         ➕          💬          👨‍👩‍👧
```
- **Aaj (Home):** aaj ki dawai sabse upar, expiry warning, 112 shaant block.
- **Almari:** dawai list, member/jagah filter, shopping list.
- **+ Jodo (beech wala bada gol button):** photo → confirm → save, 3 steps me (form ek saath nahi).
- **Sawal:** sirf apne record se jawab.
- **Parivaar:** profiles/roles, Medical ID, audit/log, export, settings (language, font size).
- URL me hash state: `#aaj`, `#almari`, `#jodo`, `#sawal`, `#parivaar` — back button aur deep-link kaam kare (web-design-guidelines: URL reflects state).
- Ek screen par **ek mukhya bada action** (hero button), baaki secondary chhote/door-door.
- Desktop (≥1024px): left sidebar + content max-width ~880px, do-column sirf Almari list ke liye.

## 4. Screen-by-screen spec (shabdon me layout)
### 4.1 Aaj (Home)
Upar se neeche: namaste/naam chhota → **Aaj ki dawaiyan** (due cards, har card par ✓ Li hai / Snooze 30 min / Skip — teeno bade, door-door) → expiry warning strip agar koi peela/laal hai (haldi/laal bg, icon+text) → **112 block** (neeche, shaant: bada 📞 112 + "Emergency me call karo", laal bg nahi, sirf laal border/text) → Medical ID jhalak (allergy jo likhi hai) chhota link.
Khali state: "Aaj koi dawai lene ka samay nahi aaya" + chhota saaf illustration-jaisa icon nahi, seedha text.

### 4.2 Almari (list)
Upar: member chips (Maa/Papa/Main/Sab) bade 48px+ → search box (naam/salt) → cards list.
Card: brand naam bada left, right me expiry badge (icon+text+rang) · dusri line salt·kaam chhota · teesri line expiry date + bachi qty (tabular-nums) · packs agar >1 to chhoti line · neeche actions: "Ek goli li" (primary) / "Edit" / "Hatao" door-door.
Neeche alag card: 🛒 Khatam hone wali (shopping list) — haldi strip style me, almari list se alag rang-taur par taaki mile jaldi.

### 4.3 Dawai Jodo (3 steps, ek saath lamba form nahi)
Step 1 Photo: bada camera button, photo preview, "Photo se padho (phone par hi)" button + "Bina photo, haath se bharo" link.
Step 2 Confirm: OCR draft fields sirf 4 (naam, expiry, batch, qty) bade labels ke saath; galti ho to laal border + saaf Hindi galti neeche, focus pehli galti par (web-design-guidelines: Forms).
Step 3 Pakka karo: member, jagah, source, roz ke samay — bade radio/chips, phir ek bada "Almari me rakho".
Progress dikhao: "Step 2 / 3" — ye asli sequence hai isliye number chalega (frontend-design skill: numbering sirf asli sequence me).

### 4.4 Dawai Detail (card dabane par)
Upar naam+badge, phir stock packs list (har pack expiry+qty), took-one bada button + undo, opened-expiry khaas line agar hai, taken/skipped pichhla hisaab chhota, Edit/Hatao neeche (Hatao laal outline, confirm ke saath).

### 4.5 Sawal
Sirf ek bada input + "Dhoondho" button. Jawab card: Hai (list) / Expired (laal alag khana) / disclaimer chhoti saaf line — "ye sirf tumhari list se hai, dose doctor se poochho". Jawab na mile to "list me nahi mili" + "dawai jodo" link.

### 4.6 Parivaar / Settings
Profiles cards (role badge ke saath: Editor/Viewer saaf shabdon me "badlav kar sakta hai / sirf dekh sakta hai"), Medical ID form yahan, audit + pichhla hisaab, export buttons (JSON/CSV), language toggle, **font size selector (M/L/XL)** — buzurg ke liye 200% resize option (source: research/09 §3).

## 5. Components (system)
- **Expiry badge:** icon (✓ / ⏳ / ✕) + text (Theek hai / Jaldi khatm hogi (X din) / EXPIRED — mat lo) + rang bg. Kabhi sirf rang nahi.
- **Dose due card:** samay bada (tabular-nums), naam, member, bachi qty; neeche 3 bade button door-door. Taken ke baad card gayab, "Li hai" ka halka thank-you message (`aria-live`).
- **112 block:** safed bg, mota laal border, laal text, bada phone icon — shaant par saaf. Poora phone par hamesha dikhe (Aaj screen par).
- **Form field:** label upar bada (18px), input 52px+, galti laal text neeche + `aria-describedby`, placeholder example ke saath "…" ke roop me (web-design-guidelines).
- **Buttons:** primary (solid brand) ek screen par ek; secondary (outline) door; danger (outline laal) sirf Hatao par + confirm. Sab `button`, navigation sirf `<a>`, keyboard focus dikhe (`focus-visible` ring, kabhi outline-none bina badle nahi).
- **Chips:** ≥48px unchi, chuni hui chip solid brand.

## 6. Accessibility + buzurg checklist (implementation par tick hoga)
- [ ] Touch targets ≥56px mukhya buttons par (research/09 §3, purane design tokens me bhi 56px tha)
- [ ] Font size option M/L/XL (200% tak), default L (18px+)
- [ ] Contrast tool se verify: aam ≥4.5:1, critical (expiry/112/dose naam) ≥7:1 target
- [ ] Har input ke saath clickable `<label>`, icon buttons par `aria-label`, status messages `aria-live="polite"`
- [ ] Skip link "Aaj ki dawai par jao", sahi heading order h1→h2→h3
- [ ] `prefers-reduced-motion` ka samman, sirf transform/opacity animation, `transition: all` nahi
- [ ] Bottom nav par `env(safe-area-inset-bottom)`, `touch-action: manipulation`
- [ ] Tithi/number `Intl.DateTimeFormat` se (hardcoded format nahi)
- [ ] Voice input ke saath button hamesha (research/09 §3: voice fail hota hai, fallback lazmi)
- [ ] Viewer mode: edit buttons gayab/disabled + saaf message "sirf dekh sakte ho"

## 7. Implementation steps (Bj ki haan ke BAAD, ek-ek karke)
1. **Tokens + layout shell:** naye rang/type, bottom-nav skeleton, hash routing — behaviour same, sirf dikhawa badla. Test: 360px + desktop screenshot.
2. **Aaj screen:** due cards design, 112 shaant block, expiry strip.
3. **Almari screen:** naya medicine card, badge system, shopping-list strip.
4. **Jodo flow:** 3-step form (photo → confirm → pakka), galti-states.
5. **Sawal + Parivaar/Settings:** baaki screens, font-size selector, language poora.
6. **Accessibility pass:** web-design-guidelines se audit (`file:line` list), contrast tool numbers, keyboard-only test.
7. **Har step:** smoke test + live URL par check + ek commit/push. Koi step adhoora lage to wahin rukenge.

## 8. Bj se 3 sawal (plan approval ke saath jawab dena)
1. Neeche 5-tab navigation (Aaj/Almari/+Jodo/Sawal/Parivaar) chalega, ya upar menu pasand hai?
2. Rang: bottle-green + haldi-warning wala raasta chalega, ya koi aur disha (udaaharan: gehara neela) chahte ho?
3. Default font size: L (18px) rakhu, ya buzurgon ke liye seedha XL bada shuru karu?

## Self-critique (frontend-design skill ke hisaab se)
- Generic "sab cards ek jaise" wala purana tareeka hata diya; ab hierarchy symbols (badge/nav/step) hakiki jaankari dete hain, sajawat nahi.
- Cream+terracotta default nahi chuna; haldi sirf warning ke liye hai kyunke Bharatiya ghar me haldi dikhti hai — subject se aaya rang hai.
- Boldness ek jagah: expiry badge system. Baaki sab shaant — "ek accessory kam karo" wala usool.

**Gate: is plan par Bj ki haan mile bina design code nahi badlega.** Plan pasand aaye to bolo "lagao", badal chahiye to sawalon ke jawab ke saath bata do.
