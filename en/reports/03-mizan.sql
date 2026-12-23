-- Trial balance: opening balance, debit, credit and balance by G/L account
-- Source: G/L Entry. Only posting accounts (Account Type = 0) are listed; total accounts have no entries.
-- Year-end closing entries are stored at 23:59:59 on the last day; the end date includes that day.
WITH P AS (
    SELECT CAST('2026-01-01' AS date) AS START_DATE, CAST('2026-12-31' AS date) AS END_DATE
), ACCOUNT_TOTALS AS (
    SELECT g.[G_L Account No_] AS ACCOUNT_NO,
           SUM(CASE WHEN g.[Posting Date] < P.START_DATE THEN g.[Amount] ELSE 0 END)         AS OPENING_BALANCE,
           SUM(CASE WHEN g.[Posting Date] >= P.START_DATE THEN g.[Debit Amount] ELSE 0 END)  AS DEBIT,
           SUM(CASE WHEN g.[Posting Date] >= P.START_DATE THEN g.[Credit Amount] ELSE 0 END) AS CREDIT,
           SUM(g.[Amount])                                                                  AS BALANCE
    FROM dbo.[CRONUS$G_L Entry$437dbf0e-84ff-417a-965d-ed2bb9650972] g
    CROSS JOIN P
    WHERE g.[Posting Date] < DATEADD(day, 1, P.END_DATE)
    GROUP BY g.[G_L Account No_]
)
SELECT h.ACCOUNT_NO, a.[Name] AS ACCOUNT_NAME, h.OPENING_BALANCE, h.DEBIT, h.CREDIT, h.BALANCE
FROM ACCOUNT_TOTALS h
JOIN dbo.[CRONUS$G_L Account$437dbf0e-84ff-417a-965d-ed2bb9650972] a ON a.[No_] = h.ACCOUNT_NO
WHERE a.[Account Type] = 0
  AND (h.OPENING_BALANCE <> 0 OR h.DEBIT <> 0 OR h.CREDIT <> 0)
ORDER BY h.ACCOUNT_NO;
