-- Q9: How many admissions ended in death in hospital, and how many did not? Return two rows: the label('alive' or 'death') and count, ordered by label.
-- Answer: alive 260, death 15
SELECT
  CASE WHEN hospital_expire_flag = 1 THEN 'death' ELSE 'alive' END AS outcome,
  COUNT(*) AS n
FROM admissions
GROUP BY outcome;
