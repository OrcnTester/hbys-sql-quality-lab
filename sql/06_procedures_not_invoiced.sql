SELECT
    proc.procedure_id,
    proc.visit_id,
    p.full_name,
    proc.procedure_code,
    proc.procedure_name,
    proc.amount
FROM procedures proc
JOIN visits v ON v.visit_id = proc.visit_id
JOIN patients p ON p.patient_id = v.patient_id
LEFT JOIN invoice_items ii
    ON ii.procedure_id = proc.procedure_id
WHERE ii.invoice_item_id IS NULL;