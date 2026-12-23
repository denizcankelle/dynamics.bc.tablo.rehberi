-- Stock on hand: quantity, cost value and safety stock by item and location
-- Quantity is the total of Item Ledger Entry, value is the total of Value Entry. Expected cost also values receipts that are not invoiced yet.
WITH ITEM_QUANTITY AS (
    SELECT [Item No_] AS ITEM_NO, [Location Code] AS LOCATION, SUM([Quantity]) AS ON_HAND
    FROM dbo.[CRONUS$Item Ledger Entry$437dbf0e-84ff-417a-965d-ed2bb9650972]
    GROUP BY [Item No_], [Location Code]
    HAVING SUM([Quantity]) <> 0
), ITEM_COST AS (
    SELECT [Item No_] AS ITEM_NO, [Location Code] AS LOCATION,
           SUM([Cost Amount (Actual)] + [Cost Amount (Expected)]) AS COST_AMOUNT
    FROM dbo.[CRONUS$Value Entry$437dbf0e-84ff-417a-965d-ed2bb9650972]
    GROUP BY [Item No_], [Location Code]
)
SELECT m.ITEM_NO, i.[Description] AS DESCRIPTION, i.[Base Unit of Measure] AS UNIT, m.LOCATION,
       m.ON_HAND, COALESCE(d.COST_AMOUNT, 0) AS STOCK_VALUE, i.[Safety Stock Quantity] AS SAFETY_STOCK
FROM ITEM_QUANTITY m
JOIN dbo.[CRONUS$Item$437dbf0e-84ff-417a-965d-ed2bb9650972] i ON i.[No_] = m.ITEM_NO
LEFT JOIN ITEM_COST d ON d.ITEM_NO = m.ITEM_NO AND d.LOCATION = m.LOCATION
ORDER BY m.ITEM_NO, m.LOCATION;
