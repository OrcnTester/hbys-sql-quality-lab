SELECT
    national_id,
    COUNT(*) AS duplicate_count
FROM patients
WHERE national_id IS NOT NULL
GROUP BY national_id
HAVING COUNT(*) > 1;