-- Q28: What is the median length of stay in days, rounded to 1 decimal place?
-- Answer: 4.9
SELECT ROUND(julianday(dischtime) - julianday(admittime), 1) AS median_days
FROM admissions
ORDER BY julianday(dischtime) - julianday(admittime)
LIMIT 1 OFFSET (SELECT COUNT(*) FROM admissions) / 2;
