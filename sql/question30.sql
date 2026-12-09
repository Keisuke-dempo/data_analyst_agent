-- Q30: Among patients with at least two admissions, what percentage had at least one readmission within 30 days of a previous discharge?
-- Answer: 54.2
WITH gaps AS (
  SELECT subject_id, admittime,
         LAG(dischtime) OVER (PARTITION BY subject_id ORDER BY admittime) AS prev
  FROM admissions
),
repeat_patients AS (
  SELECT subject_id
  FROM admissions
  GROUP BY subject_id
  HAVING COUNT(*) >= 2
),
quick AS (
  SELECT DISTINCT subject_id
  FROM gaps
  WHERE prev IS NOT NULL
    AND julianday(admittime) - julianday(prev) <= 30
)
SELECT ROUND(100.0 * (SELECT COUNT(*) FROM quick)
                   / (SELECT COUNT(*) FROM repeat_patients), 1);
