-- Shopify orders not yet turned into a sales document
-- Requires the Shopify Connector extension. Test orders and cancelled orders are left out.
SELECT s.[Shop Code] AS SHOP, s.[Shopify Order No_] AS SHOPIFY_NO, s.[Document Date] AS AS_OF,
       s.[Sell-to Customer Name] AS NAME, s.[Currency Code] AS CURRENCY, s.[Total Amount] AS AMOUNT,
       s.[Fully Paid] AS PAID, s.[Has Error] AS HAS_ERROR, s.[Error Message] AS ERROR_TEXT
FROM dbo.[CRONUS$Shpfy Order Header$ec255f57-31d0-4ca2-b751-f2fa7c745abb] s
WHERE s.[Processed] = 0 AND s.[Sales Order No_] = '' AND s.[Sales Invoice No_] = ''
  AND s.[Test] = 0 AND s.[Cancelled At] = '1753-01-01'
ORDER BY s.[Document Date], s.[Shopify Order Id];
