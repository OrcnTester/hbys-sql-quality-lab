SELECT
    ii.procedure_id,
    p.full_name,
    ii.procedure_code,
    COUNT(*) AS duplicate_invoice_count,
    SUM(ii.amount) AS duplicated_total_amount
FROM invoice_items ii
JOIN invoices inv ON inv.invoice_id = ii.invoice_id
JOIN visits v ON v.visit_id = inv.visit_id
JOIN patients p ON p.patient_id = v.patient_id
GROUP BY
    ii.procedure_id,
    p.full_name,
    ii.procedure_code
HAVING COUNT(*) > 1;