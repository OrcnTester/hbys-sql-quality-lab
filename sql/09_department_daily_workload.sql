SELECT
    d.department_name,
    DATE(v.visit_date) AS visit_day,
    COUNT(*) AS total_visit_count
FROM visits v
JOIN departments d ON d.department_id = v.department_id
GROUP BY
    d.department_name,
    DATE(v.visit_date)
ORDER BY
    visit_day ASC,
    total_visit_count DESC;