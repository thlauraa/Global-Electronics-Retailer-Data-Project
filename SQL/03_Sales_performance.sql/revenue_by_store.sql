-- 	Calculation of the revenue by store  
SELECT So.Country, SUM(S.Quantity*P.UnitPriceUSD_Num) AS RevenuebyStore
FROM Sales AS S
JOIN Products AS P
ON S.ProductKey=P.ProductKey
JOIN Stores AS So
ON So.StoreKey=S.StoreKey
GROUP BY So.Country
ORDER BY RevenuebyStore DESC