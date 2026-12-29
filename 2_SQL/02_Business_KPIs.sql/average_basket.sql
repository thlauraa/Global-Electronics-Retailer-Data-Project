SELECT SUM(S.Quantity * P.UnitPriceUSD_Num) AS RevenueTotal,
	COUNT(DISTINCT S."Order Number") AS NumberCom,
   SUM(S.Quantity * P.UnitPriceUSD_Num)/COUNT(DISTINCT S."Order Number") AS Avgbasket
FROM Sales AS S
JOIN Products AS P
ON S.ProductKey = P.ProductKey
-- We calculate the average basket and show the revenue and the total amount of the command --