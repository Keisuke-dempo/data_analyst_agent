-- Q29: For each gender, what is the most common diagnosis (by name), and how many times does it appear?
-- Answer: F Unspecified essential hypertension 37; M Hyperlipidemia, unspecified 34 (check for ties with rn <= 2)
WITH count_title AS (
  SELECT p.gender, n.long_title, COUNT(*) AS times
  FROM patients AS p
  JOIN diagnoses_icd AS d
    ON p.subject_id = d.subject_id
  JOIN d_icd_diagnoses AS n
    ON d.icd_code = n.icd_code
   AND d.icd_version = n.icd_version
  GROUP BY p.gender, n.long_title
),
ranked AS (
  SELECT gender, long_title, times,
         ROW_NUMBER() OVER (PARTITION BY gender ORDER BY times DESC) AS rn
  FROM count_title
)
SELECT gender, long_title, times
FROM ranked
WHERE rn = 1;
