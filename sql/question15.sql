-- Q15: Among admissions that ended in death in hospital, what are the top 3 most common diagnoses (by name), and how many times does each appear?
-- Answer: Encounter for palliative care 9; Acute kidney failure, unspecified 7; Do not resuscitate 6 (check for a tie at 3rd place)
SELECT n.long_title, COUNT(*) AS times
FROM admissions AS a
JOIN diagnoses_icd AS d
  ON a.hadm_id = d.hadm_id
JOIN d_icd_diagnoses AS n
  ON d.icd_code = n.icd_code
 AND d.icd_version = n.icd_version
WHERE a.hospital_expire_flag = 1
GROUP BY n.long_title
ORDER BY times DESC
LIMIT 3;
