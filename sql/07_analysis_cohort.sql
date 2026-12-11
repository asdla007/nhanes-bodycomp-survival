DROP TABLE IF EXISTS analysis.cohort_dxa;
CREATE TABLE analysis.cohort_dxa AS

SELECT 
d.seqn,
d.sddsrvyr AS cycle,
d.riagendr AS sex,
d.ridageyr AS age,
d.ridreth1 AS race,
s.indfmpir AS indfmpir,
s.sdmvpsu AS psu,
s.sdmvstra AS stra,
CASE WHEN d.sddsrvyr IN (1,2) THEN s.wtmec4yr*0.5 ELSE s.wtmec2yr*0.25 END AS wt8yr,
m.mortstat AS death,
m.permth_exm AS fu_month,
m.ucod_leading AS ucod_death_cause,
x.mult,
x.dxaexsts AS dxa_test,
x.dxdtopf AS body_fat_pct,
x.dxdlale + x.dxdrale + x.dxdllle + x.dxdrlle AS alm_g,
b.bmxwt AS weight_kg,
b.bmxht AS height_cm,
b.bmxbmi AS bmi,
(x.dxdlale + x.dxdrale + x.dxdllle + x.dxdrlle)/1000/(b.bmxht/100)^2 AS almi
FROM staging.demo d
INNER JOIN staging.mort m ON d.seqn = m.seqn
INNER JOIN staging.dxx x ON d.seqn = x.seqn
INNER JOIN staging.design s ON d.seqn = s.seqn
LEFT JOIN staging.bmx b ON d.seqn = b.seqn
WHERE d.ridageyr >= 20
AND m.eligstat = 1
AND m.permth_exm > 0
AND x.dxdtopf IS NOT NULL
AND b.bmxht IS NOT NULL
AND b.bmxwt IS NOT NULL;

SELECT 
COUNT(*) AS n,
COUNT(DISTINCT seqn) AS n_people,
COUNT(*) FILTER(WHERE wt8yr =0 or wt8yr IS NULL) AS wt8yr_bad,
COUNT(*) FILTER(WHERE almi IS NULL) AS almi_null,
COUNT(*) FILTER(WHERE height_cm IS NULL) AS height_null,
COUNT(*) FILTER(WHERE weight_kg IS NULL) AS weight_null
FROM analysis.cohort_dxa;
