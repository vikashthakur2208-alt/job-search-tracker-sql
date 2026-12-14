-- Sample data only: fictional people and companies, safe to publish.
-- Expanded sample dataset (20 contacts, 30 applications, 18 follow-ups).
-- Run after schema.sql:  sqlite3 jobsearch.db < seed.sql

PRAGMA foreign_keys = ON;

INSERT OR IGNORE INTO contacts (contact_id, full_name, email, company, role_title, notes) VALUES
  (1, 'Maya Chen', 'maya.chen@example.com', 'Northwind Labs', 'Hiring Manager', 'Met at virtual career fair'),
  (2, 'Jordan Patel', 'jordan.patel@example.com', 'Bluepeak AI', 'Recruiter', 'Shared annotation role details'),
  (3, 'Sofia Ramirez', 'sofia.ramirez@example.com', 'Clearview Data', 'Talent Lead', 'Follow up on analyst opening'),
  (4, 'David Kim', 'david.kim@example.com', 'Harborline Systems', 'Engineering Manager', 'QA team contact'),
  (5, 'Priya Nair', 'priya.nair@example.com', 'Brightfield AI', 'Recruiter', 'Evaluation program contact'),
  (6, 'Marcus Webb', 'marcus.webb@example.com', 'Summit Ops Co', 'Operations Manager', 'Ops workflow discussion'),
  (7, 'Elena Torres', 'elena.torres@example.com', 'Lumen Data Works', 'Hiring Manager', 'Data labeling lead'),
  (8, 'James Okafor', 'james.okafor@example.com', 'Atlas Insight Group', 'Recruiting Lead', 'Analyst pipeline contact'),
  (9, 'Ava Nguyen', 'ava.nguyen@example.com', 'Pinecrest AI', 'Talent Partner', 'Interview coordinator'),
  (10, 'Liam Sullivan', 'liam.sullivan@example.com', 'Copperline Labs', 'QA Lead', 'Test process contact'),
  (11, 'Nina Brooks', 'nina.brooks@example.com', 'Fernwood Analytics', 'Hiring Manager', 'Dashboard project chat'),
  (12, 'Omar Haddad', 'omar.haddad@example.com', 'Silverline AI', 'Recruiter', 'Prompt evaluation role'),
  (13, 'Grace Liu', 'grace.liu@example.com', 'Meadowbrook Data', 'Operations Lead', 'Annotation ops contact'),
  (14, 'Ethan Cole', 'ethan.cole@example.com', 'Redwood Insight', 'Hiring Manager', 'QA automation focus'),
  (15, 'Isabel Diaz', 'isabel.diaz@example.com', 'Willowpeak Labs', 'Recruiter', 'Remote role contact'),
  (16, 'Noah Bennett', 'noah.bennett@example.com', 'Stonegate AI', 'Talent Lead', 'Model eval discussion'),
  (17, 'Zoe Carter', 'zoe.carter@example.com', 'Lakeview Analytics', 'Hiring Manager', 'Reporting role contact'),
  (18, 'Ryan Mitchell', 'ryan.mitchell@example.com', 'Ironwood Ops', 'Operations Manager', 'Support ops opening'),
  (19, 'Lily Zhang', 'lily.zhang@example.com', 'Goldfield Data', 'Recruiter', 'Labeling QA role'),
  (20, 'Caleb Foster', 'caleb.foster@example.com', 'Brookside AI', 'Hiring Manager', 'Evaluation rubric chat');

INSERT OR IGNORE INTO applications (
    application_id, company, role_title, location, job_url,
    salary_min, salary_max, status, source, resume_version,
    date_applied, next_follow_up_date, contact_id, notes
) VALUES
  (1, 'Northwind Labs', 'AI Evaluation Specialist', 'Remote', 'https://example.com/jobs/northwind-eval-1', 65000, 85000, 'saved', 'Company site', 'resume_v1.pdf', NULL, '2026-12-20', 1, 'Interesting eval focus'),
  (2, 'Bluepeak AI', 'Data Annotator', 'Remote', 'https://example.com/jobs/bluepeak-annotator-2', 45000, 60000, 'saved', 'Job board', 'resume_v1.pdf', NULL, '2026-12-18', 2, 'Flexible hours noted'),
  (3, 'Clearview Data', 'Data Analyst', 'Chicago IL', 'https://example.com/jobs/clearview-analyst-3', 60000, 78000, 'saved', 'Referral', 'resume_v2.pdf', NULL, '2026-12-22', 3, 'SQL and dashboard work'),
  (4, 'Harborline Systems', 'QA Tester', 'Remote', 'https://example.com/jobs/harborline-qa-4', 50000, 68000, 'saved', 'Company site', 'resume_v1.pdf', NULL, '2026-12-19', NULL, 'Manual testing role'),
  (5, 'Brightfield AI', 'AI Evaluation Specialist', 'Remote', 'https://example.com/jobs/brightfield-eval-5', 70000, 90000, 'applied', 'Job board', 'resume_v2.pdf', '2026-10-12', '2026-12-16', 5, 'Rubric based eval'),
  (6, 'Summit Ops Co', 'Operations Associate', 'Austin TX', 'https://example.com/jobs/summit-ops-6', 48000, 62000, 'applied', 'Company site', 'resume_v1.pdf', '2026-10-15', '2026-12-17', 6, 'Workflow support role'),
  (7, 'Lumen Data Works', 'Data Annotator', 'Remote', 'https://example.com/jobs/lumen-annotator-7', 42000, 56000, 'applied', 'Referral', 'resume_v1.pdf', '2026-10-18', '2026-12-15', 7, 'Image labeling focus'),
  (8, 'Atlas Insight Group', 'Data Analyst', 'New York NY', 'https://example.com/jobs/atlas-analyst-8', 65000, 82000, 'applied', 'Job board', 'resume_v2.pdf', '2026-10-21', '2026-12-20', 8, 'Reporting and insights'),
  (9, 'Pinecrest AI', 'Prompt Evaluation Analyst', 'Remote', 'https://example.com/jobs/pinecrest-prompt-9', 68000, 88000, 'applied', 'Company site', 'resume_v2.pdf', '2026-10-24', '2026-12-18', 9, 'LLM eval tasks'),
  (10, 'Copperline Labs', 'QA Analyst', 'Denver CO', 'https://example.com/jobs/copperline-qa-10', 55000, 72000, 'applied', 'Job board', 'resume_v1.pdf', '2026-10-27', NULL, 10, 'Test case design'),
  (11, 'Fernwood Analytics', 'Data Analyst', 'Remote', 'https://example.com/jobs/fernwood-analyst-11', 62000, 80000, 'applied', 'Referral', 'resume_v2.pdf', '2026-10-30', '2026-12-21', 11, 'Excel and SQL work'),
  (12, 'Silverline AI', 'Data Annotation Specialist', 'Remote', 'https://example.com/jobs/silverline-annotation-12', 44000, 58000, 'screening', 'Company site', 'resume_v1.pdf', '2026-11-03', '2026-12-16', 12, 'Text annotation project'),
  (13, 'Meadowbrook Data', 'Annotation QA Reviewer', 'Remote', 'https://example.com/jobs/meadowbrook-qa-13', 50000, 65000, 'screening', 'Job board', 'resume_v1.pdf', '2026-11-05', '2026-12-17', 13, 'Quality review focus'),
  (14, 'Redwood Insight', 'QA Tester', 'Seattle WA', 'https://example.com/jobs/redwood-qa-14', 52000, 70000, 'screening', 'Company site', 'resume_v1.pdf', '2026-11-07', '2026-12-19', 14, 'Regression testing role'),
  (15, 'Willowpeak Labs', 'AI Evaluator', 'Remote', 'https://example.com/jobs/willowpeak-eval-15', 66000, 86000, 'screening', 'Referral', 'resume_v2.pdf', '2026-11-10', '2026-12-18', 15, 'Safety eval tasks'),
  (16, 'Stonegate AI', 'Evaluation Analyst', 'Remote', 'https://example.com/jobs/stonegate-eval-16', 70000, 92000, 'screening', 'Job board', 'resume_v2.pdf', '2026-11-12', '2026-12-22', 16, 'Model comparison work'),
  (17, 'Lakeview Analytics', 'Data Analyst', 'Boston MA', 'https://example.com/jobs/lakeview-analyst-17', 64000, 83000, 'interview', 'Company site', 'resume_v2.pdf', '2026-11-14', '2026-12-16', 17, 'Panel interview set'),
  (18, 'Ironwood Ops', 'Operations Coordinator', 'Phoenix AZ', 'https://example.com/jobs/ironwood-ops-18', 46000, 60000, 'interview', 'Job board', 'resume_v1.pdf', '2026-11-17', '2026-12-17', 18, 'Scheduling and tracking'),
  (19, 'Goldfield Data', 'Data Annotation Lead', 'Remote', 'https://example.com/jobs/goldfield-lead-19', 58000, 74000, 'interview', 'Referral', 'resume_v2.pdf', '2026-11-19', '2026-12-19', 19, 'Team QA focus'),
  (20, 'Brookside AI', 'AI Evaluation Specialist', 'Remote', 'https://example.com/jobs/brookside-eval-20', 72000, 95000, 'interview', 'Company site', 'resume_v2.pdf', '2026-11-21', '2026-12-20', 20, 'Final round pending'),
  (21, 'Northwind Labs', 'QA Analyst', 'Remote', 'https://example.com/jobs/northwind-qa-21', 56000, 73000, 'interview', 'Job board', 'resume_v1.pdf', '2026-11-24', '2026-12-21', NULL, 'Automation basics'),
  (22, 'Bluepeak AI', 'Operations Analyst', 'Remote', 'https://example.com/jobs/bluepeak-ops-22', 55000, 70000, 'offer', 'Referral', 'resume_v2.pdf', '2026-11-05', '2026-12-15', 2, 'Offer review in progress'),
  (23, 'Clearview Data', 'Data Analyst', 'Remote', 'https://example.com/jobs/clearview-analyst-23', 68000, 85000, 'offer', 'Company site', 'resume_v2.pdf', '2026-11-08', '2026-12-16', 3, 'Salary negotiation stage'),
  (24, 'Harborline Systems', 'QA Engineer', 'Remote', 'https://example.com/jobs/harborline-qae-24', 70000, 90000, 'offer', 'Job board', 'resume_v2.pdf', '2026-11-11', '2026-12-18', NULL, 'Benefits review pending'),
  (25, 'Brightfield AI', 'Data Annotator', 'Remote', 'https://example.com/jobs/brightfield-annotator-25', 43000, 57000, 'rejected', 'Job board', 'resume_v1.pdf', '2026-10-20', NULL, 5, 'Role filled early'),
  (26, 'Summit Ops Co', 'Operations Associate', 'Remote', 'https://example.com/jobs/summit-ops-26', 47000, 61000, 'rejected', 'Company site', 'resume_v1.pdf', '2026-10-28', NULL, NULL, 'Experience mismatch noted'),
  (27, 'Lumen Data Works', 'Data Analyst', 'Remote', 'https://example.com/jobs/lumen-analyst-27', 60000, 77000, 'rejected', 'Job board', 'resume_v2.pdf', '2026-11-02', NULL, 7, 'Moved to other candidate'),
  (28, 'Atlas Insight Group', 'QA Tester', 'Remote', 'https://example.com/jobs/atlas-qa-28', 51000, 67000, 'rejected', 'Company site', 'resume_v1.pdf', '2026-11-06', NULL, NULL, 'No feedback given'),
  (29, 'Pinecrest AI', 'Data Annotator', 'Remote', 'https://example.com/jobs/pinecrest-annotator-29', 40000, 54000, 'withdrawn', 'Job board', 'resume_v1.pdf', '2026-11-09', NULL, 9, 'Schedule conflict'),
  (30, 'Copperline Labs', 'Operations Assistant', 'Denver CO', 'https://example.com/jobs/copperline-ops-30', 45000, 59000, 'withdrawn', 'Company site', 'resume_v1.pdf', '2026-11-13', NULL, NULL, 'Accepted other direction');

INSERT OR IGNORE INTO follow_ups (
    follow_up_id, application_id, follow_up_date, action_type, notes, completed_at
) VALUES
  (1, 5, '2026-10-20', 'email', 'Sent thank you after application', '2026-10-20'),
  (2, 6, '2026-10-22', 'message', 'Checked status on portal', '2026-10-22'),
  (3, 7, '2026-10-25', 'email', 'Asked about timeline', '2026-10-25'),
  (4, 12, '2026-11-08', 'call', 'Screening call prep done', '2026-11-08'),
  (5, 13, '2026-11-10', 'email', 'Sent work samples', '2026-11-10'),
  (6, 14, '2026-11-14', 'message', 'Confirmed screening time', '2026-11-14'),
  (7, 17, '2026-11-20', 'email', 'Sent interview availability', '2026-11-20'),
  (8, 18, '2026-11-23', 'call', 'Discussed start date range', '2026-11-23'),
  (9, 19, '2026-11-26', 'email', 'Sent portfolio link', '2026-11-26'),
  (10, 22, '2026-11-15', 'email', 'Asked offer details', '2026-11-15'),
  (11, 23, '2026-11-18', 'call', 'Negotiation call held', '2026-11-18'),
  (12, 5, '2026-12-16', 'email', 'Follow up on next steps', NULL),
  (13, 8, '2026-12-20', 'email', 'Check application status', NULL),
  (14, 12, '2026-12-16', 'message', 'Ask for screening update', NULL),
  (15, 17, '2026-12-16', 'email', 'Confirm panel schedule', NULL),
  (16, 20, '2026-12-20', 'call', 'Prepare final round questions', NULL),
  (17, 22, '2026-12-15', 'email', 'Confirm offer deadline', NULL),
  (18, 1, '2027-01-05', 'email', 'Ask about saved role opening', NULL);
