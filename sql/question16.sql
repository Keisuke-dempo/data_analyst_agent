-- Q16: How many different diagnoses (by name) appear across all admissions?
-- Answer: 1388
SELECT COUNT(DISTINCT n.long_title)
FROM diagnoses_icd AS d
JOIN d_icd_diagnoses AS n
  ON d.icd_code = n.icd_code
 AND d.icd_version = n.icd_version;
