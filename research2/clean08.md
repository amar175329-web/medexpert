# Agent 08 report (cleaned)

Photo/OCR accuracy par gehra research kar raha hun — MIRAGE paper verify karke, printed strip, handwriting, lab report aur pill-ID ke alag-alag published numbers source URL ke saath la raha hun.
MIRAGE ke zero-shot numbers mil gaye — ab RxScribe (naye Gemini, Indian parcha), Koponen strip study aur pill-ID error rates verify kar raha hun.
# MedExpert — Photo/OCR/Prescription Reading Accuracy Report

Number kabhi akela mat likho: source, task, dataset aur metric alag-alag hain. Neeche har number usi study ke task ke saath hai.

## 1) Printed strip/box, haath-likhai parcha, lab report

**Printed packaging — Koponen et al., F1000Research 2024:** Task curved cardboard dawa-box par expiry/batch code ke character pehchanna tha, foil strip ka brand name nahi. Data: Finnish real packages, train ke liye 27 binarized images; R-CNN precision 91.1%, F1 80.9%; usi set par Tesseract precision 38.3%, F1 47.1%. Peer-review mixed tha: “1 approved with reservations, 1 not approved.” Bharatiya strip/box brand-name OCR ka bada peer-reviewed benchmark **not verified** mila. https://f1000research.com/articles/12-427

**Printed lab report — Ma et al., BMC Medical Informatics 2023, peer-reviewed:** Task scanned paper lab report se test name, result, unit, reference range nikalna. Data: Peking University First Hospital ki 153 reports; bahut kharab scan, jahan OCR 30% se kam tha, pehle hi hata diye gaye the. OCR average accuracy 93% — character 95%, detection-box 93%, line-formation 90%. Structured extraction F1 86% raha. Galti ka example: value 2.87 galat test item ke saath jud gaya. https://pmc.ncbi.nlm.nih.gov/articles/PMC10629084/

**Haath-likhai dawa list — Jacobs et al. 2026, peer-reviewed:** Dutch hospital me 33 logon ne 10 dawaiyon wali list haath se likhi; photo GPT models ko gaya. GPT-4.1 median score 38.5/40, GPT-4o 38/40, mini 34/40; scoring me naam, dose, frequency, route the. Dawa ke naam zyadatar sahi, lekin mushkil dose-instruction me galti: “as needed” 35%, timing-specific 27%, strength na likha ho to 14% galat. Yeh saaf bedside list thi, Indian doctor ka asli parcha nahi. https://pmc.ncbi.nlm.nih.gov/articles/PMC13241658/

## 2) MIRAGE paper verify karke — arXiv:2410.09729v2

**Yeh preprint hai; peer-reviewed publication not verified.** Dataset simulated tha: 1,133 doctors, 743,118 banayi hui records; filtering ke baad train 513,407, test 15,000; 21,075 brand-name pool. Asli mareezon ke parche par test nahi hua. https://arxiv.org/html/2410.09729v2

- **Zero-shot, bina fine-tune, usi simulated dataset par:** LLaVA 1.6 F1 2.00%, Gemini 1.5 Pro F1 5.53%, GPT-4o F1 7.57%. https://arxiv.org/html/2410.09729v2
- **Fine-tune karke saari jaankari** — vitals, diagnosis, dawai, dose aadi: Qwen-VL F1 lagbhag 7%, LLaVA average F1 adhiktam 40%, dawai-naam F1 49% tak seemit. https://arxiv.org/html/2410.09729v2
- **Fine-tune karke sirf dawai naam + dose:** LLaVA 1.6 F1 79.8%, Idefics2 F1 82%. Paper ke abstract me ise “82% accuracy” kaha gaya hai, results section me “F1 82%” — dono label ek jaise mat samjho. Naam ya dose ek bhi galat to poori dawai galat mani gayi. Rare dawaiyon par performance giri. https://arxiv.org/html/2410.09729v2
- Lekhak khud likhte hain: unki accuracy **“in no way deployable”** hai. https://arxiv.org/html/2410.09729v2

## 3) Gemini ke naye models — peer-reviewed banam blog/preprint

**Peer-reviewed, prescription-specific, naye Gemini par bharosemand number: not verified.** Crosilla et al. ka general handwriting benchmark *Journal of Documentation* 2025 me hai, par wah modern/historical English-French-German-Italian lines par hai, Indian parcha par nahi; usme Gemini-specific prescription number maine verify nahi kiya. https://arxiv.org/abs/2503.15195

**RxScribe Bench — arXiv preprint, Sep 2026; peer-reviewed nahi, industry authors:** 200 asli de-identified Indian outpatient prescriptions, har image par 3 cold runs. Gemini 3.1 Pro Preview: overall correctness F 66.97%, dawai-tables-only 55.06%, clinical+non-clinical fields 78.94% — lekin dawai binary grade thi aur baki fields ko ANLS se partial credit mila, isliye dono number seedha tulna-yogya nahi. Hallucination flat rate 14.75%, prati run 3.06 banayi hui entries; mushkil haath-likhai par delivered score 51.03%, saaf likhai par 69.48%. https://arxiv.org/html/2609.13280v1

**Blog, peer-reviewed bilkul nahi — AIMultiple:** 10 writers ke 100 cursive paragraphs, metric semantic similarity hai, dawai/dose accuracy nahi. Gemini 3 Pro Preview 1.00, Gemini 2.5 Pro 0.95 score. Yeh saaf paragraphs ka result asli parche par nahi lag sakta. https://aimultiple.com/handwriting-recognition

## 4) Loose goli pehchan — pill identification

**Heo et al., JMIR 2023, peer-reviewed:** Database retrieval task — photo ki goli ko Korea MFDS / US NLM database ki sahi goli se milana; features the aakaar, rang, form aur goli par chhapa imprint. Train/test me goli ke type alag the. Top-1 sahi: Korea 85.65%, US reference 74.46%; Top-3: 92.35% aur 88.70%. US consumer photos par Top-1 78% raha. Matlab Top-1 galti takreeban 14–26%, consumer par 22%. Bina imprint score ke Top-1 0% ho gaya — sirf safed-gol aakaar kaafi nahi. https://pmc.ncbi.nlm.nih.gov/articles/PMC9883737/

**NLM Pill Challenge 2016, Yaniv et al.:** 1,000 nayi goli test set me rakhi gayi theen; winner ka sahi jawab Top-5 me sirf 43% baar aaya. Printed capsule Top-5 74%, printed tablet 66%, embossed/debossed tablet sirf 34%. https://pmc.ncbi.nlm.nih.gov/articles/PMC5973812/

Bharatiya loose goli/photo database par published accuracy **not verified** mila.

## 5) Antim jawab: pakka ek accuracy % sahi nahi hoga

Evidence saaf hai ki ek number bhatkata hai: wahi MIRAGE dataset me Gemini 1.5 Pro zero-shot F1 5.53% tha https://arxiv.org/html/2410.09729v2 , jabki RxScribe me Gemini 3.1 Pro ka dawai-only score 55.06% aaya https://arxiv.org/html/2609.13280v1 — model, data aur grading sab badle. Lab report me character accuracy 95% thi, par structured F1 86% https://pmc.ncbi.nlm.nih.gov/articles/PMC10629084/ . MIRAGE simulated data par 82% par bhi lekhakon ne deploy se mana kiya https://arxiv.org/html/2410.09729v2 .

**Apna test zaroori hai:** Bharatiya foil strip/box, printed lab report aur alag-alag doctors ke asli parche par; phone photo, roshni, mudne/chamak alag-alag strata me. Dawaa-naam, strength, frequency ko field-wise exact match, banayi hui dawai/hallucination alag, aur “padh nahi paya” alag ginna hoga. User ko confirmation screen dikhana hoga; bina apne test ke “95% accurate” kehna evidence ke khilaf hoga.
