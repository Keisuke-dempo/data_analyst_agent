-- Q14: What is the average length of stay (days) for admissions that ended in death in hospital vs those that did not?
-- Answer: alive 6.6, death 10.9
SELECT
  CASE WHEN hospital_expire_flag = 1 THEN 'death' ELSE 'alive' END AS outcome,
  ROUND(AVG(julianday(dischtime) - julianday(admittime)), 1) AS avg_days
FROM admissions
GROUP BY hospital_expire_flag;
