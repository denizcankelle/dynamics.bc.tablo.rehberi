-- Slow-moving stock: items on hand with no sale or consumption for DAYS days
-- Entry Type: 1 sale, 5 consumption, 8 assembly consumption. If an item was never issued, the date of its first entry is used.
WITH P AS (
    SELECT CAST('2026-12-31' AS date) AS AS_OF, 180 AS DAYS
), ITEM_NO AS (
    SELECT [Item No_] AS ITEM_NO, SUM([Quantity]) AS ON_HAND, MIN([Posting Date]) AS FIRST_ENTRY,
           MAX(CASE WHEN [Entry Type] IN (1, 5, 8) AND [Quantity] < 0 THEN [Posting Date] END) AS LAST_ISSUE
    FROM dbo.[CRONUS$Item Ledger Entry$437dbf0e-84ff-417a-965d-ed2bb9650972]
    GROUP BY [Item No_]
    HAVING SUM([Quantity]) > 0
)
SELECT s.ITEM_NO, i.[Description] AS DESCRIPTION, s.ON_HAND, s.LAST_ISSUE,
       DATEDIFF(day, COALESCE(s.LAST_ISSUE, s.FIRST_ENTRY), P.AS_OF) AS IDLE_DAYS,
       s.ON_HAND * i.[Unit Cost] AS APPROX_VALUE
FROM ITEM_NO s
JOIN dbo.[CRONUS$Item$437dbf0e-84ff-417a-965d-ed2bb9650972] i ON i.[No_] = s.ITEM_NO
CROSS JOIN P
WHERE DATEDIFF(day, COALESCE(s.LAST_ISSUE, s.FIRST_ENTRY), P.AS_OF) >= P.DAYS
ORDER BY IDLE_DAYS DESC, s.ITEM_NO;
