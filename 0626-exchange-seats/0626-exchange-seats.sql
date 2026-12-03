# Write your MySQL query statement below
SELECT IF(id < (SELECT MAX(id) FROM seat), IF(id%2=0, id-1, id+1), IF(id%2=0, id-1, id)) as id, student
FROM Seat
Order by id