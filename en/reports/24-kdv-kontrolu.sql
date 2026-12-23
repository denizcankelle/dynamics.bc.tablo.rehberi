-- VAT check: recorded VAT against the VAT calculated from base and rate
-- Lists only rows whose difference is above TOLERANCE. An empty result means no differences.
-- Compares VAT entries with the rate in VAT Posting Setup (normal VAT only, calculation type 0). If the rate was changed later, older entries also appear.
WITH P AS (
    SELECT CAST('2026-01-01' AS date) AS PERIOD_START, CAST('2026-12-31' AS date) AS PERIOD_END, 0.05 AS TOLERANCE
), TAX_LINES AS (
    SELECT v.[Document No_] AS DOC_NO, v.[Posting Date] AS DOC_DATE, v.[Bill-to_Pay-to No_] AS PARTNER, a.[VAT _] AS RATE, v.[Base] AS TAX_BASE_AMT, v.[Amount] AS VAT_AMT
    FROM dbo.[CRONUS$VAT Entry$437dbf0e-84ff-417a-965d-ed2bb9650972] v
    JOIN P ON v.[Posting Date] BETWEEN P.PERIOD_START AND P.PERIOD_END
    JOIN dbo.[CRONUS$VAT Posting Setup$437dbf0e-84ff-417a-965d-ed2bb9650972] a ON a.[VAT Bus_ Posting Group] = v.[VAT Bus_ Posting Group] AND a.[VAT Prod_ Posting Group] = v.[VAT Prod_ Posting Group]
    WHERE v.[Type] IN (1, 2) AND v.[VAT Calculation Type] = 0
)
SELECT v.DOC_NO AS DOCUMENT_NO, v.DOC_DATE AS DOCUMENT_DATE, v.PARTNER AS PARTNER_CODE,
       v.RATE AS VAT_RATE, v.TAX_BASE_AMT AS TAX_BASE, v.VAT_AMT AS RECORDED_VAT,
       ROUND(v.TAX_BASE_AMT * v.RATE / 100, 2) AS CALCULATED_VAT,
       ROUND(v.VAT_AMT - v.TAX_BASE_AMT * v.RATE / 100, 2) AS DIFFERENCE
FROM TAX_LINES v
CROSS JOIN P
WHERE ABS(v.VAT_AMT - v.TAX_BASE_AMT * v.RATE / 100) > P.TOLERANCE
ORDER BY DOCUMENT_DATE, DOCUMENT_NO;
