WITH Revenue_Clients AS (
    SELECT
        C.CustomerKey,
        C.Name,
        SUM(S.Quantity * P.UnitPriceUSD_Num) AS RevenuebyCustomers
    FROM Sales AS S
    JOIN Products AS P
        ON S.ProductKey = P.ProductKey
    JOIN Customers AS C
        ON S.CustomerKey = C.CustomerKey
    GROUP BY C.CustomerKey, C.Name)
SELECT *
FROM Revenue_Clients
ORDER BY RevenuebyCustomers DESC
LIMIT 10
-- We use "with" to create a reference table which avoids me to rewrite complex tables --