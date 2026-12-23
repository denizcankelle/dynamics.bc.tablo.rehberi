-- Open production orders: remaining quantity and delay of released orders
-- Status: 0 simulated, 1 planned, 2 firm planned, 3 released, 4 finished.
WITH P AS (
    SELECT CAST('2026-12-31' AS date) AS AS_OF
)
SELECT o.[No_] AS PROD_ORDER, l.[Line No_] AS LINE_NO, l.[Item No_] AS ITEM_NO, l.[Description] AS DESCRIPTION,
       l.[Quantity] AS QUANTITY, l.[Finished Quantity] AS FINISHED, l.[Remaining Quantity] AS REMAINING,
       l.[Due Date] AS DUE_DATE,
       CASE WHEN l.[Due Date] < P.AS_OF THEN DATEDIFF(day, l.[Due Date], P.AS_OF) ELSE 0 END AS DAYS_OVERDUE
FROM dbo.[CRONUS$Production Order$437dbf0e-84ff-417a-965d-ed2bb9650972] o
JOIN dbo.[CRONUS$Prod_ Order Line$437dbf0e-84ff-417a-965d-ed2bb9650972] l
  ON l.[Status] = o.[Status] AND l.[Prod_ Order No_] = o.[No_]
CROSS JOIN P
WHERE o.[Status] = 3
  AND l.[Remaining Quantity] > 0
ORDER BY l.[Due Date], o.[No_], l.[Line No_];
