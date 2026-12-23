-- Stok durumu: stok ve lokasyon bazında miktar, maliyet değeri ve güvenlik stoku
-- Miktar Item Ledger Entry, değer Value Entry toplamıdır. Beklenen maliyet, faturası gelmemiş girişleri de değerler.
WITH MIKTAR AS (
    SELECT [Item No_] AS STOK, [Location Code] AS LOKASYON, SUM([Quantity]) AS ELDEKI
    FROM dbo.[CRONUS$Item Ledger Entry$437dbf0e-84ff-417a-965d-ed2bb9650972]
    GROUP BY [Item No_], [Location Code]
    HAVING SUM([Quantity]) <> 0
), DEGER AS (
    SELECT [Item No_] AS STOK, [Location Code] AS LOKASYON,
           SUM([Cost Amount (Actual)] + [Cost Amount (Expected)]) AS TUTAR
    FROM dbo.[CRONUS$Value Entry$437dbf0e-84ff-417a-965d-ed2bb9650972]
    GROUP BY [Item No_], [Location Code]
)
SELECT m.STOK, i.[Description] AS ACIKLAMA, i.[Base Unit of Measure] AS BIRIM, m.LOKASYON,
       m.ELDEKI, COALESCE(d.TUTAR, 0) AS STOK_DEGERI, i.[Safety Stock Quantity] AS GUVENLIK_STOKU
FROM MIKTAR m
JOIN dbo.[CRONUS$Item$437dbf0e-84ff-417a-965d-ed2bb9650972] i ON i.[No_] = m.STOK
LEFT JOIN DEGER d ON d.STOK = m.STOK AND d.LOKASYON = m.LOKASYON
ORDER BY m.STOK, m.LOKASYON;
