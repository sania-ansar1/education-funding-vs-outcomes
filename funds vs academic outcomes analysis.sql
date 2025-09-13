-- Initial Data Preview
SELECT *
FROM education_inequality_data
LIMIT 10;

-- Check NULLs in all important columns
SELECT COUNT(*) AS null_funding
FROM education_inequality_data
WHERE funding_per_student_usd IS NULL;

SELECT COUNT(*) AS null_score
FROM education_inequality_data
WHERE avg_test_score_percent IS NULL;

SELECT COUNT(*) AS null_internet
FROM education_inequality_data
WHERE internet_access_percent IS NULL;

SELECT COUNT(*) AS null_dropout
FROM education_inequality_data
WHERE dropout_rate_percent IS NULL;

-- Check invalid ranges
SELECT *
FROM education_inequality_data
WHERE funding_per_student_usd < 0;

SELECT *
FROM education_inequality_data
WHERE avg_test_score_percent < 0 OR avg_test_score_percent > 100;

SELECT *
FROM education_inequality_data
WHERE internet_access_percent < 0 OR internet_access_percent > 100;

SELECT *
FROM education_inequality_data
WHERE dropout_rate_percent < 0 OR dropout_rate_percent > 100;

-- if funding has text inside
SELECT funding_per_student_usd
FROM education_inequality_data
WHERE funding_per_student_usd LIKE '%USD%';

-- Descriptive Statistics
SELECT AVG(funding_per_student_usd) AS avg_funding,
MIN(funding_per_student_usd) AS min_funding,
MAX(funding_per_student_usd) AS max_funding
FROM education_inequality_data;

SELECT AVG(avg_test_score_percent) AS avg_test_score,
MIN(avg_test_score_percent) AS min_test_score,
MAX(avg_test_score_percent) AS max_test_score
FROM education_inequality_data;

SELECT AVG(internet_access_percent) AS avg_internet_access,
MIN(internet_access_percent) AS min_internet_access,
MAX(internet_access_percent) AS max_internet_access
FROM education_inequality_data;
  
SELECT AVG(dropout_rate_percent) AS avg_dropout_rate,
MIN(dropout_rate_percent) AS min_dropout_rate,
MAX(dropout_rate_percent) AS max_dropout_rate
FROM education_inequality_data;

-- This query shows how funding, test scores, dropout rates, and internet access vary by funding level
SELECT 
    funding_per_student_usd,
    NTILE(4) OVER (ORDER BY funding_per_student_usd) AS funding_quartile
FROM education_inequality_data;

SELECT 
    funding_quartile,
    AVG(funding_per_student_usd) AS avg_funding,
    AVG(avg_test_score_percent) AS avg_score,
    AVG(dropout_rate_percent) AS avg_dropout,
    AVG(internet_access_percent) AS avg_internet
FROM (
    SELECT *,
           NTILE(4) OVER (ORDER BY funding_per_student_usd) AS funding_quartile
    FROM education_inequality_data
) q
GROUP BY funding_quartile
ORDER BY funding_quartile;




