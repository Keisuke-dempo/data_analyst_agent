-- Q23: For each patient, find their longest stay in days. What is the average of those longest stays across all patients?
-- Answer: 10.4
SELECT ROUND(AVG(longest), 1)
FROM (
  SELECT subject_id,
         MAX(julianday(dischtime) - julianday(admittime)) AS longest
  FROM admissions
  GROUP BY subject_id
);
