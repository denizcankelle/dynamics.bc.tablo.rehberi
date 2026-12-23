-- Açık satış siparişleri: sevk edilmemiş satırlar
-- Document Type 1 = sipariş. Status: 0 açık, 1 serbest, 2 onay bekliyor, 3 ön ödeme bekliyor.
-- Outstanding Amount (LCY) KDV dahildir.
WITH P AS (
    SELECT CAST('2026-12-31' AS date) AS TARIH
)
SELECT h.[No_] AS SIPARIS, h.[Order Date] AS SIPARIS_TARIHI, h.[Status] AS DURUM,
       h.[Sell-to Customer No_] AS MUSTERI, h.[Sell-to Customer Name] AS UNVAN,
       l.[Line No_] AS SATIR, l.[No_] AS STOK, l.[Description] AS ACIKLAMA,
       l.[Quantity] AS MIKTAR, l.[Quantity Shipped] AS SEVK_EDILEN, l.[Outstanding Quantity] AS KALAN,
       l.[Outstanding Amount (LCY)] AS KALAN_TUTAR, l.[Shipment Date] AS SEVK_TARIHI,
       CASE WHEN l.[Shipment Date] < P.TARIH THEN DATEDIFF(day, l.[Shipment Date], P.TARIH) ELSE 0 END AS GECIKEN_GUN
FROM dbo.[CRONUS$Sales Header$437dbf0e-84ff-417a-965d-ed2bb9650972] h
JOIN dbo.[CRONUS$Sales Line$437dbf0e-84ff-417a-965d-ed2bb9650972] l
  ON l.[Document Type] = h.[Document Type] AND l.[Document No_] = h.[No_]
CROSS JOIN P
WHERE h.[Document Type] = 1
  AND l.[Outstanding Quantity] <> 0
ORDER BY l.[Shipment Date], h.[No_], l.[Line No_];
