-- Müşteri kârlılığı: net satış, maliyet, kâr ve kâr yüzdesi
-- Müşteri bazındadır; ürün bazındaki kâr 8 numaralı raporda. İadeler kendiliğinden düşer. Maliyet düzeltmesi çalıştırılmadıysa maliyet eksik olabilir.
WITH P AS (
    SELECT CAST('2026-01-01' AS date) AS BAS, CAST('2026-12-31' AS date) AS BIT
), KARLILIK AS (
    SELECT v.[Source No_] AS MUSTERI, -SUM(v.[Invoiced Quantity]) AS MIKTAR,
           SUM(v.[Sales Amount (Actual)]) AS SATIS, -SUM(v.[Cost Amount (Actual)]) AS MALIYET
    FROM dbo.[CRONUS$Value Entry$437dbf0e-84ff-417a-965d-ed2bb9650972] v
    JOIN P ON v.[Posting Date] BETWEEN P.BAS AND P.BIT
    WHERE v.[Item Ledger Entry Type] = 1 AND v.[Source Type] = 1
    GROUP BY v.[Source No_]
)
SELECT k.MUSTERI AS MUSTERI_KODU, c.[Name] AS MUSTERI_ADI,
       k.MIKTAR AS NET_MIKTAR, k.SATIS AS NET_SATIS, k.MALIYET AS MALIYET,
       k.SATIS - k.MALIYET AS KAR,
       ROUND(100.0 * (k.SATIS - k.MALIYET) / NULLIF(k.SATIS, 0), 1) AS KAR_YUZDESI
FROM KARLILIK k
LEFT JOIN dbo.[CRONUS$Customer$437dbf0e-84ff-417a-965d-ed2bb9650972] c ON c.[No_] = k.MUSTERI
ORDER BY KAR DESC, MUSTERI_KODU;
