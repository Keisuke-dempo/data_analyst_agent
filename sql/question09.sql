-- Q9: How many admissions ended in death in hospital, and how many did not?
-- Answer: alive 260, death 15
SELECT
  CASE WHEN hospital_expire_flag = 1 THEN 'death' ELSE 'alive' END AS outcome,
  COUNT(*) AS n
FROM admissions
GROUP BY outcome;
