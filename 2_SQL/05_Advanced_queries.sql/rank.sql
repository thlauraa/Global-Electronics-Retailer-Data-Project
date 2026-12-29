WITH Revenue AS
(SELECT P.ProductKey, P.Category, P.Brand,
SUM (S.Quantity*P.UnitPriceUSD_Num) AS RevenuebyProducts
FROM Sales AS S
JOIN Products AS P
ON S.ProductKey=P.ProductKey
GROUP BY P.ProductKey)
SELECT *, 
RANK() OVER(ORDER BY RevenuebyProducts DESC)AS RankRevenue
FROM Revenue
ORDER BY RankRevenue 
-- We use "rank" which allows me to rank products by their revenues --
-- If there are a tie, we give the same number for the following one and we skip the next one --