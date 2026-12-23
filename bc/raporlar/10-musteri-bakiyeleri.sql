-- Müşteri bakiyeleri ve kredi limiti
-- Bakiye FlowField olduğu için Customer tablosunda sütunu yoktur; ayrıntı satırlarından toplanır.
-- Blocked: 0 bloke değil, 1 sevkiyat, 2 fatura, 3 hepsi.
WITH BAKIYE AS (
    SELECT [Customer No_] AS MUSTERI, SUM([Amount (LCY)]) AS TUTAR
    FROM dbo.[CRONUS$Detailed Cust_ Ledg_ Entry$437dbf0e-84ff-417a-965d-ed2bb9650972]
    GROUP BY [Customer No_]
), TAHSILAT AS (
    SELECT [Customer No_] AS MUSTERI, MAX([Posting Date]) AS SON_TAHSILAT
    FROM dbo.[CRONUS$Cust_ Ledger Entry$437dbf0e-84ff-417a-965d-ed2bb9650972]
    WHERE [Document Type] = 1 AND [Reversed] = 0
    GROUP BY [Customer No_]
)
SELECT c.[No_] AS MUSTERI, c.[Name] AS UNVAN, c.[City] AS IL, c.[Salesperson Code] AS TEMSILCI,
       COALESCE(b.TUTAR, 0) AS BAKIYE, c.[Credit Limit (LCY)] AS KREDI_LIMITI,
       CASE WHEN c.[Credit Limit (LCY)] > 0 AND COALESCE(b.TUTAR, 0) > c.[Credit Limit (LCY)]
            THEN COALESCE(b.TUTAR, 0) - c.[Credit Limit (LCY)] ELSE 0 END AS LIMIT_ASIMI,
       t.SON_TAHSILAT, c.[Blocked] AS BLOKE
FROM dbo.[CRONUS$Customer$437dbf0e-84ff-417a-965d-ed2bb9650972] c
LEFT JOIN BAKIYE b ON b.MUSTERI = c.[No_]
LEFT JOIN TAHSILAT t ON t.MUSTERI = c.[No_]
WHERE COALESCE(b.TUTAR, 0) <> 0
ORDER BY BAKIYE DESC, c.[No_];
