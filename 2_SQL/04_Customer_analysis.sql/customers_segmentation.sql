SELECT
    C.CustomerKey,
    C.Name,
    SUM(S.Quantity * P.UnitPriceUSD_Num) AS Revenue,
    CASE
        WHEN SUM(S.Quantity * P.UnitPriceUSD_Num) >= 50000
            THEN 'High Revenue'
        WHEN SUM(S.Quantity * P.UnitPriceUSD_Num) >= 20000
            THEN 'Medium Revenue'
        ELSE 'Low Revenue'
    END AS CategorieClient
FROM Sales AS S
JOIN Products AS P
    ON S.ProductKey = P.ProductKey
JOIN Customers AS C
    ON C.CustomerKey = S.CustomerKey
GROUP BY C.CustomerKey, C.Name
ORDER BY Revenue DESC
-- We segment customers --