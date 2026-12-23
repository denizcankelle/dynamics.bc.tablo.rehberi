-- Monthly sales: invoices, returns (credit memos) and net sales
-- Source: Cust. Ledger Entry, Sales (LCY). Local currency, without VAT; credit memos are stored as negative.
WITH P AS (
    SELECT CAST('2026-01-01' AS date) AS START_DATE, CAST('2026-12-31' AS date) AS END_DATE
)
SELECT YEAR(e.[Posting Date]) AS YEAR_NO, MONTH(e.[Posting Date]) AS MONTH_NO,
       SUM(CASE WHEN e.[Document Type] = 2 THEN e.[Sales (LCY)] ELSE 0 END)  AS SALES,
       SUM(CASE WHEN e.[Document Type] = 3 THEN -e.[Sales (LCY)] ELSE 0 END) AS RETURNS,
       SUM(e.[Sales (LCY)])                                                  AS NET_SALES
FROM dbo.[CRONUS$Cust_ Ledger Entry$437dbf0e-84ff-417a-965d-ed2bb9650972] e
CROSS JOIN P
WHERE e.[Posting Date] >= P.START_DATE AND e.[Posting Date] < DATEADD(day, 1, P.END_DATE)
  AND e.[Document Type] IN (2, 3)
GROUP BY YEAR(e.[Posting Date]), MONTH(e.[Posting Date])
ORDER BY YEAR_NO, MONTH_NO;
