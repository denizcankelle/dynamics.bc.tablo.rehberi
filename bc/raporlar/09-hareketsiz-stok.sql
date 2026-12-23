-- Hareketsiz stok: elde miktarı olup GUN gündür satışı veya sarfı olmayanlar
-- Entry Type: 1 satış, 5 üretim sarfı, 8 montaj sarfı. Hiç çıkışı olmayanlarda ilk giriş tarihine bakılır.
WITH P AS (
    SELECT CAST('2026-12-31' AS date) AS TARIH, 180 AS GUN
), STOK AS (
    SELECT [Item No_] AS STOK, SUM([Quantity]) AS ELDEKI, MIN([Posting Date]) AS ILK_HAREKET,
           MAX(CASE WHEN [Entry Type] IN (1, 5, 8) AND [Quantity] < 0 THEN [Posting Date] END) AS SON_CIKIS
    FROM dbo.[CRONUS$Item Ledger Entry$437dbf0e-84ff-417a-965d-ed2bb9650972]
    GROUP BY [Item No_]
    HAVING SUM([Quantity]) > 0
)
SELECT s.STOK, i.[Description] AS ACIKLAMA, s.ELDEKI, s.SON_CIKIS,
       DATEDIFF(day, COALESCE(s.SON_CIKIS, s.ILK_HAREKET), P.TARIH) AS HAREKETSIZ_GUN,
       s.ELDEKI * i.[Unit Cost] AS YAKLASIK_DEGER
FROM STOK s
JOIN dbo.[CRONUS$Item$437dbf0e-84ff-417a-965d-ed2bb9650972] i ON i.[No_] = s.STOK
CROSS JOIN P
WHERE DATEDIFF(day, COALESCE(s.SON_CIKIS, s.ILK_HAREKET), P.TARIH) >= P.GUN
ORDER BY HAREKETSIZ_GUN DESC, s.STOK;
