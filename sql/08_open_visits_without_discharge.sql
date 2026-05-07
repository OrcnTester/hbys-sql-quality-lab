SELECT
    v.visit_id,
    p.full_name,
    d.department_name,
    v.visit_date,
    v.status,
    v.discharge_time
FROM visits v
JOIN patients p ON p.patient_id = v.patient_id
JOIN departments d ON d.department_id = v.department_id
WHERE v.status = 'Open'
  AND v.discharge_time IS NULL;