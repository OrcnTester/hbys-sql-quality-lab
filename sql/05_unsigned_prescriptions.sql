SELECT
    pr.prescription_id,
    p.full_name,
    d.department_name,
    pr.medicine_name,
    pr.e_signature_status,
    pr.created_at
FROM prescriptions pr
JOIN visits v ON v.visit_id = pr.visit_id
JOIN patients p ON p.patient_id = v.patient_id
JOIN departments d ON d.department_id = v.department_id
WHERE pr.e_signature_status <> 'Signed';