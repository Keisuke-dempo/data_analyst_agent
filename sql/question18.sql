-- Q18: Which hour of the day had the most admissions, and how many admissions started in that hour?
-- Answer: 23, 21 (check for a tie with LIMIT 3)
SELECT strftime('%H', admittime) AS hour, COUNT(*) AS n
FROM admissions
GROUP BY hour
ORDER BY n DESC
LIMIT 1;
