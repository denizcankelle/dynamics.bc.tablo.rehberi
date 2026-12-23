-- Subscriptions to bill: customer lines whose next billing date has come
-- Requires the Subscription Billing extension. Partner 0 = customer, 1 = vendor.
-- Amount is for the line's Billing Base Period; if the billing rhythm is different, the invoice amount changes.
WITH P AS (
    SELECT CAST('2026-12-31' AS date) AS AS_OF
)
SELECT l.[Subscription Contract No_] AS CONTRACT_NO, c.[Sell-to Customer No_] AS CUSTOMER_NO,
       c.[Sell-to Customer Name] AS NAME, l.[Subscription Header No_] AS SUBSCRIPTION_NO,
       l.[Description] AS DESCRIPTION, l.[Next Billing Date] AS BILLING_DATE,
       l.[Amount (LCY)] AS PERIOD_AMOUNT,
       DATEDIFF(day, l.[Next Billing Date], P.AS_OF) AS DAYS_OVERDUE
FROM dbo.[CRONUS$Subscription Line$3099ffc7-4cf7-4df6-9b96-7e4bc2bb587c] l
JOIN dbo.[CRONUS$Customer Subscription Contract$3099ffc7-4cf7-4df6-9b96-7e4bc2bb587c] c
  ON c.[No_] = l.[Subscription Contract No_]
CROSS JOIN P
WHERE l.[Partner] = 0 AND l.[Closed] = 0
  AND l.[Next Billing Date] > '1753-01-01' AND l.[Next Billing Date] <= P.AS_OF
  AND (l.[Subscription Line End Date] = '1753-01-01' OR l.[Next Billing Date] <= l.[Subscription Line End Date])
ORDER BY l.[Next Billing Date], l.[Subscription Contract No_], l.[Entry No_];
