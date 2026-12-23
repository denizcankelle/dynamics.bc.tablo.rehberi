-- Boyuta göre gelir ve gider: seçilen boyutun değerlerine göre hesap toplamları
-- BOYUT yerine kendi boyut kodunuzu yazın. Boyutu olmayan kayıtlar '(boş)' satırında toplanır.
-- Yıl sonu kapanış kayıtları (saati 23:59:59) alınmaz, yoksa gelir ve gider sıfırlanmış görünür.
WITH P AS (
    SELECT 'DEPARTMAN' AS BOYUT, CAST('2026-01-01' AS date) AS BASLANGIC, CAST('2026-12-31' AS date) AS BITIS
)
SELECT COALESCE(s.[Dimension Value Code], '(boş)') AS BOYUT_DEGERI, d.[Name] AS BOYUT_ADI,
       g.[G_L Account No_] AS HESAP, a.[Name] AS HESAP_ADI, SUM(g.[Amount]) AS TUTAR
FROM dbo.[CRONUS$G_L Entry$437dbf0e-84ff-417a-965d-ed2bb9650972] g
CROSS JOIN P
JOIN dbo.[CRONUS$G_L Account$437dbf0e-84ff-417a-965d-ed2bb9650972] a
  ON a.[No_] = g.[G_L Account No_] AND a.[Income_Balance] = 0
LEFT JOIN dbo.[CRONUS$Dimension Set Entry$437dbf0e-84ff-417a-965d-ed2bb9650972] s
  ON s.[Dimension Set ID] = g.[Dimension Set ID] AND s.[Dimension Code] = P.BOYUT
LEFT JOIN dbo.[CRONUS$Dimension Value$437dbf0e-84ff-417a-965d-ed2bb9650972] d
  ON d.[Dimension Code] = s.[Dimension Code] AND d.[Code] = s.[Dimension Value Code]
WHERE g.[Posting Date] >= P.BASLANGIC AND g.[Posting Date] <= P.BITIS
GROUP BY s.[Dimension Value Code], d.[Name], g.[G_L Account No_], a.[Name]
ORDER BY BOYUT_DEGERI, HESAP;
