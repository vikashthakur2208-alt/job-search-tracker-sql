# Job Search Tracker (SQL)

A small SQLite database for tracking applications, contacts, and follow-ups.

## Files

- `schema.sql`: tables, constraints, and views
- `seed.sql`: sample data (optional)
- `queries.sql`: reporting and maintenance queries

## Setup

```bash
sqlite3 jobsearch.db < schema.sql
sqlite3 jobsearch.db < seed.sql        # optional sample data
sqlite3 -header -column jobsearch.db   # open an interactive session
```

Then try:

```sql
SELECT * FROM v_pipeline_summary;
SELECT * FROM v_follow_ups_due;
```

## Git setup

```bash
git init
echo "*.db" > .gitignore   # keep personal data out of the repo
git add schema.sql seed.sql queries.sql README.md .gitignore
git commit -m "Initial job search tracker"
```

## Ideas to extend

- Add a `resumes` table to track which version you sent to each job.
- Add a `tags` table for things like "dream job" or "needs research."
- Export to CSV for a spreadsheet view: `sqlite3 -csv jobsearch.db "SELECT * FROM v_active_applications;" > active.csv`
- Point an AI assistant at `schema.sql` and your `.db` export to generate new reports.
