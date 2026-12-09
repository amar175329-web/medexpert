# 03 — Photo se dawai pehchanna, Gemini accuracy, Indian label/report, verified data sources
Date: 2026-12-09 · Har claim ke saath source. Accuracy ka koi pakka number na mile to seedha **not verified** likha hai — banaya nahi hai.

## 1. Photo se kya reliably padha ja sakta hai?

### A. Printed strip / box (chhapa hua label) — RELATIVELY SAFE
- Indian dawai ke dabbe/strip par manufacturer ka naam, **batch number, aur expiry date** chhapa hona kanoon ka hissa hai (Drugs Rules, 1945). Official CDSCO PDF: https://cdsco.gov.in/opencms/resources/UploadCDSCOWeb/2022/drug_rules/Drugs%20Rules,%201945%20(1).pdf
- Matlab: strip/box ki saaf photo se **naam, strength, batch, MFG/EXP** padhna technical roop se sahi disha hai — printed text hai, guess nahi.
- Lekin: photo dhundli ho, strip mudi ho, font chhota ho to galti hogi. Isiliye **manual confirm screen zaroori** hai (owner ne bhi 1+2 dono chune hain: photo auto-read + haath se sahi karo).

### B. Loose goli (bina strip ke tablet) — RISKY, pakka na karo
- Published research kehta hai pill-pehchan apps ki accuracy **alag-alag hai, bharosa nahi kiya ja sakta**: "Many pill identification applications are available... but their accuracy varies." Source: https://onlinelibrary.wiley.com/doi/10.1002/jppr.1409 (Journal of Pharmacy Practice and Research)
- Ek hospital study mein photo-collection se 14 dawaiyon mein se **3 galat pehchani gayin (21.4%)** kyunki ek jaisi dikhne wali goliyan thi. Source: https://link.springer.com/article/10.1007/s40264-017-0544-z
- Purane NLM Pill Image Challenge mein capsules 94% queries mein pehle 40 results mein aaye the — ye purana dataset result hai, asal zindagi ki guarantee **nahi** hai. Source: https://pmc.ncbi.nlm.nih.gov/articles/PMC5973812/
- **Siddhant: Loose goli ki photo se "ye dawai hai, le lo" kabhi pakka mat bolo.** Sirf strip/box photo par bharosa, loose goli par "pehchan pakki nahi, strip ki photo lo ya pharmacist ko dikhao".

## 2. Gemini vision — kya official docs kehte hain, accuracy?
- Official Gemini doc-processing documentation kehta hai models text ke saath-saath **visual/document content bhi samajhte hain** (PDF, image, spreadsheet). Source: https://ai.google.dev/gemini-api/docs/document-processing
- Document understanding capability page: https://docs.cloud.google.com/gemini/platform/models/capabilities/document-understanding
- Pricing page (time ke saath badalta hai, build time par dobara check): https://ai.google.dev/gemini-api/docs/pricing
- **Indian medicine-strip / prescription / lab-report par Gemini ki published accuracy %: NOT VERIFIED.** Is research mein koi bharosemand published number nahi mila (na Google ki taraf se medicine-label accuracy, na koi peer-reviewed study). Koi bhi % jo bole wo andaza hoga.
- **Iska matlab:** Phase 3 mein apni chhoti test-list banani padegi — 50–100 asli Indian strips/reports ki photo dekar galti ginna padega. Bina test ke launch nahi.

## 3. Indian label formats (kaanoon kya kehta hai)
- Schedule H/H1 dawaiyon ke label par manufacturer, batch, expiry zaroori — upar CDSCO PDF source.
- Schedule H1 dawai par **laal rang mein "Rx" nishan left-top corner mein** hona chahiye. Source (PIB): https://pib.gov.in/newsite/PrintRelease.aspx?lang=2&reg=48&relid=101251
- Generic (salt) naam brand naam ke saath-saath bada chhapne ka rule — secondary source: https://vibcare.co.in/generic-brand-name-schedule-h-labelling-rules-india — **official gazette se confirm: not verified** (Phase 2 mein lawyer/CDSCO PDF se check hoga).
- Practical note: EXP aksar "EXP 12/26" jaise short format mein hota hai, MFG alag jagah — photo reader ko dono jagah dekhna padega, aur user ko confirm karana padega.

## 4. Reports / parcha padhna (India)
- Doctor ke parcha: printed letterhead, haath ki likhai, ya dono mix — **formats ki ginni/market-share ka data: not verified.**
- Lab report: aksar table format (test naam, value, normal range) — ye aam jaankari hai, survey-source **not verified**.
- Gemini document samajh sakta hai (official doc upar), lekin **haath ki likhai wale parcha par accuracy: not verified.** Haath ki likhai sabse risky hai.
- Design rule: Report se jo nikale use **hamesha original photo ke saath** dikhao taaki user milan kar sake; galat padhe to turant tikkaara (edit) ka rasta do.

## 5. Verified medicine data sources + licence (sabse mushkil hissa)
| Source | Kya data | Licence / use | Source URL |
|---|---|---|---|
| CDSCO / Drugs Rules 1945 | Kanoon + label rules (database nahi) | Data reuse ka licence **not verified** | https://cdsco.gov.in/opencms/resources/UploadCDSCOWeb/2022/drug_rules/Drugs%20Rules,%201945%20(1).pdf |
| RxNorm (USA, NLM) | US dawaiyon ke naam/codes | Full download ke liye **free UMLS licence** chahiye; kuch proprietary hisso ke liye alag licence | https://nlm.nih.gov/research/umls/rxnorm/faq.html , https://nlm.nih.gov/research/umls/rxnorm/docs/termsofservice.html |
| openFDA (USA) | US FDA ka open data (label, adverse events) | ✅ **Round 2 mein pakka hua (galti sudhaari gayi): CC0 public domain — commercial use allowed** (GMDN jaise kuch hisso par alag shartein). Lekin data US ka hai, India ka nahi | https://open.fda.gov/license |
| 1mg / PharmEasy ki dawai jaankari | India ki brand/salt jaankari attractive hai | **Licence: not verified** — inka data uthakar commercial app mein daalna risky ho sakta hai; permission/company terms check zaroori | Company terms is research mein verify nahi hue |
| Jan Aushadhi / e-Aushadhi jaise sarkari lists | India mein registered/generic dawaiyan | **not verified** — is research mein licence confirm nahi hua | — |
| DrugBank, WHO ATC | Reference classification | **not verified** in this research | — |

**Implication (recommendation):** V1 ke liye kisi bade database par depend mat karo. **User ki apni di hui jaankari (photo + uska confirm) hi source of truth rakho.** Bahar ka data sirf madad ke liye (salt naam milan) baad mein socho, licence pakka karke.

## 6. V1 ke liye sifarish
1. Sirf **strip/box photo** se auto-read; loose goli pehchan v1 mein **nahi**.
2. Har auto-read ke baad **confirm screen**: naam, strength, expiry, batch bada bada dikhega, user sahi karega.
3. Expiry padh na paaya to sawal bhi mat banao — **manual bharna maango**.
4. Report/parcha upload: summary dena theek hai lekin har line ke saath **original file** rakho, uncertainty dikhao ("ye sahi padha hai pakka nahi hai").
5. Launch se pehle apni test-list se accuracy naapo (upar point 2).

## Sources
Bullets mein diye URL hi sources hain. Jahan "not verified" hai wahan koi claim nahi kiya gaya.
