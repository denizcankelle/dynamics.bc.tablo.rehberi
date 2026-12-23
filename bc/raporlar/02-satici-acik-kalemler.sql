-- Satıcı açık kalemleri (ödenmemiş faturalar)
-- Kaynak: Vendor Ledger Entry ve Detailed Vendor Ledg. Entry. Satıcıya borç eksi durur; burada artıya çevrildi.
-- Document Type: 1 ödeme, 2 fatura, 3 alacak dekontu. On Hold dolu olan kayıtlar ödeme önerisine girmez.
WITH P AS (
    SELECT CAST('2026-12-31' AS date) AS TARIH
), KALAN AS (
    SELECT d.[Vendor Ledger Entry No_] AS HAREKET, -SUM(d.[Amount (LCY)]) AS BORC
    FROM dbo.[CRONUS$Detailed Vendor Ledg_ Entry$437dbf0e-84ff-417a-965d-ed2bb9650972] d
    CROSS JOIN P
    WHERE d.[Posting Date] < DATEADD(day, 1, P.TARIH)
    GROUP BY d.[Vendor Ledger Entry No_]
    HAVING SUM(d.[Amount (LCY)]) <> 0
)
SELECT e.[Vendor No_] AS SATICI, v.[Name] AS UNVAN, e.[Document Type] AS BELGE_TURU,
       e.[Document No_] AS BELGE_NO, e.[External Document No_] AS SATICI_FATURA_NO,
       e.[Due Date] AS VADE, DATEDIFF(day, e.[Due Date], P.TARIH) AS GECIKEN_GUN,
       k.BORC, e.[On Hold] AS BEKLETME
FROM KALAN k
JOIN dbo.[CRONUS$Vendor Ledger Entry$437dbf0e-84ff-417a-965d-ed2bb9650972] e ON e.[Entry No_] = k.HAREKET
LEFT JOIN dbo.[CRONUS$Vendor$437dbf0e-84ff-417a-965d-ed2bb9650972] v ON v.[No_] = e.[Vendor No_]
CROSS JOIN P
ORDER BY e.[Due Date], e.[Vendor No_], e.[Document No_];
