-- CREATE DATABASE healthcare; 

-- SELECT * FROM healthcare.diabetic_data
-- LIMIT 10;

-- -- Top 10 most frequent diagnoses
SELECT 
    diagnosis_code, 
    COUNT(*) AS frequency
FROM (
    SELECT diag_1 AS diagnosis_code FROM healthcare.diabetic_data WHERE diag_1 <> '?'
    UNION ALL
    SELECT diag_2 AS diagnosis_code FROM healthcare.diabetic_data WHERE diag_2 <> '?'
    UNION ALL
    SELECT diag_3 AS diagnosis_code FROM healthcare.diabetic_data WHERE diag_3 <> '?'
) AS combined_diagnoses
GROUP BY diagnosis_code
ORDER BY frequency DESC
LIMIT 10;

-- -- Average length of hospital stay per admission type
SELECT 
    admission_type_id, 
    ROUND(AVG(time_in_hospital), 2) AS avg_length_of_stay
FROM healthcare.diabetic_data
GROUP BY admission_type_id
ORDER BY admission_type_id;

-- -- Number of readmitted patients and the percentage of total encounters that they represent
SELECT 
    COUNT(*) AS total_encounters,
    
    COUNT(CASE WHEN readmitted <> 'NO' THEN 1 END) AS total_readmissions,
    ROUND((COUNT(CASE WHEN readmitted <> 'NO' THEN 1 END) / COUNT(*)) * 100, 2) AS total_readmission_pct,
    
    COUNT(CASE WHEN readmitted = '<30' THEN 1 END) AS readmissions_under_30,
    ROUND((COUNT(CASE WHEN readmitted = '<30' THEN 1 END) / COUNT(*)) * 100, 2) AS pct_under_30,
    
    COUNT(CASE WHEN readmitted = '>30' THEN 1 END) AS readmissions_over_30,
    ROUND((COUNT(CASE WHEN readmitted = '>30' THEN 1 END) / COUNT(*)) * 100, 2) AS pct_over_30
FROM healthcare.diabetic_data;

-- -- Age distribution of patients
SELECT 
    age,
    COUNT(*) AS patient_count,
    ROUND(
        (COUNT(*) / (SELECT COUNT(*) FROM healthcare.diabetic_data)) * 100, 
        2
    ) AS percentage_of_total
FROM healthcare.diabetic_data
GROUP BY age
ORDER BY age;


-- -- Average number of medications prescribed for patients in each age group
SELECT 
    age,
    ROUND(AVG(num_medications), 2) AS avg_medications_prescribed
FROM healthcare.diabetic_data
GROUP BY age
ORDER BY age;

-- -- Distribution of readmission rates across different payer codes
SELECT 
    payer_code,
    COUNT(*) AS total_encounters,
    COUNT(CASE WHEN readmitted <> 'NO' THEN 1 END) AS total_readmissions,
    ROUND(
        (COUNT(CASE WHEN readmitted <> 'NO' THEN 1 END) / COUNT(*)) * 100, 
        2
    ) AS readmission_rate_percentage
FROM healthcare.diabetic_data
GROUP BY payer_code
ORDER BY readmission_rate_percentage DESC;
