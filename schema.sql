-- Job Search Tracker schema (SQLite)
-- Run against an empty database:  sqlite3 jobsearch.db < schema.sql

PRAGMA foreign_keys = ON;

CREATE TABLE IF NOT EXISTS contacts (
    contact_id  INTEGER PRIMARY KEY AUTOINCREMENT,
    full_name   TEXT NOT NULL,
    email       TEXT UNIQUE
                CHECK (email IS NULL OR email LIKE '%@%'),
    phone       TEXT,
    company     TEXT,
    role_title  TEXT,
    notes       TEXT,
    created_at  TEXT NOT NULL DEFAULT (CURRENT_TIMESTAMP)
);

CREATE TABLE IF NOT EXISTS applications (
    application_id     INTEGER PRIMARY KEY AUTOINCREMENT,
    company            TEXT NOT NULL,
    role_title         TEXT NOT NULL,
    location           TEXT,
    job_url            TEXT,
    salary_min         REAL
                       CHECK (salary_min IS NULL OR salary_min >= 0),
    salary_max         REAL
                       CHECK (salary_max IS NULL OR salary_max >= 0),
    status             TEXT NOT NULL DEFAULT 'saved'
                       CHECK (status IN (
                           'saved', 'applied', 'screening', 'interview',
                           'offer', 'rejected', 'withdrawn'
                       )),
    source             TEXT,
    resume_version     TEXT,
    date_applied       DATE,
    next_follow_up_date DATE,
    contact_id         INTEGER
                       REFERENCES contacts (contact_id) ON DELETE SET NULL,
    notes              TEXT,
    created_at         TEXT NOT NULL DEFAULT (CURRENT_TIMESTAMP),
    updated_at         TEXT NOT NULL DEFAULT (CURRENT_TIMESTAMP),
    CHECK (salary_min IS NULL OR salary_max IS NULL OR salary_max >= salary_min)
);

CREATE TABLE IF NOT EXISTS follow_ups (
    follow_up_id  INTEGER PRIMARY KEY AUTOINCREMENT,
    application_id INTEGER NOT NULL
                   REFERENCES applications (application_id) ON DELETE CASCADE,
    follow_up_date DATE NOT NULL,
    action_type   TEXT NOT NULL DEFAULT 'email'
                  CHECK (action_type IN ('email', 'call', 'message', 'other')),
    notes         TEXT,
    completed_at  DATE,
    created_at    TEXT NOT NULL DEFAULT (CURRENT_TIMESTAMP)
);

CREATE INDEX IF NOT EXISTS idx_applications_status
    ON applications (status);
CREATE INDEX IF NOT EXISTS idx_applications_next_follow_up
    ON applications (next_follow_up_date);
CREATE INDEX IF NOT EXISTS idx_applications_contact
    ON applications (contact_id);
CREATE INDEX IF NOT EXISTS idx_follow_ups_due
    ON follow_ups (follow_up_date, completed_at);
CREATE INDEX IF NOT EXISTS idx_follow_ups_application
    ON follow_ups (application_id);

-- Keep applications.updated_at current on every update.
CREATE TRIGGER IF NOT EXISTS trg_applications_updated_at
AFTER UPDATE ON applications
FOR EACH ROW
BEGIN
    UPDATE applications
       SET updated_at = CURRENT_TIMESTAMP
     WHERE application_id = NEW.application_id;
END;

-- Applications that are still in play.
CREATE VIEW IF NOT EXISTS v_active_applications AS
SELECT
    a.application_id,
    a.company,
    a.role_title,
    a.location,
    a.status,
    a.salary_min,
    a.salary_max,
    a.date_applied,
    a.next_follow_up_date,
    a.source,
    a.resume_version,
    a.contact_id,
    c.full_name AS contact_name,
    c.email     AS contact_email
FROM applications AS a
LEFT JOIN contacts AS c ON c.contact_id = a.contact_id
WHERE a.status NOT IN ('rejected', 'withdrawn')
ORDER BY a.next_follow_up_date IS NULL,
         a.next_follow_up_date,
         a.date_applied DESC;

-- How many applications sit in each pipeline stage.
CREATE VIEW IF NOT EXISTS v_pipeline_summary AS
SELECT
    status,
    COUNT(*)                         AS application_count,
    COUNT(DISTINCT company)          AS company_count,
    ROUND(AVG(CASE
                 WHEN salary_min IS NOT NULL AND salary_max IS NOT NULL
                     THEN (salary_min + salary_max) / 2.0
                 WHEN salary_min IS NOT NULL THEN salary_min
                 ELSE salary_max
             END), 2) AS avg_salary_midpoint
FROM applications
GROUP BY status
ORDER BY CASE status
             WHEN 'saved'     THEN 1
             WHEN 'applied'   THEN 2
             WHEN 'screening' THEN 3
             WHEN 'interview' THEN 4
             WHEN 'offer'     THEN 5
             WHEN 'rejected'  THEN 6
             WHEN 'withdrawn' THEN 7
         END;

-- Pending follow-ups whose date has arrived (or passed).
CREATE VIEW IF NOT EXISTS v_follow_ups_due AS
SELECT
    f.follow_up_id,
    f.follow_up_date,
    CAST(julianday('now') - julianday(f.follow_up_date) AS INTEGER)
        AS days_overdue,
    f.action_type,
    f.notes        AS follow_up_notes,
    a.application_id,
    a.company,
    a.role_title,
    a.status,
    c.full_name    AS contact_name,
    c.email        AS contact_email
FROM follow_ups AS f
JOIN applications AS a ON a.application_id = f.application_id
LEFT JOIN contacts AS c ON c.contact_id = a.contact_id
WHERE f.completed_at IS NULL
  AND f.follow_up_date <= date('now')
ORDER BY f.follow_up_date;
