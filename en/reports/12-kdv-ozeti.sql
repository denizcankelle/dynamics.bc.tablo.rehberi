-- VAT summary: base and VAT by month, type and VAT product posting group
-- Type: 1 purchase, 2 sale. Sales amounts are stored as negative; here they are shown as positive.
WITH P AS (
    SELECT CAST('2026-01-01' AS date) AS START_DATE, CAST('2026-12-31' AS date) AS END_DATE
)
SELECT YEAR(v.[Posting Date]) AS YEAR_NO, MONTH(v.[Posting Date]) AS MONTH_NO,
       CASE v.[Type] WHEN 1 THEN 'Purchase' ELSE 'Sale' END AS ENTRY_TYPE,
       v.[VAT Prod_ Posting Group] AS VAT_GROUP,
       SUM(CASE v.[Type] WHEN 1 THEN v.[Base] ELSE -v.[Base] END)     AS BASE_AMOUNT,
       SUM(CASE v.[Type] WHEN 1 THEN v.[Amount] ELSE -v.[Amount] END) AS VAT_AMOUNT
FROM dbo.[CRONUS$VAT Entry$437dbf0e-84ff-417a-965d-ed2bb9650972] v
CROSS JOIN P
WHERE v.[Type] IN (1, 2)
  AND v.[Posting Date] >= P.START_DATE AND v.[Posting Date] < DATEADD(day, 1, P.END_DATE)
GROUP BY YEAR(v.[Posting Date]), MONTH(v.[Posting Date]), v.[Type], v.[VAT Prod_ Posting Group]
ORDER BY YEAR_NO, MONTH_NO, ENTRY_TYPE, VAT_GROUP;
