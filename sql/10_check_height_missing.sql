SELECT CASE WHEN height_cm IS NULL THEN 'no_height' ELSE 'has_height' END AS height_group,
COUNT(*) AS n,
ROUND(AVG(age),1) AS mean_age,
PERCENTILE_CONT(0.5) WITHIN GROUP (ORDER BY age) AS median_age,
ROUND(AVG(death)*100,1) AS death_pct
FROM analysis.cohort_dxa
WHERE mult=1
GROUP BY height_group
ORDER BY height_group;