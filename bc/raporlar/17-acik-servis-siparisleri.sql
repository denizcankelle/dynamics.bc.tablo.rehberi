-- Açık servis siparişleri: servis ürünü bazında
-- Document Type 1 = sipariş. Status: 0 bekliyor, 1 işlemde, 2 bitti, 3 beklemede.
-- Priority: 0 düşük, 1 orta, 2 yüksek.
WITH P AS (
    SELECT CAST('2026-12-31' AS date) AS TARIH
)
SELECT h.[No_] AS SIPARIS, h.[Order Date] AS SIPARIS_TARIHI, h.[Status] AS DURUM,
       h.[Customer No_] AS MUSTERI, h.[Name] AS UNVAN,
       s.[Service Item No_] AS SERVIS_URUNU, s.[Item No_] AS STOK, s.[Serial No_] AS SERI_NO,
       s.[Description] AS ACIKLAMA, s.[Priority] AS ONCELIK,
       s.[Repair Status Code] AS ONARIM_DURUMU, s.[Warranty] AS GARANTI,
       DATEDIFF(day, h.[Order Date], P.TARIH) AS ACIK_GUN
FROM dbo.[CRONUS$Service Header$437dbf0e-84ff-417a-965d-ed2bb9650972] h
JOIN dbo.[CRONUS$Service Item Line$437dbf0e-84ff-417a-965d-ed2bb9650972] s
  ON s.[Document Type] = h.[Document Type] AND s.[Document No_] = h.[No_]
CROSS JOIN P
WHERE h.[Document Type] = 1 AND h.[Status] <> 2
ORDER BY s.[Priority] DESC, h.[Order Date], h.[No_], s.[Line No_];
