# Write your MySQL query statement below
SELECT DISTINCT
    visited_on,
    SUM(SUM(amount)) OVER (
        ORDER BY visited_on
        RANGE BETWEEN INTERVAL 6 DAY PRECEDING AND CURRENT ROW
    ) AS amount,
    ROUND(
        AVG(SUM(amount)) OVER (
            ORDER BY visited_on
            RANGE BETWEEN INTERVAL 6 DAY PRECEDING AND CURRENT ROW
        ),
        2
    ) AS average_amount
FROM Customer
GROUP BY visited_on
ORDER BY visited_on
LIMIT 1000 OFFSET 6;