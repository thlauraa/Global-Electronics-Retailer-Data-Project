-- 	Calculation of the revenue by category  
SELECT
    P.Category,
    SUM(S.Quantity * P.UnitPriceUSD_Num) AS RevenuebyCategory
FROM Sales AS S
JOIN Products AS P
    ON S.ProductKey = P.ProductKey
GROUP BY P.Category
ORDER BY RevenuebyCategory DESC