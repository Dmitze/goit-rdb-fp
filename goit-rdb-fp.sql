SELECT 
    cn.case_id,
    e.entity_name,
    cn.year,
    cn.number_rabies,
    year_difference(cn.year) as years_from_start
FROM cases_normalized cn
JOIN entities e ON cn.entity_id = e.entity_id
WHERE cn.year IS NOT NULL
LIMIT 15;