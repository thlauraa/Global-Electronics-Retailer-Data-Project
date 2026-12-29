-- 	Calculation of the revenue by customers 
SELECT C.CustomerKey, C.Name, SUM(S.Quantity*P.UnitPriceUSD_Num) AS RevenuebyCustomers
FROM Sales AS S
JOIN Products AS P
ON S.ProductKey=P.ProductKey
JOIN Customers AS C
ON C.CustomerKey=S.CustomerKey
GROUP BY C.Name, C.CustomerKey
ORDER BY RevenuebyCustomers DESC