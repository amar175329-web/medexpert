# 02 — India ke asli problems, buzurg/bachche UX, family sharing, emergency
Date: 2026-12-09 · Har claim ke saath source. Pakka na ho to **not verified**.

## 1. Asli problems (studies se — andaaza nahi, published data hai)

### A. Buzurg dawai bhool jate hain (Maharashtra study, peer-reviewed)
- Background: chronic bimari wale buzurgon mein **40%–75% tak non-adherence** (dawai time par na lena) report hota hai. Source: https://pmc.ncbi.nlm.nih.gov/articles/PMC12348747
- Study: 60 buzurg (60–80 saal), rural Maharashtra (Pune ke paas Vadu), sab ke paas 3+ dawaiyan, 3 mahine tak pill-box vs reminder app vs dono.
- **Jo kaam kiya:** Reminder app se "time par dawai" aur family ko madad mili; local language helpful laga; 2/3 buzurg app khud use kar paye.
- **Jo problem aayi (owner ke liye sabse important):**
  - **40% ko family ki madad lagi** app chalane mein (anpadhta / phone na samajhna / apna phone hi nahi). Source: https://pmc.ncbi.nlm.nih.gov/articles/PMC12348747
  - Kuch Android phones par **alarm band ho gaya** kyunki phone ki setting background app rok deti hai.
  - Alarm ki awaaz kam thi, aur caller ringtone jaisi lagti thi — buzurg confuse hue. Buzurgon ne **tez, alag awaaz** aur **kuch mein bol kar batane (recorded audio)** ko kaha.
  - 20% ko shuru mein app samajhne mein dikkat hui, kai baar dikhana pada.
- **Conclusion study ka:** Dawai-box (pill organizer) buzurgon ko zyada pasand aaya kyunki wo phone par depend nahi; app + box dono saath best rahe; app akela kaafi nahi.

### B. Expiry koi check nahi karta (Tamil Nadu rural study, peer-reviewed)
Source: https://ncbi.nlm.nih.gov/pmc/articles/PMC11512748 (Cureus 2024, 182 logo ka survey + interviews)
- Sirf **59.9%** log expiry date check karte hain; **40.1% bilkul nahi**.
- Expiry na dekhne ki sabse badi wajah: **anpadhta (34.6%)**, phir "zaroori nahi lagta" (25.3%), aalas/time (15.9% each).
- **36.8% gharon mein use-na-hui (bachi hui) dawaiyan padi hain.**
- Label ki problem: chhota font size, expiry dabbe mein chhupi hui jagah par, language samajh nahi aati.
- Logon ke sujhaav: local language mein label, bada font, expiry par alag rang/nishan.
- **MedExpert matlab:** Photo scan karke expiry **bade rang-bare aksharon mein** dikhana hi is study ki problems ka seedha jawab hai.

### C. Ghar par dawai store karna
- Upar wali study mein: bachi hui dawaiyan aksar "baad mein kaam aayegi" soch kar rakhi jati hain, aur bacche/buzurg isse galti se le sakte hain. Source: https://ncbi.nlm.nih.gov/pmc/articles/PMC11512748
- Alag se India ke ghar-storage (garmi/nami) par solid source is research mein **not verified** — Phase 2 mein alag se dhoondna hoga agar chahiye.

## 2. Elderly / child-friendly UX — research kya kehta hai
Study-backed rules (upar wale dono studies se):
1. **Local language zaroor:** Study mein likha hai zyada tar reminder apps India ke liye bane hi nahi, regional language nahi hoti, buzurgon ke liye mushkil hote hain. Source: https://pmc.ncbi.nlm.nih.gov/articles/PMC12348747 → **Research ka jawab: Hindi pehle, simple Hinglish, baaki bhasha baad mein.**
2. **Alarm tez + alag + bolne wala:** buzurgon ki maang study mein clear hai. (Upar source)
3. **Family madad pehle se socho:** 40% buzurg khud app nahi chala payenge — caregiver setup screens zaroori hain. (Upar source)
4. **Bada font:** expiry study mein chhota font khud ek barrier hai. Source: https://ncbi.nlm.nih.gov/pmc/articles/PMC11512748
5. **Phone band hone par bhi reminder:** Android background-killing se alarm fail hua study mein. → PWA ke liye bada risk (detail 04 mein).

Bacchon ke liye UX par alag solid India study is research mein **not verified** — sach ye hai ki baccha user nahi, **caregiver bacche ke liye use karega** (DPDP mein bhi bacche ke data ke liye parent consent lagta hai — detail 04 mein).

## 3. Family / caregiver sharing — log kaise karte hain
- **Medisafe Medfriend:** Family/dost ko missed-dose par khabar milti hai (detail 01). Source: https://help-center.medisafe.com/en/articles/8395236-all-about-medfriends
- **Apple Health Sharing:** User khud decide kare kisko kya share ho, kab roke. Source: https://support.apple.com/en-us/guide/iphone/iph5ede58c3d/16.0/ios/16.0
- **Pattern (inference):** Buzurg khud setup kare ye mushkil hai — isliye "family member pehle setup kare, phir buzurg sirf bade button dabaye" wala flow sahi rahega.

## 4. Emergency (SOS) — log asal mein kaise use karte hain
- **India ka number 112 hai** (police/ambulance/fire ek hi number). Official ERSS site: https://112.gov.in — FAQ: https://112.gov.in/faq
- **Phone wala tareeka:** Kuch phones par **power button 3 baar jaldi dabane se panic call** lagta hai. Source: https://112.gov.in — phone-model hisaab se alag ho sakta hai, **har phone par same hoga ya nahi: not verified.**
- **112 India app:** Voice call, SMS, email, panic button, SOS signal se ERSS tak pahunchta hai. Source: https://112.gov.in/faq aur PIB: https://pib.gov.in/PressReleasePage.aspx?PRID=1656247
- **Medical ID pattern:** Apple Health / iPhone lock screen par allergy/condition/emergency contact dikhane ka pattern duniya bhar mein use hota hai — official Apple source: https://support.apple.com/en-us/105064 (medications share karne ke context mein). India-specific Medical ID usage ka data **not verified**.
- **Owner ke sawal ka jawab:** Log SOS app kholne ke bajaye **phone ke built-in 112/panic tareeke** use karte hain. Isliye MedExpert mein bada **"112 par call karo" button** + emergency contacts + allergy/condition Medical-ID screen rakhna sahi rahega, khud ka SOS system banane ki zaroorat nahi.

## 5. Reports/parche log aaj kaise rakhte hain
- ABHA app mein lab reports/parche store hote hain (official PDF): https://abdm.gov.in/strapicms/uploads/ABHA_App_8413f7c295.pdf
- Anderson: WhatsApp/gallery/paper par rakhte hain ya nahi — is par is research mein solid survey source **not verified**. (Ye andaza hai, data nahi.)

## MedExpert design rules (recommendation)
1. Hindi + simple Hinglish pehle; bade akshar, bade button, ek screen par ek kaam.
2. Caregiver pehle set kare (family mode), buzurg sirf dekhe/dabaye.
3. Reminder awaaz tez, alag, aur option — bol kar sunaye "Goli ka time ho gaya".
4. Expiry hamesha bade rang mein (hara = theek, peela = paas, laal = khatm).
5. 112 bada call button + Medical ID (allergy, bimari, emergency numbers) home screen par.
6. Alarm fail na ho — iska dhyaan Phase 2/tech mein (04 file) sabse bada point hai.
