-- Aylık satış: fatura, iade (alacak dekontu) ve net satış
-- Kaynak: Cust. Ledger Entry, Sales (LCY). KDV hariç, yerel para birimidir; alacak dekontunda eksi durur.
WITH P AS (
    SELECT CAST('2026-01-01' AS date) AS BASLANGIC, CAST('2026-12-31' AS date) AS BITIS
)
SELECT YEAR(e.[Posting Date]) AS YIL, MONTH(e.[Posting Date]) AS AY,
       SUM(CASE WHEN e.[Document Type] = 2 THEN e.[Sales (LCY)] ELSE 0 END)  AS SATIS,
       SUM(CASE WHEN e.[Document Type] = 3 THEN -e.[Sales (LCY)] ELSE 0 END) AS IADE,
       SUM(e.[Sales (LCY)])                                                  AS NET_SATIS
FROM dbo.[CRONUS$Cust_ Ledger Entry$437dbf0e-84ff-417a-965d-ed2bb9650972] e
CROSS JOIN P
WHERE e.[Posting Date] >= P.BASLANGIC AND e.[Posting Date] < DATEADD(day, 1, P.BITIS)
  AND e.[Document Type] IN (2, 3)
GROUP BY YEAR(e.[Posting Date]), MONTH(e.[Posting Date])
ORDER BY YIL, AY;
