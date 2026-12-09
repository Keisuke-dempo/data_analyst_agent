-- Q17: What is the average anchor_age of patients who had at least one admission that ended in death in hospital?
-- Answer: 68.5
SELECT ROUND(AVG(anchor_age), 1)
FROM patients
WHERE subject_id IN (
  SELECT subject_id
  FROM admissions
  WHERE hospital_expire_flag = 1
);
