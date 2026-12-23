-- Açık satınalma siparişleri: teslim alınmamış satırlar
-- Document Type 1 = sipariş. Outstanding Amount (LCY) KDV dahildir.
WITH P AS (
    SELECT CAST('2026-12-31' AS date) AS TARIH
)
SELECT h.[No_] AS SIPARIS, h.[Order Date] AS SIPARIS_TARIHI, h.[Status] AS DURUM,
       h.[Buy-from Vendor No_] AS SATICI, h.[Buy-from Vendor Name] AS UNVAN,
       l.[Line No_] AS SATIR, l.[No_] AS STOK, l.[Description] AS ACIKLAMA,
       l.[Quantity] AS MIKTAR, l.[Quantity Received] AS GELEN, l.[Outstanding Quantity] AS KALAN,
       l.[Outstanding Amount (LCY)] AS KALAN_TUTAR, l.[Expected Receipt Date] AS BEKLENEN_TARIH,
       CASE WHEN l.[Expected Receipt Date] < P.TARIH THEN DATEDIFF(day, l.[Expected Receipt Date], P.TARIH) ELSE 0 END AS GECIKEN_GUN
FROM dbo.[CRONUS$Purchase Header$437dbf0e-84ff-417a-965d-ed2bb9650972] h
JOIN dbo.[CRONUS$Purchase Line$437dbf0e-84ff-417a-965d-ed2bb9650972] l
  ON l.[Document Type] = h.[Document Type] AND l.[Document No_] = h.[No_]
CROSS JOIN P
WHERE h.[Document Type] = 1
  AND l.[Outstanding Quantity] <> 0
  AND l.[Expected Receipt Date] > '1753-01-01'
ORDER BY l.[Expected Receipt Date], h.[No_], l.[Line No_];
