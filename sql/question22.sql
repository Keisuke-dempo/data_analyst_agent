-- Q22: How many admissions were of an emergency type (EW EMER., URGENT or DIRECT EMER.) for patients aged 65 or older?
-- Answer: 64
SELECT COUNT(*)
FROM patients AS p
JOIN admissions AS a
  ON p.subject_id = a.subject_id
WHERE a.admission_type IN ('EW EMER.', 'URGENT', 'DIRECT EMER.')
  AND p.anchor_age >= 65;
