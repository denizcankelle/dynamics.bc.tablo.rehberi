-- Open service orders by service item
-- Document Type 1 = order. Status: 0 pending, 1 in process, 2 finished, 3 on hold.
-- Priority: 0 low, 1 medium, 2 high.
WITH P AS (
    SELECT CAST('2026-12-31' AS date) AS AS_OF
)
SELECT h.[No_] AS ORDER_NO, h.[Order Date] AS ORDER_DATE, h.[Status] AS STATUS,
       h.[Customer No_] AS CUSTOMER_NO, h.[Name] AS NAME,
       s.[Service Item No_] AS SERVICE_ITEM, s.[Item No_] AS ITEM_NO, s.[Serial No_] AS SERIAL_NO,
       s.[Description] AS DESCRIPTION, s.[Priority] AS PRIORITY,
       s.[Repair Status Code] AS REPAIR_STATUS, s.[Warranty] AS WARRANTY,
       DATEDIFF(day, h.[Order Date], P.AS_OF) AS DAYS_OPEN
FROM dbo.[CRONUS$Service Header$437dbf0e-84ff-417a-965d-ed2bb9650972] h
JOIN dbo.[CRONUS$Service Item Line$437dbf0e-84ff-417a-965d-ed2bb9650972] s
  ON s.[Document Type] = h.[Document Type] AND s.[Document No_] = h.[No_]
CROSS JOIN P
WHERE h.[Document Type] = 1 AND h.[Status] <> 2
ORDER BY s.[Priority] DESC, h.[Order Date], h.[No_], s.[Line No_];
