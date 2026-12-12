# Easywurld Exam Bank — Question Database (WAEC · JAMB · NECO · SAT · IGCSE · Scholarship Aptitude)

The exam-prep question bank for Easywurld for Schools: one asset that powers
1. the **school CBT module** (teachers set tests & mock exams, auto-marked),
2. **student self-practice** (practice by subject/topic with instant explanations),
3. the **premium scholarship & international track** (SAT, IGCSE, scholarship aptitude).

This folder is the foundation. See `docs/pricing-sustainability-deep-dive.md` §3 for the market case and pricing.

## Structure

```
exam-bank/
├── README.md            ← this file
├── schema.sql           ← production PostgreSQL schema (import into the app database)
└── questions/           ← starter question packs (JSON, one file per exam+subject)
    ├── jamb-mathematics.json
    ├── jamb-english.json
    ├── waec-mathematics.json
    ├── waec-biology.json
    ├── neco-chemistry.json
    ├── scholarship-aptitude.json
    ├── sat-mathematics.json
    └── igcse-english.json
```

## Question JSON format

```json
{
  "exam": "JAMB",
  "subject": "Mathematics",
  "syllabus": "UTME 2026",
  "license": "original",
  "questions": [
    {
      "id": "JAMB-MTH-0001",
      "topic": "Indices",
      "difficulty": "easy",
      "type": "mcq",
      "question": "Simplify 2^3 × 2^4 ÷ 2^5",
      "options": { "A": "2", "B": "4", "C": "8", "D": "16" },
      "answer": "B",
      "explanation": "2^(3+4-5) = 2^2 = 4.",
      "source": "original"
    }
  ]
}
```

Rules:
- `id` format: `EXAM-SUBJ-NNNN` (unique, never reused).
- `type`: `mcq` (4 options A–D), `true_false`, or `theory` (theory uses `model_answer` instead of `answer`).
- `difficulty`: `easy` | `medium` | `hard`.
- `answer` must match one of the `options` labels. `explanation` is required — it is what makes us better than bare past-question PDFs.

## Content policy (non-negotiable)

1. **Original questions only** (`source: "original"`). Write questions modelled on each exam's syllabus and question pattern — do NOT copy official WAEC/JAMB/NECO/College Board papers (copyrighted).
2. If we ever license real past questions, record it in `license_note` and keep the contract on file (`source: "licensed"`).
3. Every question is **reviewed by a second subject expert** before status `published` (see `schema.sql` review workflow).
4. Keep explanations in plain language a student can learn from.

## Roadmap

- **Now (done):** schema + 50+ original starter questions across 8 packs.
- **Next (6–10 weeks):** authoring pipeline — recruit subject experts (teachers / NYSC corps members) at ~₦100–₦500 per reviewed question; target 2,000–5,000 questions in Maths, English, Biology, Chemistry, Physics, Economics, Government. Two-person review before publish.
- **Then:** student practice app (phone-first), school CBT module (timed mocks, auto-marking, per-topic analytics), scholarship/sat/igcse premium packs.
- **Later:** AI-assisted question generation + explanations (human-reviewed), year-by-year performance analytics, teacher question composer.

## Importing into the product

`schema.sql` is PostgreSQL. A simple importer can read each JSON pack and insert into `questions` + `question_options`. The app's CBT module reads published questions by exam/subject/topic. Attempts and answers tables are written per student and are **tenant-isolated** (school_id) — same security rules as the rest of the platform (see the master build prompt, Part 8).
