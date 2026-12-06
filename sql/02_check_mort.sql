SELECT *
FROM raw.dxx_1999
LIMIT 5;

SELECT _mult_ AS mult,
COUNT(*) AS total, 
COUNT(DISTINCT seqn) AS n_people
FROM raw.dxx_1999
GROUP BY _mult_
ORDER BY _mult_;

