# School Management SaaS for Nigerian Primary & Secondary Schools
## Research, Master Build Prompt, Pricing, and Build Plan

**Prepared:** 2026-12-11  
**Target market (initial):** Nigerian private primary and secondary schools  
**Long-term market:** Schools across multiple countries  
**Product type:** Multi-tenant SaaS (one platform, many schools, strict data isolation)

---

## 1. Research Summary (What We’re Working With)

This section consolidates market, competitor, regulatory, and product research so we can move fast with clear assumptions.

### 1.1 Market reality (Nigeria)

**Who buys:** Private nursery, primary, and secondary schools (owners/proprietors, administrators, bursars). Public-school procurement is different and slower.

**Current operating reality in many schools:**
- Student records in notebooks, Excel sheets, and paper files.
- Results compiled manually in Excel/Word; report-card errors are common.
- Fees tracked in ledgers or spreadsheets; reconciliation is painful.
- Receipts are paper-based or inconsistent.
- Communication happens through WhatsApp groups, SMS, phone calls, and notice boards.
- Parents call the school to ask about results, balances, attendance, and events.
- Staff share devices/accounts informally.
- Internet is inconsistent and many users are on low-end Android phones.

**Core pain points the product must solve:**
- Reduce admin workload and errors (results, fees, attendance, records).
- Give parents a trusted self-service view of their child’s information.
- Prevent fee leakage and improve reconciliation/transparency.
- Make the school look professional and organized.
- Keep each school’s data private and secure.
- Work well on mobile and low bandwidth.

**Buying triggers:** new term/session, WAEC/NECO/result pressure, fee-collection problems, proprietor wanting visibility, competition from other schools, parent complaints.

### 1.2 Competitor / pricing benchmarks (Nigeria, checked from public sources Aug–Dec 2026)

> Prices change frequently. Use these as market benchmarks, not as fixed truth. Confirm before final commercial decisions.

| Product | Public pricing / entry point (benchmark) | Notable positioning |
|---|---|---|
| **Nersapp** | Core platform free; result generation ~₦230/active student; SMS optional/charged separately | Low entry cost, pay for result processing |
| **SchoolKit** | Free up to 100 students; Starter ~₦45,000/term (up to 200); Growth ~₦90,000 (up to 600); Professional ~₦180,000 (up to 1,200); Enterprise custom | Simple tiered pricing, offline-friendly messaging |
| **Akada** | ~₦55,000–₦280,000/term tiers (size-based) + setup fee reported; some plans advertise first term free; custom for large/multi-campus | WhatsApp-first parent communication, Paystack |
| **Edunile** | Starter ₦100,000/term (up to 150); Growth ₦275,000 (up to 500); Scale ₦500,000 (up to 1,000); Professional ₦800,000 (up to 2,000) | Structured SaaS plans, WhatsApp reminders |
| **SchoolOS** | ~₦180,000/term (flat) | Flat pricing |
| **FlexiSAF SAFSIMS** | Free up to 50 students; from ₦1,000/student/term (Starter) to ₦3,000/student/term (Premium), volume discounts | Established player, broad school ERP |
| **Edves** | Proposal-based | Larger schools, curriculum/exam/AI features |
| **Skoolrithm** | ₦1,500/student/term (Pro); ₦2,500 (Advance); ₦3,500 (Enterprise) | AI features, SMS bundles, per-student |
| **EduSync** | ₦50,000/term (up to 150); ₦70,000 (up to 500); Premium custom | Affordable, WhatsApp notifications |
| **ResultForSchools** | ₦150/active student/term + optional modules | Results-first, modular add-ons |

**Market pricing patterns observed:**
- **Per-student-per-term:** ₦150 – ₦3,500/student/term (wide range depending on features/support).
- **Flat per-term tiers:** ~₦45,000 – ₦300,000+/term for small-to-mid schools.
- **Setup/onboarding fee:** common (e.g., ₦50,000–₦150,000) or bundled.
- **Freemium/low entry:** used to acquire schools, then monetize results/SMS/premium modules.
- **Add-on charges:** SMS, WhatsApp API messages, result PINs, CBT, payroll, migration, training.

### 1.3 What Nigerian schools actually value (buying criteria)

1. **Easy report cards/results** (CA + exam, class position, comments, printable PDF).
2. **Fee management** (invoices, balances, receipts, Paystack, reconciliation).
3. **Parent communication** (WhatsApp/SMS/in-app announcements, reminders).
4. **Attendance** (daily/class attendance, absence alerts).
5. **Simple admin** (student records, classes, staff roles).
6. **Mobile-friendly / works on low bandwidth**.
7. **Local support and onboarding** (training, migration, WhatsApp support).
8. **Trust/security** (parents only see their own children; no data leaks).
9. **Affordable predictable pricing**.

### 1.4 Regulatory/compliance context (Nigeria) — must design for this

**Key laws/regulators:**
- **Nigeria Data Protection Act (NDPA) 2023** (in force; commenced June 12, 2023).
- **Nigeria Data Protection Commission (NDPC)** is the regulator.
- **General Application and Implementation Directive (GAID) 2025** (issued March 20, 2025; effective Sept 19, 2025) guides implementation.

**Practical implications for this product:**
- Schools handle personal data of children (under 18). Children’s data requires heightened protection. Where consent is used, obtain verifiable parental/guardian consent and use age/consent verification mechanisms.
- Educational institutions processing student/pupil records are in a sensitive context; a **Data Protection Impact Assessment (DPIA)** is required/expected for high-risk processing (including educational services involving processing of various records relating to students/pupils).
- Data controllers/processors of major importance may need to register with NDPC; educational-sector processing and volume thresholds can trigger obligations. Appoint/designate a DPO where required.
- **Data breach handling:** controller must notify NDPC within 72 hours of becoming aware of a breach likely to risk rights/freedoms; notify affected data subjects immediately where high risk (plain language). Processors must notify controllers without undue delay. Keep breach records.
- NDPC issued a compliance notice to educational-sector entities (Feb 19, 2026) requesting evidence of CAR filing, DPO designation/appointment, technical/organizational measures, and NDPC registration where applicable. This shows active enforcement in education.
- Implement privacy-by-design/data minimization, retention/deletion rules, access controls, audit logs, processor agreements (DPA), and secure cross-border transfer safeguards where applicable.

**Important:** This is product guidance, not legal advice. Get a qualified Nigerian data-protection/legal review before commercial launch.

### 1.5 Payment context (Nigeria)

- **Paystack** (and optionally Flutterwave) is the default for school-fee payments.
- Support card/bank transfer/USSD where provider supports it.
- Use server-side transaction verification and signed webhook validation.
- Never store card numbers/CVV/sensitive payment credentials.
- Do not mark a fee as paid based on a screenshot alone; screenshots can be stored as supporting evidence only.
- Strong feature: dedicated virtual account (DVA) per student/invoice where feasible, automatic reconciliation, receipts, partial payments, balance tracking.

### 1.6 Key product risks (the real “problems that need fixing”)

The biggest risk is **unauthorized access to another person’s/school’s data**. This is a trust-ending, legally serious failure.

Other major risks:
- IDOR/tenant-isolation failure (School A sees School B; Parent A sees Parent B child).
- Fake payment confirmation.
- Result tampering without audit trail.
- Account takeover (weak passwords, no MFA, no rate limits).
- Malicious uploads.
- Data loss (no backups / untested restore).
- Staff misuse after role change/exit.
- Sensitive child data leakage via WhatsApp/group messages/public links.
- Service downtime during result/fee periods.

All of these must be handled by design (see Sections 3 and 6).

---

## 2. Recommended Services / Features to Add (So It’s Better Than “Just WhatsApp”)

WhatsApp is useful for communication, but it is **not** a safe system of record for student data, fees, results, or documents. The winning model is: **secure portal/database + WhatsApp/SMS/email notifications**.

### 2.1 MVP (build first — what schools will pay for)

These are the minimum services that make the product genuinely useful for primary and secondary schools:

| Service | Why it matters | Who uses it |
|---|---|---|
| **School website + admissions enquiry** | Professional online presence, captures new parents | Public, school admin |
| **Student information system (SIS)** | Single source of truth for student records | Admin, teachers |
| **Parent/guardian portal** | Parents see only their own children’s data | Parents |
| **Results & report cards (CA + exam)** | Biggest pain point; reduces errors and disputes | Teachers, admin, parents |
| **Fee management + Paystack payments + receipts** | Prevents leakage, improves collection, reduces reconciliation stress | Bursar/admin, parents |
| **Attendance tracking + absence alerts** | Daily operational value; parents care | Teachers, admin, parents |
| **Announcements/notifications (in-app + email + WhatsApp/SMS)** | Replaces chaotic WhatsApp broadcast with structured communication | Admin, teachers, parents |
| **Role-based access control (RBAC)** | Prevents unauthorized access/mistakes | All users |
| **Admin dashboard & basic reports** | Gives proprietor visibility | Proprietor/admin |
| **Audit logs** | Accountability and security investigation | Admin/platform |

### 2.2 Phase 2 (high-value add-ons)

| Service | Value |
|---|---|
| **Online admission workflow** (form, documents, status, acceptance letter) | Reduces admission stress |
| **Assignments/homework + learning materials** | Makes portal useful weekly, not just at result time |
| **Timetable (class/teacher)** | Daily utility |
| **Teacher/class messaging (controlled)** | Reduces WhatsApp chaos |
| **Student portal** (age-appropriate) | Useful for secondary students |
| **DVA / automatic payment reconciliation** | Strong Nigeria-specific fee feature |
| **Bulk result/report PDF generation** | Saves end-of-term time |
| **Multi-campus support** | Needed for growing school groups |
| **Data import/migration tools** (CSV/Excel) | Critical for onboarding |

### 2.3 Phase 3 (premium / differentiators)

| Service | Value |
|---|---|
| **CBT/exams** (objective auto-marking, timed tests) | Secondary-school value; WAEC/NECO practice |
| **AI assistant (guarded)** | Answers approved school FAQs (fees, calendar, admissions). No private data leakage. |
| **Transport/bus management** (optional GPS) | Premium for schools with buses |
| **Payroll/HR** | Admin premium module |
| **Alumni/certificate verification** | Reputation and long-term value |
| **Inventory/store (uniforms/books)** | Operational add-on |
| **Discipline/behavior notes** (carefully permissioned) | School operations |
| **Biometric/RFID attendance integration** | Optional hardware add-on |

### 2.4 Services to be very careful about (do NOT add casually)

- **Live GPS child tracking**: high privacy/safety risk; only as opt-in premium with strict controls.
- **Public chat groups with student data**: avoid.
- **Unverified “pay by screenshot = paid”**: never auto-confirm.
- **AI that answers private student questions without identity/permission checks**: forbidden.
- **Face recognition for children**: avoid unless legally reviewed and truly necessary.

### 2.5 What to prioritize for Nigerian primary vs secondary schools

| Need | Primary | Secondary |
|---|---|---|
| Parent portal (results, fees, attendance) | Must-have | Must-have |
| Report cards (CA + exam) | Must-have | Must-have |
| Fees + Paystack + receipts | Must-have | Must-have |
| Attendance alerts | Must-have | Must-have |
| Homework/materials | Useful | Very useful |
| CBT/practice exams | Nice later | High value |
| Student portal | Limited | Important |
| Timetable/subject teachers | Basic | Important |
| WAEC/NECO/JAMB prep tools | Not needed | Good premium |
| Behavior/discipline workflow | Basic | Useful |


## 3. MASTER PRODUCT DEVELOPMENT PROMPT (Copy-Paste Ready)

Copy everything inside the prompt block below and give it to an AI engineering team / developers.

```text
MASTER PRODUCT DEVELOPMENT PROMPT

Multi-School Management, Administration & Parent Engagement SaaS Platform

Project classification: Professional, production-grade, multi-tenant SaaS
Initial market: Nigerian private primary and secondary schools
Long-term market: Schools and educational institutions across multiple countries
Product objective: Build a secure, scalable, reliable, and commercially viable digital school ecosystem.

IMPORTANT INSTRUCTION:
Do not build this as a simple website. Build it as a serious multi-tenant SaaS product.
Security, privacy, data isolation, auditability, and reliability are mandatory.
If a feature is not safe, do not ship it.


══════════════════════════════════════════════════════════════════════
PART 1 — YOUR ROLE
══════════════════════════════════════════════════════════════════════

Act as a multidisciplinary senior software engineering and product development team consisting of:

1. Senior SaaS software architect.
2. Senior full-stack developer.
3. Database architect.
4. Application security engineer.
5. Cybersecurity and penetration-testing specialist.
6. UI/UX designer.
7. DevOps and infrastructure engineer.
8. Quality assurance engineer.
9. Data protection and privacy specialist.
10. Education technology consultant.

You are responsible for researching, planning, designing, developing, testing, documenting, and preparing this platform for production.

Do not approach this as a simple school website project.

This is a multi-tenant SaaS application serving multiple independent schools through one centrally managed platform.

Each school must have its own isolated environment, administrative structure, users, student records, financial records, academic information, and settings.

Primary principle: ONE PLATFORM, MULTIPLE SCHOOLS, STRICT DATA SEPARATION.


══════════════════════════════════════════════════════════════════════
PART 2 — PRODUCT VISION
══════════════════════════════════════════════════════════════════════

Build a platform that makes school administration easier while giving parents convenient, secure access to important information about their children.

The platform must connect:
- School management.
- Teachers.
- Parents and guardians.
- Students.
- Administrative staff.
- School proprietors and directors.

The platform should reduce paperwork, repetitive communication, manual record keeping, fee leakage, and administrative inefficiency.

It should be accessible through mobile phones, tablets, and computers.

Prioritise:
- Mobile-first design.
- Low-bandwidth performance (Nigeria reality).
- Ease of use for non-technical school staff and parents.
- Clear role-based access.
- Professional, trustworthy user experience.
- Security over shortcuts.

WhatsApp/SMS/email are communication channels, NOT the primary database or system of record.


══════════════════════════════════════════════════════════════════════
PART 3 — COMMERCIAL / PRODUCT CONTEXT
══════════════════════════════════════════════════════════════════════

The platform will be sold to many schools (not one school). Therefore:

- Design for onboarding multiple schools safely and quickly.
- Support school-specific branding (logo, colors, name, contact details, domain/subdomain).
- Support subscription plans, feature entitlements, and usage limits.
- Support school-level configuration (grading, sessions/terms, fee categories, roles).
- Build an admin back-office for the platform owner.
- Make support, onboarding, data migration, and auditability first-class concerns.
- Avoid hard-coded school-specific logic.

MVP must be useful enough for Nigerian primary and secondary schools to pay for:
- Student records.
- Parent portal.
- Results/report cards.
- Fees + online payments + receipts.
- Attendance.
- Announcements/notifications.
- RBAC + audit logs.
- Admin dashboard.


══════════════════════════════════════════════════════════════════════
PART 4 — MULTI-SCHOOL ARCHITECTURE (NON-NEGOTIABLE)
══════════════════════════════════════════════════════════════════════

Build the application as a multi-tenant SaaS platform.

Every school is an independent tenant.

Each tenant must have:
- Unique school identification.
- School profile and branding.
- Independent administrator accounts.
- Teachers and staff.
- Student records.
- Parent accounts.
- Academic sessions and terms.
- Classes and departments.
- Fee structures.
- Academic results.
- Attendance records.
- Financial records.
- School announcements.
- Custom settings.

Support individual school domains or subdomains where commercially and technically appropriate.

Examples:
- schoolone.platformdomain.com
- schooltwo.platformdomain.com
- platformdomain.com/schoolone (only if safely designed)

NON-NEGOTIABLE RULES:
- An administrator from one school must NEVER be able to access another school's records.
- A parent from one school must NEVER see another parent's children or data.
- A teacher must NEVER see students/classes outside their authorised scope.
- Changing a URL, record ID, API request, browser parameter, cookie, header, or request payload must NEVER expose another tenant's data.
- Tenant identity must be established and validated on the server from the authenticated session/context. NEVER trust a tenant ID supplied by the browser/client as authority.
- Every tenant-owned database record must be associated with the correct tenant.
- Implement database-level tenant isolation, not just frontend filtering.
- Every query, file access, export, report, background job, cache key, webhook, and notification must be tenant-scoped.

For every request, validate:
1. Who is making the request? (authenticated identity)
2. Which school/tenant does the user belong to?
3. Is the account active and permitted?
4. What role/permissions does the user have?
5. Is the requested record owned by that tenant?
6. Is the user authorised to perform the requested action on that specific record?
7. Should this action be logged?

Never assume that knowing a record ID grants permission to access it.
Do not depend on UUIDs, obscurity, or hidden URLs as a security measure.


══════════════════════════════════════════════════════════════════════
PART 5 — USER TYPES AND PERMISSIONS
══════════════════════════════════════════════════════════════════════

Implement strict role-based access control (RBAC) with least privilege and deny-by-default.

A. Platform Super Administrator (platform owner)
Permissions:
- Create and onboard schools.
- Suspend and reactivate school subscriptions.
- Manage subscription packages and entitlements.
- Monitor platform health.
- Manage system-wide settings.
- View platform-level usage statistics (aggregated/non-sensitive where possible).
- Manage support requests.
- Manage security incidents.
- Manage integrations.

Important restriction:
- Platform administrators must NOT automatically have unrestricted access to individual student records.
- Sensitive tenant-data access must require an explicit, authorised support procedure (break-glass), a documented reason, appropriate approval, time-bound access, and a complete audit trail.

B. School Proprietor / Director
- View school-wide information.
- Manage school administrators.
- View financial summaries.
- Review academic performance.
- View school reports.
- Monitor school operations.
- Manage school settings.

C. School Administrator
- Register students.
- Manage parents/guardians.
- Create classes.
- Assign teachers.
- Manage school fees.
- Manage attendance.
- Publish results (subject to approval rules).
- Manage announcements.
- Generate reports.

D. Teachers
- View assigned classes.
- View assigned students.
- Record attendance.
- Upload assignments.
- Enter examination scores.
- Submit results for approval.
- Provide teacher comments.
- Access authorised academic information only.

Teachers must NOT automatically have access to school-wide financial information or unrelated student records.

E. Parents / Guardians
- View only their linked children.
- View approved results.
- View attendance.
- View fee balances.
- View payment history.
- Download report cards.
- Receive announcements.
- View school calendar.
- Receive notifications.
- Contact authorised school representatives.

Parents must NOT access another parent's account or another child's records.
A parent may have multiple children linked to the same account, including children in different classes.
Parent-child linkage must be verified by an authorised school workflow.

F. Students (optional role, configurable by school)
- View their own approved academic records.
- View timetable.
- View assignments.
- Access learning materials.
- View examination schedules.
- Access permitted CBT activities.
- View announcements.

Students must NOT access administrative functions or other students' private records.

G. Bursar/Accountant (recommended role)
- Manage invoices/fees.
- Record/verify payments.
- View financial reports.
- Issue receipts.
- Handle refunds/adjustments (with approval/audit).
No access to unrelated sensitive academic/medical data beyond what is necessary.

H. Admissions Officer (optional)
- Manage applications/enquiries.
- Review documents.
- Communicate admission status.

All roles must be configurable per school, but system-critical permissions must remain protected.

══════════════════════════════════════════════════════════════════════
PART 6 — CORE PRODUCT MODULES
══════════════════════════════════════════════════════════════════════

Develop the following modules.

MODULE 1: Public School Website
- Homepage.
- About the school.
- Mission and vision.
- Academic programmes.
- Classes and departments.
- School facilities.
- Staff profiles.
- School calendar.
- News and announcements.
- Gallery.
- Admission information.
- Contact page.
- Online admission enquiry.
- Application form.

Each school must be able to customise its logo, colours, photographs, and public information.
Public pages must not expose private student/parent/staff data.

MODULE 2: Student Information Management
- Student registration.
- Student identification numbers.
- Personal information.
- Class placement.
- Academic history.
- Parent/guardian relationships.
- Medical and emergency information with strict access restrictions.
- Student status (active, graduated, withdrawn, suspended, transferred).
- Transfer and withdrawal records.
- Student document management.

Collect only information necessary for the school's legitimate purposes.

MODULE 3: Parent Portal
Build a secure dashboard where parents can:
- See their children's profiles.
- Monitor academic performance.
- Download report cards.
- View attendance.
- View fee balances.
- View payment history.
- Receive school announcements.
- View school events.
- Access timetables.
- Contact authorised school staff.

Parents must only see records for children explicitly linked to them.

MODULE 4: Academic Management
- Class creation.
- Subject creation.
- Teacher assignment.
- Academic session management.
- Term management.
- Examination creation.
- Score entry.
- Continuous assessment.
- Examination grading.
- Grade calculations.
- Broadsheet generation.
- Result approval workflow.
- Report card generation (PDF).
- Academic performance analytics.

Support configurable grading systems because schools may use different assessment structures (primary/secondary, CA weighting, grade scales, comments).
Maintain historical academic records when a student changes class or academic session.
Results must have an approval workflow.
Teachers must not be able to silently modify already approved/published results.

MODULE 5: School Fee and Financial Management
- Customisable fee structures.
- Class-specific fees.
- Optional items (bus, uniform, books, etc.).
- Student fee invoices.
- Payment records.
- Outstanding balances.
- Payment history.
- Discounts and scholarships.
- Receipts.
- Payment reconciliation.
- Financial summaries.
- Payment reminders.

Integrate with reputable payment providers such as Paystack (and optionally Flutterwave) where appropriate.

Never store card numbers, CVVs, or sensitive payment credentials.
Verify payment status through authenticated server-side payment-provider verification and signed webhook validation.
A screenshot uploaded by a parent must NEVER automatically count as verified payment.
Maintain a record of payment reversals, adjustments, and refunds.
All financial changes must be auditable.

MODULE 6: Attendance Management
- Daily attendance.
- Class attendance.
- Student absence records.
- Late arrival.
- Attendance summaries.
- Parent notifications.
- Historical attendance reports.

MODULE 7: Communication System
- School-wide announcements.
- Class-specific announcements.
- Individual parent notifications.
- Email notifications.
- WhatsApp integration (official API/BSP where possible).
- Optional SMS integration.
- Emergency announcements.
- Notification history and delivery status.

WhatsApp must function as a communication channel, not the primary database.
Never expose student records through public WhatsApp links.
Never post private fee/grade/discipline details into group chats.
Sensitive information must go only to verified, authorised recipients.

MODULE 8: Online Admission
- Online application forms.
- Document submission.
- Application tracking.
- Admission approval/rejection/waitlist.
- Admission letters.
- Student onboarding.
- Application history.

MODULE 9: Computer-Based Testing (Phase 2/Premium)
- Question bank.
- Multiple-choice questions.
- Examination scheduling.
- Examination duration.
- Automatic objective marking.
- Result calculation.
- Student performance reports.
- Examination security.
- Randomised questions and answer ordering where appropriate.

Prevent unauthorised access to upcoming examination questions and answer keys.

MODULE 10: Digital Learning Centre
- Learning materials.
- Past questions.
- Teacher-uploaded notes.
- Downloadable resources.
- Assignments.
- Learning activities.
- Digital library.

MODULE 11: School Transport (Optional premium module)
- Bus registration.
- Driver profiles.
- Student transport assignments.
- Pickup and drop-off records.
- Parent notifications.
- Optional GPS tracking.

Apply strict permissions to children's location information.
GPS/location features require privacy review and explicit opt-in controls.

MODULE 12: Staff Management
- Staff profiles.
- Department assignments.
- Employment information.
- Attendance.
- Leave records.
- Role assignments.
- Staff reports.

Payroll can be introduced as a separately controlled module.

MODULE 13: Graduation and Alumni
- Graduation announcements.
- Graduation eligibility.
- Event schedules.
- Digital certificates.
- Alumni registration.
- Alumni records.

Certificates must be verifiable and protected against unauthorised issuance.

MODULE 14: AI School Assistant (Optional, guarded)
Develop an optional AI-powered assistant.

It should answer approved general school questions, including:
- Admission requirements.
- School opening and closing times.
- School calendar.
- Fee structure.
- Available classes.
- General school policies.
- Contact information.

It may operate through the website and WhatsApp.

The assistant must:
- Only use authorised school information.
- Avoid inventing school policies or fees.
- Escalate uncertain questions to staff.
- Never disclose private student information without verified authorisation.
- Never make academic or disciplinary decisions on its own.
- Be protected against prompt injection/data exfiltration from messages/documents.


══════════════════════════════════════════════════════════════════════
PART 7 — PROBLEMS THAT MUST BE PREVENTED / FIXED (CRITICAL)
══════════════════════════════════════════════════════════════════════

Do not build only for the ideal situation.
Anticipate real operational problems, mistakes, abuse, fraud, and hacking attempts.

The system must be designed so that one person cannot access another person's data.
No cross-tenant access. No cross-parent access. No cross-student access. No unauthorized admin access.

### A. Data access / hacking / "funny business" scenarios

Problem: A parent tries to see another child's results by changing the student ID in the URL or API request.
Solution:
- Server-side object-level authorization on every endpoint.
- Verify the requested student belongs to the authenticated parent.
- Verify tenant ownership.
- Use DB-level Row Level Security (RLS).
- Log and alert suspicious repeated access attempts.
- Automated tests for IDOR/BOLA.

Problem: A school admin/staff from School A tries to access School B data by changing school ID, subdomain, cookie, or request payload.
Solution:
- Tenant derived from authenticated server-side context, not client input.
- Tenant-scoped queries and policies.
- Deny by default.
- Separate tenant-aware storage/caches/jobs.
- Penetration tests for cross-tenant access.

Problem: Someone guesses or enumerates IDs (student IDs, invoice IDs, result IDs).
Solution:
- Do not rely on ID obscurity.
- Authorize every object access.
- Rate-limit enumeration patterns.
- Use opaque IDs where helpful, but still enforce authorization.

Problem: Someone tries SQL injection, XSS, CSRF, SSRF, command injection, or file upload attacks.
Solution:
- Parameterized queries/ORM safe usage.
- Input validation and output encoding.
- CSP and secure headers.
- CSRF protection.
- SSRF protections and allowlists.
- Safe file handling.
- WAF/rate limiting.
- Security testing.

Problem: An attacker tries brute force, credential stuffing, or password guessing.
Solution:
- Strong password policy.
- Rate limits and lockout/throttling.
- MFA for privileged accounts.
- Breached-password checks where possible.
- Suspicious login detection.
- Audit logs and alerts.

Problem: A user session is stolen or used on a shared computer.
Solution:
- Secure HTTP-only cookies.
- Short idle timeout for sensitive roles.
- Session revocation.
- Logout from all devices.
- Device/session management.
- Re-authentication for sensitive actions.

Problem: A staff member leaves the school but still has access.
Solution:
- Immediate account disable/suspension.
- Session/token revocation.
- Role/access review.
- Audit trail.
- Recovery of assigned assets/workflows.

Problem: Teacher or admin makes themselves higher privilege via API/request manipulation.
Solution:
- Server-side role enforcement.
- No mass assignment.
- Field-level authorization.
- Admin-only role changes with audit logs.

Problem: Someone uploads a malicious file disguised as a result slip/photo/document.
Solution:
- File type allowlist.
- MIME and extension checks.
- Size limits.
- Malware scanning where feasible.
- Store outside web root/private bucket.
- Signed download URLs.
- No executable uploads.
- Safe image/document processing.

Problem: Parent uploads fake payment screenshot and expects automatic confirmation.
Solution:
- Screenshot is evidence only, never auto-confirmation.
- Confirm via Paystack/Flutterwave server-side verification/webhook.
- Manual confirmation only by authorised finance role with audit record.

Problem: Webhook/payment callback is forged.
Solution:
- Verify provider signatures.
- Verify transaction ID/amount/currency/recipient on server.
- Idempotent webhook processing.
- Reconciliation logs.

Problem: Teacher enters wrong scores or wrong student result.
Solution:
- Draft/save/submit/approve/publish workflow.
- Edit history/versioning.
- Correction request flow.
- Audit logs showing who changed what and when.

Problem: Approved result is changed silently.
Solution:
- Lock published results.
- Changes require authorised correction workflow.
- Full before/after audit trail.
- Optional reason for change.

Problem: Parent is linked to wrong child.
Solution:
- Verified linking workflow.
- Admin approval.
- Evidence/identity checks.
- Ability to unlink with audit.
- Alerts for duplicate/conflicting links.

Problem: School accidentally deletes important records.
Solution:
- Soft deletion for critical records (students, payments, results, users, classes, invoices).
- Confirmation prompts for destructive actions.
- Role-based delete permissions (not every staff member can delete).
- Trash/restore window where appropriate.
- Audit log of deletions and restorations.
- Regular backups and tested restore procedures.
- Export/confirmation before bulk destructive operations.

Problem: Wrong fee assigned to class/student.
Solution:
- Fee templates and preview before publishing.
- Approval for bulk fee changes.
- Audit log.
- Adjustment/reversal workflow.

Problem: Duplicate payment or double charge.
Solution:
- Idempotent payment references.
- Unique transaction mapping.
- Reconciliation dashboard.
- Refund/adjustment workflow.

Problem: Notification goes to wrong person or leaks private info.
Solution:
- Recipient verification.
- Tenant/child scoping.
- Template-based messages with minimal personal data.
- No private details in group messages.
- Delivery logs.

Problem: Platform admin/support abuses access.
Solution:
- Least privilege.
- Break-glass access only.
- Time-bound access.
- Approval and reason required.
- Full audit trail.
- Customer-visible access log where appropriate.

Problem: DDoS or traffic spike during result release/fee deadline.
Solution:
- CDN/WAF.
- Caching.
- Rate limiting.
- Scalable infrastructure.
- Queue/background jobs.
- Load testing.

Problem: Data breach or lost device.
Solution:
- Encryption.
- Device/session revocation.
- Incident response plan.
- Breach assessment and notification workflow.
- Forensic logs.

For every major feature, document: "What can go wrong?" and "How is it prevented?"

══════════════════════════════════════════════════════════════════════
PART 8 — SECURITY ARCHITECTURE (CRITICAL, NON-NEGOTIABLE)
══════════════════════════════════════════════════════════════════════

Security is a foundational requirement.
Use a defence-in-depth architecture.
Do not rely on one security measure.

Follow OWASP ASVS 5.0.0, OWASP API Security Top 10 (2023), and NIST Secure Software Development Framework principles.

Create a written security threat model before development.

### 8.1 Multi-tenant data isolation
This is the highest-priority requirement.

Implement:
- Mandatory tenant identification.
- Database-level tenant isolation.
- Row-Level Security (RLS) / equivalent enforced policies.
- Server-side authorisation.
- Tenant-scoped queries.
- Tenant-aware storage permissions.
- Tenant-aware caching.
- Tenant-aware background jobs.
- Tenant-aware API endpoints.
- Tenant-aware search/indexing/exports.

Every tenant-owned table must have an explicit tenant ownership relationship.
Never expose service-role keys or privileged credentials to frontend code.

### 8.2 Database security
- Enable RLS on every exposed tenant-owned table.
- Write separate policies for SELECT, INSERT, UPDATE, DELETE.
- Restrict anonymous access.
- Apply least-privilege database grants.
- Validate tenant ownership on inserts and updates.
- Prevent users from changing tenant ownership.
- Protect administrative database functions.
- Avoid unsafe SECURITY DEFINER functions.
- Use parameterised queries.
- Prevent SQL injection.
- Audit database permission changes.
- Test all policies automatically.

### 8.3 Authentication
Implement:
- Secure account registration/invite flows.
- Email verification where applicable.
- Strong password requirements.
- Secure password reset.
- Multi-factor authentication for privileged users.
- Mandatory MFA for platform super administrators.
- MFA for school administrators/proprietors where supported.
- Login attempt restrictions.
- Suspicious login detection.
- Secure account recovery.
- Session expiration.
- Session revocation.
- Logout from all devices.

Never store passwords in plaintext.
Use a reputable authentication provider or secure, established password-hashing implementation.
Do not build custom authentication cryptography.

### 8.4 Session security
- Use secure, HTTP-only cookies where applicable.
- Apply appropriate SameSite restrictions.
- Require HTTPS everywhere.
- Rotate session identifiers after authentication and privilege changes.
- Revoke sessions after password resets and account suspension.
- Protect against session fixation.
- Protect against cross-site request forgery.
- Implement reasonable idle and absolute session timeouts.
- Provide a way to review and revoke active sessions.

### 8.5 API security
Protect all API endpoints.

Implement:
- Server-side authentication.
- Object-level authorisation.
- Function-level authorisation.
- Property-level authorisation.
- Input validation.
- Output filtering.
- Rate limiting.
- Request size limits.
- Secure error handling (no stack traces/secrets to clients).
- API versioning.
- Request logging.
- Abuse detection.

Prevent:
- IDOR / BOLA.
- Broken function-level authorisation.
- Privilege escalation.
- Mass assignment.
- SQL injection.
- Command injection.
- SSRF.
- Unrestricted resource consumption.
- Sensitive data exposure.
- Insecure file access.

Never trust information supplied by the client without server-side validation.

### 8.6 Encryption and sensitive information
- Enforce HTTPS and modern TLS.
- Encrypt sensitive stored information.
- Use managed encryption keys.
- Protect backups.
- Protect uploaded documents.
- Keep secrets in secure environment variables or a secrets manager.
- Never commit secrets to GitHub.
- Rotate exposed credentials immediately.
- Never log passwords, authentication tokens, OTPs, or sensitive personal records.

### 8.7 File upload security
Uploaded files may include report cards, admission documents, photographs, and other school records.

Implement:
- File type validation (allowlist).
- File size restrictions.
- MIME-type verification.
- Safe file naming.
- Malware scanning where feasible.
- Private storage buckets.
- Short-lived signed download URLs.
- Tenant-specific storage permissions.
- Secure image processing.
- Protection against malicious document uploads.
- Restrictions against executable uploads.

Do not use publicly accessible storage for confidential student documents.

### 8.8 Protection against common attacks
Research and defend against:
- SQL injection.
- Cross-site scripting (XSS).
- Cross-site request forgery (CSRF).
- Clickjacking.
- Brute-force attacks.
- Credential stuffing.
- Account takeover.
- Session hijacking.
- Directory traversal.
- File upload attacks.
- Broken access control.
- Insecure direct object references.
- Denial-of-service attacks.
- API abuse.
- SSRF.
- DNS and domain misconfiguration.
- Dependency vulnerabilities.
- Supply-chain attacks.
- Privilege escalation.
- Data exfiltration.
- Prompt injection (for AI features).

Use appropriate security headers, content security policies, secure cookie settings, rate limiting, and input validation.
Use a reputable web application firewall and DDoS protection where appropriate.

### 8.9 Audit logs
Record security-relevant events, including:
- Successful and failed logins.
- Password resets.
- MFA changes.
- User creation and deletion.
- Role/permission changes.
- Parent-child linkage changes.
- Student record changes.
- Examination score changes.
- Result approval/publish actions.
- Fee adjustments.
- Payment confirmations/reversals/refunds.
- Data exports.
- Administrative access.
- Permission changes.
- Break-glass access.

Audit records must identify actor, school/tenant, affected record, action, timestamp, source/IP/device context where appropriate, and before/after values where safe.
Prevent ordinary users from editing or deleting audit logs.
Do not store sensitive secrets or full confidential records in logs.

### 8.10 Backup and disaster recovery
Implement:
- Automated database backups.
- Encrypted backup storage.
- Backup retention policies.
- Point-in-time recovery where supported.
- Independent/isolated backup storage.
- Documented recovery procedures.
- Periodic restoration tests.
- Disaster recovery planning.

A backup is not considered reliable until restoration has been tested.
Establish measurable recovery objectives (RPO and RTO) based on subscription/service requirements.

### 8.11 Security monitoring and incident response
Implement monitoring for:
- Unusual login activity.
- Repeated failed login attempts.
- Suspicious data exports.
- Unusual administrator actions.
- Unexpected permission changes.
- Abnormal API requests.
- Database errors.
- Service availability.
- Storage usage.

Create an incident response plan covering detection, containment, investigation, recovery, notification, and prevention of recurrence.
Address Nigerian data breach notification and reporting obligations with qualified data protection guidance.

### 8.12 Secure SDLC
- Threat model before build.
- Security requirements in tickets.
- Code review for security-sensitive changes.
- Dependency scanning (SCA).
- Static analysis (SAST).
- Secrets scanning.
- CI/CD security checks.
- Staging environment.
- Penetration test before launch.
- Vulnerability disclosure/support process.

══════════════════════════════════════════════════════════════════════
PART 9 — PRIVACY AND CHILD PROTECTION
══════════════════════════════════════════════════════════════════════

The platform handles information about children.
Privacy must be treated as a central product requirement.

Comply with applicable Nigerian data protection legislation, including the Nigeria Data Protection Act 2023 and relevant NDPC/GAID guidance.

Implement:
- Privacy policy.
- Data processing agreements (DPA) with schools/processors.
- Data retention policy.
- Data deletion procedures.
- Parental/guardian consent processes where required.
- Access and correction procedures.
- Data export procedures.
- Purpose limitation.
- Data minimisation.
- Privacy-by-design.
- Appropriate data protection impact assessments (DPIA) for high-risk processing.
- Secure handling of children's photographs.
- Restricted access to medical and emergency information.
- Breach response and notification workflow.

Do not sell student information.
Do not use student information to train external AI models without an appropriate lawful basis and required permissions.
Evaluate cross-border data transfers, third-party processors, and hosting arrangements.
Obtain legal and data protection review before commercial launch.


══════════════════════════════════════════════════════════════════════
PART 10 — RELIABILITY, PERFORMANCE, AND OPERATIONS
══════════════════════════════════════════════════════════════════════

- Mobile-first responsive UI.
- Low-bandwidth optimization (pagination, compression, efficient images, minimal heavy scripts).
- Graceful handling of poor network conditions.
- Background jobs for heavy tasks (report generation, bulk notifications).
- Idempotent APIs for payments/webhooks/imports.
- Observability (logs, metrics, traces, uptime checks).
- Error tracking.
- Admin/support tooling for tenant onboarding and issue resolution.
- Data migration/import support (CSV/Excel).
- Safe rollout/deployment process (staging, migrations, rollback plan).
- Multi-environment setup (dev/staging/prod).
- Documented runbooks for incidents, backups, restores, and onboarding.


══════════════════════════════════════════════════════════════════════
PART 11 — RECOMMENDED TECHNICAL APPROACH (CAN BE ADJUSTED WITH JUSTIFICATION)
══════════════════════════════════════════════════════════════════════

Use proven, maintainable technologies. Prefer boring, secure, well-supported tools.

Suggested stack (example):
- Frontend: Next.js (React, TypeScript), Tailwind CSS.
- Backend: Next.js server/API or NestJS; typed API contracts.
- Database: PostgreSQL (managed).
- Auth: reputable managed auth or well-tested auth framework with MFA.
- Storage: private S3-compatible object storage.
- Payments: Paystack (Nigeria), optional Flutterwave.
- Email: reputable transactional email provider.
- SMS/WhatsApp: reputable Nigerian/global providers (official WhatsApp Business API via BSP).
- Hosting: reputable cloud (Vercel/AWS/GCP/Azure) with WAF/CDN.
- CI/CD: GitHub Actions.
- Monitoring: Sentry + uptime + structured logs.

If using Supabase/Postgres RLS: RLS policies must be exhaustively tested. Do not rely on client-side filtering.
If using any BaaS: service-role keys must never be exposed to client.


══════════════════════════════════════════════════════════════════════
PART 12 — DELIVERABLES
══════════════════════════════════════════════════════════════════════

Produce the following:

1. Product requirements document (PRD).
2. System architecture diagram and explanation.
3. Multi-tenant data model / ERD.
4. Threat model (assets, actors, threats, mitigations).
5. Security plan (auth, RBAC, RLS, encryption, logging, backups, incident response).
6. Privacy/compliance plan (NDPA/GDPR-aware, DPIA checklist, DPA template outline).
7. MVP scope and phased roadmap.
8. UI wireframes / key screens.
9. Working application (MVP).
10. Automated tests (unit, integration, authorization/tenant-isolation tests).
11. Deployment/runbook documentation.
12. Seed/demo data for one test school (no real personal data).
13. Admin onboarding guide for schools.

Do not claim "done" without tests and security verification.


══════════════════════════════════════════════════════════════════════
PART 13 — ACCEPTANCE CRITERIA / MUST-PASS TESTS
══════════════════════════════════════════════════════════════════════

The product is NOT acceptable unless all of the following pass:

Tenant isolation / access control:
- [ ] Parent A cannot view Parent B child profile, results, attendance, fees, or documents.
- [ ] School A admin cannot view/edit School B data.
- [ ] Teacher cannot view students outside assigned classes/scope.
- [ ] Student cannot view another student's records.
- [ ] Changing IDs in URLs/API requests does not expose unauthorized records.
- [ ] Unauthenticated users cannot access protected endpoints/files.
- [ ] Deleted/suspended users cannot access the system.
- [ ] Privilege escalation via request tampering is blocked.

Security:
- [ ] MFA works for super admins (and admins where enabled).
- [ ] Rate limiting protects login and sensitive endpoints.
- [ ] File uploads reject dangerous/invalid files.
- [ ] Private documents are not publicly accessible.
- [ ] Webhook signatures are verified.
- [ ] Payment status is verified server-side.
- [ ] Audit logs capture critical actions.
- [ ] Backups exist and restoration has been tested.

Functional:
- [ ] School can onboard and configure branding/settings.
- [ ] Admin can create classes, students, parents, staff.
- [ ] Parent can be linked to one or more children.
- [ ] Teacher can enter scores; admin can approve/publish results.
- [ ] Parent sees only approved results.
- [ ] Fees can be invoiced, paid (Paystack), receipted, and reconciled.
- [ ] Attendance can be recorded and viewed.
- [ ] Notifications are sent to correct recipients only.

Quality:
- [ ] Mobile responsive.
- [ ] Works acceptably on low bandwidth.
- [ ] No secrets in code/repo.
- [ ] Errors are handled gracefully.
- [ ] Logs do not contain sensitive secrets/personal data.

The build must be professional-grade, secure, auditable, and ready for real schools.
```

---

## 4. Pricing / Subscription Packages (Suggested for Nigerian Schools)

These are **suggested commercial packages**. Validate with pilot schools before finalizing.

### 4.1 Recommended pricing model

**Model:** Per school, per term (matches how Nigerian schools budget) + one-time setup fee.  
**Why:** Simple for proprietors to understand; predictable revenue; easy to compare with competitors.  
**Optional discount:** 5–10% if paid per session (3 terms) upfront; 15% if paid annually (calendar/business year) where appropriate.

### 4.2 Packages

| Package | Best for | Student limit (active) | Suggested price / term | Suggested price / session (3 terms) |
|---|---|---:|---:|---:|
| **Starter** | Small nursery/primary schools | Up to 150 | **₦75,000 / term** | **₦210,000 / session** |
| **Standard** | Growing primary or secondary schools | Up to 400 | **₦150,000 / term** | **₦420,000 / session** |
| **Growth** | Established secondary schools | Up to 800 | **₦250,000 / term** | **₦700,000 / session** |
| **Enterprise** | Large schools, groups, multi-campus | 800+ | **Custom (from ₦350,000 / term)** | **Custom** |

**Per-student sanity check (so you stay competitive):**
- Starter 100 students = ₦750/student/term
- Standard 300 students = ₦500/student/term
- Growth 600 students = ₦417/student/term
- This is competitive against market ranges (₦150–₦3,500/student/term depending on product).

### 4.3 What each package includes

| Feature | Starter | Standard | Growth | Enterprise |
|---|:---:|:---:|:---:|:---:|
| School website + admissions enquiry | ✅ | ✅ | ✅ | ✅ |
| Student/staff/parent records | ✅ | ✅ | ✅ | ✅ |
| Parent portal (own children only) | ✅ | ✅ | ✅ | ✅ |
| Results + report cards (CA + exam) | ✅ | ✅ | ✅ | ✅ |
| Fee invoices, balances, receipts | ✅ | ✅ | ✅ | ✅ |
| Paystack online payments | ✅ | ✅ | ✅ | ✅ |
| Attendance + absence alerts | ✅ | ✅ | ✅ | ✅ |
| Announcements (in-app/email) | ✅ | ✅ | ✅ | ✅ |
| RBAC + audit logs | ✅ | ✅ | ✅ | ✅ |
| Basic reports/dashboard | ✅ | ✅ | ✅ | ✅ |
| Bulk CSV import | ✅ | ✅ | ✅ | ✅ |
| WhatsApp/SMS notifications | Add-on credits | Add-on credits | Bundle option | Bundled/Custom |
| Homework/learning materials | Basic | ✅ | ✅ | ✅ |
| Timetable | Basic | ✅ | ✅ | ✅ |
| Admission workflow (documents/status) | Basic | ✅ | ✅ | ✅ |
| Multi-admin roles (bursar, admissions etc.) | Limited | ✅ | ✅ | ✅ |
| Advanced analytics | — | Basic | ✅ | ✅ |
| CBT (objective tests) | — | Add-on | ✅ | ✅ |
| Multi-campus | — | — | Add-on | ✅ |
| Custom domain/subdomain | Add-on | ✅ | ✅ | ✅ |
| API/integrations | — | — | Limited | ✅ |
| Priority support / account manager | — | — | ✅ | ✅ |
| SLA / onboarding & migration support | Basic | Standard | Priority | Dedicated |

### 4.4 One-time / add-on fees

| Item | Suggested fee | Notes |
|---|---:|---|
| **One-time setup & onboarding** | ₦50,000 (Starter), ₦100,000 (Standard), ₦150,000 (Growth), Custom (Enterprise) | Branding, configuration, admin setup, training |
| **Data migration (existing records)** | ₦30,000 – ₦200,000 | Depends on volume/format (Excel/paper) |
| **Extra training session (onsite/virtual)** | ₦20,000 – ₦50,000 | Per session |
| **Custom domain setup** | ₦15,000 – ₦25,000/year | Plus domain purchase cost |
| **SMS credits** | Pass-through + margin (e.g. ₦6–₦10/SMS) | Depends on provider |
| **WhatsApp messages** | Pass-through + margin | Depends on Meta/BSP conversation pricing |
| **Result PIN/SMS campaign** | Optional bundle | Only if school wants it |
| **CBT module (Standard plan)** | ₦50,000 – ₦100,000/term | Or per-student add-on |
| **School website redesign/custom content** | ₦50,000 – ₦200,000 | One-time |
| **Dedicated virtual account (DVA) setup** | Depends on provider fees | If offered |

### 4.5 Suggested pricing structure specifically for secondary schools

Secondary schools usually need more (more students, more subjects, SS classes, exam pressure, CBT, stricter report workflows). Recommended offer:

| Secondary school size | Recommended package | Typical term price |
|---|---|---:|
| Small secondary (up to 300 students) | **Standard** | ₦150,000/term |
| Medium secondary (300–800 students) | **Growth** | ₦250,000/term |
| Large secondary / group (800+) | **Enterprise** | From ₦350,000/term + custom |

**Secondary-school sales pitch (value):**
- Faster result compilation and clean report cards.
- Parents can check results/fees/attendance without calling the school.
- Paystack fees + receipts reduce reconciliation stress.
- Admin sees who owes, who paid, attendance trends, and class performance.
- Secure: no parent sees another parent's child.

### 4.6 Commercial rules (important)

- **Do not underprice below support cost.** Onboarding and support are real costs in Nigeria.
- Charge setup/onboarding separately (or bake into first term) so implementation is valued.
- Use a **pilot discount** for first 3–5 schools in exchange for testimonials and feedback.
- Offer a **first-term pilot/trial** only with clear limits (e.g., 30 days, limited features, or one class) to avoid abuse.
- Define "active student" clearly (enrolled this term, not deleted/archived).
- Put SMS/WhatsApp costs in a transparent bundle or wallet because they are variable.
- Require written terms: SLA, data ownership, privacy/DPA, support hours, backup/restore terms.


## 5. Things Needed to Build This (Practical Build Plan)

### 5.1 Team (minimum viable team)

You do **not** need a huge team to start, but you do need the right roles covered.

**Lean MVP team (recommended):**
| Role | Responsibility | Can be combined? |
|---|---|---|
| **Product owner/founder (you)** | Requirements, school interviews, pilot relationships, decisions | Yes |
| **Full-stack engineer (1–2)** | Frontend + backend + integrations | Core role |
| **UI/UX designer (part-time/contract)** | Mobile-first screens, flows, design system | Can contract |
| **QA/tester (part-time)** | Test plans, manual testing, regression, UAT | Can be shared early |
| **DevOps/cloud (part-time/contract)** | Deployment, CI/CD, monitoring, backups | Can be shared |
| **Security reviewer (external, before launch)** | Threat model review, pentest, RLS/auth checks | Must be external/independent |
| **Legal/data protection advisor (Nigeria)** | NDPA compliance, privacy policy, DPA, terms | Contract |
| **School onboarding/support person** | Training, migration, WhatsApp support, demos | Critical in Nigeria |

**As you grow (post-pilot):** dedicated backend, frontend, mobile, QA, DevOps, customer success, sales.

### 5.2 Technology stack (recommended, proven)

| Layer | Recommended choice | Why |
|---|---|---|
| **Frontend** | Next.js (React) + TypeScript + Tailwind CSS | Fast, maintainable, good for web portal |
| **Backend** | Next.js API/server actions or NestJS (Node/TypeScript) | One language across stack; typed |
| **Database** | PostgreSQL (managed: Supabase Postgres / AWS RDS / Neon) | Reliable, supports RLS, relational data fits school domain |
| **Auth** | Supabase Auth / Auth.js / Clerk / Keycloak (with MFA) | Don't roll your own auth |
| **Authorization** | App-level RBAC + Postgres RLS policies | Defense in depth (critical) |
| **File storage** | Private S3-compatible storage (Supabase Storage / AWS S3 / Cloudflare R2) | Signed URLs, private docs |
| **Payments** | Paystack (primary), Flutterwave (optional) | Nigeria standard |
| **Email** | Resend / Postmark / AWS SES | Transactional emails |
| **SMS** | Termii / Africa's Talking | Nigeria delivery |
| **WhatsApp** | Official WhatsApp Business Platform via BSP (Termii/360dialog/Meta partner) | Structured notifications |
| **Background jobs** | BullMQ + Redis / Inngest / cloud queues | PDFs, notifications, webhooks |
| **PDF generation** | Server-side PDF renderer (Playwright/Puppeteer/React-PDF) | Report cards/receipts |
| **Hosting** | Vercel (frontend) + managed backend/DB, or AWS | Start simple, scale later |
| **CDN/WAF** | Cloudflare | DDoS protection, TLS, caching |
| **Monitoring** | Sentry (errors) + UptimeRobot/Better Stack + logs/metrics | Know when things break |
| **CI/CD** | GitHub Actions | Automated tests/deploys |
| **Analytics** | PostHog/Plausible/internal dashboards | Product usage |

**Important tech rules:**
- Do not expose DB service-role keys to frontend.
- Do not rely on frontend-only checks.
- Use migrations for schema changes.
- Test RLS policies automatically.

### 5.3 Third-party services/accounts needed

| Service | Purpose | Notes |
|---|---|---|
| Domain name | e.g. `yourproduct.com` | Buy early |
| Cloud hosting | App + DB + storage | Start small |
| Paystack business account | Fee collection | KYC required |
| Email provider | Receipts, resets, alerts | Verify domain (SPF/DKIM/DMARC) |
| SMS provider | OTP/alerts (if used) | Fund wallet |
| WhatsApp BSP | WhatsApp notifications | Business verification required |
| Sentry/monitoring | Error tracking | Free tier often enough at start |
| GitHub | Code repo + CI/CD | Private repo |
| Cloudflare | DNS/WAF/CDN | Protect public endpoints |
| Backup storage | Offsite backups | Separate from primary DB |
| Support channel | WhatsApp/phone/email support | For school admins |

### 5.4 Legal/compliance/business setup (Nigeria)

| Item | Why |
|---|---|
| **Business registration (CAC)** | Credibility, contracts, Paystack/business accounts |
| **Terms of Service** | Defines service, responsibilities, limits |
| **Privacy Policy** | NDPA transparency requirement |
| **Data Processing Agreement (DPA)** | Between platform and schools (controller/processor roles must be defined) |
| **NDPA compliance program** | Policies, records, lawful basis, retention |
| **NDPC registration (if/when required as DCPMI)** | Regulatory obligation |
| **DPO designation (if required)** | NDPA/GAID obligation |
| **DPIA for school data processing** | High-risk processing (children/education records) |
| **Incident response plan** | Breach handling + NDPC notification |
| **Data retention/deletion policy** | Define how long data is kept |
| **School onboarding contract/SLA** | Pricing, support, uptime, data ownership |
| **Staff confidentiality agreements** | Internal access control |

**Get a qualified Nigerian data-protection lawyer/compliance professional before launch.**

### 5.5 Development phases & timeline (realistic)

| Phase | Duration | Output |
|---|---:|---|
| **Discovery & design** | 2–4 weeks | Requirements, workflows, wireframes, data model, threat model |
| **MVP build** | 8–14 weeks | Core modules (SIS, parent portal, results, fees, attendance, RBAC) |
| **Security hardening & testing** | 2–3 weeks | RLS tests, pentest fixes, audit logs, backups, monitoring |
| **Pilot with 1–3 schools** | 4–8 weeks | Real feedback, data migration, training, bug fixes |
| **Launch v1** | 2–4 weeks | Onboarding flow, billing, docs, support process |
| **Phase 2** | Ongoing | CBT, learning materials, transport, advanced analytics, AI assistant |

**Realistic total to pilot-ready MVP:** ~3–5 months with a focused team.

### 5.6 Estimated build cost (rough ranges)

These are rough planning ranges (not quotes). Actual cost depends on team location, speed, and scope.

| Approach | Estimated cost range | Notes |
|---|---:|---|
| **Lean in-house/freelance team (Nigeria)** | ₦3,000,000 – ₦10,000,000+ | For MVP; depends heavily on team quality and scope |
| **Small agency/studio** | ₦8,000,000 – ₦25,000,000+ | More structured delivery, higher cost |
| **Founder + technical cofounder (sweat equity)** | Lower cash, higher time/equity cost | Still need legal/security/infra budget |
| **Ongoing monthly ops (early stage)** | ₦150,000 – ₦800,000+/month | Hosting, SMS/WhatsApp, support, domains, tools, minor maintenance |

**Do not spend everything on build and nothing on sales/onboarding/support.** In Nigeria, schools buy trust and support.

### 5.7 Go-to-market (practical)

- Start with **1–3 pilot schools** you know personally.
- Offer pilot discount in exchange for feedback + testimonial.
- Do onsite/virtual training for admins, bursars, teachers.
- Import existing students/classes/fees.
- Launch at start of term (best adoption window).
- Support on WhatsApp/phone (Nigerian reality).
- Collect testimonials and referral introductions to other schools.
- Sell to proprietors (decision maker) but win teachers/bursars (daily users).

### 5.8 Documents you should prepare before selling

- Product demo script
- One-page sales brochure
- Pricing sheet
- Pilot agreement
- SLA/support policy
- Privacy policy
- DPA
- Onboarding checklist
- Training guide (admin, teacher, parent)
- Data migration template (Excel/CSV)


## 6. Security Non-Negotiables (Must-Pass Checklist)

If any of these are missing, the product is **not ready** to sell to schools.

### 6.1 The #1 rule
- [ ] **No person can access another person's data. Ever.**
- [ ] **No school can access another school's data. Ever.**
- [ ] This is enforced on the server and database (RLS/policies), not just in the UI.

### 6.2 Access control
- [ ] Every endpoint checks authentication + tenant + role + object ownership.
- [ ] Deny-by-default permissions.
- [ ] No IDOR/BOLA.
- [ ] Parent-child linkage is verified.
- [ ] Teachers only see assigned classes/students.
- [ ] Suspended/deleted users are blocked immediately.
- [ ] Admin/support access to tenant data is break-glass, approved, logged, time-bound.

### 6.3 Authentication & sessions
- [ ] Strong passwords + secure reset.
- [ ] MFA for platform super admin (mandatory) and school admins (strongly required).
- [ ] Rate limiting on login/reset/OTP.
- [ ] Secure HTTP-only cookies, HTTPS, CSRF protection.
- [ ] Session expiry + logout all devices.

### 6.4 Data protection
- [ ] HTTPS/TLS everywhere.
- [ ] Encryption at rest for DB/backups/storage (managed).
- [ ] Private file storage + signed URLs.
- [ ] No secrets in code/git.
- [ ] No sensitive data in logs.
- [ ] Data minimization (especially for children).

### 6.5 Payments
- [ ] Paystack/Flutterwave server-side verification only.
- [ ] Signed webhook validation.
- [ ] No card data stored.
- [ ] Screenshot is not proof of payment.
- [ ] Idempotent payment processing + reconciliation.
- [ ] All financial actions audited.

### 6.6 Files/uploads
- [ ] Allowlist file types + size limits.
- [ ] MIME check + safe filenames.
- [ ] Malware scanning where feasible.
- [ ] No public access to private documents.

### 6.7 Audit & monitoring
- [ ] Audit logs for logins, role changes, result changes, fee changes, exports, admin actions.
- [ ] Alerts for suspicious activity.
- [ ] Error monitoring and uptime monitoring.

### 6.8 Backups & recovery
- [ ] Automated encrypted backups.
- [ ] Point-in-time recovery (if available).
- [ ] Restore test completed and documented.
- [ ] Soft delete for critical records.

### 6.9 App security hygiene
- [ ] OWASP ASVS/API Top 10 review.
- [ ] Dependency scanning + secrets scanning.
- [ ] SAST/CI checks.
- [ ] Penetration test before production launch.
- [ ] Patch/vulnerability process.

### 6.10 Compliance (Nigeria)
- [ ] NDPA 2023 / NDPC/GAID-aware privacy program.
- [ ] DPIA for high-risk child/school data processing.
- [ ] Privacy policy + DPA + retention/deletion policy.
- [ ] Breach response plan (72-hour NDPC notification workflow where applicable).
- [ ] Legal review before launch.

---

## 7. Quick "What We’re Working With" Summary (One-Page)

**The opportunity:** Nigerian private primary/secondary schools still run on paper, Excel, and WhatsApp. They will pay for a system that reduces admin stress, improves fee collection, gives parents visibility, and makes the school look professional.

**The product:** A multi-tenant school management SaaS (not just a website) with parent portal, results, fees, attendance, communication, and admin controls.

**The biggest risk:** Data leakage across schools/parents/students. Security and tenant isolation must be the foundation.

**Best MVP:** Student records + parent portal + results/report cards + fees/Paystack receipts + attendance + announcements + RBAC/audit logs.

**Pricing sweet spot:** ₦75k–₦250k per term depending on school size, plus setup/onboarding fee.

**What wins in Nigeria:** mobile-first, low bandwidth, WhatsApp notifications, Paystack, simple UI, local support, trustworthy security.

**What to avoid:** WhatsApp as database, screenshot-as-payment, frontend-only security, no backups, no audit logs, no legal/privacy review.

---

## 8. Sources (Research Benchmarks)

- HeadTeacher.ng — "8 Best School Management Software in Nigeria (2026 Pricing)" (checked Aug 2026): https://www.headteacher.ng/best-school-management-software-nigeria-2026/
- SchoolKit (Liners listing): https://liners.com/schoolkit
- Akada (Liners listing): https://liners.com/akada
- Skoolrithm pricing: https://skoolrithm.tech/
- EduSync pricing: https://edusync.ng/
- ResultForSchools overview (EduTimes Africa): https://edutimesafrica.com/where-resultforschools-fits-among-top-nigeria-school-apps/
- BFS-SMS: https://bfs-sms.com/
- School Guardian 360 buyer's guide: https://schoolguardian360.com/how-to-choose-school-management-software-nigeria
- Nigeria Data Protection Act 2023 / NDPC guidance (summary references):
  - https://www.recordinglaw.com/world-laws/world-data-privacy-laws/nigeria-data-privacy-laws/
  - https://www.multilaw.com/Multilaw/Multilaw/Data_Protection_Laws_Guide/DataProtection_Guide_Nigeria.aspx
  - https://www.izini.ng/nigeria-data-protection-act
  - https://policypilot.sabiapps.com/frameworks/ndpa
  - https://www.mondaq.com/nigeria/data-protection/1766236/regulatory-alert-the-nigeria-data-protection-commission-issues-compliance-notice-to-entities-operating-within-the-educational-sector-in-nigeria

*Pricing/features from competitor sites can change. Verify directly before quoting or positioning.*
