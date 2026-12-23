-- Best-selling items: net quantity, sales amount, cost and profit
-- Source: Value Entry, Item Ledger Entry Type 1 (sale). Returns have the opposite sign, so they are deducted automatically.
WITH P AS (
    SELECT CAST('2026-01-01' AS date) AS START_DATE, CAST('2026-12-31' AS date) AS END_DATE
)
SELECT TOP 50 v.[Item No_] AS ITEM_NO, i.[Description] AS DESCRIPTION,
       -SUM(v.[Invoiced Quantity])                                AS NET_QUANTITY,
       SUM(v.[Sales Amount (Actual)])                             AS NET_SALES,
       -SUM(v.[Cost Amount (Actual)])                             AS COST,
       SUM(v.[Sales Amount (Actual)] + v.[Cost Amount (Actual)])  AS PROFIT
FROM dbo.[CRONUS$Value Entry$437dbf0e-84ff-417a-965d-ed2bb9650972] v
LEFT JOIN dbo.[CRONUS$Item$437dbf0e-84ff-417a-965d-ed2bb9650972] i ON i.[No_] = v.[Item No_]
CROSS JOIN P
WHERE v.[Item Ledger Entry Type] = 1
  AND v.[Posting Date] >= P.START_DATE AND v.[Posting Date] < DATEADD(day, 1, P.END_DATE)
GROUP BY v.[Item No_], i.[Description]
ORDER BY NET_SALES DESC, ITEM_NO;
