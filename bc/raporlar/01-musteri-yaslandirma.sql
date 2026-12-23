-- Müşteri açık kalemleri ve yaşlandırma (vadeye göre)
-- Kaynak: Cust. Ledger Entry ve Detailed Cust. Ledg. Entry. Tutarlar yerel para birimindedir.
-- Kalan tutar, TARIH gününe kadar kaydedilen ayrıntı satırlarının toplamıdır; geçmiş bir tarih de verilebilir.
-- Vadesi boş olan kayıtta kayıt tarihi kullanılır. Eksi tutarlar (avans, alacak dekontu) kendi vadesine göre dağılır.
WITH P AS (
    SELECT CAST('2026-12-31' AS date) AS TARIH
), KALAN AS (
    SELECT d.[Cust_ Ledger Entry No_] AS HAREKET, SUM(d.[Amount (LCY)]) AS TUTAR
    FROM dbo.[CRONUS$Detailed Cust_ Ledg_ Entry$437dbf0e-84ff-417a-965d-ed2bb9650972] d
    CROSS JOIN P
    WHERE d.[Posting Date] < DATEADD(day, 1, P.TARIH)
    GROUP BY d.[Cust_ Ledger Entry No_]
    HAVING SUM(d.[Amount (LCY)]) <> 0
), ACIK AS (
    SELECT e.[Customer No_] AS MUSTERI, k.TUTAR,
           DATEDIFF(day, CASE WHEN e.[Due Date] > '1753-01-01' THEN e.[Due Date] ELSE e.[Posting Date] END, P.TARIH) AS GECIKME
    FROM KALAN k
    JOIN dbo.[CRONUS$Cust_ Ledger Entry$437dbf0e-84ff-417a-965d-ed2bb9650972] e ON e.[Entry No_] = k.HAREKET
    CROSS JOIN P
)
SELECT a.MUSTERI, c.[Name] AS UNVAN,
       SUM(a.TUTAR)                                                         AS ACIK_TOPLAM,
       SUM(CASE WHEN a.GECIKME <= 0 THEN a.TUTAR ELSE 0 END)                AS VADESI_GELMEYEN,
       SUM(CASE WHEN a.GECIKME BETWEEN 1 AND 30 THEN a.TUTAR ELSE 0 END)    AS GUN_1_30,
       SUM(CASE WHEN a.GECIKME BETWEEN 31 AND 60 THEN a.TUTAR ELSE 0 END)   AS GUN_31_60,
       SUM(CASE WHEN a.GECIKME BETWEEN 61 AND 90 THEN a.TUTAR ELSE 0 END)   AS GUN_61_90,
       SUM(CASE WHEN a.GECIKME > 90 THEN a.TUTAR ELSE 0 END)                AS GUN_90_USTU
FROM ACIK a
LEFT JOIN dbo.[CRONUS$Customer$437dbf0e-84ff-417a-965d-ed2bb9650972] c ON c.[No_] = a.MUSTERI
GROUP BY a.MUSTERI, c.[Name]
ORDER BY ACIK_TOPLAM DESC, a.MUSTERI;
