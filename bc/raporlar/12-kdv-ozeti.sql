-- KDV özeti: ay, tür ve KDV ürün grubu bazında matrah ve KDV
-- Type: 1 alış, 2 satış. Satışta tutarlar eksi durur; burada artıya çevrildi.
WITH P AS (
    SELECT CAST('2026-01-01' AS date) AS BASLANGIC, CAST('2026-12-31' AS date) AS BITIS
)
SELECT YEAR(v.[Posting Date]) AS YIL, MONTH(v.[Posting Date]) AS AY,
       CASE v.[Type] WHEN 1 THEN 'Alış' ELSE 'Satış' END AS TUR,
       v.[VAT Prod_ Posting Group] AS KDV_GRUBU,
       SUM(CASE v.[Type] WHEN 1 THEN v.[Base] ELSE -v.[Base] END)     AS MATRAH,
       SUM(CASE v.[Type] WHEN 1 THEN v.[Amount] ELSE -v.[Amount] END) AS KDV
FROM dbo.[CRONUS$VAT Entry$437dbf0e-84ff-417a-965d-ed2bb9650972] v
CROSS JOIN P
WHERE v.[Type] IN (1, 2)
  AND v.[Posting Date] >= P.BASLANGIC AND v.[Posting Date] < DATEADD(day, 1, P.BITIS)
GROUP BY YEAR(v.[Posting Date]), MONTH(v.[Posting Date]), v.[Type], v.[VAT Prod_ Posting Group]
ORDER BY YIL, AY, TUR, KDV_GRUBU;
