-- Faturalanacak abonelikler: sonraki faturalama tarihi gelmiş müşteri satırları
-- Subscription Billing eklentisi gerekir. Partner 0 = müşteri, 1 = satıcı.
-- Amount satırın Billing Base Period dönemine aittir; faturalama sıklığı farklıysa fatura tutarı değişir.
WITH P AS (
    SELECT CAST('2026-12-31' AS date) AS TARIH
)
SELECT l.[Subscription Contract No_] AS SOZLESME, c.[Sell-to Customer No_] AS MUSTERI,
       c.[Sell-to Customer Name] AS UNVAN, l.[Subscription Header No_] AS ABONELIK,
       l.[Description] AS ACIKLAMA, l.[Next Billing Date] AS FATURA_TARIHI,
       l.[Amount (LCY)] AS DONEM_TUTARI,
       DATEDIFF(day, l.[Next Billing Date], P.TARIH) AS GECIKEN_GUN
FROM dbo.[CRONUS$Subscription Line$3099ffc7-4cf7-4df6-9b96-7e4bc2bb587c] l
JOIN dbo.[CRONUS$Customer Subscription Contract$3099ffc7-4cf7-4df6-9b96-7e4bc2bb587c] c
  ON c.[No_] = l.[Subscription Contract No_]
CROSS JOIN P
WHERE l.[Partner] = 0 AND l.[Closed] = 0
  AND l.[Next Billing Date] > '1753-01-01' AND l.[Next Billing Date] <= P.TARIH
  AND (l.[Subscription Line End Date] = '1753-01-01' OR l.[Next Billing Date] <= l.[Subscription Line End Date])
ORDER BY l.[Next Billing Date], l.[Subscription Contract No_], l.[Entry No_];
