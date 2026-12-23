-- Bank and cash balances
-- Business Central has no separate cash table; a cash account is also set up as a bank account card.
SELECT b.[No_] AS ACCOUNT_NO, b.[Name] AS ACCOUNT_NAME, b.[Currency Code] AS CURRENCY, b.[IBAN] AS IBAN,
       COALESCE(SUM(e.[Amount]), 0)       AS BALANCE,
       COALESCE(SUM(e.[Amount (LCY)]), 0) AS BALANCE_LCY,
       MAX(e.[Posting Date])              AS LAST_ENTRY
FROM dbo.[CRONUS$Bank Account$437dbf0e-84ff-417a-965d-ed2bb9650972] b
LEFT JOIN dbo.[CRONUS$Bank Account Ledger Entry$437dbf0e-84ff-417a-965d-ed2bb9650972] e ON e.[Bank Account No_] = b.[No_]
GROUP BY b.[No_], b.[Name], b.[Currency Code], b.[IBAN]
ORDER BY b.[No_];
