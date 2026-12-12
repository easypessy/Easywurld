# Easywurld for Schools — Waitlist & Pricing Strategy (Internal)

**Purpose:** the money and go-to-market logic behind the school-owner one-pager. How we price to win schools onto the waitlist, make real margin, and grow — without looking cheap forever.
**Status:** draft for decision. Prices in NGN. Verify FX-sensitive costs before committing.
**Companion docs:** `pitch-one-pager.md` / `pitch-one-pager.html` (what school owners see) · `school-saas-research-prompt-and-plan.md` (market research + master build prompt).

---

## 1. TL;DR — the offer structure

**"Founding 50" — a permanent rate lock, not a discount.**

| Element | Decision |
|---|---|
| Waitlist join | **Free**, no payment, no card. 1-minute form. |
| Public price anchor | Show full list prices on the page (₦75k / ₦150k / ₦250k per term) |
| Founding price | **67% off list, locked for life** while subscribed: ₦25k / ₦50k / ₦85k per term |
| Cap | **Exactly 50 schools. Never reopened.** Closes when full or on the stated date |
| Included free for founding schools | Setup, data migration, teacher training, WhatsApp support line |
| Billing | Per term (low friction). Pay per session = ~7% off |
| Lock boundary | Base plan only. SMS/WhatsApp credits, CBT, e-learning, domains sit outside the lock |
| Payment | Collected at onboarding (before the term it covers) — never before we can deliver within ~60 days |

**Why this shape:** early-stage SaaS pricing research (2026) is consistent — founding offers convert when they are (a) framed as a *rate lock* ("your rate never changes even when we raise prices"), (b) priced 30–50%+ below a **visible** list price, (c) capped by a real, never-reopened number of spots, and (d) bundled with access and service, not just a discount. Schools are term-billed and price-sensitive (most NAPPS schools are low-fee), so pay-per-term + a deep-but-capped founding rate is the considerate entry; list price at 3× founding carries the business from school #51.

---

## 2. What the research says (2026)

1. **Frame it as a permanent rate lock, not a discount.** "The rate you lock in today is your rate permanently — even when we raise prices at public launch." Founding price 30–50% (up to ~65% in price-sensitive markets) below planned public price. — [Bright Curios: From Waitlist to Revenue](https://brightcurios.com/waitlist-to-revenue-converting-interest-cash-30-days/), [All Innovativ: Founding Member Pricing](https://allinnovativ.com/tools/pricing-strategy/founding-member-pricing)
2. **Put the list price on the page.** The discount needs an anchor. "Your first pricing page is a hypothesis, not a commitment" — ship the number with a review date attached. — [Favors.dev: How to Price a SaaS Product Early](https://favors.dev/blog/how-to-price-your-saas-early)
3. **Hard cap 20–50 spots, never reopen it.** "If you quietly extend it to 200 when spot 51 shows interest, you lose the thing that made the offer valuable." Combined scarcity (spots + date) converts best — but only if both are genuine. — [Welaunch: The Launch Pricing Playbook 2026](https://www.welaunch.sh/blog/the-launch-pricing-playbook-2026-early-bird-discounts-founding-member-deals-and)
4. **Write the boundary in plain language:** what the locked rate covers (base product at stated limits) and what it doesn't (usage-based items, add-ons). Otherwise you argue about it for years. — [Favors.dev](https://favors.dev/blog/how-to-price-your-saas-early)
5. **Make the waitlist itself valuable:** founding pricing + influence on the roadmap + direct access. That pre-qualifies signups. Warm-list conversion benchmark to paying: 5–10%. — [LaunchBuff: Waitlists that convert](https://launchbuff.com/blog/how-to-build-pre-launch-waitlist)
6. **Never collect money without a delivery date inside ~60 days.** Structure as pre-sale with clear refund policy, or keep the waitlist free and charge at onboarding (our choice). — [Bright Curios](https://brightcurios.com/waitlist-to-revenue-converting-interest-cash-30-days/)
7. **Three tiers, not five.** Every extra column adds decision cost and subtracts conversions. — [Favors.dev](https://favors.dev/blog/how-to-price-your-saas-early)
8. **Later price rises:** grandfather the founding cohort permanently, raise prices for new customers first, give 30 days' notice, say what the increase funds. Most churn blamed on price rises is caused by surprise. — [Favors.dev](https://favors.dev/blog/how-to-price-your-saas-early)
9. **The channel is NAPPS.** The National Association of Proprietors of Private Schools is the apex body of 40,000+ private schools in Nigeria; its Lagos chapter signs MoUs with edtech partners (SchoolTry 2020; DLN 2025). Partner at chapter level, don't cold-call 40,000 schools. — [Punch: NAPPS Lagos × DLN $1bn MoU](https://punchng.com/lagos-private-schools-owners-us-firm-sign-1bn-mou-on-ai-initiative/), [SchoolTry × NAPPS](https://blog.schooltry.com/2020/08/23/schooltry-and-napps-sign-historic-agreement-on-digitalization-of-education-delivery-in-nigeria/)
10. **Payments are cheap for schools.** Paystack's education pricing: **0.7% capped at ₦1,500** on local cards (flat ₦300 other channels) vs the standard 1.5% + ₦100 — a real selling point for fee collection. — [Paystack Transactions Pricing](https://support.paystack.com/en/articles/2130306)

---

## 3. The pricing structure (recommended)

### 3.1 Plans (per school, per term, NGN)

| Plan | Students | **Founding price** | Per student (founding) | List price (from launch) | Per student (list) | Founding session (3 terms) |
|---|---|---|---|---|---|---|
| Starter | up to 150 | **₦25,000** | ~₦167 | ₦75,000 | ~₦500 | ₦70,000 |
| Standard | up to 400 | **₦50,000** | ~₦125 | ₦150,000 | ~₦375 | ₦140,000 |
| Growth | up to 800 | **₦85,000** | ~₦106 | ₦250,000 | ~₦312 | ₦240,000 |
| Enterprise | 800+ / multi-campus | custom | — | from ₦350,000 | — | — |

- Per-student pitch line for owners: **"From ~₦167 per student per term — less than an exercise book."**
- Session prepay (3 terms) ≈ **7% off** termly — improves our cash flow, feels like a win for them.
- Student cap: +20% grace band (a school at 175 students on Starter gets a friendly upgrade conversation, not a hard block).

### 3.2 Add-ons (this is where "gain" compounds — outside the rate lock)

| Add-on | Price | Notes |
|---|---|---|
| SMS / WhatsApp credits | Cost + 15–20% margin | Pass-through billing; schools buy bundles; top-ups repeat monthly |
| CBT exam module | ₦50,000–₦100,000/term | Biggest attach opportunity (target 30% of schools) |
| E-learning / video lessons | ₦50,000/term or per-student | Phase 3 |
| Data migration (non-founding) | ₦30,000–₦200,000 | Free only for Founding 50 |
| Onboarding training (non-founding) | ₦20,000–₦50,000/session | Free only for Founding 50 |
| Custom domain / branding | ₦15,000–₦25,000/year | Recurring |
| Transport / GPS, payroll | Priced later | Phase 3 |

### 3.3 Why 67% off is still "gain"

- Cost to serve a small school ≈ **₦5,000–₦9,500/term** (see §4) → **62–80% gross margin even at the founding price**.
- The founding discount is **capped marketing spend**, not an ongoing policy: exactly 50 schools, never reopened.
- Maximum exposure if all 50 stay 3 years ≈ 50 × ₦450k ≈ **₦22.5M of "discount"** — which buys 50 reference logos, NAPPS credibility, case studies and referrals. Compare: that's roughly the cost of one decent national ad campaign, with far better proof.
- Every school **after #50 pays list price**, and add-ons/credits carry extra margin forever.

---

## 4. Unit economics (estimates — re-validate at pilot)

### 4.1 Cost to serve per school (≤150 students), per term

| Cost item | Estimate / term | Notes |
|---|---|---|
| Hosting + database (marginal) | ₦1,500–₦3,000 | Shared infra (Vercel + managed Postgres); marginal cost per school is tiny |
| Email / notifications | ₦200–₦500 | Transactional volume is low |
| Support & success | ₦3,000–₦6,000 | WhatsApp support + amortized training. **This is the real cost — control it with training, templates, and one "school champion" admin per school** |
| Payment processing | ₦0 to us | Paystack takes 0.7% (edu) from the school/parent side; or "pass fees to customer" |
| SMS/WhatsApp credits | ₦0 (margin center) | Pass-through + 15–20% |
| **Total** | **~₦5,000–₦9,500** | |

- **Gross margin:** 62–80% at founding prices · 87–93% at list prices.
- **LTV:CAC** (target CAC ≤ ₦15k/school via NAPPS + referrals + WhatsApp, minimal ads): founding school ≈ ₦225k over 3 years → **~15:1**; list-price school ≈ ₦675k → **~45:1**. Both healthy; the point of the founding discount is speed and proof, not margin.

### 4.2 Fixed costs & breakeven

- Early fixed tooling can run near zero (generous free tiers) and roughly ₦100k–₦250k/month once real (hosting, database, email, monitoring, WhatsApp API line).
- Founding school contributes ~₦5k–₦7k/month of margin → **~20 founding schools ≈ breakeven**; 50 = comfortable; list-price schools are pure growth on top.

### 4.3 Revenue scenarios (per session = 3 terms)

| Session | Schools | Blended rate | Subscription / session | Add-ons | Total |
|---|---|---|---|---|---|
| 1 (establish) | ~25 founding + 5 early list | ₦45k / ₦100k per term | ~₦4.9M | ~₦0.3M | **~₦5M** |
| 2 (grow) | 50 founding + 40 new (list) | ₦45k / ₦90k | ~₦17.6M | ~₦2.5M | **~₦20M** |
| 3 (scale) | 55 founding + 120 new | ₦45k / ₦95k | ~₦41.6M | ~₦7M | **~₦49M** |

Assumptions: blended founding ~₦45k/term (mix of tiers), list cohort blended ₦90–₦100k with upsells, add-on attach rising 15%→30%. These are planning ranges, not promises.

---

## 5. Establish → grow → scale

**Phase 0 — Establish (now → 6 weeks):**
- Ship the one-pager + waitlist page. Run "Founding 50" counter.
- NAPPS Lagos chapter meetings (2/month): 15-min demo + printed one-pager. Ask for a chapter-endorsed member offer (the SchoolTry/DLN precedent shows the door is open).
- Thursday live demo (30 min) for waitlist signups. WhatsApp nurture: 3 messages (pain story → demo invite → founding scarcity).
- Target: **150 waitlist schools in 60 days**, 40+ demos, 25–30 founding signups before term start.

**Phase 1 — Prove (first term):**
- Onboard the Founding 50 in waves 2–4 weeks before term starts. Free migration + training.
- Collect 10 testimonials + 3 case studies ("report cards in 1 day", "fee defaults down X%").
- Referral program: both schools get ₦10,000 term credit. Founding schools are the salesforce.

**Phase 2 — Grow (6–18 months):**
- New schools at list price. Founding cohort untouched (always).
- Attach push: CBT (₦50k–₦100k/term), WhatsApp/SMS credit bundles.
- NAPPS MoU (state level), then neighbouring states. Meta ads (₦50k–₦100k tests) targeting proprietors.

**Phase 3 — Scale (18 months+):**
- Multi-campus/enterprise, per-student pricing at volume, e-learning, transport, payroll. A low-cost "school-in-a-box" tier for one-room schools if volume play is attractive.

---

## 6. Waitlist playbook

**Form (1 minute):** school name · proprietor name · WhatsApp/phone · email · LGA/state · number of students · current method (paper/Excel/other software) · biggest headache.

**Channels ranked:**
1. **NAPPS chapter meetings & WhatsApp groups** — warmest path; one chapter endorsement beats 1,000 cold DMs.
2. **School visits with the printed one-pager** — owners buy in person; the one-pager is the leave-behind.
3. **Referrals from founding schools** — ₦10k credit both ways.
4. **Meta (FB/IG) ads, ₦50k–₦100k test** — Lagos proprietors, interest targeting; measure cost/waitlist signup (target < ₦1,000).
5. **Thursday live demos** — "See your next term's report cards in 15 minutes."

**Conversion math (targets):** 150 waitlist → 40 demos (27%) → 28 founding (70% of demos). Warm-list purchase benchmark is 5–10%, so anything above that is the demo + scarcity working.

**Timing:** sell "before your next term" — onboarding waves land 2–4 weeks before term start (roughly Sept / Jan / Apr streams). Never promise go-live dates we can't hit.

---

## 7. Guardrails (protect the gain, keep the promise)

1. **The cap is sacred.** 50 founding schools, never reopened — even for the proprietor's cousin.
2. **The lock is permanent for the founding cohort** on the base plan. If a founding school stays, their rate never changes. Period.
3. **Lock boundary on the page in plain words:** SMS/WhatsApp credits, CBT, e-learning, custom domains, and services are priced separately and can change.
4. **No money before readiness.** Waitlist = free. First term payment collected at onboarding with a delivery date inside 60 days.
5. **Future price rises:** new customers first, 30 days' notice to existing non-founding customers, founding cohort untouched. Say what the increase funds.
6. **Fair use:** student cap + 20% grace band → upgrade talk. Support capped at reasonable use; heavy migration projects are paid.
7. **Inflation/FX:** review list prices annually for *new* customers only; keep the promise to old ones (trust is the moat).

---

## 8. Risks & responses

| Risk | Response |
|---|---|
| Schools expect "free" (SchoolKit is free ≤100 students) | Don't chase free. Win on full suite + service + security. Position per-student line ("less than an exercise book") |
| Support load eats margin at founding price | One training session + templates + one champion admin per school; WhatsApp office hours instead of on-site visits |
| Naira inflation raises USD tooling costs | Add-ons & credits (priced often) carry the margin; annual list-price review for new customers |
| Founding rate becomes "the real price" psychologically | Always show list price and the "you save 67%" line; visibly close the offer at 50 |
| Slow waitlist conversion | Demo-first selling; NAPPS endorsement; if < 100 signups in 60 days, the offer or message needs work — run 5 owner discovery calls |

---

## 9. Sources

- https://brightcurios.com/waitlist-to-revenue-converting-interest-cash-30-days/
- https://www.welaunch.sh/blog/the-launch-pricing-playbook-2026-early-bird-discounts-founding-member-deals-and
- https://favors.dev/blog/how-to-price-your-saas-early
- https://launchbuff.com/blog/how-to-build-pre-launch-waitlist
- https://allinnovativ.com/tools/pricing-strategy/founding-member-pricing
- https://punchng.com/lagos-private-schools-owners-us-firm-sign-1bn-mou-on-ai-initiative/
- https://blog.schooltry.com/2020/08/23/schooltry-and-napps-sign-historic-agreement-on-digitalization-of-education-delivery-in-nigeria/
- https://support.paystack.com/en/articles/2130306
- Competitor pricing benchmarks: `school-saas-research-prompt-and-plan.md` §4 (Nersapp, SchoolKit, SAFSIMS, Skoolrithm, EduSync, Edunile, SchoolOS, ResultForSchools)
