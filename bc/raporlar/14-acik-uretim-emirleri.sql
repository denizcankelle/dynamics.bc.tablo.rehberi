-- Açık üretim emirleri: serbest bırakılmış emirlerde kalan miktar ve gecikme
-- Status: 0 benzetim, 1 planlandı, 2 kesin planlandı, 3 serbest bırakıldı, 4 bitti.
WITH P AS (
    SELECT CAST('2026-12-31' AS date) AS TARIH
)
SELECT o.[No_] AS EMIR, l.[Line No_] AS SATIR, l.[Item No_] AS STOK, l.[Description] AS ACIKLAMA,
       l.[Quantity] AS MIKTAR, l.[Finished Quantity] AS URETILEN, l.[Remaining Quantity] AS KALAN,
       l.[Due Date] AS VADE,
       CASE WHEN l.[Due Date] < P.TARIH THEN DATEDIFF(day, l.[Due Date], P.TARIH) ELSE 0 END AS GECIKEN_GUN
FROM dbo.[CRONUS$Production Order$437dbf0e-84ff-417a-965d-ed2bb9650972] o
JOIN dbo.[CRONUS$Prod_ Order Line$437dbf0e-84ff-417a-965d-ed2bb9650972] l
  ON l.[Status] = o.[Status] AND l.[Prod_ Order No_] = o.[No_]
CROSS JOIN P
WHERE o.[Status] = 3
  AND l.[Remaining Quantity] > 0
ORDER BY l.[Due Date], o.[No_], l.[Line No_];
