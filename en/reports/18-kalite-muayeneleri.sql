-- Quality inspections: number of inspections and rejection rate by item
-- Requires the Quality Management extension.
-- For re-inspections only the latest one counts. Status 1 = finished. Result Category 2 = not acceptable.
WITH P AS (
    SELECT CAST('2026-01-01' AS date) AS START_DATE, CAST('2026-12-31' AS date) AS END_DATE
), INSP AS (
    SELECT h.[Source Item No_] AS ITEM_NO,
           CASE WHEN r.[Result Category] = 2 THEN 1 ELSE 0 END AS REJECTED
    FROM dbo.[CRONUS$Qlty_ Inspection Header$bc7b3891-f61b-4883-bbb3-384cdef88bec] h
    LEFT JOIN dbo.[CRONUS$Qlty_ Inspection Result$bc7b3891-f61b-4883-bbb3-384cdef88bec] r
      ON r.[Code] = h.[Result Code]
    CROSS JOIN P
    WHERE h.[Status] = 1 AND h.[Most Recent Re-inspection] = 1
      AND h.[Finished Date] >= P.START_DATE AND h.[Finished Date] < DATEADD(day, 1, P.END_DATE)
)
SELECT INSP.ITEM_NO, i.[Description] AS DESCRIPTION,
       COUNT(*) AS INSPECTIONS, SUM(INSP.REJECTED) AS REJECTED,
       CAST(100.0 * SUM(INSP.REJECTED) / COUNT(*) AS decimal(9, 2)) AS REJECTION_RATE
FROM INSP
LEFT JOIN dbo.[CRONUS$Item$437dbf0e-84ff-417a-965d-ed2bb9650972] i ON i.[No_] = INSP.ITEM_NO
GROUP BY INSP.ITEM_NO, i.[Description]
ORDER BY REJECTION_RATE DESC, INSP.ITEM_NO;
