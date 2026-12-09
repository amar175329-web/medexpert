# 08 — DawaiSmart check (model test agent se + khud verify kiya)
Date: 2026-12-09 · Source page khud padhi gayi: https://dawaismart.com/terms-and-conditions.html

## Kya mila
1. **Drug-drug interaction daava:** Haan — Section 3 kehta hai platform "Drug-drug interaction information" aur "Drug-food interactions" provide karta hai. Dhyaan do: shabd "information" hai, "screening/guarantee" nahi.
2. **Saaf manaai bhi likhi hai:** Section 3 — platform medical advice NAHI deta, diagnose NAHI karta, dawai prescribe NAHI karta, licensed practitioner ki jagah NAHI hai.
3. **Medical disclaimer (Section 4):** Ye sirf medication management support tool hai; jaankari medical advice/diagnosis/treatment nahi hai; koi bhi medical faisla lene se pehle qualified professional se salah lo; emergency mein hospital/emergency services ko turant sampark karo.
4. **Liability (Section 8):** Company missed reminders, galat expiry alerts, health complications, technical failures ke liye zimmedar nahi — total liability sirf jo paisa user ne diya ho usi tak.
5. **Privacy (Section 6):** IT Act 2000, SPDI Rules 2011, aur DPDP Act 2023 (if applicable) ka zikr; health data sensitive personal data ke roop mein, consent par process.
6. **Pricing:** Is page par koi pricing nahi mili — **not verified.**

## MedExpert ke liye matlab
DawaiSmart ka tareeka hamare CAN DO / MUST NOT DO se mel khata hai: interaction **information** dena aur saath mein saaf disclaimer + "doctor se poochho" likhna. Lekin unki Section 8 wali line ("missed reminder ki zimmedari nahi") hamare liye sabak hai — reminder miss hona dawai miss hona hai, isiliye hum reliability ko design ke center mein rakhenge, disclaimer ke peeche nahi chhupenge.

## Model note (saboot)
- Sub-agent tool is session mein ab bhi purane cached model (mimo) se fail hua — server restart ke baad file wala naya model uthna chahiye.
- Fresh process `opencode run --model opencode/muse-ember-1.1-free --agent researcher` se test safal hua: agent ne Section 3/4 sahi padha, jawab diya — maine upar wali page khud kholkar usi ki pushti ki.
- Agent files (`~/brain/opencode/agents/*.md`) aur config (`~/.config/opencode/opencode.json`) dono ab `opencode/muse-ember-1.1-free` par hain, backups liye gaye hain. **Is session ke agents tabhi naye model par chalenge jab OpenCode restart hoga** (ya fresh process mein --model diya jaye).
