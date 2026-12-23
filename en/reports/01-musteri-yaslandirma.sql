-- Customer open entries and aging (by due date)
-- Source: Cust. Ledger Entry and Detailed Cust. Ledg. Entry. Amounts are in local currency.
-- The remaining amount is the total of the detail lines posted up to AS_OF; a past date also works.
-- If the due date is blank, the posting date is used. Negative amounts (prepayments, credit memos) are aged by their own due date.
WITH P AS (
    SELECT CAST('2026-12-31' AS date) AS AS_OF
), REMAINING AS (
    SELECT d.[Cust_ Ledger Entry No_] AS ENTRY_NO, SUM(d.[Amount (LCY)]) AS AMOUNT
    FROM dbo.[CRONUS$Detailed Cust_ Ledg_ Entry$437dbf0e-84ff-417a-965d-ed2bb9650972] d
    CROSS JOIN P
    WHERE d.[Posting Date] < DATEADD(day, 1, P.AS_OF)
    GROUP BY d.[Cust_ Ledger Entry No_]
    HAVING SUM(d.[Amount (LCY)]) <> 0
), OPEN_ENTRIES AS (
    SELECT e.[Customer No_] AS CUSTOMER_NO, k.AMOUNT,
           DATEDIFF(day, CASE WHEN e.[Due Date] > '1753-01-01' THEN e.[Due Date] ELSE e.[Posting Date] END, P.AS_OF) AS DAYS_LATE
    FROM REMAINING k
    JOIN dbo.[CRONUS$Cust_ Ledger Entry$437dbf0e-84ff-417a-965d-ed2bb9650972] e ON e.[Entry No_] = k.ENTRY_NO
    CROSS JOIN P
)
SELECT a.CUSTOMER_NO, c.[Name] AS NAME,
       SUM(a.AMOUNT)                                                         AS TOTAL_OPEN,
       SUM(CASE WHEN a.DAYS_LATE <= 0 THEN a.AMOUNT ELSE 0 END)                AS NOT_DUE,
       SUM(CASE WHEN a.DAYS_LATE BETWEEN 1 AND 30 THEN a.AMOUNT ELSE 0 END)    AS DAYS_1_30,
       SUM(CASE WHEN a.DAYS_LATE BETWEEN 31 AND 60 THEN a.AMOUNT ELSE 0 END)   AS DAYS_31_60,
       SUM(CASE WHEN a.DAYS_LATE BETWEEN 61 AND 90 THEN a.AMOUNT ELSE 0 END)   AS DAYS_61_90,
       SUM(CASE WHEN a.DAYS_LATE > 90 THEN a.AMOUNT ELSE 0 END)                AS DAYS_OVER_90
FROM OPEN_ENTRIES a
LEFT JOIN dbo.[CRONUS$Customer$437dbf0e-84ff-417a-965d-ed2bb9650972] c ON c.[No_] = a.CUSTOMER_NO
GROUP BY a.CUSTOMER_NO, c.[Name]
ORDER BY TOTAL_OPEN DESC, a.CUSTOMER_NO;
