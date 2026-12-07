CREATE SCHEMA IF NOT EXISTS staging;

DROP TABLE IF EXISTS staging.demo;
CREATE TABLE staging.demo AS

SELECT CAST(seqn AS INTEGER) AS seqn,
CAST(sddsrvyr AS INTEGER) AS sddsrvyr,
CAST(riagendr AS INTEGER) AS riagendr,
CAST(ridageyr AS INTEGER) AS ridageyr,
CAST(ridreth1 AS INTEGER) AS ridreth1
FROM raw.demo_1999

UNION ALL

SELECT CAST(seqn AS INTEGER) AS seqn,
CAST(sddsrvyr AS INTEGER) AS sddsrvyr,
CAST(riagendr AS INTEGER) AS riagendr,
CAST(ridageyr AS INTEGER) AS ridageyr,
CAST(ridreth1 AS INTEGER) AS ridreth1
FROM raw.demo_2001

UNION ALL

SELECT CAST(seqn AS INTEGER) AS seqn,
CAST(sddsrvyr AS INTEGER) AS sddsrvyr,
CAST(riagendr AS INTEGER) AS riagendr,
CAST(ridageyr AS INTEGER) AS ridageyr,
CAST(ridreth1 AS INTEGER) AS ridreth1
FROM raw.demo_2003

UNION ALL

SELECT CAST(seqn AS INTEGER) AS seqn,
CAST(sddsrvyr AS INTEGER) AS sddsrvyr,
CAST(riagendr AS INTEGER) AS riagendr,
CAST(ridageyr AS INTEGER) AS ridageyr,
CAST(ridreth1 AS INTEGER) AS ridreth1
FROM raw.demo_2005;

SELECT sddsrvyr,
COUNT(*) AS total,
COUNT(DISTINCT seqn) AS n_people
FROM staging.demo
GROUP BY sddsrvyr
ORDER BY sddsrvyr;