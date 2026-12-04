-- Q11: How many patients have never been recorded with a diagnosis?
-- Answer: 0
SELECT COUNT(DISTINCT p.subject_id)
FROM patients AS p
LEFT JOIN diagnoses_icd AS d
  ON p.subject_id = d.subject_id
WHERE d.subject_id IS NULL;
