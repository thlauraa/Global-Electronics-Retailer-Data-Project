-- 	Calculation of the revenue by country  
SELECT C.Country, SUM(S.Quantity*P.UnitPriceUSD_Num) AS RevenuebyCountry
FROM Sales AS S
JOIN Products AS P
ON S.ProductKey=P.ProductKey
JOIN Customers AS C
ON S.CustomerKey=C.CustomerKey
GROUP BY C.Country
ORDER BY RevenuebyCountry DESC