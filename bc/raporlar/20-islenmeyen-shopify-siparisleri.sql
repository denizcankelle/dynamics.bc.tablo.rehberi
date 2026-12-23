-- Satış belgesine dönüşmemiş Shopify siparişleri
-- Shopify Connector eklentisi gerekir. Deneme ve iptal edilmiş siparişler dışarıda bırakılır.
SELECT s.[Shop Code] AS MAGAZA, s.[Shopify Order No_] AS SHOPIFY_NO, s.[Document Date] AS TARIH,
       s.[Sell-to Customer Name] AS UNVAN, s.[Currency Code] AS DOVIZ, s.[Total Amount] AS TUTAR,
       s.[Fully Paid] AS ODENDI, s.[Has Error] AS HATALI, s.[Error Message] AS HATA
FROM dbo.[CRONUS$Shpfy Order Header$ec255f57-31d0-4ca2-b751-f2fa7c745abb] s
WHERE s.[Processed] = 0 AND s.[Sales Order No_] = '' AND s.[Sales Invoice No_] = ''
  AND s.[Test] = 0 AND s.[Cancelled At] = '1753-01-01'
ORDER BY s.[Document Date], s.[Shopify Order Id];
