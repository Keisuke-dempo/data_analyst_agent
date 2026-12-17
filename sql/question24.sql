-- Q24: For each gender, what is the average number of diagnoses per admission, rounded to 1 decimal place?
-- Answer: F 16.4, M 16.4
WITH per_admission AS (
  SELECT d.hadm_id, p.gender, COUNT(*) AS n
  FROM diagnoses_icd AS d
  JOIN patients AS p
    ON d.subject_id = p.subject_id
  GROUP BY d.hadm_id, p.gender
)
SELECT gender, ROUND(AVG(n), 1) AS average
FROM per_admission
GROUP BY gender;

