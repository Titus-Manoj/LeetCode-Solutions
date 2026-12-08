# Write your MySQL query statement below
SELECT DISTINCT e1.num as ConsecutiveNums FROM Logs e1, Logs e2, Logs e3
WHERE e1.num = e2.num AND e2.num = e3.num
AND e1.id = e2.id - 1
AND e2.id = e3.id - 1