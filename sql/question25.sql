-- Q25: Take each patient's first admission (the earliest admittime). How many of those first admissions were of type EW EMER.?
-- Answer: 43
WITH ranked AS (
  SELECT subject_id, admission_type,
         ROW_NUMBER() OVER (PARTITION BY subject_id ORDER BY admittime) AS rn
  FROM admissions
)
SELECT COUNT(*)
FROM ranked
WHERE rn = 1
  AND admission_type = 'EW EMER.';
