-- Q4: How many female patients had at least one admissions?
-- Ans: 43
SELECT COUNT(DISTINCT p.subject_id)
FROM patients AS p
JOIN admissions AS a
  ON p.subject_id = a.subject_id
WHERE p.gender = 'F';
