UPDATE Products
SET UnitPriceUSD_Num =
    CAST(REPLACE(REPLACE("Unit Price USD", '$', ''),',', '') AS REAL)
	-- We remove all unnecessary symbols --
