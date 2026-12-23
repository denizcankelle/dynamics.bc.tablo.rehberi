-- Vendor open entries (unpaid invoices)
-- Source: Vendor Ledger Entry and Detailed Vendor Ledg. Entry. Amounts owed are stored as negative; here they are shown as positive.
-- Document Type: 1 payment, 2 invoice, 3 credit memo. Entries with a value in On Hold are left out of payment suggestions.
WITH P AS (
    SELECT CAST('2026-12-31' AS date) AS AS_OF
), REMAINING AS (
    SELECT d.[Vendor Ledger Entry No_] AS ENTRY_NO, -SUM(d.[Amount (LCY)]) AS BALANCE_DUE
    FROM dbo.[CRONUS$Detailed Vendor Ledg_ Entry$437dbf0e-84ff-417a-965d-ed2bb9650972] d
    CROSS JOIN P
    WHERE d.[Posting Date] < DATEADD(day, 1, P.AS_OF)
    GROUP BY d.[Vendor Ledger Entry No_]
    HAVING SUM(d.[Amount (LCY)]) <> 0
)
SELECT e.[Vendor No_] AS VENDOR_NO, v.[Name] AS NAME, e.[Document Type] AS DOCUMENT_TYPE,
       e.[Document No_] AS DOCUMENT_NO, e.[External Document No_] AS VENDOR_INVOICE_NO,
       e.[Due Date] AS DUE_DATE, DATEDIFF(day, e.[Due Date], P.AS_OF) AS DAYS_OVERDUE,
       k.BALANCE_DUE, e.[On Hold] AS ON_HOLD
FROM REMAINING k
JOIN dbo.[CRONUS$Vendor Ledger Entry$437dbf0e-84ff-417a-965d-ed2bb9650972] e ON e.[Entry No_] = k.ENTRY_NO
LEFT JOIN dbo.[CRONUS$Vendor$437dbf0e-84ff-417a-965d-ed2bb9650972] v ON v.[No_] = e.[Vendor No_]
CROSS JOIN P
ORDER BY e.[Due Date], e.[Vendor No_], e.[Document No_];
