-- Customer profitability: net sales, cost, profit and margin
-- By customer; profit by item is in report 8. Returns are netted automatically. Cost may be incomplete if the cost adjustment has not been run.
WITH P AS (
    SELECT CAST('2026-01-01' AS date) AS PERIOD_START, CAST('2026-12-31' AS date) AS PERIOD_END
), PROFITABILITY AS (
    SELECT v.[Source No_] AS CUSTOMER, -SUM(v.[Invoiced Quantity]) AS QTY,
           SUM(v.[Sales Amount (Actual)]) AS SALES, -SUM(v.[Cost Amount (Actual)]) AS COST
    FROM dbo.[CRONUS$Value Entry$437dbf0e-84ff-417a-965d-ed2bb9650972] v
    JOIN P ON v.[Posting Date] BETWEEN P.PERIOD_START AND P.PERIOD_END
    WHERE v.[Item Ledger Entry Type] = 1 AND v.[Source Type] = 1
    GROUP BY v.[Source No_]
)
SELECT k.CUSTOMER AS CUSTOMER_CODE, c.[Name] AS CUSTOMER_NAME,
       k.QTY AS NET_QUANTITY, k.SALES AS NET_SALES, k.COST AS COST,
       k.SALES - k.COST AS PROFIT,
       ROUND(100.0 * (k.SALES - k.COST) / NULLIF(k.SALES, 0), 1) AS MARGIN_PCT
FROM PROFITABILITY k
LEFT JOIN dbo.[CRONUS$Customer$437dbf0e-84ff-417a-965d-ed2bb9650972] c ON c.[No_] = k.CUSTOMER
ORDER BY PROFIT DESC, CUSTOMER_CODE;
