-- Income and expense by dimension: account totals for each value of the chosen dimension
-- Replace DEPARTMENT with your own dimension code. Entries without the dimension are added up in the '(blank)' row.
-- Year-end closing entries (time 23:59:59) are left out, otherwise income and expense would look like zero.
WITH P AS (
    SELECT 'DEPARTMENT' AS DIMENSION_CODE, CAST('2026-01-01' AS date) AS START_DATE, CAST('2026-12-31' AS date) AS END_DATE
)
SELECT COALESCE(s.[Dimension Value Code], '(blank)') AS DIMENSION_VALUE, d.[Name] AS VALUE_NAME,
       g.[G_L Account No_] AS ACCOUNT_NO, a.[Name] AS ACCOUNT_NAME, SUM(g.[Amount]) AS AMOUNT
FROM dbo.[CRONUS$G_L Entry$437dbf0e-84ff-417a-965d-ed2bb9650972] g
CROSS JOIN P
JOIN dbo.[CRONUS$G_L Account$437dbf0e-84ff-417a-965d-ed2bb9650972] a
  ON a.[No_] = g.[G_L Account No_] AND a.[Income_Balance] = 0
LEFT JOIN dbo.[CRONUS$Dimension Set Entry$437dbf0e-84ff-417a-965d-ed2bb9650972] s
  ON s.[Dimension Set ID] = g.[Dimension Set ID] AND s.[Dimension Code] = P.DIMENSION_CODE
LEFT JOIN dbo.[CRONUS$Dimension Value$437dbf0e-84ff-417a-965d-ed2bb9650972] d
  ON d.[Dimension Code] = s.[Dimension Code] AND d.[Code] = s.[Dimension Value Code]
WHERE g.[Posting Date] >= P.START_DATE AND g.[Posting Date] <= P.END_DATE
GROUP BY s.[Dimension Value Code], d.[Name], g.[G_L Account No_], a.[Name]
ORDER BY DIMENSION_VALUE, ACCOUNT_NO;
