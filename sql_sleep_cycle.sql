select* from customer;
-- divided sleeping houre into 4 category
SELECT
    CASE
        WHEN sleep_hours < 5 THEN '1. Severe Sleep Deprivation'
        WHEN sleep_hours < 7 THEN '2. Insufficient / Borderline Sleep'
        WHEN sleep_hours < 9 THEN '3. Optimal Sleep'
        ELSE '4.  Oversleeping'
    END AS sleep_group,
    COUNT(*) AS people,
    ROUND(AVG(age), 1) AS avg_age,
    SUM(gender = 'Male') AS male,
    SUM(gender = 'Female') AS female,
    ROUND(AVG(stress_level), 2) AS avg_stress,
    ROUND(AVG(bmi), 1) AS avg_bmi
FROM customer
WHERE sleep_hours IS NOT NULL
GROUP BY sleep_group
ORDER BY sleep_group;

-- check effort of smoking on sleep in different age group and sleep hore
SELECT
    `Age-Group` AS age_group,
    CASE WHEN smoker = 1 THEN 'Smoker' ELSE 'Non-smoker' END AS smoking_status,
    COUNT(*) AS people,
    ROUND(AVG(sleep_hours), 2) AS avg_sleep_hours,
    ROUND(AVG(sleep_quality), 2) AS avg_sleep_quality,
    ROUND(100 * AVG(sleep_hours < 5), 1) AS pct_under_5,
    ROUND(100 * AVG(sleep_hours >= 5 AND sleep_hours < 7), 1) AS pct_5_to_7,
    ROUND(100 * AVG(sleep_hours >= 7 AND sleep_hours < 9), 1) AS pct_7_to_9,
    ROUND(100 * AVG(sleep_hours >= 9), 1) AS pct_9_plus
FROM customer
WHERE sleep_hours IS NOT NULL
  AND smoker IS NOT NULL
GROUP BY age_group, smoking_status
ORDER BY age_group, smoking_status;

-- different oocupation avg sleep, avg stress and % disorder
WITH job_stats AS (
    SELECT
        occupation,
        COUNT(*) AS people,
        ROUND(AVG(sleep_hours), 2) AS avg_sleep,
        ROUND(AVG(stress_level), 2) AS avg_stress,
        ROUND(100 * AVG(sleep_disorder = 1), 1) AS pct_disorder
    FROM customer
    GROUP BY occupation
)
SELECT *,
       RANK() OVER (ORDER BY avg_sleep) AS least_sleep_rank
FROM job_stats
ORDER BY least_sleep_rank;