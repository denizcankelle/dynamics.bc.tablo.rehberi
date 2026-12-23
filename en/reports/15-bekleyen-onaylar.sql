-- Pending approvals: who they are waiting for and for how many days
-- Status 1 = open (the approver's turn has come). 0 = created, not their turn yet.
-- The sending time is stored in UTC; 3 hours are added here for Turkey. Change this for your time zone.
WITH P AS (
    SELECT CAST('2026-12-31' AS date) AS AS_OF
)
SELECT a.[Approver ID] AS APPROVER, a.[Sender ID] AS SENDER,
       a.[Table ID] AS TABLE_NO, a.[Document Type] AS DOCUMENT_TYPE, a.[Document No_] AS DOCUMENT_NO,
       a.[Amount (LCY)] AS AMOUNT,
       DATEADD(hour, 3, a.[Date-Time Sent for Approval]) AS SENT_AT,
       DATEDIFF(day, DATEADD(hour, 3, a.[Date-Time Sent for Approval]), P.AS_OF) AS DAYS_WAITING,
       CASE WHEN a.[Due Date] > '1753-01-01' AND a.[Due Date] < P.AS_OF THEN 1 ELSE 0 END AS IS_OVERDUE
FROM dbo.[CRONUS$Approval Entry$437dbf0e-84ff-417a-965d-ed2bb9650972] a
CROSS JOIN P
WHERE a.[Status] = 1
ORDER BY DAYS_WAITING DESC, a.[Entry No_];
