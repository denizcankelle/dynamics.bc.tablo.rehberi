-- Kalite muayeneleri: stok bazında muayene sayısı ve uygunsuzluk oranı
-- Quality Management eklentisi gerekir.
-- Yeniden muayenelerde yalnızca son kayıt sayılır. Status 1 = bitti. Result Category 2 = ret.
WITH P AS (
    SELECT CAST('2026-01-01' AS date) AS BASLANGIC, CAST('2026-12-31' AS date) AS BITIS
), M AS (
    SELECT h.[Source Item No_] AS STOK,
           CASE WHEN r.[Result Category] = 2 THEN 1 ELSE 0 END AS RET
    FROM dbo.[CRONUS$Qlty_ Inspection Header$bc7b3891-f61b-4883-bbb3-384cdef88bec] h
    LEFT JOIN dbo.[CRONUS$Qlty_ Inspection Result$bc7b3891-f61b-4883-bbb3-384cdef88bec] r
      ON r.[Code] = h.[Result Code]
    CROSS JOIN P
    WHERE h.[Status] = 1 AND h.[Most Recent Re-inspection] = 1
      AND h.[Finished Date] >= P.BASLANGIC AND h.[Finished Date] < DATEADD(day, 1, P.BITIS)
)
SELECT M.STOK, i.[Description] AS ACIKLAMA,
       COUNT(*) AS MUAYENE, SUM(M.RET) AS RET,
       CAST(100.0 * SUM(M.RET) / COUNT(*) AS decimal(9, 2)) AS RET_ORANI
FROM M
LEFT JOIN dbo.[CRONUS$Item$437dbf0e-84ff-417a-965d-ed2bb9650972] i ON i.[No_] = M.STOK
GROUP BY M.STOK, i.[Description]
ORDER BY RET_ORANI DESC, M.STOK;
