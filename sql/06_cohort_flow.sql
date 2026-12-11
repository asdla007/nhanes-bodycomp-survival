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
WHERE dxdtopf IS NOT NULL),

fu_ok AS(
SELECT seqn
FROM staging.mort
WHERE permth_exm > 0),

ht_wt_ok AS(
SELECT seqn
FROM staging.bmx
WHERE bmxht IS NOT NULL AND bmxwt IS NOT NULL
),

adult_elig AS(
SELECT a.seqn
FROM adult a
INNER JOIN elig b ON a.seqn=b.seqn),

adult_elig_dxx_ok AS(
SELECT a.seqn
FROM adult_elig a
INNER JOIN dxx_ok b ON a.seqn=b.seqn),

adult_elig_dxx_ok_fu_ok AS(
SELECT a.seqn
FROM adult_elig_dxx_ok a
INNER JOIN fu_ok b ON a.seqn=b.seqn),

final_ht_wt_ok AS(
SELECT a.seqn
FROM adult_elig_dxx_ok_fu_ok a
INNER JOIN ht_wt_ok h ON a.seqn=h.seqn)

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
FROM adult_elig_dxx_ok
UNION ALL
SELECT 'adult_elig_dxx_ok_fu_ok', COUNT(*)
FROM adult_elig_dxx_ok_fu_ok
UNION ALL
SELECT 'final_ht_wt_ok', COUNT(*)
FROM final_ht_wt_ok;
