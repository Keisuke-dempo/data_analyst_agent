-- Q21: How many admissions had a length of stay longer than the average length of stay?
-- Answer: 95
SELECT COUNT(*)
FROM admissions
WHERE julianday(dischtime) - julianday(admittime) > (
  SELECT AVG(julianday(dischtime) - julianday(admittime))
  FROM admissions
);
