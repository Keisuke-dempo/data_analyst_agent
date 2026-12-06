-- Q12: What is the average number of diagnoses per admission, rounded to 1 decimal place?
-- Answer: 16.4
SELECT ROUND(AVG(n), 1)
FROM (
  SELECT hadm_id, COUNT(*) AS n
  FROM diagnoses_icd
  GROUP BY hadm_id
);
