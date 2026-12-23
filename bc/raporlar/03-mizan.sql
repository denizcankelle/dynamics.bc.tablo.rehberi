-- Mizan: ana hesap bazında devir, dönem borç ve alacağı, bakiye
-- Kaynak: G/L Entry. Yalnızca kayıt hesapları (Account Type = 0) gelir, toplam hesaplarında hareket yoktur.
-- Yıl sonu kapanış kayıtları son günün 23:59:59 saatiyle durur; bitiş tarihi o günü de kapsar.
WITH P AS (
    SELECT CAST('2026-01-01' AS date) AS BASLANGIC, CAST('2026-12-31' AS date) AS BITIS
), HAREKET AS (
    SELECT g.[G_L Account No_] AS HESAP,
           SUM(CASE WHEN g.[Posting Date] < P.BASLANGIC THEN g.[Amount] ELSE 0 END)         AS DEVIR,
           SUM(CASE WHEN g.[Posting Date] >= P.BASLANGIC THEN g.[Debit Amount] ELSE 0 END)  AS BORC,
           SUM(CASE WHEN g.[Posting Date] >= P.BASLANGIC THEN g.[Credit Amount] ELSE 0 END) AS ALACAK,
           SUM(g.[Amount])                                                                  AS BAKIYE
    FROM dbo.[CRONUS$G_L Entry$437dbf0e-84ff-417a-965d-ed2bb9650972] g
    CROSS JOIN P
    WHERE g.[Posting Date] < DATEADD(day, 1, P.BITIS)
    GROUP BY g.[G_L Account No_]
)
SELECT h.HESAP, a.[Name] AS HESAP_ADI, h.DEVIR, h.BORC, h.ALACAK, h.BAKIYE
FROM HAREKET h
JOIN dbo.[CRONUS$G_L Account$437dbf0e-84ff-417a-965d-ed2bb9650972] a ON a.[No_] = h.HESAP
WHERE a.[Account Type] = 0
  AND (h.DEVIR <> 0 OR h.BORC <> 0 OR h.ALACAK <> 0)
ORDER BY h.HESAP;
