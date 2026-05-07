SELECT
    patient_id,
    full_name,
    national_id,
    birth_date,
    phone
FROM patients
WHERE national_id IS NULL
   OR birth_date IS NULL
   OR phone IS NULL;