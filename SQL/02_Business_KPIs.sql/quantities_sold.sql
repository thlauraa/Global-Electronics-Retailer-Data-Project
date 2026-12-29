SELECT P.ProductKey,P.Category, P.Brand, 
SUM(S.Quantity) AS Quantitysold
FROM Sales AS S
JOIN Products AS P
ON S.ProductKey = P.ProductKey
GROUP BY P.ProductKey, P.Category, P.Brand
ORDER BY Quantitysold DESC
LIMIT 10
-- It shows quantity sold by brand and catégory --