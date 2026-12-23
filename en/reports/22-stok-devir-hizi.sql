-- Inventory turnover: issues divided by average stock, and days on hand
-- Average stock = (opening + closing) / 2, in quantity. DAYS is the number of days in the period.
-- Issues: sales (1) and production consumption (5), net of returns. Transfers (4) cancel out in the total.
WITH P AS (
    SELECT CAST('2026-01-01' AS date) AS PERIOD_START, CAST('2026-12-31' AS date) AS PERIOD_END, 365 AS DAYS
), STOCK_SUMMARY AS (
    SELECT h.[Item No_] AS ITEM,
           SUM(CASE WHEN h.[Posting Date] < P.PERIOD_START THEN h.[Quantity] ELSE 0 END) AS OPENING_QTY,
           SUM(h.[Quantity]) AS CLOSING_QTY,
           SUM(CASE WHEN h.[Posting Date] >= P.PERIOD_START AND h.[Entry Type] IN (1, 5) THEN -h.[Quantity] ELSE 0 END) AS ISSUED_QTY
    FROM dbo.[CRONUS$Item Ledger Entry$437dbf0e-84ff-417a-965d-ed2bb9650972] h
    CROSS JOIN P
    WHERE h.[Posting Date] < DATEADD(day, 1, P.PERIOD_END)
    GROUP BY h.[Item No_]
)
SELECT k.ITEM AS ITEM_CODE, i.[Description] AS ITEM_NAME,
       k.OPENING_QTY AS OPENING, k.CLOSING_QTY AS CLOSING, k.ISSUED_QTY AS ISSUED,
       ROUND(k.ISSUED_QTY / NULLIF((k.OPENING_QTY + k.CLOSING_QTY) / 2.0, 0), 2) AS TURNOVER,
       ROUND(P.DAYS * (k.OPENING_QTY + k.CLOSING_QTY) / 2.0 / NULLIF(k.ISSUED_QTY, 0), 0) AS DAYS_ON_HAND
FROM STOCK_SUMMARY k
CROSS JOIN P
JOIN dbo.[CRONUS$Item$437dbf0e-84ff-417a-965d-ed2bb9650972] i ON i.[No_] = k.ITEM
WHERE k.ISSUED_QTY <> 0 OR k.OPENING_QTY <> 0 OR k.CLOSING_QTY <> 0
ORDER BY TURNOVER DESC, ITEM_CODE;
