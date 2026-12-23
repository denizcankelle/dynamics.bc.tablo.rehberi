# Planlama ve Rezervasyon Modülü

[← Ana sayfa](../README.md) · 18 tablo

| Tablo | Açıklama | Alan |
|---|---|---|
| [`Requisition Line`](#requisition-line) | Talep ve planlama çalışma sayfası satırları | 123 |
| [`Requisition Wksh. Name`](#requisition-wksh-name) | Talep ve planlama çalışma sayfası adları | 6 |
| [`Req. Wksh. Template`](#req-wksh-template) | Talep ve planlama çalışma sayfası şablonları | 7 |
| [`Planning Component`](#planning-component) | Planlama satırının bileşenleri | 59 |
| [`Planning Routing Line`](#planning-routing-line) | Planlama satırının operasyonları | 53 |
| [`Planning Assignment`](#planning-assignment) | Yeniden planlanacak stoklar | 7 |
| [`Planning Error Log`](#planning-error-log) | Planlama çalıştırmasının hataları | 7 |
| [`Untracked Planning Element`](#untracked-planning-element) | Planlama satırının izlenmeyen kaynakları | 15 |
| [`Action Message Entry`](#action-message-entry) | Sipariş izlemedeki eylem mesajları | 17 |
| [`Reservation Entry`](#reservation-entry) | Rezervasyonlar, izleme kayıtları ve belge satırlarındaki seri/lot bilgisi | 45 |
| [`Production Forecast Name`](#production-forecast-name) | Talep tahmini başlıkları | 11 |
| [`Production Forecast Entry`](#production-forecast-entry) | Talep tahmini kayıtları | 12 |
| [`Order Promising Setup`](#order-promising-setup) | Teslim sözü kurulumu (tek satır) | 5 |
| [`Manufacturing User Template`](#manufacturing-user-template) | Sipariş planlamada kullanıcının emir oluşturma ayarları | 12 |
| [`Reservation Wksh. Batch`](#reservation-wksh-batch) | Rezervasyon çalışma sayfası grupları | 9 |
| [`Reservation Wksh. Line`](#reservation-wksh-line) | Rezervasyon çalışma sayfası satırları | 36 |
| [`Reservation Worksheet Log`](#reservation-worksheet-log) | Rezervasyon sayfasında yapılan rezervasyonların günlüğü | 4 |
| [`Allocation Policy`](#allocation-policy) | Kısıtlı stoku taleplere dağıtma kuralları | 3 |

## Requisition Line

Talep ve planlama çalışma sayfası satırları

> Tablo numarası 246. SQL adı: Business Central'da `[ŞİRKET ADI$Requisition Line$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$Requisition Line]`.

> Resmî eklentilerin eklediği alanlar listenin sonundadır; yalnızca eklenti kuruluysa bulunur. SQL'de sütun adının sonuna eklenti numarası gelir: Subcontracting `$1f32a50d-0057-4b95-b5df-cc04d7e89470`.

**Birincil anahtar:** `Worksheet Template Name`, `Journal Batch Name`, `Line No.`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Worksheet Template Name` | Code | 10 | Çalışma sayfası şablonu adı | 1 |
| `Journal Batch Name` | Code | 10 | Günlük grubu adı | 2 |
| `Line No.` | Integer |  | Satır numarası | 3 |
| `Type` | Enum |  | Tür (0 boş, 1 Ana hesap, 2 Stok) | 4 |
| `No.` | Code | 20 | Numara | 5 |
| `Description` | Text | 100 | Açıklama | 6 |
| `Description 2` | Text | 50 | Açıklamanın devamı | 7 |
| `Quantity` | Decimal |  | Miktar | 8 |
| `Vendor No.` | Code | 20 | Satıcı numarası | 9 |
| `Direct Unit Cost` | Decimal |  | Doğrudan birim maliyet (alış fiyatı) | 10 |
| `Due Date` | Date |  | Vade tarihi | 12 |
| `Requester ID` | Code | 50 | Talep eden | 13 |
| `Confirmed` | Boolean |  | Onaylandı | 14 |
| `Shortcut Dimension 1 Code` | Code | 20 | 1. kısayol boyutu değeri kodu | 15 |
| `Shortcut Dimension 2 Code` | Code | 20 | 2. kısayol boyutu değeri kodu | 16 |
| `Location Code` | Code | 10 | Lokasyon (depo) kodu | 17 |
| `Recurring Method` | Option |  | Yineleme yöntemi (0 boş, 1 Sabit, 2 Değişken) | 18 |
| `Expiration Date` | Date |  | Bitiş veya son kullanma tarihi | 19 |
| `Recurring Frequency` | DateFormula |  | Yineleme sıklığı | 20 |
| `Order Date` | Date |  | Sipariş tarihi | 21 |
| `Vendor Item No.` | Text | 50 | Satıcının ürün numarası | 22 |
| `Sales Order No.` | Code | 20 | Satış siparişi numarası | 23 |
| `Sales Order Line No.` | Integer |  | Satış siparişi satır numarası | 24 |
| `Sell-to Customer No.` | Code | 20 | Siparişi veren müşteri numarası | 25 |
| `Ship-to Code` | Code | 10 | Sevk adresi kodu | 26 |
| `Order Address Code` | Code | 10 | Sipariş adresi kodu | 28 |
| `Currency Code` | Code | 10 | Para birimi kodu (boş: yerel para birimi) | 29 |
| `Currency Factor` | Decimal |  | Kur çarpanı (döviz tutarı / yerel tutar) | 30 |
| `Reserved Quantity` | Decimal |  | Rezerve miktar; FlowField, SQL'de yok, kaynağı Reservation Entry | 31 |
| `Purchaser Code` | Code | 20 | Satınalma temsilcisi kodu | 43 |
| `Drop Shipment` | Boolean |  | Doğrudan sevkiyat (satıcıdan müşteriye) | 73 |
| `Dimension Set ID` | Integer |  | Boyut kümesi numarası | 480 |
| `Variant Code` | Code | 10 | Varyant kodu | 5402 |
| `Bin Code` | Code | 20 | Raf (bin) kodu | 5403 |
| `Qty. per Unit of Measure` | Decimal |  | Ölçü birimindeki temel miktar | 5404 |
| `Qty. Rounding Precision` | Decimal |  | Miktar yuvarlama hassasiyeti | 5405 |
| `Qty. Rounding Precision (Base)` | Decimal |  | Miktar yuvarlama hassasiyeti (temel birimde) | 5406 |
| `Unit of Measure Code` | Code | 10 | Ölçü birimi kodu | 5407 |
| `Quantity (Base)` | Decimal |  | Miktar (temel birimde) | 5408 |
| `Reserved Qty. (Base)` | Decimal |  | Rezerve miktar (temel birimde); FlowField, SQL'de yok, kaynağı Reservation Entry | 5431 |
| `Demand Type` | Integer |  | İhtiyacın kaynak türü | 5520 |
| `Demand Subtype` | Option |  | İhtiyacın alt türü | 5521 |
| `Demand Order No.` | Code | 20 | İhtiyacın sipariş numarası | 5522 |
| `Demand Line No.` | Integer |  | İhtiyacın satır numarası | 5525 |
| `Demand Ref. No.` | Integer |  | İhtiyacın referans numarası | 5526 |
| `Status` | Option |  | Durum | 5527 |
| `Demand Date` | Date |  | İhtiyaç tarihi | 5530 |
| `Demand Quantity` | Decimal |  | İhtiyaç miktarı | 5532 |
| `Demand Quantity (Base)` | Decimal |  | İhtiyaç miktarı (temel birimde) | 5533 |
| `Needed Quantity` | Decimal |  | Gereken miktar | 5538 |
| `Needed Quantity (Base)` | Decimal |  | Gereken miktar (temel birimde) | 5539 |
| `Reserve` | Boolean |  | Rezerve et | 5540 |
| `Qty. per UOM (Demand)` | Decimal |  | İhtiyaç ölçü birimindeki temel miktar | 5541 |
| `Unit Of Measure Code (Demand)` | Code | 10 | İhtiyacın ölçü birimi kodu | 5542 |
| `Supply From` | Code | 20 | Tedarik edileceği yer | 5552 |
| `Original Item No.` | Code | 20 | İlk stok numarası | 5553 |
| `Original Variant Code` | Code | 10 | İlk varyant kodu | 5554 |
| `Level` | Integer |  | Düzey | 5560 |
| `Demand Qty. Available` | Decimal |  | İhtiyaç için kullanılabilir miktar | 5563 |
| `User ID` | Code | 50 | Kullanıcı | 5590 |
| `Item Category Code` | Code | 20 | Stok kategorisi kodu | 5701 |
| `Nonstock` | Boolean |  | Katalog ürünü | 5702 |
| `Purchasing Code` | Code | 10 | Satınalma kodu | 5703 |
| `Transfer-from Code` | Code | 10 | Çıkış lokasyonu kodu | 5706 |
| `Transfer Shipment Date` | Date |  | Transfer sevk tarihi | 5707 |
| `Price Calculation Method` | Enum |  | Fiyat hesaplama yöntemi (0 boş, 1 En düşük fiyat) | 7000 |
| `Line Discount %` | Decimal |  | Satır iskontosu (%) | 7002 |
| `Blanket Purch. Order Exists` | Boolean |  | Çerçeve satınalma siparişi var; FlowField, SQL'de yok, kaynağı Purchase Line | 7100 |
| `Custom Sorting Order` | Code | 50 | Özel sıralama | 7110 |
| `MPS Order` | Boolean |  | Ana üretim planı siparişi | 99000755 |
| `Planning Flexibility` | Enum |  | Planlama esnekliği (0 Sınırsız, 1 Yok) | 99000756 |
| `Routing Reference No.` | Integer |  | Rota referans numarası | 99000757 |
| `Gen. Prod. Posting Group` | Code | 20 | Genel ürün muhasebe grubu | 99000882 |
| `Gen. Business Posting Group` | Code | 20 | Genel iş muhasebe grubu | 99000883 |
| `Low-Level Code` | Integer |  | Ürün ağacı en alt düzeyi | 99000884 |
| `Original Quantity` | Decimal |  | İlk miktar | 99000888 |
| `Finished Quantity` | Decimal |  | Üretilen miktar | 99000889 |
| `Remaining Quantity` | Decimal |  | Kalan miktar | 99000890 |
| `Original Due Date` | Date |  | İlk vade tarihi | 99000891 |
| `Starting Date` | Date |  | Başlangıç tarihi | 99000894 |
| `Starting Time` | Time |  | Başlangıç saati | 99000895 |
| `Ending Date` | Date |  | Bitiş tarihi | 99000896 |
| `Ending Time` | Time |  | Bitiş saati | 99000897 |
| `Indirect Cost %` | Decimal |  | Dolaylı maliyet (%) | 99000899 |
| `Overhead Rate` | Decimal |  | Genel gider oranı | 99000900 |
| `Unit Cost` | Decimal |  | Birim maliyet | 99000901 |
| `Cost Amount` | Decimal |  | Maliyet tutarı | 99000902 |
| `Replenishment System` | Enum |  | Tedarik sistemi (0 Alış, 1 Üretim emri, 2 Transfer, 3 Montaj, 4 boş) | 99000903 |
| `Ref. Order No.` | Code | 20 | Referans sipariş numarası | 99000904 |
| `Ref. Order Type` | Enum |  | Referans sipariş türü (0 boş, 1 Alış, 2 Üretim emri, 3 Transfer, 4 Montaj) | 99000905 |
| `Ref. Order Status` | Enum |  | Referans sipariş durumu (0 Benzetim, 1 Planlandı, 2 Kesin planlandı, 3 Serbest bırakıldı, 4 Bitti) | 99000906 |
| `Ref. Line No.` | Integer |  | Referans satır numarası | 99000907 |
| `No. Series` | Code | 20 | Numara serisi | 99000908 |
| `Expected Component Cost Amt.` | Decimal |  | Beklenen bileşen maliyeti; FlowField, SQL'de yok, kaynağı Planning Component | 99000910 |
| `Finished Qty. (Base)` | Decimal |  | Üretilen miktar (temel birimde) | 99000911 |
| `Remaining Qty. (Base)` | Decimal |  | Kalan miktar (temel birimde) | 99000912 |
| `Related to Planning Line` | Integer |  | Bağlı planlama satırı | 99000913 |
| `Planning Level` | Integer |  | Planlama düzeyi | 99000914 |
| `Planning Line Origin` | Enum |  | Planlama satırının kaynağı (0 boş, 1 Eylem mesajı, 2 Planlama, 3 Sipariş planlama) | 99000915 |
| `Action Message` | Enum |  | Eylem mesajı (0 boş, 1 Yeni, 2 Miktarı değiştir, 3 Yeniden zamanla, 4 Yeniden zamanla ve miktarı değiştir, 5 İptal) | 99000916 |
| `Accept Action Message` | Boolean |  | Eylem mesajını kabul et | 99000917 |
| `Net Quantity (Base)` | Decimal |  | Net miktar (temel birimde) | 99000918 |
| `Starting Date-Time` | DateTime |  | Başlangıç zamanı | 99000919 |
| `Ending Date-Time` | DateTime |  | Bitiş zamanı | 99000920 |
| `Order Promising ID` | Code | 20 | Teslim sözü çalışmasının numarası | 99000921 |
| `Order Promising Line No.` | Integer |  | Teslim sözü satır numarası | 99000922 |
| `Order Promising Line ID` | Integer |  | Teslim sözü satır tanımlayıcısı | 99000923 |
| `Prod. Order No.` | Code | 20 | Üretim emri numarası | 5401 |
| `Routing No.` | Code | 20 | Rota numarası | 99000750 |
| `Operation No.` | Code | 10 | Operasyon numarası | 99000751 |
| `Work Center No.` | Code | 20 | İş merkezi numarası | 99000752 |
| `Prod. Order Line No.` | Integer |  | Üretim emri satır numarası | 99000754 |
| `Production BOM Version Code` | Code | 20 | Üretim ürün ağacı sürüm kodu | 99000885 |
| `Routing Version Code` | Code | 20 | Rota sürüm kodu | 99000886 |
| `Routing Type` | Option |  | Rota türü (0 Seri, 1 Paralel) | 99000887 |
| `Scrap %` | Decimal |  | Fire (%) | 99000892 |
| `Production BOM No.` | Code | 20 | Üretim ürün ağacı numarası | 99000898 |
| `Expected Operation Cost Amt.` | Decimal |  | Beklenen operasyon maliyeti; FlowField, SQL'de yok, kaynağı Planning Routing Line | 99000909 |
| `Subc. Standard Task Code` | Code | 10 | Standart görev kodu (fason); Subcontracting eklentisi | 20516 |
| `Base UM Qty/PL UM Qty` | Decimal |  | Temel birim miktarının fiyat listesi birimine oranı; Subcontracting eklentisi | 20517 |
| `PL UM Qty/Base UM Qty` | Decimal |  | Fiyat listesi birimi miktarının temel birime oranı; Subcontracting eklentisi | 20518 |
| `Subc. UoM for Pricelist` | Code | 10 | Fasoncu fiyatının ölçü birimi; Subcontracting eklentisi | 20519 |
| `Subc. Pricelist Cost` | Decimal |  | Fasoncu fiyat listesindeki maliyet; Subcontracting eklentisi | 20520 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `Worksheet Template Name` | [`Req. Wksh. Template`](#req-wksh-template) | Name ile eşleşir |
| `Journal Batch Name` | [`Requisition Wksh. Name`](#requisition-wksh-name) | Name ile eşleşir; Worksheet Template Name = Worksheet Template Name |
| `No.` | [`G/L Account`](01-finans.md#gl-account) | No. ile eşleşir; Type = G/L Account iken |
| `No.` | [`Item`](08-stok.md#item) | No. ile eşleşir; Type = Item iken |
| `Vendor No.` | [`Vendor`](03-satici.md#vendor) | No. ile eşleşir |
| `Requester ID` | [`User`](30-platform.md#user) | User Name ile eşleşir |
| `Shortcut Dimension 1 Code` | [`Dimension Value`](01-finans.md#dimension-value) | Code ile eşleşir; Global Dimension No. = 1 |
| `Shortcut Dimension 2 Code` | [`Dimension Value`](01-finans.md#dimension-value) | Code ile eşleşir; Global Dimension No. = 2 |
| `Location Code` | [`Location`](08-stok.md#location) | Code ile eşleşir |
| `Sales Order No.` | [`Sales Header`](05-satis.md#sales-header) | No. ile eşleşir |
| `Sell-to Customer No.` | [`Customer`](02-musteri.md#customer) | No. ile eşleşir |
| `Ship-to Code` | [`Ship-to Address`](02-musteri.md#ship-to-address) | Code ile eşleşir; Customer No. = Sell-to Customer No. |
| `Order Address Code` | [`Order Address`](03-satici.md#order-address) | Code ile eşleşir; Vendor No. = Vendor No. |
| `Currency Code` | [`Currency`](01-finans.md#currency) | Code ile eşleşir |
| `Purchaser Code` | [`Salesperson/Purchaser`](16-crm.md#salespersonpurchaser) | Code ile eşleşir |
| `Dimension Set ID` | [`Dimension Set Entry`](01-finans.md#dimension-set-entry) | Dimension Set ID ile eşleşir |
| `Variant Code` | [`Item Variant`](08-stok.md#item-variant) | Code ile eşleşir; Item No. = No.; Type = Item iken |
| `Bin Code` | [`Bin`](09-depo.md#bin) | Code ile eşleşir; Location Code = Location Code; Item Filter = No.; Variant Filter = Variant Code |
| `Unit of Measure Code` | [`Item Unit of Measure`](08-stok.md#item-unit-of-measure) | Code ile eşleşir; Item No. = No.; Type = Item iken |
| `Unit of Measure Code` | [`Unit of Measure`](08-stok.md#unit-of-measure) | Code ile eşleşir |
| `Unit Of Measure Code (Demand)` | [`Item Unit of Measure`](08-stok.md#item-unit-of-measure) | Code ile eşleşir; Item No. = No.; Type = Item iken |
| `Supply From` | [`Vendor`](03-satici.md#vendor) | No. ile eşleşir; Replenishment System = Purchase iken |
| `Supply From` | [`Location`](08-stok.md#location) | Code ile eşleşir; Replenishment System = Transfer iken |
| `Original Item No.` | [`Item`](08-stok.md#item) | No. ile eşleşir |
| `Original Variant Code` | [`Item Variant`](08-stok.md#item-variant) | Code ile eşleşir; Item No. = Original Item No. |
| `User ID` | [`User`](30-platform.md#user) | User Name ile eşleşir |
| `Item Category Code` | [`Item Category`](08-stok.md#item-category) | Code ile eşleşir; Type = Item iken |
| `Purchasing Code` | [`Purchasing`](08-stok.md#purchasing) | Code ile eşleşir |
| `Transfer-from Code` | [`Location`](08-stok.md#location) | Code ile eşleşir |
| `Gen. Prod. Posting Group` | [`Gen. Product Posting Group`](01-finans.md#gen-product-posting-group) | Code ile eşleşir |
| `Gen. Business Posting Group` | [`Gen. Business Posting Group`](01-finans.md#gen-business-posting-group) | Code ile eşleşir |
| `Ref. Order No.` | [`Purchase Header`](06-satinalma.md#purchase-header) | No. ile eşleşir; Ref. Order Type = Purchase iken |
| `Ref. Order No.` | [`Transfer Header`](08-stok.md#transfer-header) | No. ile eşleşir; No. = Ref. Order No.; Ref. Order Type = Transfer iken |
| `Ref. Order No.` | [`Assembly Header`](10-uretim.md#assembly-header) | No. ile eşleşir; Ref. Order Type = Assembly iken |
| `Ref. Order No.` | [`Production Order`](10-uretim.md#production-order) | No. ile eşleşir; Status = Ref. Order Status; Ref. Order Type = Prod. Order iken |
| `No. Series` | [`No. Series`](20-genel.md#no-series) | Code ile eşleşir |
| `Prod. Order No.` | [`Production Order`](10-uretim.md#production-order) | No. ile eşleşir |
| `Routing No.` | [`Routing Header`](10-uretim.md#routing-header) | No. ile eşleşir |
| `Operation No.` | [`Prod. Order Routing Line`](10-uretim.md#prod-order-routing-line) | Operation No. ile eşleşir; Prod. Order No. = Prod. Order No.; Routing No. = Routing No. |
| `Work Center No.` | [`Work Center`](10-uretim.md#work-center) | No. ile eşleşir |
| `Prod. Order Line No.` | [`Prod. Order Line`](10-uretim.md#prod-order-line) | Line No. ile eşleşir; Prod. Order No. = Prod. Order No. |
| `Production BOM Version Code` | [`Production BOM Version`](10-uretim.md#production-bom-version) | Version Code ile eşleşir; Production BOM No. = Production BOM No. |
| `Routing Version Code` | [`Routing Version`](10-uretim.md#routing-version) | Version Code ile eşleşir; Routing No. = Routing No. |
| `Production BOM No.` | [`Production BOM Header`](10-uretim.md#production-bom-header) | No. ile eşleşir |
| `Subc. Standard Task Code` | [`Standard Task`](10-uretim.md#standard-task) | Code ile eşleşir |
| `Subc. UoM for Pricelist` | [`Unit of Measure`](08-stok.md#unit-of-measure) | Code ile eşleşir |

## Requisition Wksh. Name

Talep ve planlama çalışma sayfası adları

> Tablo numarası 245. SQL adı: Business Central'da `[ŞİRKET ADI$Requisition Wksh_ Name$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$Requisition Wksh_ Name]`.

**Birincil anahtar:** `Worksheet Template Name`, `Name`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Worksheet Template Name` | Code | 10 | Çalışma sayfası şablonu adı | 1 |
| `Name` | Code | 10 | Ad | 2 |
| `Description` | Text | 100 | Açıklama | 3 |
| `Template Type` | Enum |  | Şablon türü (0 Talep, 1 Fason (kullanılmıyor), 2 Planlama, 20500 Fason); FlowField, SQL'de yok, kaynağı Req. Wksh. Template | 21 |
| `Recurring` | Boolean |  | Yinelenen; FlowField, SQL'de yok, kaynağı Req. Wksh. Template | 22 |
| `No. of Lines` | Integer |  | Satır sayısı; FlowField, SQL'de yok, kaynağı Requisition Line | 40 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `Worksheet Template Name` | [`Req. Wksh. Template`](#req-wksh-template) | Name ile eşleşir |

## Req. Wksh. Template

Talep ve planlama çalışma sayfası şablonları

> Tablo numarası 244. SQL adı: Business Central'da `[ŞİRKET ADI$Req_ Wksh_ Template$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$Req_ Wksh_ Template]`.

**Birincil anahtar:** `Name`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Name` | Code | 10 | Ad | 1 |
| `Description` | Text | 80 | Açıklama | 2 |
| `Page ID` | Integer |  | Sayfa numarası | 6 |
| `Recurring` | Boolean |  | Yinelenen | 12 |
| `Page Caption` | Text | 250 | Sayfa adı; FlowField, SQL'de yok, kaynağı AllObjWithCaption | 16 |
| `Increment Batch Name` | Boolean |  | Grup adını artır | 30 |
| `Type` | Enum |  | Tür (0 Talep, 1 Fason (kullanılmıyor), 2 Planlama, 20500 Fason) | 99000750 |

## Planning Component

Planlama satırının bileşenleri

> Tablo numarası 99000829. SQL adı: Business Central'da `[ŞİRKET ADI$Planning Component$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$Planning Component]`.

> Resmî eklentilerin eklediği alanlar listenin sonundadır; yalnızca eklenti kuruluysa bulunur. SQL'de sütun adının sonuna eklenti numarası gelir: Subcontracting `$1f32a50d-0057-4b95-b5df-cc04d7e89470`.

**Birincil anahtar:** `Worksheet Template Name`, `Worksheet Batch Name`, `Worksheet Line No.`, `Line No.`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Worksheet Template Name` | Code | 10 | Çalışma sayfası şablonu adı | 1 |
| `Worksheet Batch Name` | Code | 10 | Çalışma sayfası grubu adı | 2 |
| `Worksheet Line No.` | Integer |  | Çalışma sayfası satır numarası | 3 |
| `Line No.` | Integer |  | Satır numarası | 5 |
| `Item No.` | Code | 20 | Stok numarası | 11 |
| `Description` | Text | 100 | Açıklama | 12 |
| `Unit of Measure Code` | Code | 10 | Ölçü birimi kodu | 13 |
| `Quantity` | Decimal |  | Miktar | 14 |
| `Position` | Code | 10 | Montajdaki konumu | 15 |
| `Position 2` | Code | 10 | İkinci konum | 16 |
| `Position 3` | Code | 10 | Üçüncü konum | 17 |
| `Lead-Time Offset` | DateFormula |  | Tedarik süresi kaydırması | 18 |
| `Variant Code` | Code | 10 | Varyant kodu | 21 |
| `Qty. Rounding Precision` | Decimal |  | Miktar yuvarlama hassasiyeti | 22 |
| `Qty. Rounding Precision (Base)` | Decimal |  | Miktar yuvarlama hassasiyeti (temel birimde) | 23 |
| `Expected Quantity` | Decimal |  | Beklenen miktar | 25 |
| `Description 2` | Text | 50 | Açıklamanın devamı | 27 |
| `Flushing Method` | Enum |  | Otomatik sarf yöntemi (0 Elle, 1 İleri, 2 Geri, 3 Toplama ve ileri, 4 Toplama ve geri, 6 Toplama ve elle) | 28 |
| `Location Code` | Code | 10 | Lokasyon (depo) kodu | 30 |
| `Shortcut Dimension 1 Code` | Code | 20 | 1. kısayol boyutu değeri kodu | 31 |
| `Shortcut Dimension 2 Code` | Code | 20 | 2. kısayol boyutu değeri kodu | 32 |
| `Bin Code` | Code | 20 | Raf (bin) kodu | 33 |
| `Supplied-by Line No.` | Integer |  | Tedarik eden satır numarası | 35 |
| `Planning Level Code` | Integer |  | Planlama düzeyi | 36 |
| `Ref. Order Status` | Enum |  | Referans sipariş durumu (0 Benzetim, 1 Planlandı, 2 Kesin planlandı, 3 Serbest bırakıldı, 4 Bitti) | 37 |
| `Ref. Order No.` | Code | 20 | Referans sipariş numarası | 38 |
| `Ref. Order Line No.` | Integer |  | Referans sipariş satır numarası | 39 |
| `Length` | Decimal |  | Uzunluk | 40 |
| `Width` | Decimal |  | Genişlik | 41 |
| `Weight` | Decimal |  | Ağırlık | 42 |
| `Depth` | Decimal |  | Derinlik | 43 |
| `Calculation Formula` | Enum |  | Miktar hesaplama formülü (0 boş, 1 Uzunluk, 2 Uzunluk x genişlik, 3 Uzunluk x genişlik x derinlik, 4 Ağırlık, 5 Sabit miktar) | 44 |
| `Quantity per` | Decimal |  | Birim başına miktar | 45 |
| `Ref. Order Type` | Enum |  | Referans sipariş türü (0 boş, 1 Alış, 2 Üretim emri, 3 Transfer, 4 Montaj) | 46 |
| `Unit Cost` | Decimal |  | Birim maliyet | 50 |
| `Cost Amount` | Decimal |  | Maliyet tutarı | 51 |
| `Due Date` | Date |  | Vade tarihi | 52 |
| `Due Time` | Time |  | Vade saati | 53 |
| `Direct Unit Cost` | Decimal |  | Doğrudan birim maliyet (alış fiyatı) | 55 |
| `Indirect Cost %` | Decimal |  | Dolaylı maliyet (%) | 56 |
| `Overhead Rate` | Decimal |  | Genel gider oranı | 57 |
| `Direct Cost Amount` | Decimal |  | Doğrudan maliyet tutarı | 58 |
| `Overhead Amount` | Decimal |  | Genel gider tutarı | 59 |
| `Qty. per Unit of Measure` | Decimal |  | Ölçü birimindeki temel miktar | 60 |
| `Quantity (Base)` | Decimal |  | Miktar (temel birimde) | 62 |
| `Reserved Qty. (Base)` | Decimal |  | Rezerve miktar (temel birimde); FlowField, SQL'de yok, kaynağı Reservation Entry | 63 |
| `Reserved Quantity` | Decimal |  | Rezerve miktar; FlowField, SQL'de yok, kaynağı Reservation Entry | 71 |
| `Expected Quantity (Base)` | Decimal |  | Beklenen miktar (temel birimde) | 73 |
| `Original Expected Qty. (Base)` | Decimal |  | İlk beklenen miktar (temel birimde) | 74 |
| `Net Quantity (Base)` | Decimal |  | Net miktar (temel birimde) | 75 |
| `Due Date-Time` | DateTime |  | Vade zamanı | 76 |
| `Dimension Set ID` | Integer |  | Boyut kümesi numarası | 480 |
| `Critical` | Boolean |  | Kritik bileşen | 99000875 |
| `Planning Line Origin` | Enum |  | Planlama satırının kaynağı (0 boş, 1 Eylem mesajı, 2 Planlama, 3 Sipariş planlama) | 99000915 |
| `Routing Link Code` | Code | 10 | Rota bağlantı kodu | 19 |
| `Scrap %` | Decimal |  | Fire (%) | 20 |
| `Component Supply Method` | Enum |  | Fasoncuya bileşen verme yöntemi; Subcontracting eklentisi | 20524 |
| `Orig. Location Code` | Code | 10 | Özgün lokasyon kodu; Subcontracting eklentisi | 20525 |
| `Orig. Bin Code` | Code | 20 | Özgün raf kodu; Subcontracting eklentisi | 20526 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `Worksheet Template Name` | [`Req. Wksh. Template`](#req-wksh-template) | Name ile eşleşir |
| `Worksheet Batch Name` | [`Requisition Wksh. Name`](#requisition-wksh-name) | Name ile eşleşir; Worksheet Template Name = Worksheet Template Name; Worksheet Template Name ≠ '' iken |
| `Worksheet Line No.` | [`Requisition Line`](#requisition-line) | Line No. ile eşleşir; Worksheet Template Name = Worksheet Template Name; Journal Batch Name = Worksheet Batch Name |
| `Item No.` | [`Item`](08-stok.md#item) | No. ile eşleşir |
| `Unit of Measure Code` | [`Item Unit of Measure`](08-stok.md#item-unit-of-measure) | Code ile eşleşir; Item No. = Item No. |
| `Variant Code` | [`Item Variant`](08-stok.md#item-variant) | Code ile eşleşir; Item No. = Item No. |
| `Location Code` | [`Location`](08-stok.md#location) | Code ile eşleşir |
| `Shortcut Dimension 1 Code` | [`Dimension Value`](01-finans.md#dimension-value) | Code ile eşleşir; Global Dimension No. = 1 |
| `Shortcut Dimension 2 Code` | [`Dimension Value`](01-finans.md#dimension-value) | Code ile eşleşir; Global Dimension No. = 2 |
| `Bin Code` | [`Bin`](09-depo.md#bin) | Code ile eşleşir; Location Code = Location Code |
| `Supplied-by Line No.` | [`Requisition Line`](#requisition-line) | Line No. ile eşleşir; Worksheet Template Name = Worksheet Template Name; Journal Batch Name = Worksheet Batch Name; Line No. = Supplied-by Line No. |
| `Dimension Set ID` | [`Dimension Set Entry`](01-finans.md#dimension-set-entry) | Dimension Set ID ile eşleşir |
| `Routing Link Code` | [`Routing Link`](10-uretim.md#routing-link) | Code ile eşleşir |
| `Orig. Location Code` | [`Location`](08-stok.md#location) | Code ile eşleşir |
| `Orig. Bin Code` | [`Bin`](09-depo.md#bin) | anahtarla eşleşir |

## Planning Routing Line

Planlama satırının operasyonları

> Tablo numarası 99000830. SQL adı: Business Central'da `[ŞİRKET ADI$Planning Routing Line$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$Planning Routing Line]`.

> Resmî eklentilerin eklediği alanlar listenin sonundadır; yalnızca eklenti kuruluysa bulunur. SQL'de sütun adının sonuna eklenti numarası gelir: Subcontracting `$1f32a50d-0057-4b95-b5df-cc04d7e89470`.

**Birincil anahtar:** `Worksheet Template Name`, `Worksheet Batch Name`, `Worksheet Line No.`, `Operation No.`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Worksheet Template Name` | Code | 10 | Çalışma sayfası şablonu adı | 1 |
| `Worksheet Batch Name` | Code | 10 | Çalışma sayfası grubu adı | 2 |
| `Worksheet Line No.` | Integer |  | Çalışma sayfası satır numarası | 3 |
| `Operation No.` | Code | 10 | Operasyon numarası | 4 |
| `Next Operation No.` | Code | 30 | Sonraki operasyon numarası | 5 |
| `Previous Operation No.` | Code | 30 | Önceki operasyon numarası | 6 |
| `Type` | Enum |  | Tür (0 İş merkezi, 1 Makine) | 7 |
| `No.` | Code | 20 | Numara | 8 |
| `Work Center No.` | Code | 20 | İş merkezi numarası | 9 |
| `Work Center Group Code` | Code | 10 | İş merkezi grubu kodu | 10 |
| `Description` | Text | 100 | Açıklama | 11 |
| `Setup Time` | Decimal |  | Hazırlık süresi | 12 |
| `Run Time` | Decimal |  | İşlem süresi | 13 |
| `Wait Time` | Decimal |  | Bekleme süresi | 14 |
| `Move Time` | Decimal |  | Taşıma süresi | 15 |
| `Fixed Scrap Quantity` | Decimal |  | Sabit fire miktarı | 16 |
| `Lot Size` | Decimal |  | Parti büyüklüğü | 17 |
| `Scrap Factor %` | Decimal |  | Fire oranı (%) | 18 |
| `Setup Time Unit of Meas. Code` | Code | 10 | Hazırlık süresi birimi | 19 |
| `Run Time Unit of Meas. Code` | Code | 10 | İşlem süresi birimi | 20 |
| `Wait Time Unit of Meas. Code` | Code | 10 | Bekleme süresi birimi | 21 |
| `Move Time Unit of Meas. Code` | Code | 10 | Taşıma süresi birimi | 22 |
| `Description 2` | Text | 50 | Açıklamanın devamı | 23 |
| `Minimum Process Time` | Decimal |  | En az işlem süresi | 27 |
| `Maximum Process Time` | Decimal |  | En çok işlem süresi | 28 |
| `Concurrent Capacities` | Decimal |  | Eşzamanlı kapasite sayısı | 30 |
| `Send-Ahead Quantity` | Decimal |  | Önden gönderme miktarı | 31 |
| `Routing Link Code` | Code | 10 | Rota bağlantı kodu | 34 |
| `Standard Task Code` | Code | 10 | Standart görev kodu | 35 |
| `Unit Cost per` | Decimal |  | Birim başına maliyet | 40 |
| `Recalculate` | Boolean |  | Yeniden hesaplanacak | 41 |
| `Sequence No.(Forward)` | Integer |  | İleri sıra numarası | 50 |
| `Sequence No.(Backward)` | Integer |  | Geri sıra numarası | 51 |
| `Fixed Scrap Qty. (Accum.)` | Decimal |  | Birikimli sabit fire miktarı | 52 |
| `Scrap Factor % (Accumulated)` | Decimal |  | Birikimli fire oranı (%) | 53 |
| `Sequence No. (Actual)` | Integer |  | Sıra numarası (gerçekleşen) | 55 |
| `Direct Unit Cost` | Decimal |  | Doğrudan birim maliyet (alış fiyatı) | 56 |
| `Indirect Cost %` | Decimal |  | Dolaylı maliyet (%) | 57 |
| `Overhead Rate` | Decimal |  | Genel gider oranı | 58 |
| `Output Quantity` | Decimal |  | Çıktı miktarı | 61 |
| `Starting Time` | Time |  | Başlangıç saati | 70 |
| `Starting Date` | Date |  | Başlangıç tarihi | 71 |
| `Ending Time` | Time |  | Bitiş saati | 72 |
| `Ending Date` | Date |  | Bitiş tarihi | 73 |
| `Unit Cost Calculation` | Enum |  | Birim maliyet hesabı (0 Süre, 1 Birim) | 76 |
| `Input Quantity` | Decimal |  | Girdi miktarı | 77 |
| `Critical Path` | Boolean |  | Kritik yol | 78 |
| `Starting Date-Time` | DateTime |  | Başlangıç zamanı | 98 |
| `Ending Date-Time` | DateTime |  | Bitiş zamanı | 99 |
| `Expected Operation Cost Amt.` | Decimal |  | Beklenen operasyon maliyeti | 99000909 |
| `Expected Capacity Ovhd. Cost` | Decimal |  | Beklenen kapasite genel gideri | 99000910 |
| `Expected Capacity Need` | Decimal |  | Beklenen kapasite ihtiyacı | 99000911 |
| `Transfer WIP Item` | Boolean |  | Yarı mamul transferi; Subcontracting eklentisi | 20560 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `Worksheet Template Name` | [`Req. Wksh. Template`](#req-wksh-template) | Name ile eşleşir |
| `Worksheet Batch Name` | [`Requisition Wksh. Name`](#requisition-wksh-name) | Name ile eşleşir; Worksheet Template Name = Worksheet Template Name; Worksheet Template Name ≠ '' iken |
| `Worksheet Line No.` | [`Requisition Line`](#requisition-line) | Line No. ile eşleşir; Worksheet Template Name = Worksheet Template Name; Journal Batch Name = Worksheet Batch Name |
| `No.` | [`Work Center`](10-uretim.md#work-center) | No. ile eşleşir; Type = Work Center iken |
| `No.` | [`Machine Center`](10-uretim.md#machine-center) | No. ile eşleşir; Type = Machine Center iken |
| `Work Center No.` | [`Work Center`](10-uretim.md#work-center) | No. ile eşleşir |
| `Work Center Group Code` | [`Work Center Group`](10-uretim.md#work-center-group) | Code ile eşleşir |
| `Setup Time Unit of Meas. Code` | [`Capacity Unit of Measure`](10-uretim.md#capacity-unit-of-measure) | Code ile eşleşir |
| `Run Time Unit of Meas. Code` | [`Capacity Unit of Measure`](10-uretim.md#capacity-unit-of-measure) | Code ile eşleşir |
| `Wait Time Unit of Meas. Code` | [`Capacity Unit of Measure`](10-uretim.md#capacity-unit-of-measure) | Code ile eşleşir |
| `Move Time Unit of Meas. Code` | [`Capacity Unit of Measure`](10-uretim.md#capacity-unit-of-measure) | Code ile eşleşir |
| `Routing Link Code` | [`Routing Link`](10-uretim.md#routing-link) | Code ile eşleşir |
| `Standard Task Code` | [`Standard Task`](10-uretim.md#standard-task) | Code ile eşleşir |

## Planning Assignment

Yeniden planlanacak stoklar

> Tablo numarası 99000850. SQL adı: Business Central'da `[ŞİRKET ADI$Planning Assignment$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$Planning Assignment]`.

**Birincil anahtar:** `Item No.`, `Variant Code`, `Location Code`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Item No.` | Code | 20 | Stok numarası | 1 |
| `Variant Code` | Code | 10 | Varyant kodu | 2 |
| `Location Code` | Code | 10 | Lokasyon (depo) kodu | 3 |
| `Latest Date` | Date |  | En geç tarih | 10 |
| `Inactive` | Boolean |  | Etkin değil | 12 |
| `Action Msg. Response Planning` | Boolean |  | Eylem mesajı planlamasına dahil | 13 |
| `Net Change Planning` | Boolean |  | Net değişim planlamasına dahil | 14 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `Item No.` | [`Item`](08-stok.md#item) | No. ile eşleşir |
| `Variant Code` | [`Item Variant`](08-stok.md#item-variant) | Code ile eşleşir; Item No. = Item No. |
| `Location Code` | [`Location`](08-stok.md#location) | Code ile eşleşir |

## Planning Error Log

Planlama çalıştırmasının hataları

> Tablo numarası 5430. SQL adı: Business Central'da `[ŞİRKET ADI$Planning Error Log$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$Planning Error Log]`.

**Birincil anahtar:** `Worksheet Template Name`, `Journal Batch Name`, `Entry No.`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Worksheet Template Name` | Code | 10 | Çalışma sayfası şablonu adı | 1 |
| `Journal Batch Name` | Code | 10 | Günlük grubu adı | 2 |
| `Entry No.` | Integer |  | Kayıt numarası | 3 |
| `Item No.` | Code | 20 | Stok numarası | 4 |
| `Error Description` | Text | 250 | Hata açıklaması | 5 |
| `Table ID` | Integer |  | Tablo numarası | 6 |
| `Table Position` | Text | 250 | Kaydın konumu | 7 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `Worksheet Template Name` | [`Req. Wksh. Template`](#req-wksh-template) | Name ile eşleşir |
| `Journal Batch Name` | [`Requisition Wksh. Name`](#requisition-wksh-name) | Name ile eşleşir; Worksheet Template Name = Worksheet Template Name |
| `Item No.` | [`Item`](08-stok.md#item) | No. ile eşleşir |

## Untracked Planning Element

Planlama satırının izlenmeyen kaynakları

> Tablo numarası 99000855. SQL adı: Business Central'da `[ŞİRKET ADI$Untracked Planning Element$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$Untracked Planning Element]`.

**Birincil anahtar:** `Worksheet Template Name`, `Worksheet Batch Name`, `Worksheet Line No.`, `Track Line No.`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Worksheet Template Name` | Code | 10 | Çalışma sayfası şablonu adı | 1 |
| `Worksheet Batch Name` | Code | 10 | Çalışma sayfası grubu adı | 2 |
| `Worksheet Line No.` | Integer |  | Çalışma sayfası satır numarası | 3 |
| `Track Line No.` | Integer |  | İzleme satır numarası | 4 |
| `Item No.` | Code | 20 | Stok numarası | 11 |
| `Variant Code` | Code | 10 | Varyant kodu | 12 |
| `Location Code` | Code | 10 | Lokasyon (depo) kodu | 13 |
| `Source Type` | Integer |  | Kaynak türü | 21 |
| `Source ID` | Code | 20 | Kaynak belge numarası | 23 |
| `Parameter Value` | Decimal |  | Parametre değeri | 70 |
| `Untracked Quantity` | Decimal |  | İzlenmeyen miktar | 71 |
| `Track Quantity From` | Decimal |  | İzlenen miktar başlangıcı | 72 |
| `Track Quantity To` | Decimal |  | İzlenen miktar bitişi | 73 |
| `Source` | Text | 200 | Kaynak | 74 |
| `Warning Level` | Option |  | Uyarı düzeyi (0 boş, 1 Acil, 2 İstisna, 3 Dikkat) | 75 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `Worksheet Template Name` | [`Req. Wksh. Template`](#req-wksh-template) | Name ile eşleşir |
| `Worksheet Batch Name` | [`Requisition Wksh. Name`](#requisition-wksh-name) | Name ile eşleşir; Worksheet Template Name = Worksheet Template Name |
| `Worksheet Line No.` | [`Requisition Line`](#requisition-line) | Line No. ile eşleşir; Worksheet Template Name = Worksheet Template Name; Journal Batch Name = Worksheet Batch Name |
| `Item No.` | [`Item`](08-stok.md#item) | No. ile eşleşir |
| `Variant Code` | [`Item Variant`](08-stok.md#item-variant) | Code ile eşleşir; Item No. = Item No.; Code = Variant Code |
| `Location Code` | [`Location`](08-stok.md#location) | Code ile eşleşir |

## Action Message Entry

Sipariş izlemedeki eylem mesajları

> Tablo numarası 99000849. SQL adı: Business Central'da `[ŞİRKET ADI$Action Message Entry$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$Action Message Entry]`.

**Birincil anahtar:** `Entry No.`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Entry No.` | Integer |  | Kayıt numarası | 1 |
| `Type` | Enum |  | Tür (0 boş, 1 Yeni, 2 Miktarı değiştir, 3 Yeniden zamanla, 4 Yeniden zamanla ve miktarı değiştir, 5 İptal) | 2 |
| `Reservation Entry` | Integer |  | Rezervasyon kaydı | 3 |
| `Quantity` | Decimal |  | Miktar | 4 |
| `New Date` | Date |  | Yeni tarih | 5 |
| `Calculation` | Option |  | Hesaplama (0 Toplam, 1 Yok) | 6 |
| `Suppressed Action Msg.` | Boolean |  | Gösterilmeyen eylem mesajı | 7 |
| `Source Type` | Integer |  | Kaynak türü | 10 |
| `Source Subtype` | Option |  | Kaynak alt türü (belge türü) | 11 |
| `Source ID` | Code | 20 | Kaynak belge numarası | 12 |
| `Source Batch Name` | Code | 10 | Kaynak grup adı | 13 |
| `Source Prod. Order Line` | Integer |  | Kaynak üretim emri satırı | 14 |
| `Source Ref. No.` | Integer |  | Kaynak satır numarası | 15 |
| `Location Code` | Code | 10 | Lokasyon (depo) kodu | 16 |
| `Bin Code` | Code | 20 | Raf (bin) kodu | 17 |
| `Variant Code` | Code | 10 | Varyant kodu | 18 |
| `Item No.` | Code | 20 | Stok numarası | 19 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `Reservation Entry` | [`Reservation Entry`](#reservation-entry) | Entry No. ile eşleşir |
| `Location Code` | [`Location`](08-stok.md#location) | Code ile eşleşir |
| `Bin Code` | [`Bin`](09-depo.md#bin) | Code ile eşleşir; Location Code = Location Code |
| `Variant Code` | [`Item Variant`](08-stok.md#item-variant) | Code ile eşleşir; Item No. = Item No. |
| `Item No.` | [`Item`](08-stok.md#item) | No. ile eşleşir |

## Reservation Entry

Rezervasyonlar, izleme kayıtları ve belge satırlarındaki seri/lot bilgisi

> Tablo numarası 337. SQL adı: Business Central'da `[ŞİRKET ADI$Reservation Entry$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$Reservation Entry]`.

> Kaydedilmemiş belgelerin seri ve lot numaraları da burada tutulur. Kaynak belge `Source Type` (tablo numarası), `Source Subtype` ve `Source ID` ile bulunur.

**Birincil anahtar:** `Entry No.`, `Positive`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Entry No.` | Integer |  | Kayıt numarası | 1 |
| `Item No.` | Code | 20 | Stok numarası | 2 |
| `Location Code` | Code | 10 | Lokasyon (depo) kodu | 3 |
| `Quantity (Base)` | Decimal |  | Miktar (temel birimde) | 4 |
| `Reservation Status` | Enum |  | Rezervasyon durumu (0 Rezervasyon, 1 İzleme, 2 Fazlalık, 3 Olası) | 5 |
| `Description` | Text | 100 | Açıklama | 7 |
| `Creation Date` | Date |  | Oluşturma tarihi | 8 |
| `Transferred from Entry No.` | Integer |  | Aktarıldığı kayıt numarası | 9 |
| `Source Type` | Integer |  | Kaynak türü | 10 |
| `Source Subtype` | Option |  | Kaynak alt türü (belge türü) | 11 |
| `Source ID` | Code | 20 | Kaynak belge numarası | 12 |
| `Source Batch Name` | Code | 10 | Kaynak grup adı | 13 |
| `Source Prod. Order Line` | Integer |  | Kaynak üretim emri satırı | 14 |
| `Source Ref. No.` | Integer |  | Kaynak satır numarası | 15 |
| `Item Ledger Entry No.` | Integer |  | Stok hareketi numarası | 16 |
| `Expected Receipt Date` | Date |  | Beklenen teslim alma tarihi | 22 |
| `Shipment Date` | Date |  | Sevk tarihi | 23 |
| `Serial No.` | Code | 50 | Seri numarası | 24 |
| `Created By` | Code | 50 | Oluşturan kullanıcı | 25 |
| `Changed By` | Code | 50 | Değiştiren kullanıcı | 27 |
| `Positive` | Boolean |  | Artı tutarlı mı | 28 |
| `Qty. per Unit of Measure` | Decimal |  | Ölçü birimindeki temel miktar | 29 |
| `Quantity` | Decimal |  | Miktar | 30 |
| `Action Message Adjustment` | Decimal |  | Eylem mesajı düzeltmesi; FlowField, SQL'de yok, kaynağı Action Message Entry | 31 |
| `Binding` | Enum |  | Bağlayıcılık türü (0 boş, 1 Siparişe sipariş) | 32 |
| `Suppressed Action Msg.` | Boolean |  | Gösterilmeyen eylem mesajı | 33 |
| `Planning Flexibility` | Enum |  | Planlama esnekliği (0 Sınırsız, 1 Yok) | 34 |
| `Appl.-to Item Entry` | Integer |  | Kapatılacak stok hareketi numarası | 38 |
| `Warranty Date` | Date |  | Garanti bitiş tarihi | 40 |
| `Expiration Date` | Date |  | Bitiş veya son kullanma tarihi | 41 |
| `Qty. to Handle (Base)` | Decimal |  | İşlenecek miktar (temel birimde) | 50 |
| `Qty. to Invoice (Base)` | Decimal |  | Faturalanacak miktar (temel birimde) | 51 |
| `Quantity Invoiced (Base)` | Decimal |  | Faturalanan miktar (temel birimde) | 53 |
| `New Serial No.` | Code | 50 | Yeni seri numarası | 80 |
| `New Lot No.` | Code | 50 | Yeni lot numarası | 81 |
| `Disallow Cancellation` | Boolean |  | İptale izin verme | 900 |
| `Lot No.` | Code | 50 | Lot numarası | 5400 |
| `Variant Code` | Code | 10 | Varyant kodu | 5401 |
| `Appl.-from Item Entry` | Integer |  | Kaynak stok hareketi numarası (iadede maliyet için) | 5811 |
| `Correction` | Boolean |  | Düzeltme kaydı (borç/alacak eksi tutarla) | 5817 |
| `New Expiration Date` | Date |  | Yeni son kullanma tarihi | 6505 |
| `Item Tracking` | Enum |  | İzleme türü (0 Yok, 1 Lot numarası, 2 Lot ve seri numarası, 3 Seri numarası, 4 Paket numarası, 5 Lot ve paket numarası, 6 Seri ve paket numarası, 7 Lot, seri ve paket numarası) | 6510 |
| `Untracked Surplus` | Boolean |  | İzlenmeyen fazlalık | 6511 |
| `Package No.` | Code | 50 | Paket numarası | 6515 |
| `New Package No.` | Code | 50 | Yeni paket numarası | 6516 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `Item No.` | [`Item`](08-stok.md#item) | No. ile eşleşir |
| `Location Code` | [`Location`](08-stok.md#location) | Code ile eşleşir |
| `Transferred from Entry No.` | [`Reservation Entry`](#reservation-entry) | anahtarla eşleşir |
| `Item Ledger Entry No.` | [`Item Ledger Entry`](08-stok.md#item-ledger-entry) | Entry No. ile eşleşir |
| `Created By` | [`User`](30-platform.md#user) | User Name ile eşleşir |
| `Changed By` | [`User`](30-platform.md#user) | User Name ile eşleşir |
| `Variant Code` | [`Item Variant`](08-stok.md#item-variant) | Code ile eşleşir; Item No. = Item No. |

## Production Forecast Name

Talep tahmini başlıkları

> Tablo numarası 99000851. SQL adı: Business Central'da `[ŞİRKET ADI$Production Forecast Name$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$Production Forecast Name]`.

**Birincil anahtar:** `Name`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Name` | Code | 10 | Ad | 1 |
| `Description` | Text | 100 | Açıklama | 2 |
| `View By` | Enum |  | Görünüm dönemi (0 Gün, 1 Hafta, 2 Ay, 3 Çeyrek, 4 Yıl, 5 Muhasebe dönemi) | 3 |
| `Forecast Type` | Enum |  | Tahmin türü (0 Satış ürünü, 1 Bileşen, 2 İkisi) | 4 |
| `Location Filter` | Blob |  | Lokasyon süzgeci | 5 |
| `Variant Filter` | Blob |  | Varyant süzgeci | 6 |
| `Item Filter` | Blob |  | Stok süzgeci | 7 |
| `Forecast By Locations` | Boolean |  | Lokasyon bazında tahmin | 8 |
| `Forecast By Variants` | Boolean |  | Varyant bazında tahmin | 9 |
| `Quantity Type` | Enum |  | Miktar türü (0 Net değişim, 1 Tarih itibarıyla bakiye) | 10 |
| `Date Filter` | Text | 1024 | Tarih süzgeci (metin, saklanır) | 11 |

## Production Forecast Entry

Talep tahmini kayıtları

> Tablo numarası 99000852. SQL adı: Business Central'da `[ŞİRKET ADI$Production Forecast Entry$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$Production Forecast Entry]`.

**Birincil anahtar:** `Entry No.`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Production Forecast Name` | Code | 10 | Üretim tahmini adı | 1 |
| `Entry No.` | Integer |  | Kayıt numarası | 2 |
| `Item No.` | Code | 20 | Stok numarası | 3 |
| `Forecast Date` | Date |  | Tahmin tarihi | 4 |
| `Forecast Quantity` | Decimal |  | Tahmin miktarı | 5 |
| `Unit of Measure Code` | Code | 10 | Ölçü birimi kodu | 6 |
| `Qty. per Unit of Measure` | Decimal |  | Ölçü birimindeki temel miktar | 7 |
| `Forecast Quantity (Base)` | Decimal |  | Tahmin miktarı (temel birimde) | 8 |
| `Location Code` | Code | 10 | Lokasyon (depo) kodu | 10 |
| `Variant Code` | Code | 10 | Varyant kodu | 11 |
| `Component Forecast` | Boolean |  | Bileşen tahmini | 12 |
| `Description` | Text | 100 | Açıklama | 13 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `Production Forecast Name` | [`Production Forecast Name`](#production-forecast-name) | Name ile eşleşir |
| `Item No.` | [`Item`](08-stok.md#item) | No. ile eşleşir |
| `Unit of Measure Code` | [`Item Unit of Measure`](08-stok.md#item-unit-of-measure) | Code ile eşleşir; Item No. = Item No. |
| `Location Code` | [`Location`](08-stok.md#location) | Code ile eşleşir |
| `Variant Code` | [`Item Variant`](08-stok.md#item-variant) | Code ile eşleşir; Item No. = Item No. |

## Order Promising Setup

Teslim sözü kurulumu (tek satır)

> Tablo numarası 99000875. SQL adı: Business Central'da `[ŞİRKET ADI$Order Promising Setup$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$Order Promising Setup]`.

**Birincil anahtar:** `Primary Key`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Primary Key` | Code | 10 | Birincil anahtar (tabloda tek satır vardır, değeri boştur) | 1 |
| `Offset (Time)` | DateFormula |  | Süre kaydırması | 2 |
| `Order Promising Nos.` | Code | 20 | Teslim sözü numara serisi | 8 |
| `Order Promising Template` | Code | 10 | Teslim sözü şablonu | 9 |
| `Order Promising Worksheet` | Code | 10 | Teslim sözü çalışma sayfası | 10 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `Order Promising Nos.` | [`No. Series`](20-genel.md#no-series) | Code ile eşleşir |
| `Order Promising Template` | [`Req. Wksh. Template`](#req-wksh-template) | Name ile eşleşir |
| `Order Promising Worksheet` | [`Requisition Wksh. Name`](#requisition-wksh-name) | Name ile eşleşir; Worksheet Template Name = Order Promising Template |

## Manufacturing User Template

Sipariş planlamada kullanıcının emir oluşturma ayarları

> Tablo numarası 5525. SQL adı: Business Central'da `[ŞİRKET ADI$Manufacturing User Template$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$Manufacturing User Template]`.

**Birincil anahtar:** `User ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `User ID` | Code | 50 | Kullanıcı | 1 |
| `Create Purchase Order` | Enum |  | Satınalma siparişi oluşturma seçeneği (0 boş, 1 Satınalma siparişi oluştur, 2 Satınalma siparişi oluştur ve yazdır, 3 Talep çalışma sayfasına kopyala) | 2 |
| `Create Production Order` | Enum |  | Üretim emri oluşturma seçeneği (0 boş, 1 Planlandı, 2 Kesin planlandı, 3 Kesin planlı oluştur ve yazdır, 4 Planlama çalışma sayfasına kopyala, 5 Serbest bırakıldı, 6 Serbest oluştur ve yazdır) | 3 |
| `Create Transfer Order` | Enum |  | Transfer siparişi oluşturma seçeneği (0 boş, 1 Transfer siparişi oluştur, 2 Transfer siparişi oluştur ve yazdır, 3 Talep çalışma sayfasına kopyala) | 4 |
| `Create Assembly Order` | Enum |  | Montaj emri oluşturma seçeneği (0 boş, 1 Montaj emri oluştur, 2 Montaj emri oluştur ve yazdır) | 5 |
| `Purchase Req. Wksh. Template` | Code | 10 | Satınalma talep şablonu | 11 |
| `Purchase Wksh. Name` | Code | 10 | Satınalma talep sayfası adı | 12 |
| `Prod. Req. Wksh. Template` | Code | 10 | Üretim talep şablonu | 15 |
| `Prod. Wksh. Name` | Code | 10 | Üretim talep sayfası adı | 16 |
| `Transfer Req. Wksh. Template` | Code | 10 | Transfer talep şablonu | 19 |
| `Transfer Wksh. Name` | Code | 10 | Transfer talep sayfası adı | 20 |
| `Make Orders` | Option |  | Hangi emirler oluşturulsun (0 Geçerli satır, 1 Geçerli sipariş, 2 Bütün satırlar) | 21 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `User ID` | [`User`](30-platform.md#user) | User Name ile eşleşir |
| `Purchase Req. Wksh. Template` | [`Req. Wksh. Template`](#req-wksh-template) | Name ile eşleşir |
| `Purchase Wksh. Name` | [`Requisition Wksh. Name`](#requisition-wksh-name) | Name ile eşleşir; Worksheet Template Name = Purchase Req. Wksh. Template |
| `Prod. Req. Wksh. Template` | [`Req. Wksh. Template`](#req-wksh-template) | Name ile eşleşir |
| `Prod. Wksh. Name` | [`Requisition Wksh. Name`](#requisition-wksh-name) | Name ile eşleşir; Worksheet Template Name = Prod. Req. Wksh. Template |
| `Transfer Req. Wksh. Template` | [`Req. Wksh. Template`](#req-wksh-template) | Name ile eşleşir |
| `Transfer Wksh. Name` | [`Requisition Wksh. Name`](#requisition-wksh-name) | Name ile eşleşir; Worksheet Template Name = Transfer Req. Wksh. Template |

## Reservation Wksh. Batch

Rezervasyon çalışma sayfası grupları

> Tablo numarası 345. SQL adı: Business Central'da `[ŞİRKET ADI$Reservation Wksh_ Batch$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$Reservation Wksh_ Batch]`.

**Birincil anahtar:** `Name`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Name` | Code | 10 | Ad | 1 |
| `Description` | Text | 100 | Açıklama | 2 |
| `Demand Type` | Enum |  | İhtiyacın kaynak türü (0 Hepsi, 1 Satış siparişleri, 2 Transfer siparişleri, 3 Servis siparişleri, 4 Proje kullanımı, 5 Üretim bileşenleri, 6 Montaj bileşenleri) | 11 |
| `Start Date Formula` | DateFormula |  | Başlangıç tarihi formülü | 12 |
| `End Date Formula` | DateFormula |  | Bitiş tarihi formülü | 13 |
| `Item Filter` | Blob |  | Stok süzgeci | 21 |
| `Variant Filter` | Blob |  | Varyant süzgeci | 22 |
| `Location Filter` | Blob |  | Lokasyon süzgeci | 23 |
| `No. of Lines` | Integer |  | Satır sayısı; FlowField, SQL'de yok, kaynağı Reservation Wksh. Line | 40 |

## Reservation Wksh. Line

Rezervasyon çalışma sayfası satırları

> Tablo numarası 346. SQL adı: Business Central'da `[ŞİRKET ADI$Reservation Wksh_ Line$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$Reservation Wksh_ Line]`.

**Birincil anahtar:** `Journal Batch Name`, `Line No.`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Journal Batch Name` | Code | 10 | Günlük grubu adı | 1 |
| `Line No.` | Integer |  | Satır numarası | 2 |
| `Source Type` | Integer |  | Kaynak türü | 10 |
| `Source Subtype` | Integer |  | Kaynak alt türü (belge türü) | 11 |
| `Source ID` | Code | 20 | Kaynak belge numarası | 12 |
| `Source Batch Name` | Code | 10 | Kaynak grup adı | 13 |
| `Source Prod. Order Line` | Integer |  | Kaynak üretim emri satırı | 14 |
| `Source Ref. No.` | Integer |  | Kaynak satır numarası | 15 |
| `Record ID` | RecordId |  | Kaydın RecordID değeri | 17 |
| `Item No.` | Code | 20 | Stok numarası | 21 |
| `Variant Code` | Code | 10 | Varyant kodu | 22 |
| `Location Code` | Code | 10 | Lokasyon (depo) kodu | 23 |
| `Sell-to Customer No.` | Code | 20 | Siparişi veren müşteri numarası | 24 |
| `Sell-to Customer Name` | Text | 100 | Sipariş müşterisi: müşteri adı | 25 |
| `Priority` | Integer |  | Öncelik | 26 |
| `Description` | Text | 100 | Açıklama | 29 |
| `Description 2` | Text | 100 | Açıklamanın devamı | 30 |
| `Demand Date` | Date |  | İhtiyaç tarihi | 31 |
| `Unit of Measure Code` | Code | 10 | Ölçü birimi kodu | 32 |
| `Qty. per Unit of Measure` | Decimal |  | Ölçü birimindeki temel miktar | 33 |
| `Remaining Qty. to Reserve` | Decimal |  | Rezerve edilmeyi bekleyen miktar | 41 |
| `Rem. Qty. to Reserve (Base)` | Decimal |  | Rezerve edilmeyi bekleyen miktar (temel birimde) | 42 |
| `Qty. to Reserve` | Decimal |  | Rezerve edilecek miktar | 43 |
| `Qty. to Reserve (Base)` | Decimal |  | Rezerve edilecek miktar (temel birimde) | 44 |
| `Available Qty. to Reserve` | Decimal |  | Rezerve edilebilecek miktar | 51 |
| `Avail. Qty. to Reserve (Base)` | Decimal |  | Rezerve edilebilecek miktar (temel birimde) | 52 |
| `Qty. in Stock` | Decimal |  | Stoktaki miktar | 61 |
| `Qty. in Stock (Base)` | Decimal |  | Stoktaki miktar (temel birimde) | 62 |
| `Qty. Reserved in Stock` | Decimal |  | Stoktan rezerve miktar | 63 |
| `Qty. Reserv. in Stock (Base)` | Decimal |  | Stoktan rezerve miktar (temel birimde) | 64 |
| `Qty. in Whse. Handling` | Decimal |  | Depo işlemindeki miktar | 65 |
| `Qty. in Whse. Handling (Base)` | Decimal |  | Depo işlemindeki miktar (temel birimde) | 66 |
| `Accept` | Boolean |  | Kabul et | 100 |
| `Serial No.` | Code | 50 | Seri numarası | 6501 |
| `Lot No.` | Code | 50 | Lot numarası | 6502 |
| `Package No.` | Code | 50 | Paket numarası | 6503 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `Journal Batch Name` | [`Reservation Wksh. Batch`](#reservation-wksh-batch) | Name ile eşleşir |
| `Item No.` | [`Item`](08-stok.md#item) | No. ile eşleşir |
| `Variant Code` | [`Item Variant`](08-stok.md#item-variant) | Code ile eşleşir; Item No. = Item No. |
| `Location Code` | [`Location`](08-stok.md#location) | Code ile eşleşir |
| `Sell-to Customer No.` | [`Customer`](02-musteri.md#customer) | No. ile eşleşir |
| `Sell-to Customer Name` | [`Customer`](02-musteri.md#customer) | Name ile eşleşir |
| `Unit of Measure Code` | [`Item Unit of Measure`](08-stok.md#item-unit-of-measure) | Code ile eşleşir; Item No. = Item No. |

## Reservation Worksheet Log

Rezervasyon sayfasında yapılan rezervasyonların günlüğü

> Tablo numarası 359. SQL adı: Business Central'da `[ŞİRKET ADI$Reservation Worksheet Log$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$Reservation Worksheet Log]`.

**Birincil anahtar:** `Journal Batch Name`, `Entry No.`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Journal Batch Name` | Code | 10 | Günlük grubu adı | 1 |
| `Entry No.` | Integer |  | Kayıt numarası | 2 |
| `Record ID` | RecordId |  | Kaydın RecordID değeri | 17 |
| `Quantity` | Decimal |  | Miktar | 20 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `Journal Batch Name` | [`Reservation Wksh. Batch`](#reservation-wksh-batch) | Name ile eşleşir |

## Allocation Policy

Kısıtlı stoku taleplere dağıtma kuralları

> Tablo numarası 387. SQL adı: Business Central'da `[ŞİRKET ADI$Allocation Policy$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$Allocation Policy]`.

**Birincil anahtar:** `Journal Batch Name`, `Line No.`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Journal Batch Name` | Text | 10 | Günlük grubu adı | 1 |
| `Line No.` | Integer |  | Satır numarası | 2 |
| `Allocation Rule` | Enum |  | Dağıtım kuralı (0 boş, 1 Temel (çakışma yok), 2 Eşit, 3 Müşteri önceliğine göre) | 3 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `Journal Batch Name` | [`Reservation Wksh. Batch`](#reservation-wksh-batch) | Name ile eşleşir |
