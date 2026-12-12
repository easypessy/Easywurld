# Is ₦167/Student/Term Sustainable? — Deep-Dive (Dec 2026)

**Question:** "Is the price sustainable — ₦167 per student? See what others are charging, what they do, and what we can also add."
**Short answer:** ₦167 is sustainable **only as the capped Founding-50 price at full plan size** — it is a marketing floor, not our average. The real business runs on list price (mid-market) + add-ons. The exam-question-bank idea is a strong yes — it is the best add-on in this market.

---

## 1. The ₦167 number — what it actually is

₦167 appears only at the **top of the Starter band**: ₦25,000 ÷ 150 students. Per-student revenue rises fast for smaller schools on the same plan:

| Students on Starter (₦25,000/term) | Effective ₦/student/term | Gross margin (cost ~₦5k–9.5k/term) |
|---|---|---|
| 50 students | ₦500 | 62–80% |
| 100 students | ₦250 | 62–80% |
| 150 students | **₦167** | 62–80% |

At **list price** (₦75,000 Starter) the same maths gives ₦500/student at 150 students — solidly mid-market. So:

- **Sustainable as a capped founding offer (max 50 schools)? YES.** Even at ₦167 we keep 60–80% gross margin; the cap makes the discount fixed marketing spend (max ~₦22.5M exposure over 3 years — see `waitlist-pricing-strategy.md` §3.3).
- **Sustainable as the everyday price for everyone? NO.** Support cost grows with school count; low-fee schools need hand-holding. Selling everyone at ₦167 would starve the service team and the roadmap.
- **Rule:** the pitch advertises "from ~₦167" as the hook; every conversation with a non-founding school quotes list price.

## 2. What others are charging (Dec 2026 check) — and what they include

| Competitor | Price model | Effective ₦/student/term (typical) | What's included | What's EXTRA (their margin) |
|---|---|---|---|---|
| **Nersapp** | Core free; pay per use | ₦230/active student (results only) | Students, staff, attendance, fees, admissions, parent access | Result generation ₦230/student; SMS extra |
| **ResultForSchools** | Per active student | **₦150** (core + results) | Records, attendance, CA/exams, report cards, broadsheets | Finance/Paystack, payroll, **CBT w/ question banks**, certificates — all paid add-ons |
| **SchoolKit** | Flat tiers (free ≤100) | ₦225 (≤200) → ₦150 (≤1,200) | Paystack, report cards, attendance, offline mode, WAEC/NECO grading, OTP parent login | SMS/WhatsApp. Also runs "first 50 schools free forever + price locked for life" (same play as us) |
| **Skoolrithm** | Per active student | ₦1,500 / ₦2,500 / ₦3,500 | 4 portals, AI timetable, bursar accounting, report cards; ₦2,500 tier incl. 60 SMS credits/student | SMS beyond credits (₦10/credit). 200-student school pays ₦300k–₦700k/term |
| **SAFSIMS (FlexiSAF)** | Per student (free ≤50) | ₦1,000–₦3,000 | Academics, fees, attendance, comms, dashboards | CBT/quizzes on higher plans only |
| **EduSync** | Flat tiers | ~₦333 (≤150) → ₦140 (≤500) | WAEC/NECO grading, Paystack, WhatsApp (Termii), OTP portal, PWA | SMS/WhatsApp credits |
| **Topweb** | ₦25k/month OR ₦4M buy-out | ~₦500–₦750 | Full SIS + fees + report cards + portal | **CBT module from ₦100k**, parent app ₦150k, website ₦200k |
| **SchoolOS / Edunile** | Flat tiers | ₦150–₦670 | Core admin + academics + fees | SMS credits, extras |

**What the table tells us:**
1. The market floor is **₦150–₦230/student** (Nersapp, ResultForSchools) — but those charge for results/CBT **on top**. Full-suite players sit at **₦225–₦3,500**.
2. **Everyone monetises add-ons** (SMS credits, CBT, certificates, payroll). Our model is the industry model.
3. SchoolKit's "first 50 schools, price locked for life" proves the founding-lock play works in this market; we differentiate on **service + security + Exam Prep**.
4. Our **list price** (₦312–₦500/student at band tops) is honestly mid-market. Our **founding price** (₦106–₦167) is deliberately at/below the floor — for 50 schools only.

## 3. The exam-prep question bank — verdict on your idea

**Yes — build it. It is the smartest add-on in this market.** One question-bank asset powers three revenue lines:

| Revenue line | Who pays | Price benchmark (2026 market) | Suggested price |
|---|---|---|---|
| **School CBT module** (set tests & mock exams from the bank, auto-marked) | Schools | Topweb CBT add-on ₦100k; ResultForSchools CBT paid extra | ₦50,000–₦100,000/term or ₦500–₦1,000/student/term |
| **Student self-practice** (WAEC/JAMB/NECO practice with explanations) | Students/parents directly | CorrectMe ₦1,000/month; Prep50 ₦2,000–₦2,500/month; ExamPadi ₦4,000/year; Kinteron ₦2,000 one-time unlock | ₦2,000–₦4,000/exam-year per student (or ₦1,000/month) |
| **Premium scholarship/international track** (SAT, IGCSE, IELTS/TOEFL, scholarship aptitude) | Parents (premium) | SAT prep programmes ₦150,000–₦500,000; IGCSE tutoring ₦40,000–₦150,000/month/subject; IGCSE past-paper packs ₦5,000–₦10,000 | ₦15,000–₦50,000/student per track |

**Why it's smart:**
- Parents pay for **exam success** far more readily than for school admin software — this sells itself.
- It differentiates us from SchoolKit/Skoolrithm (neither has a serious question bank).
- The same bank powers the school CBT module in the master plan (Part 6) — one asset, three products.
- Nigeria's exam-prep apps prove demand: Prep50 advertises 50,000+ questions, Kinteron 90,000+, ExamPadi 20,000+ — **depth of bank is the moat**.

**Build economics:**
- Target ~20,000 questions for a credible bank across WAEC/JAMB/NECO/BECE + SAT/IGCSE/scholarship aptitude.
- Author with subject experts (teachers, NYSC corps members) at ~₦100–₦500/question → ~₦2M–₦10M to build the full bank. Start with 2,000–5,000 questions in high-traffic subjects (Maths, English, Biology, Chemistry, Physics, Economics, Government).
- **We have shipped the foundation:** `exam-bank/` contains the production schema (`schema.sql`) and 50+ original starter questions across JAMB, WAEC, NECO, scholarship aptitude, SAT and IGCSE.

**Licensing rule (non-negotiable):**
- Write **original** questions modelled on exam patterns and syllabi. Every question is tagged `source: original`.
- Do **NOT** scrape or resell official WAEC/JAMB/NECO papers — those are copyrighted. (Many "past question" apps operate in a grey zone; we stay clean.)
- If we later license real past questions, do it in writing with the exam bodies or licensed publishers.

## 4. Other things we can add (menu, in order of value)

1. **Exam Prep / CBT question bank** — see §3 (do this first)
2. **SMS/WhatsApp credit bundles** — cost + 15–20% margin (industry standard)
3. **Certificates & transcripts with online verification** — ResultForSchools sells this; schools love it (₦20k–₦50k/term or per document)
4. **Custom report-card templates** (school branding) — ₦25k one-time
5. **Payroll & staff clock-in** — Phase 2/3
6. **Transport/GPS** — Phase 3

## 5. Sources

- https://correctme.com.ng/ (student CBT practice, ₦1,000/month)
- https://prep50.ng/ (₦2,000–₦2,500/month app; books ₦5,000–₦13,000; 50,000+ questions)
- https://kinteron.com/ (90,000+ past questions; ₦2,000 one-time unlock; desktop CBT ₦2,000/activation)
- https://exampadi.systemcog.cc/ (₦4,000/year; 20,000+ questions; AI theory grading)
- https://skoolrithm.tech/ (₦1,500–₦3,500/student/term)
- https://www.headteacher.ng/best-school-management-software-nigeria-2026/ (Nersapp, SchoolKit, SAFSIMS, SchoolOS, Edunile, SchoolViewers pricing)
- https://www.schoolkit.ng/ (flat tiers + pioneer lock-for-life offer)
- https://liners.com/resultforschools (₦150/active student core + add-ons incl. CBT)
- https://www.topwebtechnologies.net/school-management-software.html (₦25k/month or ₦4M; CBT add-on ₦100k)
- https://bossbot.uk/blog/whatsapp-tutor-nigeria (SAT prep ₦150k–₦500k; IGCSE tutoring ₦40k–₦150k/month; tutoring centre ₦25k–₦60k/term)
- https://www.nigeriaprivateschools.com/index.php/en/post-detail/40/Full-Breakdown-of-IGCSE-Fees-in-Nigeria (IGCSE fees; past-question packs ₦5k–₦10k)
- https://www.scholarshipregion.com/ielts-exam-in-nigeria/ (IELTS registration ₦139k–₦285k)
- Also: `school-saas-research-prompt-and-plan.md` §4 (full competitor benchmarks), `waitlist-pricing-strategy.md` (founding-offer mechanics & unit economics)
