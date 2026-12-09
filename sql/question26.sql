-- Q26: On average, how many days pass between the start of one admission and the start of the same patient's next admission?
-- Answer: 232.0
WITH gaps AS (
  SELECT subject_id, admittime,
         LAG(admittime) OVER (PARTITION BY subject_id ORDER BY admittime) AS prev_admit
  FROM admissions
)
SELECT ROUND(AVG(julianday(admittime) - julianday(prev_admit)), 1)
FROM gaps
WHERE prev_admit IS NOT NULL;
