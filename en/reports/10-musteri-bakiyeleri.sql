-- Customer balances and credit limit
-- Balance is a FlowField, so the Customer table has no column for it; it is added up from the detail lines.
-- Blocked: 0 not blocked, 1 ship, 2 invoice, 3 all.
WITH BALANCE AS (
    SELECT [Customer No_] AS CUSTOMER_NO, SUM([Amount (LCY)]) AS AMOUNT
    FROM dbo.[CRONUS$Detailed Cust_ Ledg_ Entry$437dbf0e-84ff-417a-965d-ed2bb9650972]
    GROUP BY [Customer No_]
), RECEIPTS AS (
    SELECT [Customer No_] AS CUSTOMER_NO, MAX([Posting Date]) AS LAST_PAYMENT
    FROM dbo.[CRONUS$Cust_ Ledger Entry$437dbf0e-84ff-417a-965d-ed2bb9650972]
    WHERE [Document Type] = 1 AND [Reversed] = 0
    GROUP BY [Customer No_]
)
SELECT c.[No_] AS CUSTOMER_NO, c.[Name] AS NAME, c.[City] AS CITY, c.[Salesperson Code] AS SALESPERSON,
       COALESCE(b.AMOUNT, 0) AS BALANCE, c.[Credit Limit (LCY)] AS CREDIT_LIMIT,
       CASE WHEN c.[Credit Limit (LCY)] > 0 AND COALESCE(b.AMOUNT, 0) > c.[Credit Limit (LCY)]
            THEN COALESCE(b.AMOUNT, 0) - c.[Credit Limit (LCY)] ELSE 0 END AS OVER_LIMIT,
       t.LAST_PAYMENT, c.[Blocked] AS BLOCKED
FROM dbo.[CRONUS$Customer$437dbf0e-84ff-417a-965d-ed2bb9650972] c
LEFT JOIN BALANCE b ON b.CUSTOMER_NO = c.[No_]
LEFT JOIN RECEIPTS t ON t.CUSTOMER_NO = c.[No_]
WHERE COALESCE(b.AMOUNT, 0) <> 0
ORDER BY BALANCE DESC, c.[No_];
