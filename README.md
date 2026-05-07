# HBYS SQL Quality Lab

SQL-Based HBYS Data Quality, Workflow Control and Operational Risk Analysis.

This project demonstrates how SQL can be used to analyze Hospital Information Management System data and detect operational issues such as:

- Missing patient identity data
- Duplicate patient records
- Visits without diagnosis
- Laboratory results without doctor approval
- Unsigned prescriptions
- Procedures not reflected in invoices
- Duplicate invoice items
- Open visits without discharge
- Department workload trends
- HBYS operational risk scoring

## Why This Project Matters

Hospital Information Management Systems generate large amounts of operational and clinical workflow data.  
Small data quality problems can create major issues in patient safety, billing, reporting, and audit processes.

This lab provides simple but practical SQL queries to detect those problems.

## Tech Stack

- SQLite
- SQL
- VS Code
- Fake healthcare data

## Project Structure

```text
hbys-sql-quality-lab/
├── schema.sql
├── seed_data.sql
├── sql/
├── reports/
└── docs/
```
## Example Use Cases
- Detect missing patient information
- Find duplicate patient registrations
- Identify visits without diagnosis
- Detect unsigned e-prescriptions
- Find procedures not added to invoices
- Generate operational risk scores