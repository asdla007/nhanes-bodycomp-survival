DROP TABLE IF EXISTS staging.design;

CREATE TABLE staging.design AS

SELECT
CAST(seqn AS INTEGER) AS seqn,
CAST(sddsrvyr AS INTEGER) AS sddsrvyr,
CAST(sdmvstra AS INTEGER) AS sdmvstra,
CAST(sdmvpsu AS INTEGER) AS sdmvpsu,
wtmec2yr,wtmec4yr,indfmpir
FROM raw.demo_1999

UNION ALL

SELECT
CAST(seqn AS INTEGER),
CAST(sddsrvyr AS INTEGER),
CAST(sdmvstra AS INTEGER),
CAST(sdmvpsu AS INTEGER),
wtmec2yr,wtmec4yr,indfmpir
FROM raw.demo_2001

UNION ALL

SELECT
CAST(seqn AS INTEGER),
CAST(sddsrvyr AS INTEGER),
CAST(sdmvstra AS INTEGER),
CAST(sdmvpsu AS INTEGER),
wtmec2yr,NULL,indfmpir
FROM raw.demo_2003

UNION ALL

SELECT
CAST(seqn AS INTEGER),
CAST(sddsrvyr AS INTEGER),
CAST(sdmvstra AS INTEGER),
CAST(sdmvpsu AS INTEGER),
wtmec2yr,NULL,indfmpir
FROM raw.demo_2005;

SELECT sddsrvyr,
       COUNT(*)        AS n,
       COUNT(wtmec4yr) AS n_wt4,
       SUM(wtmec2yr)   AS sum_wt2
FROM staging.design
GROUP BY sddsrvyr
ORDER BY sddsrvyr;

