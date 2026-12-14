-- Sample data only: fictional people and companies, safe to publish.
-- Dates are relative to today so the follow-up views demo well any day.
-- Run after schema.sql:  sqlite3 jobsearch.db < seed.sql

PRAGMA foreign_keys = ON;

INSERT OR IGNORE INTO contacts (contact_id, full_name, email, company, role_title, notes) VALUES
  (1, 'Jane Sample',    'jane.sample@example.com',    'Acme Analytics', 'Hiring Manager', 'Sample contact; replace with your own.'),
  (2, 'Sam Example',    'sam.example@example.com',    'Bright Systems', 'Recruiter',      'Met at a sample networking event.'),
  (3, 'Robin Demo',     'robin.demo@example.com',     'Northwind Labs', 'Team Lead',      'Asked for a cover letter in the next note.'),
  (4, 'Alex Placeholder', 'alex.placeholder@example.com', 'DataWorks Co', 'Recruiter',  'Sample contact #4.');

INSERT OR IGNORE INTO applications (
    application_id, company, role_title, location, job_url,
    salary_min, salary_max, status, source, resume_version,
    date_applied, next_follow_up_date, contact_id, notes
) VALUES
  (1, 'Acme Analytics', 'Data Analyst', 'Remote (US)',
       'https://example.com/jobs/acme-data-analyst',
       70000, 95000, 'interview', 'Company site', 'resume_v3.pdf',
       date('now', '-12 days'), date('now', '-1 day'), 1,
       'Sample row: interview scheduled, prep notes pending.'),
  (2, 'Bright Systems', 'Support Specialist', 'Austin, TX',
       'https://example.com/jobs/bright-support',
       45000, 60000, 'applied', 'Job board', 'resume_v2.pdf',
       date('now', '-5 days'), date('now', '+2 days'), 2,
       'Sample row: waiting for first reply.'),
  (3, 'Northwind Labs', 'QA Tester', 'Remote',
       'https://example.com/jobs/northwind-qa',
       50000, 65000, 'screening', 'Referral', 'resume_v3.pdf',
       date('now', '-8 days'), date('now'), 3,
       'Sample row: recruiter screen done.'),
  (4, 'DataWorks Co', 'Operations Associate', 'Chicago, IL',
       'https://example.com/jobs/dataworks-ops',
       48000, 62000, 'saved', 'Job board', 'resume_v1.pdf',
       NULL, date('now', '+7 days'), 4,
       'Sample row: not applied yet.'),
  (5, 'Example Health', 'Customer Support Rep', 'Remote (US)',
       'https://example.com/jobs/example-health-support',
       42000, 55000, 'rejected', 'Company site', 'resume_v2.pdf',
       date('now', '-30 days'), NULL, NULL,
       'Sample row: closed out, kept for reporting history.'),
  (6, 'Placeholder Media', 'Content Reviewer', 'New York, NY',
       'https://example.com/jobs/placeholder-reviewer',
       46000, 58000, 'offer', 'Recruiter email', 'resume_v3.pdf',
       date('now', '-16 days'), date('now', '+3 days'), NULL,
       'Sample row: offer stage, decision pending.');

INSERT OR IGNORE INTO follow_ups (
    follow_up_id, application_id, follow_up_date, action_type, notes, completed_at
) VALUES
  (1, 1, date('now', '-1 day'), 'email',   'Sample: send thank-you and prep questions.', NULL),
  (2, 2, date('now', '+2 days'), 'email',   'Sample: polite check-in if no reply.',      NULL),
  (3, 3, date('now', '-3 days'), 'call',    'Sample: asked for next steps.',             date('now', '-3 days')),
  (4, 6, date('now', '+3 days'), 'message', 'Sample: confirm offer details in writing.', NULL);
