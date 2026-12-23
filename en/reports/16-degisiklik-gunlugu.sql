-- Card changes: who changed what and when
-- Only the tables and fields turned on in Change Log Setup are recorded.
-- Table numbers: 15 G/L account, 18 customer, 23 vendor, 27 item, 270 bank account.
-- Type of Change: 0 insertion, 1 modification, 2 deletion. Time is stored in UTC; 3 hours are added here for Turkey. Change this for your time zone.
WITH P AS (
    SELECT CAST('2026-12-01' AS date) AS START_DATE, CAST('2026-12-31' AS date) AS END_DATE
)
SELECT DATEADD(hour, 3, c.[Date and Time]) AS CHANGED_AT, c.[User ID] AS USER_ID,
       CASE c.[Table No_] WHEN 15 THEN 'G/L Account' WHEN 18 THEN 'Customer' WHEN 23 THEN 'Vendor'
                          WHEN 27 THEN 'Item' ELSE 'Bank Account' END AS RECORD_TYPE,
       c.[Primary Key Field 1 Value] AS RECORD_NO, c.[Field No_] AS FIELD_NO,
       CASE c.[Type of Change] WHEN 0 THEN 'Insertion' WHEN 1 THEN 'Modification' ELSE 'Deletion' END AS CHANGE_TYPE,
       c.[Old Value] AS OLD_VALUE, c.[New Value] AS NEW_VALUE
FROM dbo.[CRONUS$Change Log Entry$437dbf0e-84ff-417a-965d-ed2bb9650972] c
CROSS JOIN P
WHERE c.[Table No_] IN (15, 18, 23, 27, 270)
  AND DATEADD(hour, 3, c.[Date and Time]) >= P.START_DATE
  AND DATEADD(hour, 3, c.[Date and Time]) < DATEADD(day, 1, P.END_DATE)
ORDER BY c.[Date and Time] DESC, c.[Entry No_] DESC;
