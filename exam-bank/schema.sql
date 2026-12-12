-- =====================================================================
-- Easywurld Exam Bank — production schema (PostgreSQL)
-- One question bank powering: school CBT module, student practice,
-- and the scholarship/international track.
-- Content policy: source='original' by default. Never ingest official
-- exam papers without a written licence (recorded in license_note).
-- =====================================================================

CREATE TABLE exams (
    id          BIGSERIAL PRIMARY KEY,
    code        TEXT NOT NULL UNIQUE,          -- 'JAMB','WAEC','NECO','BECE','SAT','IGCSE','SCHOLARSHIP'
    name        TEXT NOT NULL,                 -- 'JAMB (UTME)', 'WASSCE', ...
    board       TEXT,                          -- 'JAMB','WAEC','NECO','College Board','Cambridge','Independent'
    level       TEXT CHECK (level IN ('junior','senior','tertiary','international','aptitude')),
    created_at  TIMESTAMPTZ NOT NULL DEFAULT now()
);

CREATE TABLE subjects (
    id          BIGSERIAL PRIMARY KEY,
    exam_id     BIGINT NOT NULL REFERENCES exams(id) ON DELETE CASCADE,
    code        TEXT NOT NULL,                 -- 'MTH','ENG','BIO',...
    name        TEXT NOT NULL,                 -- 'Mathematics','English Language',...
    UNIQUE (exam_id, code)
);

CREATE TABLE topics (
    id          BIGSERIAL PRIMARY KEY,
    subject_id  BIGINT NOT NULL REFERENCES subjects(id) ON DELETE CASCADE,
    name        TEXT NOT NULL,
    UNIQUE (subject_id, name)
);

CREATE TABLE questions (
    id              BIGSERIAL PRIMARY KEY,
    external_id     TEXT NOT NULL UNIQUE,      -- e.g. 'JAMB-MTH-0001'
    subject_id      BIGINT NOT NULL REFERENCES subjects(id) ON DELETE RESTRICT,
    topic_id        BIGINT REFERENCES topics(id) ON DELETE SET NULL,
    type            TEXT NOT NULL DEFAULT 'mcq'
                    CHECK (type IN ('mcq','true_false','theory')),
    difficulty      TEXT NOT NULL DEFAULT 'medium'
                    CHECK (difficulty IN ('easy','medium','hard')),
    question_text   TEXT NOT NULL,
    correct_option  CHAR(1) CHECK (correct_option IN ('A','B','C','D')),  -- NULL for theory
    model_answer    TEXT,                      -- for theory questions
    explanation     TEXT NOT NULL,             -- required: instant feedback is the product
    source          TEXT NOT NULL DEFAULT 'original'
                    CHECK (source IN ('original','licensed')),
    license_note    TEXT,                      -- required when source='licensed'
    status          TEXT NOT NULL DEFAULT 'draft'
                    CHECK (status IN ('draft','review','published','retired')),
    created_by      TEXT,                      -- author user id
    reviewed_by     TEXT,                      -- second reviewer user id (required to publish)
    created_at      TIMESTAMPTZ NOT NULL DEFAULT now(),
    updated_at      TIMESTAMPTZ NOT NULL DEFAULT now(),
    CONSTRAINT licensed_requires_note
        CHECK (source <> 'licensed' OR license_note IS NOT NULL)
);

CREATE TABLE question_options (
    id           BIGSERIAL PRIMARY KEY,
    question_id  BIGINT NOT NULL REFERENCES questions(id) ON DELETE CASCADE,
    label        CHAR(1) NOT NULL CHECK (label IN ('A','B','C','D')),
    option_text  TEXT NOT NULL,
    UNIQUE (question_id, label)
);

-- ---- attempts (student practice + school CBT exams) --------------------
-- TENANT ISOLATION: every attempt carries school_id; the app enforces
-- row-level security so one school can never read another school's rows.

CREATE TABLE attempts (
    id            BIGSERIAL PRIMARY KEY,
    school_id     BIGINT NOT NULL,             -- tenant key (FK to app schools table)
    student_id    BIGINT NOT NULL,             -- FK to app students table
    exam_id       BIGINT NOT NULL REFERENCES exams(id),
    mode          TEXT NOT NULL DEFAULT 'practice'
                  CHECK (mode IN ('practice','mock','school_exam')),
    total_questions INTEGER NOT NULL DEFAULT 0,
    score         NUMERIC(6,2),
    started_at    TIMESTAMPTZ NOT NULL DEFAULT now(),
    submitted_at  TIMESTAMPTZ
);

CREATE TABLE attempt_answers (
    id               BIGSERIAL PRIMARY KEY,
    attempt_id       BIGINT NOT NULL REFERENCES attempts(id) ON DELETE CASCADE,
    question_id      BIGINT NOT NULL REFERENCES questions(id),
    selected_option  CHAR(1) CHECK (selected_option IN ('A','B','C','D')),
    is_correct       BOOLEAN,
    time_spent_sec   INTEGER,
    UNIQUE (attempt_id, question_id)
);

-- ---- indexes ----------------------------------------------------------
CREATE INDEX idx_questions_subject_status ON questions (subject_id, status);
CREATE INDEX idx_questions_topic          ON questions (topic_id);
CREATE INDEX idx_attempts_school_student  ON attempts (school_id, student_id);
CREATE INDEX idx_attempt_answers_attempt  ON attempt_answers (attempt_id);

-- ---- publish gate (application must enforce) --------------------------
-- A question may move to 'published' only when:
--   status='review', reviewed_by IS NOT NULL, explanation <> '',
--   and (type='theory' AND model_answer <> ''  OR  correct_option IN the question's option labels).
