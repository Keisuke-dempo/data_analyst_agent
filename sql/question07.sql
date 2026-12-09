-- Q7: What is the average anchor_age of male patients, rounded to 1 decimal place?
-- Answer: 62.5

-- Q7: What is the average anchor_age of male patients, rounded to 1 decimal place?
-- Answer: 62.5
SELECT ROUND(AVG(anchor_age), 1)
FROM patients
WHERE gender = 'M';
