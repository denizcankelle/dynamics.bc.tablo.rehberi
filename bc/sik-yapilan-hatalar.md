# Sık Yapılan Hatalar

[← Ana sayfa](../README.md)

## 1. Alan adını programdaki haliyle yazmak

SQL'de `No.` değil `No_`, `G/L Account No.` değil `G_L Account No_`, `VAT %` değil `VAT _` vardır. Boşluk ve parantez kalır, köşeli ayraç şarttır. Kural: [özel karakterler](tablolar.md#özel-karakterler).

## 2. FlowField'ı SQL'de aramak

`Customer` tablosunda bakiye, `Item` tablosunda eldeki stok, `Sales Invoice Header` tablosunda fatura toplamı sütunu yoktur. Bunlar FlowField'dır, ekranda hesaplanır. Rehberdeki alan açıklaması hangi tablodan hesaplandığını yazar.

```sql
-- Eldeki stok
SELECT [Item No_], SUM([Quantity]) AS ELDEKI
FROM dbo.[CRONUS$Item Ledger Entry$437dbf0e-84ff-417a-965d-ed2bb9650972]
GROUP BY [Item No_];
```

## 3. Cari hareketin tutarını `Cust. Ledger Entry` içinde aramak

`Amount`, `Amount (LCY)` ve `Remaining Amt. (LCY)` de FlowField'dır. Tutarlar ayrıntı tablosundadır:

```sql
SELECT [Cust_ Ledger Entry No_],
       SUM(CASE WHEN [Ledger Entry Amount] = 1 THEN [Amount (LCY)] ELSE 0 END) AS TUTAR,
       SUM([Amount (LCY)]) AS KALAN
FROM dbo.[CRONUS$Detailed Cust_ Ledg_ Entry$437dbf0e-84ff-417a-965d-ed2bb9650972]
GROUP BY [Cust_ Ledger Entry No_];
```

`Sales (LCY)` ve `Profit (LCY)` ise gerçek sütundur.

## 4. Açık belge ile kaydedilmiş belgeyi karıştırmak

`Sales Header` içindeki `Document Type = 2` kayıtları henüz kaydedilmemiş taslak faturalardır. Gerçek faturalar `Sales Invoice Header` tablosundadır. Tamamen faturalanan sipariş `Sales Header` tablosundan silinir; geçmiş siparişler için arşiv tablolarına veya kaydedilmiş belgelerin `Order No.` alanına bakın.

## 5. Satışı yalnızca faturalardan toplamak

İadeler `Sales Cr.Memo Header` ve `Sales Cr.Memo Line` tablolarındadır, düşülmezse satış fazla çıkar. Cari hareketin `Sales (LCY)` alanı ve `Value Entry` ters işareti kendisi taşır.

## 6. Belge para birimiyle toplamak

`Sales Invoice Line` tutarları belge para birimindedir. Yerel tutar için başlıktaki `Currency Factor` alanına bölün. `0` değeri belgenin zaten yerel para biriminde olduğunu gösterir.

```sql
SELECT h.[No_],
       SUM(l.[Amount]) / CASE WHEN h.[Currency Factor] = 0 THEN 1 ELSE h.[Currency Factor] END AS NET_YEREL
FROM dbo.[CRONUS$Sales Invoice Header$437dbf0e-84ff-417a-965d-ed2bb9650972] h
JOIN dbo.[CRONUS$Sales Invoice Line$437dbf0e-84ff-417a-965d-ed2bb9650972] l ON l.[Document No_] = h.[No_]
GROUP BY h.[No_], h.[Currency Factor];
```

`(LCY)` ile biten alanlar zaten yerel para birimindedir. `Currency Code` boşsa belge yerel paradadır; veritabanında `TRY` yazmaz.

## 7. İşareti yanlış okumak

| Tablo | Artı | Eksi |
|---|---|---|
| `G/L Entry` | Borç | Alacak |
| `Detailed Cust. Ledg. Entry` | Fatura | Tahsilat, alacak dekontu |
| `Detailed Vendor Ledg. Entry` | Ödeme, alacak dekontu | Fatura |
| `Item Ledger Entry` miktarı | Giriş | Çıkış |
| `Value Entry` maliyeti | Giriş | Çıkış |
| `VAT Entry` | Alış | Satış |

## 8. Miktarı yanlış birimde toplamak

`Sales Line` içindeki `Quantity` satırın kendi ölçü birimindedir (koli, palet). Farklı birimleri toplamak için `Quantity (Base)` kullanın. `Item Ledger Entry` miktarı her zaman temel birimdedir.

## 9. Stok değerini `Unit Cost` ile hesaplamak

Karttaki `Unit Cost` güncel birim maliyettir. Doğru stok değeri `Value Entry` toplamıdır: `Cost Amount (Actual)` artı `Cost Amount (Expected)`. Maliyet düzeltme işi çalışmadıysa bu değer de güncel olmayabilir.

## 10. Boş tarihi NULL sanmak

Boş tarih `1753-01-01` olarak durur. Metin de NULL değil `''` olur.

```sql
SELECT [Entry No_] FROM dbo.[CRONUS$Cust_ Ledger Entry$437dbf0e-84ff-417a-965d-ed2bb9650972]
WHERE [Closed at Date] > '1753-01-01' AND [On Hold] = '';
```

## 11. Kapanış kayıtlarını atlamak veya iki kez saymak

Gelir tablosu kapanış kayıtları yılın son gününün 23:59:59 saatinde durur. `<= '2026-12-31'` koşulu bunları almaz, `< '2027-01-01'` alır. Kâr/zarar raporunda almayın, bilançoda alın.

## 12. Toplam hesaplarında hareket aramak

`Account Type` alanı 1-4 olan hesaplar başlık ve toplamdır, hareketleri yoktur. Toplanan aralık `Totaling` alanındadır (`1000..1999|2500` gibi).

## 13. DateTime alanlarını yerel saat sanmak

DateTime tipindeki alanlar ve sistem sütunları UTC'dir. Türkiye saati için 3 saat ekleyin. `Posting Date` gibi Date alanlarında saat dilimi yoktur.

## 14. Eklenti alanlarını ana tabloda aramak

15-28. sürümlerde eklentilerin alanları ayrı tablodadır; 23. sürümden sonra adı `$ext` ile biter. 29. sürümde ana tabloya geri döndü. Ayrıntı: [SQL'deki tablo ve alan adları](tablolar.md#sqldeki-tablo-ve-alan-adları).

## 15. Eklenti tablosunu Base Application numarasıyla aramak

Shopify, abonelik, kalite, e-belge ve sürdürülebilirlik tablolarının SQL adında kendi uygulama numaraları vardır; numaralar [bu listededir](tablolar.md#sqldeki-tablo-ve-alan-adları). Eklenti kurulu değilse tablo da yoktur.

```sql
SELECT [No_], [Source Item No_], [Result Code]
FROM dbo.[CRONUS$Qlty_ Inspection Header$bc7b3891-f61b-4883-bbb3-384cdef88bec]
WHERE [Status] = 1;
```

## 16. Arşiv ve işlenmiş kayıtları iki kez saymak

- `Sales Header Archive` ve `Purchase Header Archive` aynı belgenin birden çok sürümünü tutar. Tek sürüm için en büyük `Version No.` değerini alın.
- Şirketler arası işlemler tamamlanınca gelen ve giden kutusundan `Handled IC …` tablolarına taşınır. Geçmişi orada arayın.
- `Workflow Step Instance Archive` ve `Posted Approval Entry` bitmiş onayları tutar. Bekleyen onay `Approval Entry` tablosundadır.
- Kalite muayenesi yinelenince yeni satır açılır. Son durum için `Most Recent Re-inspection = 1` koşulunu ekleyin.

## 17. Kullanıcı ve şirket tablosunu şirket adıyla aramak

`User`, `Company`, `Access Control` ve `Record Link` platform tablolarıdır; SQL'de adları sade yazılır. Kaydı oluşturan kişinin adı için `$systemCreatedBy` sütununu `User Security ID` ile bağlayın.

```sql
SELECT c.[No_], c.[Name], u.[User Name] AS OLUSTURAN
FROM dbo.[CRONUS$Customer$437dbf0e-84ff-417a-965d-ed2bb9650972] c
LEFT JOIN dbo.[User] u ON u.[User Security ID] = c.[$systemCreatedBy];
```

`AllObjWithCaption`, `Field` ve `Table Metadata` ise sanaldır, SQL'de yoktur.

## 18. Belgeyi tek alanla bağlamak

`Sales Header` ve `Purchase Header` anahtarı `Document Type` ile `No.` alanlarıdır, `Production Order` anahtarı `Status` ile `No.` alanlarıdır. Yalnızca numarayla bağlarsanız teklif ile sipariş karışabilir.

## 19. Tablolara doğrudan yazmak

`INSERT`, `UPDATE` ve `DELETE` ile veri değiştirmeyin. Bir kayıt işlemi çok sayıda tabloyu birlikte günceller, FlowField toplamları ve numara serileri bozulur. Kayıt için API, OData, XMLport veya yapılandırma paketi kullanın. Tablolara kendi indeksinizi veya alanınızı eklemek de sürüm güncellemesini bozabilir.

## 20. Canlı sistemi kilitlemek

Uzun raporlar kullanıcıları bekletebilir. Raporu gece çalıştırın, yedek veya salt okunur kopya kullanın. `Item Ledger Entry`, `Value Entry` ve `G/L Entry` tablolarını tarih süzgeciyle okuyun.
