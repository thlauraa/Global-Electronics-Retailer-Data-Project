SELECT
    ProductKey,
    UnitPriceUSD_Num
FROM Products
WHERE UnitPriceUSD_Num > (
    SELECT AVG(UnitPriceUSD_Num)
    FROM Products)
ORDER BY UnitPriceUSD_Num DESC
-- it shows productkeys which has a highest amount than the average price --