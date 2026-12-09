# Round5 Agent 11 (cleaned)

Sirf diye gaye 6 App Store pages fetch kar raha hoon — INR monthly/yearly, lifetime, free limits check karke table banaunga.
# Report — App Store IN listings pricing check

Fetched pages me kisi bhi app ke liye INR monthly/yearly amount nahi mila. Jo plan ka naam listing text me likha hai, uska amount `not verified` rakha gaya hai. USD ko INR me convert nahi kiya gaya.

## Findings

**1. Medisafe Pill Reminder**
- Monthly INR: `not verified`
- Yearly INR: `not verified`
- Lifetime: `not verified` (listing text me mention nahi)
- Free limits: `not verified` (numeric limit listing me nahi likhi)
- Source: https://apps.apple.com/in/app/medisafe-pill-reminder/id573916946

**2. Medlet: Medicine Cabinet**
- Monthly INR: `not verified` — monthly plan ka naam likha hai, amount nahi
- Yearly INR: `not verified` — “yearly plan with a 7-day free trial” likha hai, amount nahi
- Lifetime: Haan, option hai — “one-off lifetime purchase” likha hai; amount `not verified`
- Free limits: Haan, likhi hain — “up to 15 packs, 15 AI scans a month (a shelf scan uses 3), … 2 places and 2 people”
- Source: https://apps.apple.com/in/app/medlet-medicine-cabinet/id6757743946

**3. MyCabinet: Medicine Management**
- Monthly INR: `not verified`
- Yearly INR: `not verified`
- Lifetime: `not verified` (listing text me mention nahi)
- Free limits: `not verified` (numeric limit listing me nahi likhi)
- Source: https://apps.apple.com/in/app/mycabinet-medicine-management/id6450606680

**4. MyMeds: Pill Refill Tracker**
- Monthly INR: `not verified`
- Yearly INR: `not verified`
- Lifetime: `not verified` (listing text me mention nahi)
- Free limits: `not verified` as numeric limit — sirf “The Premium version removes ads” likha hai
- Source: https://apps.apple.com/in/app/mymeds-pill-refill-tracker/id6759520324

**5. Medication Reminder | Medica**
- Monthly INR: `not verified`
- Yearly INR: `not verified`
- Lifetime: `not verified` (listing text me mention nahi)
- Free limits: `not verified` (numeric limit listing me nahi likhi)
- Source: https://apps.apple.com/in/app/medication-reminder-medica/id6447182177

**6. Medication Reminder & Tracker**
- Monthly INR: `not verified`
- Yearly INR: `not verified`
- Lifetime: `not verified` (listing text me mention nahi)
- Free limits: Exact number `not verified` — Premium features me sirf “Unlimited Medications & Reminders”, “No Ads”, “Custom Reminders” likha hai
- Source: https://apps.apple.com/in/app/medication-reminder-tracker/id1488082275

Open question: IN listing ke fetched text me In-App Purchase amounts nahi mile, isliye app ke andar ya Apple IAP section se alag verification lagegi.

| App | Monthly INR | Yearly INR | Lifetime option | Free limits listing me likhi hain? | Source |
|---|---|---|---|---|---|
| Medisafe Pill Reminder | not verified | not verified | not verified | not verified | https://apps.apple.com/in/app/medisafe-pill-reminder/id573916946 |
| Medlet: Medicine Cabinet | not verified | not verified | Haan — “one-off lifetime purchase” likha hai, amount not verified | Haan — 15 packs, 15 AI scans/month, shelf scan = 3, 2 places, 2 people | https://apps.apple.com/in/app/medlet-medicine-cabinet/id6757743946 |
| MyCabinet: Medicine Management | not verified | not verified | not verified | not verified | https://apps.apple.com/in/app/mycabinet-medicine-management/id6450606680 |
| MyMeds: Pill Refill Tracker | not verified | not verified | not verified | not verified — sirf Premium removes ads likha hai | https://apps.apple.com/in/app/mymeds-pill-refill-tracker/id6759520324 |
| Medication Reminder \| Medica | not verified | not verified | not verified | not verified | https://apps.apple.com/in/app/medication-reminder-medica/id6447182177 |
| Medication Reminder & Tracker | not verified | not verified | not verified | Exact number not verified — Premium me Unlimited Medications & Reminders likha hai | https://apps.apple.com/in/app/medication-reminder-tracker/id1488082275 |
