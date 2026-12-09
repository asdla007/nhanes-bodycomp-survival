DROP TABLE IF EXISTS analysis.cohort_dxa;

CREATE TABLE analysis.cohort_dxa AS

SELECT 
d.seqn,
d.riagendr AS sex,
d.ridageyr AS age,
d.ridreth1 AS race,
d.sddsrvyr AS cycle,
m.mortstat AS death,
m.permth_exm AS fu_month,
m.ucod_leading AS death_cause,
x.mult AS mult,
x.dxaexsts AS dxa_test,
x.dxdtopf AS body_fat_pct,
x.dxdlale + x.dxdrale + x.dxdllle + x.dxdrlle AS alm_g

FROM staging.demo d
INNER JOIN staging.mort m ON d.seqn=m.seqn
INNER JOIN staging.dxx x ON d.seqn=x.seqn

WHERE d.ridageyr >= 20
AND m.eligstat = 1
AND m.permth_exm > 0
AND x.dxdtopf IS NOT NULL;

SELECT COUNT(*) AS n_rows,
       COUNT(DISTINCT seqn) AS n_people,
       COUNT(*) FILTER (WHERE alm_g IS NULL) AS n_alm_null
FROM analysis.cohort_dxa;
