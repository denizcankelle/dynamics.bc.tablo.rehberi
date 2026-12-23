-- Satınalma performansı: satıcı bazında zamanında teslim oranı
-- Tamamlanan siparişler silindiği için kayıtlı mal kabul satırlarından hesaplanır; hiç gelmeyen siparişler burada görünmez.
-- Söz verilen tarih varsa o, yoksa beklenen tarih alınır.
WITH P AS (
    SELECT CAST('2026-01-01' AS date) AS BAS, CAST(GETDATE() AS date) AS BIT
), GIRIS AS (
    SELECT k.[Buy-from Vendor No_] AS SATICI, k.[Posting Date] AS TARIH, k.[Quantity (Base)] AS MIKTAR,
           CASE WHEN k.[Promised Receipt Date] > '1753-01-01' THEN k.[Promised Receipt Date] ELSE k.[Expected Receipt Date] END AS VADE
    FROM dbo.[CRONUS$Purch_ Rcpt_ Line$437dbf0e-84ff-417a-965d-ed2bb9650972] k
    JOIN P ON k.[Posting Date] BETWEEN P.BAS AND P.BIT
    WHERE k.[Type] = 2 AND k.[Quantity] > 0 AND k.[Correction] = 0 AND k.[Order No_] <> ''
)
SELECT g.SATICI AS SATICI_KODU, c.[Name] AS SATICI_ADI,
       COUNT(*) AS TESLIM_SATIRI,
       ROUND(100.0 * SUM(CASE WHEN g.TARIH <= g.VADE THEN 1 ELSE 0 END) / COUNT(*), 1) AS ZAMANINDA_YUZDE,
       SUM(CASE WHEN g.TARIH > g.VADE THEN 1 ELSE 0 END) AS GECIKEN_SATIR,
       ROUND(AVG(CASE WHEN g.TARIH > g.VADE THEN 1.0 * DATEDIFF(day, g.VADE, g.TARIH) END), 1) AS ORT_GECIKME_GUN,
       SUM(g.MIKTAR) AS TESLIM_MIKTARI
FROM GIRIS g
LEFT JOIN dbo.[CRONUS$Vendor$437dbf0e-84ff-417a-965d-ed2bb9650972] c ON c.[No_] = g.SATICI
WHERE g.VADE > '1753-01-01'
GROUP BY g.SATICI, c.[Name]
ORDER BY ZAMANINDA_YUZDE, SATICI_KODU;
