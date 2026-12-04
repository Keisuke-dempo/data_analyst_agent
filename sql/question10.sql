-- Q10: What are the top 5 most common diagnoses (by name) across all admissions, and how many times does each appear?
-- Answer: Unspecified essential hypertension 68; Hyperlipidemia, unspecified 57; Acute kidney failure, unspecified 56; Other and unspecified hyperlipidemia 55; Hypothyroidism, unspecified 47
SELECT n.long_title, COUNT(*) AS times
FROM diagnoses_icd AS d
JOIN d_icd_diagnoses AS n
  ON d.icd_code = n.icd_code
 AND d.icd_version = n.icd_version
GROUP BY n.long_title
ORDER BY times DESC
LIMIT 5;
