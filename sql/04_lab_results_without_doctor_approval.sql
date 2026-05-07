SELECT
    l.lab_order_id,
    p.full_name,
    d.department_name,
    l.test_name,
    l.result_status,
    l.critical_value,
    l.approved_by_doctor,
    l.action_note
FROM lab_orders l
JOIN visits v ON v.visit_id = l.visit_id
JOIN patients p ON p.patient_id = v.patient_id
JOIN departments d ON d.department_id = v.department_id
WHERE l.result_status = 'Completed'
  AND l.approved_by_doctor = 0;