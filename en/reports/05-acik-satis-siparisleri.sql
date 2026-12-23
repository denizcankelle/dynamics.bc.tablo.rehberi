-- Open sales orders: lines not fully shipped
-- Document Type 1 = order. Status: 0 open, 1 released, 2 pending approval, 3 pending prepayment.
-- Outstanding Amount (LCY) includes VAT.
WITH P AS (
    SELECT CAST('2026-12-31' AS date) AS AS_OF
)
SELECT h.[No_] AS ORDER_NO, h.[Order Date] AS ORDER_DATE, h.[Status] AS STATUS,
       h.[Sell-to Customer No_] AS CUSTOMER_NO, h.[Sell-to Customer Name] AS NAME,
       l.[Line No_] AS LINE_NO, l.[No_] AS ITEM_NO, l.[Description] AS DESCRIPTION,
       l.[Quantity] AS QUANTITY, l.[Quantity Shipped] AS SHIPPED, l.[Outstanding Quantity] AS REMAINING,
       l.[Outstanding Amount (LCY)] AS OUTSTANDING_AMOUNT, l.[Shipment Date] AS SHIPMENT_DATE,
       CASE WHEN l.[Shipment Date] < P.AS_OF THEN DATEDIFF(day, l.[Shipment Date], P.AS_OF) ELSE 0 END AS DAYS_OVERDUE
FROM dbo.[CRONUS$Sales Header$437dbf0e-84ff-417a-965d-ed2bb9650972] h
JOIN dbo.[CRONUS$Sales Line$437dbf0e-84ff-417a-965d-ed2bb9650972] l
  ON l.[Document Type] = h.[Document Type] AND l.[Document No_] = h.[No_]
CROSS JOIN P
WHERE h.[Document Type] = 1
  AND l.[Outstanding Quantity] <> 0
ORDER BY l.[Shipment Date], h.[No_], l.[Line No_];
