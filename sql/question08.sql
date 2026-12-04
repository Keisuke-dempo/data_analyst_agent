-- Q8: What is the average length of stay, in days, rounded to 1 decimal place?
-- Answer:6.9 
SELECT ROUND(AVG(julianday(dischtime) - julianday(admittime)), 1)
FROM admissions;
