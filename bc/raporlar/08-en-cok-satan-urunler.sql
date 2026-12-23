-- En çok satan ürünler: net miktar, satış tutarı, maliyet ve kâr
-- Kaynak: Value Entry, Item Ledger Entry Type 1 (satış). İadeler ters işaretle geldiği için kendiliğinden düşer.
WITH P AS (
    SELECT CAST('2026-01-01' AS date) AS BASLANGIC, CAST('2026-12-31' AS date) AS BITIS
)
SELECT TOP 50 v.[Item No_] AS STOK, i.[Description] AS ACIKLAMA,
       -SUM(v.[Invoiced Quantity])                                AS NET_MIKTAR,
       SUM(v.[Sales Amount (Actual)])                             AS NET_SATIS,
       -SUM(v.[Cost Amount (Actual)])                             AS MALIYET,
       SUM(v.[Sales Amount (Actual)] + v.[Cost Amount (Actual)])  AS KAR
FROM dbo.[CRONUS$Value Entry$437dbf0e-84ff-417a-965d-ed2bb9650972] v
LEFT JOIN dbo.[CRONUS$Item$437dbf0e-84ff-417a-965d-ed2bb9650972] i ON i.[No_] = v.[Item No_]
CROSS JOIN P
WHERE v.[Item Ledger Entry Type] = 1
  AND v.[Posting Date] >= P.BASLANGIC AND v.[Posting Date] < DATEADD(day, 1, P.BITIS)
GROUP BY v.[Item No_], i.[Description]
ORDER BY NET_SATIS DESC, STOK;
