-- Q5: How many hospital admissions had at least one diagnosis with "sepsis" in its name?
-- Answer: 24
SELECT COUNT(DISTINCT d.hadm_id)
FROM diagnoses_icd AS d
JOIN d_icd_diagnoses AS n
  ON d.icd_code = n.icd_code
 AND d.icd_version = n.icd_version
WHERE n.long_title LIKE '%sepsis%';
