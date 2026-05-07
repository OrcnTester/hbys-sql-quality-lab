WITH risk_flags AS (
    SELECT
        v.visit_id,
        p.full_name,
        d.department_name,

        CASE WHEN v.diagnosis_code IS NULL THEN 1 ELSE 0 END AS missing_diagnosis_risk,

        CASE WHEN v.status = 'Open' AND v.discharge_time IS NULL THEN 1 ELSE 0 END AS open_visit_risk,

        CASE WHEN EXISTS (
            SELECT 1
            FROM lab_orders l
            WHERE l.visit_id = v.visit_id
              AND l.result_status = 'Completed'
              AND l.approved_by_doctor = 0
        ) THEN 1 ELSE 0 END AS unapproved_lab_risk,

        CASE WHEN EXISTS (
            SELECT 1
            FROM prescriptions pr
            WHERE pr.visit_id = v.visit_id
              AND pr.e_signature_status <> 'Signed'
        ) THEN 1 ELSE 0 END AS unsigned_prescription_risk,

        CASE WHEN EXISTS (
            SELECT 1
            FROM procedures proc
            LEFT JOIN invoice_items ii
                ON ii.procedure_id = proc.procedure_id
            WHERE proc.visit_id = v.visit_id
              AND ii.invoice_item_id IS NULL
        ) THEN 1 ELSE 0 END AS uninvoiced_procedure_risk

    FROM visits v
    JOIN patients p ON p.patient_id = v.patient_id
    JOIN departments d ON d.department_id = v.department_id
)

SELECT
    visit_id,
    full_name,
    department_name,
    missing_diagnosis_risk,
    open_visit_risk,
    unapproved_lab_risk,
    unsigned_prescription_risk,
    uninvoiced_procedure_risk,

    (
        missing_diagnosis_risk * 2 +
        open_visit_risk * 2 +
        unapproved_lab_risk * 3 +
        unsigned_prescription_risk * 3 +
        uninvoiced_procedure_risk * 5
    ) AS hbys_risk_score,

    CASE
        WHEN (
            missing_diagnosis_risk * 2 +
            open_visit_risk * 2 +
            unapproved_lab_risk * 3 +
            unsigned_prescription_risk * 3 +
            uninvoiced_procedure_risk * 5
        ) >= 7 THEN 'Kritik Risk'

        WHEN (
            missing_diagnosis_risk * 2 +
            open_visit_risk * 2 +
            unapproved_lab_risk * 3 +
            unsigned_prescription_risk * 3 +
            uninvoiced_procedure_risk * 5
        ) >= 3 THEN 'Orta Risk'

        ELSE 'Düşük Risk'
    END AS risk_level

FROM risk_flags
ORDER BY hbys_risk_score DESC;