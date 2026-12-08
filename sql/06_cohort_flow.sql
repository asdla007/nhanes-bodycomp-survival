WITH

adult AS(
SELECT seqn
FROM staging.demo
WHERE ridageyr >= 20),

elig AS(
SELECT seqn
FROM staging.mort
WHERE eligstat=1),

dxx_ok AS(
SELECT DISTINCT seqn
FROM staging.dxx
WHERE dxaexsts=1),

adult_elig AS(
SELECT a.seqn
FROM adult a
INNER JOIN elig b ON a.seqn=b.seqn),

adult_elig_dxx_ok AS(
SELECT a.seqn
FROM adult_elig a
INNER JOIN dxx_ok b ON a.seqn=b.seqn)

SELECT 'all' AS step, COUNT(*) AS n 
FROM staging.demo
UNION ALL
SELECT 'adult', COUNT(*)
FROM adult
UNION ALL
SELECT 'adult_elig', COUNT(*)
FROM adult_elig
UNION ALL
SELECT 'adult_elig_dxx_ok', COUNT(*)
FROM adult_elig_dxx_ok;
