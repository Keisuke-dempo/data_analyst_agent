-- Q27: How many admissions started within 30 days after the same patient's previous discharge?
-- Answer: 53
WITH gaps AS (
  SELECT subject_id, admittime, dischtime,
         LAG(dischtime) OVER (PARTITION BY subject_id ORDER BY admittime) AS prev_disch
  FROM admissions
)
SELECT COUNT(*)
FROM gaps
WHERE prev_disch IS NOT NULL
  AND julianday(admittime) - julianday(prev_disch) <= 30;
