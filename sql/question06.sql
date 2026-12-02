-- Q6: What is the most common admission type, and how many admissions does it have?
-- Answer: EW EMER., 104
SELECT admission_type, COUNT(*) AS n
FROM admissions
GROUP BY admission_type
ORDER BY n DESC
LIMIT 1;

