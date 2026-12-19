--Query4:
--Calculates how much each property's price has been reduced both in pounds and as a percentage
--This lets the agency compare price reductions between properties
--Business question: Which properties have had their asking price reduced and by how much in pounds and percentage?

SELECT
    p.Prop_ID AS "Property ID",
    p.Address_Line AS "Address Line",
    pl.Old_Price AS "Old Price (£)",
    pl.New_Price AS "New Price (£)",
    (pl.Old_Price - pl.New_Price) AS "Price Reduction (£)",
    ROUND(
        ((pl.Old_Price - pl.New_Price) / pl.Old_Price * 100)::numeric,
        2
    ) AS "Percentage Reduction (%)"
FROM Properties p
JOIN Price_Log pl
    ON p.Prop_ID = pl.Prop_ID
WHERE pl.New_Price < pl.Old_Price
ORDER BY p.Prop_ID, pl.Change_Date;
