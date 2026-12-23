-- Open purchase orders: lines not fully received
-- Document Type 1 = order. Outstanding Amount (LCY) includes VAT.
WITH P AS (
    SELECT CAST('2026-12-31' AS date) AS AS_OF
)
SELECT h.[No_] AS ORDER_NO, h.[Order Date] AS ORDER_DATE, h.[Status] AS STATUS,
       h.[Buy-from Vendor No_] AS VENDOR_NO, h.[Buy-from Vendor Name] AS NAME,
       l.[Line No_] AS LINE_NO, l.[No_] AS ITEM_NO, l.[Description] AS DESCRIPTION,
       l.[Quantity] AS QUANTITY, l.[Quantity Received] AS RECEIVED, l.[Outstanding Quantity] AS REMAINING,
       l.[Outstanding Amount (LCY)] AS OUTSTANDING_AMOUNT, l.[Expected Receipt Date] AS EXPECTED_DATE,
       CASE WHEN l.[Expected Receipt Date] < P.AS_OF THEN DATEDIFF(day, l.[Expected Receipt Date], P.AS_OF) ELSE 0 END AS DAYS_OVERDUE
FROM dbo.[CRONUS$Purchase Header$437dbf0e-84ff-417a-965d-ed2bb9650972] h
JOIN dbo.[CRONUS$Purchase Line$437dbf0e-84ff-417a-965d-ed2bb9650972] l
  ON l.[Document Type] = h.[Document Type] AND l.[Document No_] = h.[No_]
CROSS JOIN P
WHERE h.[Document Type] = 1
  AND l.[Outstanding Quantity] <> 0
  AND l.[Expected Receipt Date] > '1753-01-01'
ORDER BY l.[Expected Receipt Date], h.[No_], l.[Line No_];
