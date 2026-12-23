-- Bekleyen onaylar: kimde kaç gündür bekliyor
-- Status 1 = açık (sırası gelmiş onay). 0 = oluşturuldu, sırası gelmedi.
-- Gönderme zamanı UTC saklanır, burada 3 saat eklendi.
WITH P AS (
    SELECT CAST('2026-12-31' AS date) AS TARIH
)
SELECT a.[Approver ID] AS ONAYLAYACAK, a.[Sender ID] AS GONDEREN,
       a.[Table ID] AS TABLO_NO, a.[Document Type] AS BELGE_TURU, a.[Document No_] AS BELGE_NO,
       a.[Amount (LCY)] AS TUTAR,
       DATEADD(hour, 3, a.[Date-Time Sent for Approval]) AS GONDERME_ZAMANI,
       DATEDIFF(day, DATEADD(hour, 3, a.[Date-Time Sent for Approval]), P.TARIH) AS BEKLEYEN_GUN,
       CASE WHEN a.[Due Date] > '1753-01-01' AND a.[Due Date] < P.TARIH THEN 1 ELSE 0 END AS SURESI_GECTI
FROM dbo.[CRONUS$Approval Entry$437dbf0e-84ff-417a-965d-ed2bb9650972] a
CROSS JOIN P
WHERE a.[Status] = 1
ORDER BY BEKLEYEN_GUN DESC, a.[Entry No_];
