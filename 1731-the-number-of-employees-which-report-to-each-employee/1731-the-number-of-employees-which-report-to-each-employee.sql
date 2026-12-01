# Write your MySQL query statement below
SELECT e.employee_id, e.name, COUNT(e.employee_id) reports_count, ROUND(AVG(u.age)) average_age FROM Employees e INNER JOIN Employees u
ON e.employee_id = u.reports_to GROUP BY e.employee_id ORDER BY e.employee_id