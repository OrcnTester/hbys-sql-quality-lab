# HBYS SQL Quality Analysis Report

## Project Summary

This project demonstrates SQL-based quality control and operational risk analysis for Hospital Information Management Systems.

The analysis focuses on:

- Missing patient identity data
- Duplicate patient records
- Visits without diagnosis
- Laboratory results without doctor approval
- Unsigned or failed e-prescriptions
- Procedures not reflected in invoices
- Duplicate invoice items
- Open visits without discharge
- Department-based daily workload
- HBYS operational risk scoring

---

## Key Findings

### 1. Missing Patient Identity Data

Detected patient records with missing national ID, birth date, or phone information.

Business impact:

- Patient matching problems
- Communication failures
- Registration quality issues

---

### 2. Duplicate Patient Records

Detected duplicate patient records by national ID.

Business impact:

- Fragmented patient history
- Reporting inconsistencies
- Possible billing and workflow confusion

---

### 3. Visits Without Diagnosis

Detected open visits where diagnosis information was not entered.

Business impact:

- Incomplete clinical workflow
- Risky medical documentation
- Possible invoice/SUT processing issues

---

### 4. Laboratory Results Without Doctor Approval

Detected completed laboratory results that were not approved by a doctor.

Business impact:

- Clinical follow-up risk
- Delayed treatment decisions
- Quality and audit risk

---

### 5. Unsigned Prescriptions

Detected prescriptions with failed or missing e-signature status.

Business impact:

- E-prescription workflow failure
- Patient service interruption
- Doctor/user action follow-up requirement

---

### 6. Procedures Not Invoiced

Detected medical procedures that were performed but not reflected in invoice items.

Business impact:

- Revenue leakage
- Incomplete billing process
- Financial control risk

---

### 7. Duplicate Invoice Items

Detected procedures billed more than once.

Business impact:

- Incorrect billing
- Patient/insurance dispute risk
- Audit and compliance risk

---

## Conclusion

This mini-lab shows how SQL can be used to detect HBYS data quality problems, workflow breaks, operational risks, and revenue leakage scenarios.
