SELECT
    SUM(S.Quantity * P.UnitPriceUSD_Num) AS Chiffre_affaires
FROM Sales AS S
JOIN Products AS P
    ON P.ProductKey = S.ProductKey
	-- We joint two tables to calculate the revenue --