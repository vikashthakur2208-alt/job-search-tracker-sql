-- Job Search Tracker reporting and maintenance queries (SQLite)
-- Reporting queries are safe to run any time. Maintenance examples are
-- commented out at the bottom so nothing changes by accident.

-- 1. Pipeline summary by status
SELECT * FROM v_pipeline_summary;

-- 2. Everything still active, soonest follow-up first
SELECT * FROM v_active_applications;

-- 3. Follow-ups that are due now (or overdue)
SELECT * FROM v_follow_ups_due;

-- 4. Applications per company, busiest first
SELECT company, COUNT(*) AS applications
FROM applications
GROUP BY company
ORDER BY applications DESC, company;

-- 5. Contacts with how many applications they are linked to
SELECT
    c.contact_id,
    c.full_name,
    c.email,
    c.company,
    COUNT(a.application_id) AS linked_applications
FROM contacts AS c
LEFT JOIN applications AS a ON a.contact_id = c.contact_id
GROUP BY c.contact_id
ORDER BY linked_applications DESC, c.full_name;

-- 6. Applications sent in the last 30 days
SELECT application_id, company, role_title, status, date_applied
FROM applications
WHERE date_applied >= date('now', '-30 days')
ORDER BY date_applied DESC;

-- 7. Follow-up completion at a glance
SELECT
    COUNT(*)                                    AS total_follow_ups,
    SUM(completed_at IS NOT NULL)               AS completed,
    SUM(completed_at IS NULL)                   AS pending,
    SUM(completed_at IS NULL
        AND follow_up_date <= date('now'))      AS overdue
FROM follow_ups;

-- 8. Salary ranges on record (posted ranges only)
SELECT
    COUNT(*)                          AS applications_with_salary,
    ROUND(AVG(salary_min), 0)         AS avg_min,
    ROUND(AVG(salary_max), 0)         AS avg_max
FROM applications
WHERE salary_min IS NOT NULL OR salary_max IS NOT NULL;

-- 9. Stale applications: applied 14+ days ago, still no reply stage change
SELECT application_id, company, role_title, status, date_applied
FROM applications
WHERE status = 'applied'
  AND date_applied <= date('now', '-14 days')
ORDER BY date_applied;

-- 10. Next follow-up per active application (from follow_ups, not yet done)
SELECT
    a.application_id,
    a.company,
    a.role_title,
    a.status,
    MIN(f.follow_up_date) AS next_follow_up
FROM applications AS a
JOIN follow_ups AS f
  ON f.application_id = a.application_id
 AND f.completed_at IS NULL
WHERE a.status NOT IN ('rejected', 'withdrawn')
GROUP BY a.application_id
ORDER BY next_follow_up;

-- Maintenance examples (uncomment, edit ids/dates, then run):
-- Mark a follow-up done:
-- UPDATE follow_ups SET completed_at = date('now') WHERE follow_up_id = 1;

-- Move an application to the next stage:
-- UPDATE applications SET status = 'interview' WHERE application_id = 2;

-- Push a follow-up out by a week:
-- UPDATE applications
--    SET next_follow_up_date = date(next_follow_up_date, '+7 days')
--  WHERE application_id = 2;
