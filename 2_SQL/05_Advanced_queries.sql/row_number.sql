WITH Revenue AS
(SELECT P.ProductKey, P.Category, P.Brand,
SUM (S.Quantity*P.UnitPriceUSD_Num) AS RevenuebyProducts
FROM Sales AS S
JOIN Products AS P
ON S.ProductKey=P.ProductKey
GROUP BY P.ProductKey)
SELECT *, 
ROW_NUMBER() OVER(ORDER BY RevenuebyProducts DESC, ProductKey ASC)AS NumRevenue
FROM Revenue
ORDER BY NumRevenue 
LIMIT 10
-- We rank products by their revenues, if there is a tie we numerote lines -