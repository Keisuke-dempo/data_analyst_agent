-- Q20: How many patients never had an admission that ended in death in hospital?
-- Answer: 85
SELECT COUNT(*)
FROM patients
WHERE subject_id NOT IN (
  SELECT subject_id
  FROM admissions
  WHERE hospital_expire_flag = 1
);
