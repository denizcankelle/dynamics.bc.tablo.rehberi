-- Banka ve kasa bakiyeleri
-- Business Central'da ayrı kasa tablosu yoktur, kasa da banka hesabı kartı olarak açılır.
SELECT b.[No_] AS HESAP, b.[Name] AS HESAP_ADI, b.[Currency Code] AS PARA_BIRIMI, b.[IBAN] AS IBAN,
       COALESCE(SUM(e.[Amount]), 0)       AS BAKIYE,
       COALESCE(SUM(e.[Amount (LCY)]), 0) AS BAKIYE_YEREL,
       MAX(e.[Posting Date])              AS SON_HAREKET
FROM dbo.[CRONUS$Bank Account$437dbf0e-84ff-417a-965d-ed2bb9650972] b
LEFT JOIN dbo.[CRONUS$Bank Account Ledger Entry$437dbf0e-84ff-417a-965d-ed2bb9650972] e ON e.[Bank Account No_] = b.[No_]
GROUP BY b.[No_], b.[Name], b.[Currency Code], b.[IBAN]
ORDER BY b.[No_];
