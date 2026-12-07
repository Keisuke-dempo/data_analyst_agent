-- Q13: What percentage of patients are female, rounded to 1 decimal place?
-- Answer: 43.0
SELECT ROUND(100.0 * SUM(CASE WHEN gender = 'F' THEN 1 ELSE 0 END) / COUNT(*), 1)
FROM patients;
