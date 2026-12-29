SELECT Brand, Category, Subcategory, UnitPriceUSD_Num
FROM Products
WHERE UnitPriceUSD_Num BETWEEN 1 AND 10
ORDER BY UnitPriceUSD_Num ASC
LIMIT 20
  -- It showed a selection of affordable products priced between 1$ and 10$ --
