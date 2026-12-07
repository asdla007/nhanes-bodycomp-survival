--SELECT *
--FROM raw.dxx_1999

DROP TABLE IF EXISTS staging.dxx;
CREATE TABLE staging.dxx AS

SELECT 
CAST(seqn AS INTEGER) AS seqn,
CAST(_mult_ AS INTEGER) AS mult,
CAST(dxaexsts AS INTEGER) AS dxaexsts,
dxdlale,
dxdrale,
dxdllle,
dxdrlle,
dxdtopf,
1 AS sddsrvyr
FROM raw.dxx_1999

UNION ALL

SELECT 
CAST(seqn AS INTEGER) AS seqn,
CAST(_mult_ AS INTEGER) AS mult,
CAST(dxaexsts AS INTEGER) AS dxaexsts,
dxdlale,
dxdrale,
dxdllle,
dxdrlle,
dxdtopf,
2 AS sddsrvyr
FROM raw.dxx_2001

UNION ALL

SELECT 
CAST(seqn AS INTEGER) AS seqn,
CAST(_mult_ AS INTEGER) AS mult,
CAST(dxaexsts AS INTEGER) AS dxaexsts,
dxdlale,
dxdrale,
dxdllle,
dxdrlle,
dxdtopf,
3 AS sddsrvyr
FROM raw.dxx_2003

UNION ALL

SELECT 
CAST(seqn AS INTEGER) AS seqn,
CAST(_mult_ AS INTEGER) AS mult,
CAST(dxaexsts AS INTEGER) AS dxaexsts,
dxdlale,
dxdrale,
dxdllle,
dxdrlle,
dxdtopf,
4 AS sddsrvyr
FROM raw.dxx_2005;

SELECT COUNT(*) AS total,
COUNT(DISTINCT seqn) AS n_people,
sddsrvyr
FROM staging.dxx
GROUP BY sddsrvyr
ORDER BY sddsrvyr;