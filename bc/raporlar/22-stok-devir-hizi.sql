-- Stok devir hızı: dönem çıkışının ortalama stoka oranı ve stokta kalma günü
-- Ortalama stok = (dönem başı + dönem sonu) / 2. Miktar bazındadır. GUN, seçilen dönemin gün sayısıdır.
-- Çıkış: satış (1) ve üretim tüketimi (5), iadeler düşülmüş. Transferler (4) toplamda birbirini götürür.
WITH P AS (
    SELECT CAST('2026-01-01' AS date) AS BAS, CAST('2026-12-31' AS date) AS BIT, 365 AS GUN
), STOK_OZET AS (
    SELECT h.[Item No_] AS STOK,
           SUM(CASE WHEN h.[Posting Date] < P.BAS THEN h.[Quantity] ELSE 0 END) AS DONEM_BASI,
           SUM(h.[Quantity]) AS DONEM_SONU,
           SUM(CASE WHEN h.[Posting Date] >= P.BAS AND h.[Entry Type] IN (1, 5) THEN -h.[Quantity] ELSE 0 END) AS CIKIS
    FROM dbo.[CRONUS$Item Ledger Entry$437dbf0e-84ff-417a-965d-ed2bb9650972] h
    CROSS JOIN P
    WHERE h.[Posting Date] < DATEADD(day, 1, P.BIT)
    GROUP BY h.[Item No_]
)
SELECT k.STOK AS STOK_KODU, i.[Description] AS STOK_ADI,
       k.DONEM_BASI AS DONEM_BASI, k.DONEM_SONU AS DONEM_SONU, k.CIKIS AS CIKIS,
       ROUND(k.CIKIS / NULLIF((k.DONEM_BASI + k.DONEM_SONU) / 2.0, 0), 2) AS DEVIR_HIZI,
       ROUND(P.GUN * (k.DONEM_BASI + k.DONEM_SONU) / 2.0 / NULLIF(k.CIKIS, 0), 0) AS STOKTA_KALMA_GUNU
FROM STOK_OZET k
CROSS JOIN P
JOIN dbo.[CRONUS$Item$437dbf0e-84ff-417a-965d-ed2bb9650972] i ON i.[No_] = k.STOK
WHERE k.CIKIS <> 0 OR k.DONEM_BASI <> 0 OR k.DONEM_SONU <> 0
ORDER BY DEVIR_HIZI DESC, STOK_KODU;
