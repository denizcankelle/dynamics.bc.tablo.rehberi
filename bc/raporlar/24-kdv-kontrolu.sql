-- KDV kontrolü: matrah ve orandan hesaplanan KDV ile kayıtlı KDV'nin farkı
-- Yalnızca farkı TOLERANS değerini aşan satırlar gelir. Sonuç boşsa fark yoktur.
-- KDV hareketleri, KDV kayıt ayarındaki oranla karşılaştırılır (yalnızca normal KDV, hesaplama türü 0). Oran sonradan değiştiyse eski hareketler de listeye düşer.
WITH P AS (
    SELECT CAST('2026-01-01' AS date) AS BAS, CAST('2026-12-31' AS date) AS BIT, 0.05 AS TOLERANS
), VERGI AS (
    SELECT v.[Document No_] AS BELGE, v.[Posting Date] AS TARIH, v.[Bill-to_Pay-to No_] AS CARI, a.[VAT _] AS ORAN, v.[Base] AS MATRAH, v.[Amount] AS KDV
    FROM dbo.[CRONUS$VAT Entry$437dbf0e-84ff-417a-965d-ed2bb9650972] v
    JOIN P ON v.[Posting Date] BETWEEN P.BAS AND P.BIT
    JOIN dbo.[CRONUS$VAT Posting Setup$437dbf0e-84ff-417a-965d-ed2bb9650972] a ON a.[VAT Bus_ Posting Group] = v.[VAT Bus_ Posting Group] AND a.[VAT Prod_ Posting Group] = v.[VAT Prod_ Posting Group]
    WHERE v.[Type] IN (1, 2) AND v.[VAT Calculation Type] = 0
)
SELECT v.BELGE AS BELGE_NO, v.TARIH AS BELGE_TARIHI, v.CARI AS CARI_KODU,
       v.ORAN AS KDV_ORANI, v.MATRAH AS MATRAH, v.KDV AS KAYITLI_KDV,
       ROUND(v.MATRAH * v.ORAN / 100, 2) AS HESAPLANAN_KDV,
       ROUND(v.KDV - v.MATRAH * v.ORAN / 100, 2) AS FARK
FROM VERGI v
CROSS JOIN P
WHERE ABS(v.KDV - v.MATRAH * v.ORAN / 100) > P.TOLERANS
ORDER BY BELGE_TARIHI, BELGE_NO;
