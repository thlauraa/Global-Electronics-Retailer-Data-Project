-- 	Calculation of the revenue by brand  
SELECT
    P.Brand,
    SUM(S.Quantity * P.UnitPriceUSD_Num) AS RevenuebyBrand
FROM Sales AS S
JOIN Products AS P
    ON S.ProductKey = P.ProductKey
GROUP BY P.Brand
ORDER BY RevenuebyBrand DESC