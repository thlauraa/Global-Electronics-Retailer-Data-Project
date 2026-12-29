UPDATE Products
SET UnitPriceUSD_Num =
    CAST(REPLACE(REPLACE("Unit Price USD", '$', ''),',', '') AS REAL)
	-- on supprime tout les symboles non nécessaire --