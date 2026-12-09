DROP TABLE IF EXISTS staging.bmx;

CREATE TABLE staging.bmx AS

SELECT 
CAST(seqn AS INTEGER) AS seqn,
1 AS sddsrvyr,
bmxwt,bmxht,bmxbmi
FROM raw.bmx_1999

UNION ALL

SELECT 
CAST(seqn AS INTEGER),
2 AS sddsrvyr,
bmxwt,bmxht,bmxbmi
FROM raw.bmx_2001

UNION ALL

SELECT 
CAST(seqn AS INTEGER),
3 AS sddsrvyr,
bmxwt,bmxht,bmxbmi
FROM raw.bmx_2003

UNION ALL

SELECT 
CAST(seqn AS INTEGER),
4 AS sddsrvyr,
bmxwt,bmxht,bmxbmi
FROM raw.bmx_2005;

SELECT sddsrvyr, COUNT(*) AS n
FROM staging.bmx
GROUP BY sddsrvyr
ORDER BY sddsrvyr;

