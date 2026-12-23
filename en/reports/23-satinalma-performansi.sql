-- Purchasing performance: on-time delivery by vendor
-- Completed orders are deleted, so this uses posted receipt lines; orders that never arrived do not appear.
-- Uses the promised receipt date if there is one, otherwise the expected date.
WITH P AS (
    SELECT CAST('2026-01-01' AS date) AS PERIOD_START, CAST(GETDATE() AS date) AS PERIOD_END
), RECEIPTS AS (
    SELECT k.[Buy-from Vendor No_] AS VENDOR, k.[Posting Date] AS DOC_DATE, k.[Quantity (Base)] AS QTY,
           CASE WHEN k.[Promised Receipt Date] > '1753-01-01' THEN k.[Promised Receipt Date] ELSE k.[Expected Receipt Date] END AS DUE
    FROM dbo.[CRONUS$Purch_ Rcpt_ Line$437dbf0e-84ff-417a-965d-ed2bb9650972] k
    JOIN P ON k.[Posting Date] BETWEEN P.PERIOD_START AND P.PERIOD_END
    WHERE k.[Type] = 2 AND k.[Quantity] > 0 AND k.[Correction] = 0 AND k.[Order No_] <> ''
)
SELECT g.VENDOR AS VENDOR_CODE, c.[Name] AS VENDOR_NAME,
       COUNT(*) AS RECEIPT_LINES,
       ROUND(100.0 * SUM(CASE WHEN g.DOC_DATE <= g.DUE THEN 1 ELSE 0 END) / COUNT(*), 1) AS ON_TIME_PCT,
       SUM(CASE WHEN g.DOC_DATE > g.DUE THEN 1 ELSE 0 END) AS LATE_LINES,
       ROUND(AVG(CASE WHEN g.DOC_DATE > g.DUE THEN 1.0 * DATEDIFF(day, g.DUE, g.DOC_DATE) END), 1) AS AVG_DELAY_DAYS,
       SUM(g.QTY) AS RECEIVED
FROM RECEIPTS g
LEFT JOIN dbo.[CRONUS$Vendor$437dbf0e-84ff-417a-965d-ed2bb9650972] c ON c.[No_] = g.VENDOR
WHERE g.DUE > '1753-01-01'
GROUP BY g.VENDOR, c.[Name]
ORDER BY ON_TIME_PCT, VENDOR_CODE;
