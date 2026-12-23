-- Kart değişiklikleri: kim, neyi, ne zaman değiştirdi
-- Yalnızca Değişiklik Günlüğü Kurulumu'nda açılan tablo ve alanlar kaydedilir.
-- Tablo numaraları: 15 ana hesap, 18 müşteri, 23 satıcı, 27 stok, 270 banka hesabı.
-- Type of Change: 0 ekleme, 1 değiştirme, 2 silme. Zaman UTC saklanır, burada 3 saat eklendi.
WITH P AS (
    SELECT CAST('2026-12-01' AS date) AS BASLANGIC, CAST('2026-12-31' AS date) AS BITIS
)
SELECT DATEADD(hour, 3, c.[Date and Time]) AS ZAMAN, c.[User ID] AS KULLANICI,
       CASE c.[Table No_] WHEN 15 THEN 'Ana hesap' WHEN 18 THEN 'Müşteri' WHEN 23 THEN 'Satıcı'
                          WHEN 27 THEN 'Stok' ELSE 'Banka hesabı' END AS KART,
       c.[Primary Key Field 1 Value] AS KART_NO, c.[Field No_] AS ALAN_NO,
       CASE c.[Type of Change] WHEN 0 THEN 'Ekleme' WHEN 1 THEN 'Değiştirme' ELSE 'Silme' END AS ISLEM,
       c.[Old Value] AS ESKI_DEGER, c.[New Value] AS YENI_DEGER
FROM dbo.[CRONUS$Change Log Entry$437dbf0e-84ff-417a-965d-ed2bb9650972] c
CROSS JOIN P
WHERE c.[Table No_] IN (15, 18, 23, 27, 270)
  AND DATEADD(hour, 3, c.[Date and Time]) >= P.BASLANGIC
  AND DATEADD(hour, 3, c.[Date and Time]) < DATEADD(day, 1, P.BITIS)
ORDER BY c.[Date and Time] DESC, c.[Entry No_] DESC;
