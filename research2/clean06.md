# Agent 06 report (cleaned)

Research kar raha hun — elderly UX, India data, caregiver features verify karke report dunga.
Pehle sources mile — ab voice, local language aur error-tolerance par aur gehara verify kar raha hun.
# MedExpert: Buzurg UX + Caregiver Research Report

## 1) Buzurgon ke liye mobile usability

- **Sabse bade do niyam — Simplify, aur controls ka size/distance badhao:** Age/vision/motor decline ke kaaran chhote, paas-paas buttons galti karate hain. JMIR ke 40 usability studies wale systematic review (60+ umr) ne in dono ko “golden rules” kaha. https://pmc.ncbi.nlm.nih.gov/articles/PMC10557006/
- **Font:** Bade font ki sifarish kai studies karti hain, par ek universal point-size nahi mila; bahut bada font bhi readability ghata sakta hai. https://www.frontiersin.org/journals/psychology/articles/10.3389/fpsyg.2022.931646/full Hong Kong elderly guide: kam-se-kam 18dp/pt ka bada option **ya** 200% tak resize, bina content/functionality khoye. https://www.digitalpolicy.gov.hk/en/our_work/digital_infrastructure/digital_inclusion/accessibility/promulgating_resources/application_design_guide/doc/elderly_friendly_design_guide_eng.pdf
- **Contrast:** WCAG normal text ke liye minimum **4.5:1**, bade text ke liye **3:1** deta hai. https://www.w3.org/TR/WCAG21/#contrast-minimum W3C ke older-users review me umr ke saath contrast sensitivity ghatna documented hai. https://www.w3.org/WAI/older-users/literature/ **Inference:** Dawa ke naam/time jaisi critical information ke liye 4.5:1 se aage, 7:1 target safe rahega.
- **Galti-maafi (error tolerance):** Har screen par saaf “back/exit/cancel”, galti par kaaran + sudhaar ka tareeka, submit se pehle summary/check, aur time-limit na/extend — ye elderly guide me WCAG 3.3.x se jode gaye hain. https://www.digitalpolicy.gov.hk/en/our_work/digital_infrastructure/digital_inclusion/accessibility/promulgating_resources/application_design_guide/doc/elderly_friendly_design_guide_eng.pdf W3C cognitive pattern bhi form-errors ko aasaani se undo/check karne ko kehta hai. https://www.w3.org/WAI/WCAG2/supplemental/patterns/o4p05-form-undo/
- **Touch/input:** Single-tap ko pinch/swipe jaise gestures par tarjeeh, keyboard kam, screen-edge ke paas controls avoid, aur turant saaf feedback sifarish hai. https://pmc.ncbi.nlm.nih.gov/articles/PMC10557006/ 2025 ke 132-study review ne bhi enlarged touch targets + voice interaction + error-tolerant interfaces ko upyogi paya. https://pmc.ncbi.nlm.nih.gov/articles/PMC12350549/
- **Voice aur bhasha:** Voice-only input ek RCT (60–90 saal, 57 log) me voice+button se tez/aasan nikla. https://pmc.ncbi.nlm.nih.gov/articles/PMC7551114/ Lekin dialect/pause par recognition fail hone ke cases bhi mile; participants ne voice ke saath touch fallback manga. http://www.cs.toronto.edu/dsli2014/submissions/Schlogl_chi2014_ws15_1.pdf JMIR guideline: saral/parichit/short bhasha, icons par text labels, conventional symbols assume mat karo. https://pmc.ncbi.nlm.nih.gov/articles/PMC10557006/
- **Seekhne me madad:** Likhit manual akela kam hai; video tutorial, step-by-step contextual help aur mumkin ho to face-to-face pehla demo behtar. https://pmc.ncbi.nlm.nih.gov/articles/PMC10557006/

## 2) India me buzurgon ka smartphone use

- **Data:** HelpAge India 2025 report ke mutabik 71% buzurg basic phone use karte hain, sirf 41% smartphone; 66% digital tools ko “too confusing” mante hain aur 51% galti karne se darte hain. https://www.helpageindia.org/wp-content/uploads/2025/06/The-India-Intergenerational-Bonds-INBO-HelpAge-India-Report-2025.pdf
- **Family help = asal support system:** India ke 59 buzurgon wali study me smartphone adoption aksar family sahaayata ke baad hui, par healthcare apps ka use minimal raha. https://doi.org/10.1080/01924788.2024.2440246 Punjab ke rural study me buzurg “warm experts” (younger family) par nirbhar rahte hain, English-programmed phone aur kam literacy, khaas taur par mahilaon ke liye, rukawat hai. https://doi.org/10.1177/20501579251378548
- **Madad ka tareeka:** Urban middle-class Indian seniors ki participatory study me trusted relative, visual/video explanation aur screen-share “Remote Help” ko text instructions par tarjeeh mili. https://dl.acm.org/doi/fullHtml/10.1145/3638380.3638393

## 3) Caregiver features — verified

- **Medisafe Medfriend (dawa-focused):** Buzurg khud dose mark kare to caregiver sirf view kare aur missed-dose alert mile — scheduled time ke lagbhag 1 ghante baad. Medfriend dose edit/mark nahi kar sakta. https://help-center.medisafe.com/en/articles/11793638-caregiver-guide-how-to-use-medisafe-to-manage-a-family-member-s-medications Dusra mode “Dependent Profile” me caregiver add/edit/mark kar sakta hai, par shared account credentials use hote hain. https://help-center.medisafe.com/en/articles/9708717-what-is-the-difference-between-medfriend-and-dependent-profiles
- **Apple Health Sharing:** Buzurg granular control se chun sakta hai ki kaunsa health data kiske saath share hoga, alerts/trends dekh sakta hai, aur sharing kabhi bhi rok sakta hai. https://support.apple.com/guide/iphone/share-your-health-data-iph5ede58c3d/ios Ye dose-confirmation system nahi hai; sharing/consent model hai. https://www.apple.com/newsroom/2021/06/apple-advances-personal-health-by-introducing-secure-sharing-and-new-insights/
- **Samsung SmartThings Family Care:** US Galaxy users ke liye schedule management, activity notifications, medication reminders aur location-based (arrive/leave place) alerts verify hue. https://news.samsung.com/us/samsung-smartthings-family-care-helps-caregivers-track-health **Inference:** MedExpert ko do-mode rakhna chahiye — (a) buzurg independent: caregiver ko sirf missed-dose alert (Medfriend-style), (b) buzurg dependent: caregiver edit kar sake — par shared-password ki jagah alag account + buzurg ki consent/revoke.

## 4) Design galtiyan jo app chhudwati hain

- BMJ Open scoping review me sabse aam rukawatein: usability samasya, sensory decline aur technology se anparichay. https://bmjopen.bmj.com/content/12/3/e054561
- Chhota font, complex navigation/menus, chhote touch targets frustration aur abandonment laate hain; galti ka darr anxiety badhata hai. https://pmc.ncbi.nlm.nih.gov/articles/PMC12350549/
- Isi ke ulta galtiyan: screen par bahut saare options, bina label abstract icons, sirf gesture par nirbharta, halka/sukshm feedback, chhota timeout, aur symbols (“?”, “→”) assume karna. https://pmc.ncbi.nlm.nih.gov/articles/PMC10557006/

## Open questions / not verified

- Bharatiya bhaashaon (Indic scripts) ke liye ideal font-size par India-specific tested standard **not verified** mila.
- Samsung Family Care ki India availability **not verified** hai.
- HelpAge 2025 ke % ka rural/urban aur gender breakdown is research me alag se **not verified** hai; design se pehle buzurg + caregiver ke saath 5–7 user tests **Inference:** sabse zaruri validation hoga.
