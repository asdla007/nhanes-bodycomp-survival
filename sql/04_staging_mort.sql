--SELECT *
--FROM raw.mort_1999;

DROP TABLE IF EXISTS staging.mort;
CREATE TABLE staging.mort AS

SELECT
CAST(seqn AS INTEGER) AS seqn,
CAST(eligstat AS INTEGER) AS eligstat,
CAST(mortstat AS INTEGER) AS mortstat,
CAST(ucod_leading AS INTEGER) AS ucod_leading,
CAST(diabetes AS INTEGER) AS diabetes,
CAST(hyperten AS INTEGER) AS hyperten,
CAST(permth_int AS INTEGER) AS permth_int,
CAST(permth_exm AS INTEGER) AS permth_exm,
1 AS sddsrvyr
FROM raw.mort_1999

UNION ALL

SELECT
CAST(seqn AS INTEGER) AS seqn,
CAST(eligstat AS INTEGER) AS eligstat,
CAST(mortstat AS INTEGER) AS mortstat,
CAST(ucod_leading AS INTEGER) AS ucod_leading,
CAST(diabetes AS INTEGER) AS diabetes,
CAST(hyperten AS INTEGER) AS hyperten,
CAST(permth_int AS INTEGER) AS permth_int,
CAST(permth_exm AS INTEGER) AS permth_exm,
2 AS sddsrvyr
FROM raw.mort_2001

UNION ALL

SELECT
CAST(seqn AS INTEGER) AS seqn,
CAST(eligstat AS INTEGER) AS eligstat,
CAST(mortstat AS INTEGER) AS mortstat,
CAST(ucod_leading AS INTEGER) AS ucod_leading,
CAST(diabetes AS INTEGER) AS diabetes,
CAST(hyperten AS INTEGER) AS hyperten,
CAST(permth_int AS INTEGER) AS permth_int,
CAST(permth_exm AS INTEGER) AS permth_exm,
3 AS sddsrvyr
FROM raw.mort_2003

UNION ALL

SELECT
CAST(seqn AS INTEGER) AS seqn,
CAST(eligstat AS INTEGER) AS eligstat,
CAST(mortstat AS INTEGER) AS mortstat,
CAST(ucod_leading AS INTEGER) AS ucod_leading,
CAST(diabetes AS INTEGER) AS diabetes,
CAST(hyperten AS INTEGER) AS hyperten,
CAST(permth_int AS INTEGER) AS permth_int,
CAST(permth_exm AS INTEGER) AS permth_exm,
4 AS sddsrvyr
FROM raw.mort_2005;

SELECT sddsrvyr,
COUNT(*) AS total,
COUNT(DISTINCT seqn) AS n_people
FROM staging.mort
GROUP BY sddsrvyr
ORDER BY sddsrvyr;