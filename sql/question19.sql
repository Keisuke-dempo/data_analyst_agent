-- Q19: For each admission type, what percentage of admissions ended in death in hospital?
-- Answer: URGENT 13.2; OBSERVATION ADMIT 6.7; DIRECT EMER. 6.7; EW EMER. 5.8; the other five types 0.0
SELECT admission_type,
       ROUND(100.0 * SUM(CASE WHEN hospital_expire_flag = 1 THEN 1 ELSE 0 END) / COUNT(*), 1) AS pct_death
FROM admissions
GROUP BY admission_type
ORDER BY pct_death DESC;
