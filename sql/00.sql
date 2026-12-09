SELECT column_name, data_type
FROM information_schema.columns
WHERE table_schema = 'staging'
  AND table_name = 'demo'
ORDER BY ordinal_position;

SELECT dxaexsts,
       COUNT(*)                  AS n_rows,
       COUNT(dxdtopf)            AS n_has_value,
       COUNT(DISTINCT seqn)      AS n_people
FROM staging.dxx
GROUP BY dxaexsts
ORDER BY dxaexsts;

WITH per_person AS (
    SELECT seqn,
           COUNT(dxdtopf) AS n_has
    FROM staging.dxx
    GROUP BY seqn
)
SELECT n_has,
       COUNT(*) AS n_people
FROM per_person
GROUP BY n_has
ORDER BY n_has;