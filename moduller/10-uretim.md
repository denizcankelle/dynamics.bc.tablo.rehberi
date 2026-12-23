# Üretim ve Montaj Modülü

[← Ana sayfa](../README.md) · 57 tablo

| Tablo | Açıklama | Alan |
|---|---|---|
| [`Production Order`](#production-order) | Üretim emirleri | 58 |
| [`Prod. Order Line`](#prod-order-line) | Üretim emri satırları (üretilecek mamuller) | 74 |
| [`Prod. Order Component`](#prod-order-component) | Üretim emri bileşenleri (hammadde ihtiyacı) | 75 |
| [`Prod. Order Routing Line`](#prod-order-routing-line) | Üretim emrinin operasyonları | 75 |
| [`Prod. Order Capacity Need`](#prod-order-capacity-need) | Üretim emirlerinin kapasite ihtiyacı | 28 |
| [`Prod. Order Comment Line`](#prod-order-comment-line) | Üretim emri yorumları | 6 |
| [`Production BOM Header`](#production-bom-header) | Üretim ürün ağacı başlıkları (reçete) | 12 |
| [`Production BOM Line`](#production-bom-line) | Üretim ürün ağacı satırları (reçete bileşenleri) | 28 |
| [`Production BOM Version`](#production-bom-version) | Üretim ürün ağacı sürümleri | 8 |
| [`Routing Header`](#routing-header) | Rota başlıkları | 10 |
| [`Routing Line`](#routing-line) | Rota operasyonları | 39 |
| [`Routing Version`](#routing-version) | Rota sürümleri | 8 |
| [`Routing Link`](#routing-link) | Bileşeni operasyona bağlayan kodlar | 2 |
| [`Work Center`](#work-center) | İş merkezleri | 56 |
| [`Work Center Group`](#work-center-group) | İş merkezi grupları | 8 |
| [`Machine Center`](#machine-center) | Makineler | 60 |
| [`Capacity Ledger Entry`](#capacity-ledger-entry) | Kapasite hareketleri (çalışma, duruş, çıktı) | 65 |
| [`Capacity Unit of Measure`](#capacity-unit-of-measure) | Kapasite ölçü birimleri | 3 |
| [`Calendar Entry`](#calendar-entry) | İş merkezi ve makine takvimi kayıtları | 16 |
| [`Calendar Absence Entry`](#calendar-absence-entry) | Takvimdeki duruş kayıtları | 12 |
| [`Shop Calendar`](#shop-calendar) | Üretim takvimleri | 2 |
| [`Shop Calendar Working Days`](#shop-calendar-working-days) | Üretim takviminin çalışma günleri | 5 |
| [`Shop Calendar Holiday`](#shop-calendar-holiday) | Üretim takviminin tatilleri | 7 |
| [`Work Shift`](#work-shift) | Vardiyalar | 2 |
| [`Capacity Constrained Resource`](#capacity-constrained-resource) | Kapasitesi kısıtlı iş merkezi ve makineler | 13 |
| [`Family`](#family) | Üretim aileleri (birlikte üretilen ürünler) | 7 |
| [`Family Line`](#family-line) | Üretim ailesinin ürünleri | 8 |
| [`Standard Task`](#standard-task) | Standart operasyon görevleri | 3 |
| [`Scrap`](#scrap) | Fire kodları | 2 |
| [`Stop`](#stop) | Duruş kodları | 2 |
| [`Quality Measure`](#quality-measure) | Kalite ölçütleri | 2 |
| [`Routing Quality Measure`](#routing-quality-measure) | Rota operasyonlarının kalite ölçütleri | 9 |
| [`Routing Tool`](#routing-tool) | Rota operasyonlarının takımları | 6 |
| [`Routing Personnel`](#routing-personnel) | Rota operasyonlarının personeli | 6 |
| [`Manufacturing Setup`](#manufacturing-setup) | Üretim kurulumu (tek satır) | 42 |
| [`BOM Component`](#bom-component) | Montaj ürün ağacı bileşenleri | 18 |
| [`Assembly Header`](#assembly-header) | Açık montaj emri başlıkları | 56 |
| [`Assembly Line`](#assembly-line) | Açık montaj emri satırları | 56 |
| [`Posted Assembly Header`](#posted-assembly-header) | Kaydedilmiş montaj emri başlıkları | 42 |
| [`Posted Assembly Line`](#posted-assembly-line) | Kaydedilmiş montaj emri satırları | 37 |
| [`Assemble-to-Order Link`](#assemble-to-order-link) | Satış satırı ile montaj emrinin bağı | 9 |
| [`Assembly Setup`](#assembly-setup) | Montaj kurulumu (tek satır) | 11 |
| [`Prod. Order Comp. Cmt Line`](#prod-order-comp-cmt-line) | Üretim emri bileşenlerinin yorumları | 8 |
| [`Prod. Order Rtng Comment Line`](#prod-order-rtng-comment-line) | Üretim emri operasyonlarının yorumları | 9 |
| [`Prod. Order Routing Personnel`](#prod-order-routing-personnel) | Üretim emri operasyonlarının personeli | 8 |
| [`Prod. Order Routing Tool`](#prod-order-routing-tool) | Üretim emri operasyonlarının takımları | 8 |
| [`Prod. Order Rtng Qlty Meas.`](#prod-order-rtng-qlty-meas) | Üretim emri operasyonlarının kalite ölçütleri | 11 |
| [`Production BOM Comment Line`](#production-bom-comment-line) | Üretim ürün ağacı satırlarının yorumları | 7 |
| [`Routing Comment Line`](#routing-comment-line) | Rota operasyonlarının yorumları | 7 |
| [`Manufacturing Comment Line`](#manufacturing-comment-line) | İş merkezi, makine, reçete ve rota yorumları | 6 |
| [`Standard Task Description`](#standard-task-description) | Standart görevlerin açıklama metinleri | 3 |
| [`Standard Task Personnel`](#standard-task-personnel) | Standart görevlerin personeli | 4 |
| [`Standard Task Tool`](#standard-task-tool) | Standart görevlerin takımları | 4 |
| [`Standard Task Quality Measure`](#standard-task-quality-measure) | Standart görevlerin kalite ölçütleri | 7 |
| [`Registered Absence`](#registered-absence) | İş merkezi ve makine için kaydedilen duruşlar | 9 |
| [`Assembly Comment Line`](#assembly-comment-line) | Montaj emirlerinin yorumları | 7 |
| [`Posted Assemble-to-Order Link`](#posted-assemble-to-order-link) | Kaydedilmiş satış satırı ile kaydedilmiş montajın bağı | 12 |

## Production Order

Üretim emirleri

> Tablo numarası 5405. SQL adı: Business Central'da `[ŞİRKET ADI$Production Order$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$Production Order]`.

> Anahtar `Status` ve `No.` alanlarıdır. Durum değişince kayıt yeni durumla yeniden yazılır.

> Resmî eklentilerin eklediği alanlar listenin sonundadır; yalnızca eklenti kuruluysa bulunur. SQL'de sütun adının sonuna eklenti numarası gelir: Sustainability `$b3780cd9-f8f8-4a83-a4d5-0c2ad87b28af`; Subcontracting `$1f32a50d-0057-4b95-b5df-cc04d7e89470`.

**Birincil anahtar:** `Status`, `No.`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Status` | Enum |  | Durum (0 Benzetim, 1 Planlandı, 2 Kesin planlandı, 3 Serbest bırakıldı, 4 Bitti) | 1 |
| `No.` | Code | 20 | Üretim emri numarası | 2 |
| `Description` | Text | 100 | Açıklama | 3 |
| `Search Description` | Code | 100 | Arama açıklaması | 4 |
| `Description 2` | Text | 50 | Açıklamanın devamı | 5 |
| `Creation Date` | Date |  | Oluşturma tarihi | 6 |
| `Last Date Modified` | Date |  | Son değişiklik tarihi | 7 |
| `Source Type` | Enum |  | Kaynak türü (0 Stok, 1 Üretim ailesi, 2 Satış belgesi) | 9 |
| `Source No.` | Code | 20 | Kaynak numarası | 10 |
| `Routing No.` | Code | 20 | Rota numarası | 11 |
| `Variant Code` | Code | 10 | Varyant kodu | 12 |
| `Inventory Posting Group` | Code | 20 | Stok muhasebe grubu | 15 |
| `Gen. Prod. Posting Group` | Code | 20 | Genel ürün muhasebe grubu | 16 |
| `Gen. Bus. Posting Group` | Code | 20 | Genel iş muhasebe grubu | 17 |
| `Comment` | Boolean |  | Yorum var mı; FlowField, SQL'de yok, kaynağı Prod. Order Comment Line | 19 |
| `Starting Time` | Time |  | Başlangıç saati | 20 |
| `Starting Date` | Date |  | Başlangıç tarihi | 21 |
| `Ending Time` | Time |  | Bitiş saati | 22 |
| `Ending Date` | Date |  | Bitiş tarihi | 23 |
| `Due Date` | Date |  | Vade tarihi | 24 |
| `Finished Date` | Date |  | Bitiş (kapanış) tarihi | 25 |
| `Blocked` | Boolean |  | Bloke | 28 |
| `Shortcut Dimension 1 Code` | Code | 20 | 1. kısayol boyutu değeri kodu | 30 |
| `Shortcut Dimension 2 Code` | Code | 20 | 2. kısayol boyutu değeri kodu | 31 |
| `Location Code` | Code | 10 | Lokasyon (depo) kodu | 32 |
| `Bin Code` | Code | 20 | Raf (bin) kodu | 33 |
| `Replan Ref. No.` | Code | 20 | Yeniden planlama referans numarası | 34 |
| `Replan Ref. Status` | Enum |  | Yeniden planlama referans durumu (0 Benzetim, 1 Planlandı, 2 Kesin planlandı, 3 Serbest bırakıldı, 4 Bitti) | 35 |
| `Low-Level Code` | Integer |  | Ürün ağacı en alt düzeyi | 38 |
| `Quantity` | Decimal |  | Miktar | 40 |
| `Unit Cost` | Decimal |  | Birim maliyet | 41 |
| `Cost Amount` | Decimal |  | Maliyet tutarı | 42 |
| `Work Center Filter` | Code | 20 | İş merkezi süzgeci; FlowFilter, SQL'de yok | 47 |
| `Capacity Type Filter` | Enum |  | Kapasite türü (iş merkezi veya makine) süzgeci (0 İş merkezi, 1 Makine); FlowFilter, SQL'de yok | 48 |
| `Capacity No. Filter` | Code | 20 | Kapasite numarası süzgeci; FlowFilter, SQL'de yok | 49 |
| `Date Filter` | Date |  | Tarih süzgeci; FlowFilter, SQL'de yok | 50 |
| `Expected Operation Cost Amt.` | Decimal |  | Beklenen operasyon maliyeti; FlowField, SQL'de yok, kaynağı Prod. Order Routing Line | 51 |
| `Expected Component Cost Amt.` | Decimal |  | Beklenen bileşen maliyeti; FlowField, SQL'de yok, kaynağı Prod. Order Component | 52 |
| `Actual Time Used` | Decimal |  | Gerçekleşen süre; FlowField, SQL'de yok, kaynağı Capacity Ledger Entry | 55 |
| `Allocated Capacity Need` | Decimal |  | Ayrılan kapasite ihtiyacı; FlowField, SQL'de yok, kaynağı Prod. Order Capacity Need | 56 |
| `Expected Capacity Need` | Decimal |  | Beklenen kapasite ihtiyacı; FlowField, SQL'de yok, kaynağı Prod. Order Capacity Need | 57 |
| `No. Series` | Code | 20 | Numara serisi | 80 |
| `Planned Order No.` | Code | 20 | Planlanan emir numarası | 82 |
| `Firm Planned Order No.` | Code | 20 | Kesin planlanan emir numarası | 83 |
| `Simulated Order No.` | Code | 20 | Benzetim emri numarası | 85 |
| `Expected Material Ovhd. Cost` | Decimal |  | Beklenen malzeme genel gideri; FlowField, SQL'de yok, kaynağı Prod. Order Component | 92 |
| `Expected Capacity Ovhd. Cost` | Decimal |  | Beklenen kapasite genel gideri; FlowField, SQL'de yok, kaynağı Prod. Order Routing Line | 94 |
| `Inventory Adjmt. Entry Exists` | Boolean |  | Stok düzeltme kaydı var; FlowField, SQL'de yok, kaynağı Production | 95 |
| `Starting Date-Time` | DateTime |  | Başlangıç zamanı | 98 |
| `Ending Date-Time` | DateTime |  | Bitiş zamanı | 99 |
| `Document Put-away Status` | Option |  | Belgenin yerleştirme durumu (0 boş, 1 Kısmen yerleştirildi, 2 Tamamen yerleştirildi) | 110 |
| `Reopened` | Boolean |  | Yeniden açıldı | 200 |
| `Manual Scheduling` | Boolean |  | Elle çizelgeleme | 290 |
| `Dimension Set ID` | Integer |  | Boyut kümesi numarası | 480 |
| `Completely Picked` | Boolean |  | Tamamı toplandı; FlowField, SQL'de yok, kaynağı Prod. Order Component | 7300 |
| `Assigned User ID` | Code | 50 | Atanan kullanıcı | 9000 |
| `Sustainability Lines Exist` | Boolean |  | Sürdürülebilirlik satırı var; FlowField, SQL'de yok, kaynağı Prod. Order Line; Sustainability eklentisi | 6210 |
| `Created from Purch. Order` | Boolean |  | Satınalma siparişinden oluştu; Subcontracting eklentisi | 20552 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `No.` | [`Production Order`](#production-order) | No. ile eşleşir; Status = Status |
| `Source No.` | [`Item`](08-stok.md#item) | No. ile eşleşir; Source Type = Item iken |
| `Source No.` | [`Family`](#family) | No. ile eşleşir; Source Type = Family iken |
| `Source No.` | [`Sales Header`](05-satis.md#sales-header) | No. ile eşleşir; Status = Simulated iken; Source Type = Sales Header iken |
| `Routing No.` | [`Routing Header`](#routing-header) | No. ile eşleşir |
| `Variant Code` | [`Item Variant`](08-stok.md#item-variant) | Code ile eşleşir; Item No. = Source No.; Code = Variant Code; Source Type = Item iken |
| `Inventory Posting Group` | [`Inventory Posting Group`](08-stok.md#inventory-posting-group) | Code ile eşleşir |
| `Gen. Prod. Posting Group` | [`Gen. Product Posting Group`](01-finans.md#gen-product-posting-group) | Code ile eşleşir |
| `Gen. Bus. Posting Group` | [`Gen. Business Posting Group`](01-finans.md#gen-business-posting-group) | Code ile eşleşir |
| `Shortcut Dimension 1 Code` | [`Dimension Value`](01-finans.md#dimension-value) | Code ile eşleşir; Global Dimension No. = 1 |
| `Shortcut Dimension 2 Code` | [`Dimension Value`](01-finans.md#dimension-value) | Code ile eşleşir; Global Dimension No. = 2 |
| `Location Code` | [`Location`](08-stok.md#location) | Code ile eşleşir |
| `Bin Code` | [`Bin`](09-depo.md#bin) | Code ile eşleşir; Location Code = Location Code; Item Filter = Source No.; Source Type = Item iken |
| `No. Series` | [`No. Series`](20-genel.md#no-series) | Code ile eşleşir |
| `Dimension Set ID` | [`Dimension Set Entry`](01-finans.md#dimension-set-entry) | Dimension Set ID ile eşleşir |
| `Assigned User ID` | [`User Setup`](21-sistem.md#user-setup) | User ID ile eşleşir |

## Prod. Order Line

Üretim emri satırları (üretilecek mamuller)

> Tablo numarası 5406. SQL adı: Business Central'da `[ŞİRKET ADI$Prod_ Order Line$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$Prod_ Order Line]`.

> Resmî eklentilerin eklediği alanlar listenin sonundadır; yalnızca eklenti kuruluysa bulunur. SQL'de sütun adının sonuna eklenti numarası gelir: Sustainability `$b3780cd9-f8f8-4a83-a4d5-0c2ad87b28af`.

**Birincil anahtar:** `Status`, `Prod. Order No.`, `Line No.`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Status` | Enum |  | Durum (0 Benzetim, 1 Planlandı, 2 Kesin planlandı, 3 Serbest bırakıldı, 4 Bitti) | 1 |
| `Prod. Order No.` | Code | 20 | Üretim emri numarası | 2 |
| `Line No.` | Integer |  | Satır numarası | 3 |
| `Item No.` | Code | 20 | Stok numarası | 11 |
| `Variant Code` | Code | 10 | Varyant kodu | 12 |
| `Description` | Text | 100 | Açıklama | 13 |
| `Description 2` | Text | 50 | Açıklamanın devamı | 14 |
| `Location Code` | Code | 10 | Lokasyon (depo) kodu | 20 |
| `Shortcut Dimension 1 Code` | Code | 20 | 1. kısayol boyutu değeri kodu | 21 |
| `Shortcut Dimension 2 Code` | Code | 20 | 2. kısayol boyutu değeri kodu | 22 |
| `Bin Code` | Code | 20 | Raf (bin) kodu | 23 |
| `Standard Task Code` | Code | 10 | Standart görev kodu; kaldırılacak | 35 |
| `Quantity` | Decimal |  | Miktar | 40 |
| `Finished Quantity` | Decimal |  | Üretilen miktar | 41 |
| `Remaining Quantity` | Decimal |  | Kalan miktar | 42 |
| `Scrap %` | Decimal |  | Fire (%) | 45 |
| `Due Date` | Date |  | Vade tarihi | 47 |
| `Starting Date` | Date |  | Başlangıç tarihi | 48 |
| `Starting Time` | Time |  | Başlangıç saati | 49 |
| `Ending Date` | Date |  | Bitiş tarihi | 50 |
| `Ending Time` | Time |  | Bitiş saati | 51 |
| `Planning Level Code` | Integer |  | Planlama düzeyi | 52 |
| `Priority` | Integer |  | Öncelik | 53 |
| `Production BOM No.` | Code | 20 | Üretim ürün ağacı numarası | 60 |
| `Routing No.` | Code | 20 | Rota numarası | 61 |
| `Inventory Posting Group` | Code | 20 | Stok muhasebe grubu | 62 |
| `Routing Reference No.` | Integer |  | Rota referans numarası | 63 |
| `Unit Cost` | Decimal |  | Birim maliyet | 65 |
| `Cost Amount` | Decimal |  | Maliyet tutarı | 67 |
| `Reserved Quantity` | Decimal |  | Rezerve miktar; FlowField, SQL'de yok, kaynağı Reservation Entry | 68 |
| `Capacity Type Filter` | Enum |  | Kapasite türü (iş merkezi veya makine) süzgeci (0 İş merkezi, 1 Makine); FlowFilter, SQL'de yok | 70 |
| `Capacity No. Filter` | Code | 20 | Kapasite numarası süzgeci; FlowFilter, SQL'de yok | 71 |
| `Date Filter` | Date |  | Tarih süzgeci; FlowFilter, SQL'de yok | 72 |
| `Qty. Rounding Precision` | Decimal |  | Miktar yuvarlama hassasiyeti | 73 |
| `Qty. Rounding Precision (Base)` | Decimal |  | Miktar yuvarlama hassasiyeti (temel birimde) | 74 |
| `Manual Scheduling` | Boolean |  | Elle çizelgeleme | 75 |
| `Unit of Measure Code` | Code | 10 | Ölçü birimi kodu | 80 |
| `Quantity (Base)` | Decimal |  | Miktar (temel birimde) | 81 |
| `Finished Qty. (Base)` | Decimal |  | Üretilen miktar (temel birimde) | 82 |
| `Remaining Qty. (Base)` | Decimal |  | Kalan miktar (temel birimde) | 83 |
| `Reserved Qty. (Base)` | Decimal |  | Rezerve miktar (temel birimde); FlowField, SQL'de yok, kaynağı Reservation Entry | 84 |
| `Expected Operation Cost Amt.` | Decimal |  | Beklenen operasyon maliyeti; FlowField, SQL'de yok, kaynağı Prod. Order Routing Line | 90 |
| `Total Exp. Oper. Output (Qty.)` | Decimal |  | Toplam beklenen operasyon çıktısı; FlowField, SQL'de yok, kaynağı Prod. Order Line | 91 |
| `Expected Component Cost Amt.` | Decimal |  | Beklenen bileşen maliyeti; FlowField, SQL'de yok, kaynağı Prod. Order Component | 94 |
| `Starting Date-Time` | DateTime |  | Başlangıç zamanı | 198 |
| `Ending Date-Time` | DateTime |  | Bitiş zamanı | 199 |
| `Dimension Set ID` | Integer |  | Boyut kümesi numarası | 480 |
| `Cost Amount (ACY)` | Decimal |  | Maliyet tutarı, ek raporlama para biriminde | 5831 |
| `Unit Cost (ACY)` | Decimal |  | Birim maliyet, ek raporlama para biriminde | 5832 |
| `Qty. Put Away` | Decimal |  | Yerleştirilen miktar | 5850 |
| `Qty. Put Away (Base)` | Decimal |  | Yerleştirilen miktar (temel birimde) | 5851 |
| `Put-away Qty.` | Decimal |  | Yerleştirme miktarı; FlowField, SQL'de yok, kaynağı Warehouse Activity Line | 5852 |
| `Put-away Qty. (Base)` | Decimal |  | Yerleştirme miktarı (temel birimde); FlowField, SQL'de yok, kaynağı Warehouse Activity Line | 5853 |
| `Put-away Status` | Option |  | Yerleştirme durumu (0 boş, 1 Kısmen yerleştirildi, 2 Tamamen yerleştirildi) | 66 |
| `Lot No. Filter` | Code | 50 | Lot numarası süzgeci; FlowFilter, SQL'de yok | 5854 |
| `Serial No. Filter` | Code | 50 | Seri numarası süzgeci; FlowFilter, SQL'de yok | 5855 |
| `Package No. Filter` | Code | 50 | Paket numarası süzgeci; FlowFilter, SQL'de yok | 5856 |
| `Production BOM Version Code` | Code | 20 | Üretim ürün ağacı sürüm kodu | 99000750 |
| `Routing Version Code` | Code | 20 | Rota sürüm kodu | 99000751 |
| `Routing Type` | Option |  | Rota türü (0 Seri, 1 Paralel) | 99000752 |
| `Qty. per Unit of Measure` | Decimal |  | Ölçü birimindeki temel miktar | 99000753 |
| `MPS Order` | Boolean |  | Ana üretim planı siparişi | 99000754 |
| `Planning Flexibility` | Enum |  | Planlama esnekliği (0 Sınırsız, 1 Yok) | 99000755 |
| `Indirect Cost %` | Decimal |  | Dolaylı maliyet (%) | 99000764 |
| `Overhead Rate` | Decimal |  | Genel gider oranı | 99000765 |
| `Sust. Account No.` | Code | 20 | Sürdürülebilirlik hesabı numarası; Sustainability eklentisi | 6210 |
| `Sust. Account Name` | Text | 100 | Sürdürülebilirlik hesabı adı; Sustainability eklentisi | 6211 |
| `Sust. Account Category` | Code | 20 | Sürdürülebilirlik hesabı kategorisi; Sustainability eklentisi | 6212 |
| `Sust. Account Subcategory` | Code | 20 | Sürdürülebilirlik hesabı alt kategorisi; Sustainability eklentisi | 6213 |
| `CO2e per Unit` | Decimal |  | Birim başına CO2 eşdeğeri; Sustainability eklentisi | 6214 |
| `Total CO2e` | Decimal |  | Toplam CO2 eşdeğeri; Sustainability eklentisi | 6215 |
| `Posted Total CO2e` | Decimal |  | Kaydedilmiş toplam CO2 eşdeğeri; Sustainability eklentisi | 6216 |
| `Expected Operation Total CO2e` | Decimal |  | Operasyonların beklenen toplam CO2 eşdeğeri; FlowField, SQL'de yok, kaynağı Prod. Order Routing Line; Sustainability eklentisi | 6217 |
| `Expected Component Total CO2e` | Decimal |  | Bileşenlerin beklenen toplam CO2 eşdeğeri; FlowField, SQL'de yok, kaynağı Prod. Order Component; Sustainability eklentisi | 6218 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `Prod. Order No.` | [`Production Order`](#production-order) | No. ile eşleşir; Status = Status |
| `Item No.` | [`Item`](08-stok.md#item) | No. ile eşleşir |
| `Variant Code` | [`Item Variant`](08-stok.md#item-variant) | Code ile eşleşir; Item No. = Item No.; Code = Variant Code |
| `Location Code` | [`Location`](08-stok.md#location) | Code ile eşleşir |
| `Shortcut Dimension 1 Code` | [`Dimension Value`](01-finans.md#dimension-value) | Code ile eşleşir; Global Dimension No. = 1 |
| `Shortcut Dimension 2 Code` | [`Dimension Value`](01-finans.md#dimension-value) | Code ile eşleşir; Global Dimension No. = 2 |
| `Bin Code` | [`Bin Content`](09-depo.md#bin-content) | Bin Code ile eşleşir; Location Code = Location Code; Item No. = Item No.; Variant Code = Variant Code; Quantity = < 0 iken |
| `Bin Code` | [`Bin`](09-depo.md#bin) | Code ile eşleşir; Location Code = Location Code |
| `Standard Task Code` | [`Standard Task`](#standard-task) | Code ile eşleşir |
| `Production BOM No.` | [`Production BOM Header`](#production-bom-header) | No. ile eşleşir |
| `Routing No.` | [`Routing Header`](#routing-header) | No. ile eşleşir |
| `Inventory Posting Group` | [`Inventory Posting Group`](08-stok.md#inventory-posting-group) | Code ile eşleşir |
| `Unit of Measure Code` | [`Item Unit of Measure`](08-stok.md#item-unit-of-measure) | Code ile eşleşir; Item No. = Item No. |
| `Dimension Set ID` | [`Dimension Set Entry`](01-finans.md#dimension-set-entry) | Dimension Set ID ile eşleşir |
| `Production BOM Version Code` | [`Production BOM Version`](#production-bom-version) | Version Code ile eşleşir; Production BOM No. = Production BOM No. |
| `Routing Version Code` | [`Routing Version`](#routing-version) | Version Code ile eşleşir; Routing No. = Routing No. |
| `Sust. Account No.` | [`Sustainability Account`](27-surdurulebilirlik.md#sustainability-account) | No. ile eşleşir |
| `Sust. Account Category` | [`Sustain. Account Category`](27-surdurulebilirlik.md#sustain-account-category) | Code ile eşleşir |
| `Sust. Account Subcategory` | [`Sustain. Account Subcategory`](27-surdurulebilirlik.md#sustain-account-subcategory) | Code ile eşleşir; Category Code = Sust. Account Category |

## Prod. Order Component

Üretim emri bileşenleri (hammadde ihtiyacı)

> Tablo numarası 5407. SQL adı: Business Central'da `[ŞİRKET ADI$Prod_ Order Component$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$Prod_ Order Component]`.

> Resmî eklentilerin eklediği alanlar listenin sonundadır; yalnızca eklenti kuruluysa bulunur. SQL'de sütun adının sonuna eklenti numarası gelir: Sustainability `$b3780cd9-f8f8-4a83-a4d5-0c2ad87b28af`; Subcontracting `$1f32a50d-0057-4b95-b5df-cc04d7e89470`.

**Birincil anahtar:** `Status`, `Prod. Order No.`, `Prod. Order Line No.`, `Line No.`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Status` | Enum |  | Durum (0 Benzetim, 1 Planlandı, 2 Kesin planlandı, 3 Serbest bırakıldı, 4 Bitti) | 1 |
| `Prod. Order No.` | Code | 20 | Üretim emri numarası | 2 |
| `Prod. Order Line No.` | Integer |  | Üretim emri satır numarası | 3 |
| `Line No.` | Integer |  | Satır numarası | 4 |
| `Item No.` | Code | 20 | Stok numarası | 11 |
| `Description` | Text | 100 | Açıklama | 12 |
| `Unit of Measure Code` | Code | 10 | Ölçü birimi kodu | 13 |
| `Quantity` | Decimal |  | Miktar | 14 |
| `Position` | Code | 10 | Montajdaki konumu | 15 |
| `Position 2` | Code | 10 | İkinci konum | 16 |
| `Position 3` | Code | 10 | Üçüncü konum | 17 |
| `Lead-Time Offset` | DateFormula |  | Tedarik süresi kaydırması | 18 |
| `Routing Link Code` | Code | 10 | Rota bağlantı kodu | 19 |
| `Scrap %` | Decimal |  | Fire (%) | 20 |
| `Variant Code` | Code | 10 | Varyant kodu | 21 |
| `Qty. Rounding Precision` | Decimal |  | Miktar yuvarlama hassasiyeti | 22 |
| `Qty. Rounding Precision (Base)` | Decimal |  | Miktar yuvarlama hassasiyeti (temel birimde) | 23 |
| `Expected Quantity` | Decimal |  | Beklenen miktar | 25 |
| `Remaining Quantity` | Decimal |  | Kalan miktar | 26 |
| `Act. Consumption (Qty)` | Decimal |  | Gerçekleşen sarf miktarı; FlowField, SQL'de yok, kaynağı Item Ledger Entry | 27 |
| `Flushing Method` | Enum |  | Otomatik sarf yöntemi (0 Elle, 1 İleri, 2 Geri, 3 Toplama ve ileri, 4 Toplama ve geri, 6 Toplama ve elle) | 28 |
| `Description 2` | Text | 50 | Açıklamanın devamı | 29 |
| `Location Code` | Code | 10 | Lokasyon (depo) kodu | 30 |
| `Shortcut Dimension 1 Code` | Code | 20 | 1. kısayol boyutu değeri kodu | 31 |
| `Shortcut Dimension 2 Code` | Code | 20 | 2. kısayol boyutu değeri kodu | 32 |
| `Bin Code` | Code | 20 | Raf (bin) kodu | 33 |
| `Supplied-by Line No.` | Integer |  | Tedarik eden satır numarası | 35 |
| `Planning Level Code` | Integer |  | Planlama düzeyi | 36 |
| `Item Low-Level Code` | Integer |  | Stokun ürün ağacı düzeyi | 37 |
| `Length` | Decimal |  | Uzunluk | 40 |
| `Width` | Decimal |  | Genişlik | 41 |
| `Weight` | Decimal |  | Ağırlık | 42 |
| `Depth` | Decimal |  | Derinlik | 43 |
| `Calculation Formula` | Enum |  | Miktar hesaplama formülü (0 boş, 1 Uzunluk, 2 Uzunluk x genişlik, 3 Uzunluk x genişlik x derinlik, 4 Ağırlık, 5 Sabit miktar) | 44 |
| `Quantity per` | Decimal |  | Birim başına miktar | 45 |
| `Unit Cost` | Decimal |  | Birim maliyet | 50 |
| `Cost Amount` | Decimal |  | Maliyet tutarı | 51 |
| `Due Date` | Date |  | Vade tarihi | 52 |
| `Due Time` | Time |  | Vade saati | 53 |
| `Qty. per Unit of Measure` | Decimal |  | Ölçü birimindeki temel miktar | 60 |
| `Remaining Qty. (Base)` | Decimal |  | Kalan miktar (temel birimde) | 61 |
| `Quantity (Base)` | Decimal |  | Miktar (temel birimde) | 62 |
| `Reserved Qty. (Base)` | Decimal |  | Rezerve miktar (temel birimde); FlowField, SQL'de yok, kaynağı Reservation Entry | 63 |
| `Reserved Quantity` | Decimal |  | Rezerve miktar; FlowField, SQL'de yok, kaynağı Reservation Entry | 71 |
| `Expected Qty. (Base)` | Decimal |  | Beklenen miktar (temel birimde) | 73 |
| `Due Date-Time` | DateTime |  | Vade zamanı | 76 |
| `Dimension Set ID` | Integer |  | Boyut kümesi numarası | 480 |
| `Substitution Available` | Boolean |  | İkamesi var; FlowField, SQL'de yok, kaynağı Item Substitution | 5702 |
| `Original Item No.` | Code | 20 | İlk stok numarası | 5703 |
| `Original Variant Code` | Code | 10 | İlk varyant kodu | 5704 |
| `Pick Qty.` | Decimal |  | Toplama miktarı; FlowField, SQL'de yok, kaynağı Warehouse Activity Line | 5750 |
| `Qty. Picked` | Decimal |  | Toplanan miktar | 7300 |
| `Qty. Picked (Base)` | Decimal |  | Toplanan miktar (temel birimde) | 7301 |
| `Completely Picked` | Boolean |  | Tamamı toplandı | 7302 |
| `Pick Qty. (Base)` | Decimal |  | Toplama miktarı (temel birimde); FlowField, SQL'de yok, kaynağı Warehouse Activity Line | 7303 |
| `Direct Unit Cost` | Decimal |  | Doğrudan birim maliyet (alış fiyatı) | 99000754 |
| `Indirect Cost %` | Decimal |  | Dolaylı maliyet (%) | 99000755 |
| `Overhead Rate` | Decimal |  | Genel gider oranı | 99000756 |
| `Direct Cost Amount` | Decimal |  | Doğrudan maliyet tutarı | 99000757 |
| `Overhead Amount` | Decimal |  | Genel gider tutarı | 99000758 |
| `Sust. Account No.` | Code | 20 | Sürdürülebilirlik hesabı numarası; Sustainability eklentisi | 6210 |
| `Sust. Account Name` | Text | 100 | Sürdürülebilirlik hesabı adı; Sustainability eklentisi | 6211 |
| `Sust. Account Category` | Code | 20 | Sürdürülebilirlik hesabı kategorisi; Sustainability eklentisi | 6212 |
| `Sust. Account Subcategory` | Code | 20 | Sürdürülebilirlik hesabı alt kategorisi; Sustainability eklentisi | 6213 |
| `CO2e per Unit` | Decimal |  | Birim başına CO2 eşdeğeri; Sustainability eklentisi | 6214 |
| `Total CO2e` | Decimal |  | Toplam CO2 eşdeğeri; Sustainability eklentisi | 6215 |
| `Posted Total CO2e` | Decimal |  | Kaydedilmiş toplam CO2 eşdeğeri; Sustainability eklentisi | 6216 |
| `Component Supply Method` | Enum |  | Fasoncuya bileşen verme yöntemi; Subcontracting eklentisi | 20522 |
| `Subc. Original Location Code` | Code | 10 | Fason öncesi özgün lokasyon kodu; Subcontracting eklentisi | 20523 |
| `Subc. Qty. transf. to Subcontr` | Decimal |  | Fasoncuya gönderilen miktar; FlowField, SQL'de yok, kaynağı Item Ledger Entry; Subcontracting eklentisi | 20524 |
| `Subc. Qty. in Transit (Base)` | Decimal |  | Fasoncuya yoldaki miktar (temel birimde); FlowField, SQL'de yok, kaynağı Transfer Line; Subcontracting eklentisi | 20525 |
| `Subc. Qty.on TransOrder (Base)` | Decimal |  | Fason transfer siparişindeki miktar (temel birimde); FlowField, SQL'de yok, kaynağı Transfer Line; Subcontracting eklentisi | 20526 |
| `Subc. Orig. Bin Code` | Code | 20 | Fason öncesi özgün raf kodu; Subcontracting eklentisi | 20528 |
| `RetQtyInTransit (Base)` | Decimal |  | Yoldaki iade miktarı (temel birimde); FlowField, SQL'de yok, kaynağı Transfer Line; Subcontracting eklentisi | 20530 |
| `RetQtyOnTransOrder (Base)` | Decimal |  | Transfer siparişindeki iade miktarı (temel birimde); FlowField, SQL'de yok, kaynağı Transfer Line; Subcontracting eklentisi | 20531 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `Prod. Order No.` | [`Production Order`](#production-order) | No. ile eşleşir; Status = Status |
| `Prod. Order Line No.` | [`Prod. Order Line`](#prod-order-line) | Line No. ile eşleşir; Status = Status; Prod. Order No. = Prod. Order No. |
| `Item No.` | [`Item`](08-stok.md#item) | No. ile eşleşir |
| `Unit of Measure Code` | [`Item Unit of Measure`](08-stok.md#item-unit-of-measure) | Code ile eşleşir; Item No. = Item No. |
| `Routing Link Code` | [`Routing Link`](#routing-link) | Code ile eşleşir |
| `Variant Code` | [`Item Variant`](08-stok.md#item-variant) | Code ile eşleşir; Item No. = Item No. |
| `Location Code` | [`Location`](08-stok.md#location) | Code ile eşleşir |
| `Shortcut Dimension 1 Code` | [`Dimension Value`](01-finans.md#dimension-value) | Code ile eşleşir; Global Dimension No. = 1 |
| `Shortcut Dimension 2 Code` | [`Dimension Value`](01-finans.md#dimension-value) | Code ile eşleşir; Global Dimension No. = 2 |
| `Bin Code` | [`Bin`](09-depo.md#bin) | Code ile eşleşir; Location Code = Location Code |
| `Supplied-by Line No.` | [`Prod. Order Line`](#prod-order-line) | Line No. ile eşleşir; Status = Status; Prod. Order No. = Prod. Order No.; Line No. = Supplied-by Line No. |
| `Dimension Set ID` | [`Dimension Set Entry`](01-finans.md#dimension-set-entry) | Dimension Set ID ile eşleşir |
| `Original Item No.` | [`Item`](08-stok.md#item) | No. ile eşleşir |
| `Original Variant Code` | [`Item Variant`](08-stok.md#item-variant) | Code ile eşleşir; Item No. = Original Item No. |
| `Sust. Account No.` | [`Sustainability Account`](27-surdurulebilirlik.md#sustainability-account) | No. ile eşleşir |
| `Sust. Account Category` | [`Sustain. Account Category`](27-surdurulebilirlik.md#sustain-account-category) | Code ile eşleşir |
| `Sust. Account Subcategory` | [`Sustain. Account Subcategory`](27-surdurulebilirlik.md#sustain-account-subcategory) | Code ile eşleşir; Category Code = Sust. Account Category |
| `Subc. Original Location Code` | [`Location`](08-stok.md#location) | Code ile eşleşir |
| `Subc. Orig. Bin Code` | [`Bin`](09-depo.md#bin) | anahtarla eşleşir |

## Prod. Order Routing Line

Üretim emrinin operasyonları

> Tablo numarası 5409. SQL adı: Business Central'da `[ŞİRKET ADI$Prod_ Order Routing Line$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$Prod_ Order Routing Line]`.

> Resmî eklentilerin eklediği alanlar listenin sonundadır; yalnızca eklenti kuruluysa bulunur. SQL'de sütun adının sonuna eklenti numarası gelir: Sustainability `$b3780cd9-f8f8-4a83-a4d5-0c2ad87b28af`; Subcontracting `$1f32a50d-0057-4b95-b5df-cc04d7e89470`.

**Birincil anahtar:** `Status`, `Prod. Order No.`, `Routing Reference No.`, `Routing No.`, `Operation No.`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Routing No.` | Code | 20 | Rota numarası | 1 |
| `Routing Reference No.` | Integer |  | Rota referans numarası | 3 |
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
| `Sequence No. (Forward)` | Integer |  | İleri sıra numarası | 50 |
| `Sequence No. (Backward)` | Integer |  | Geri sıra numarası | 51 |
| `Fixed Scrap Qty. (Accum.)` | Decimal |  | Birikimli sabit fire miktarı | 52 |
| `Scrap Factor % (Accumulated)` | Decimal |  | Birikimli fire oranı (%) | 53 |
| `Sequence No. (Actual)` | Integer |  | Sıra numarası (gerçekleşen) | 55 |
| `Direct Unit Cost` | Decimal |  | Doğrudan birim maliyet (alış fiyatı) | 56 |
| `Indirect Cost %` | Decimal |  | Dolaylı maliyet (%) | 57 |
| `Overhead Rate` | Decimal |  | Genel gider oranı | 58 |
| `Starting Time` | Time |  | Başlangıç saati | 70 |
| `Starting Date` | Date |  | Başlangıç tarihi | 71 |
| `Ending Time` | Time |  | Bitiş saati | 72 |
| `Ending Date` | Date |  | Bitiş tarihi | 73 |
| `Status` | Enum |  | Durum (0 Benzetim, 1 Planlandı, 2 Kesin planlandı, 3 Serbest bırakıldı, 4 Bitti) | 74 |
| `Prod. Order No.` | Code | 20 | Üretim emri numarası | 75 |
| `Unit Cost Calculation` | Enum |  | Birim maliyet hesabı (0 Süre, 1 Birim) | 76 |
| `Input Quantity` | Decimal |  | Girdi miktarı | 77 |
| `Critical Path` | Boolean |  | Kritik yol | 78 |
| `Routing Status` | Enum |  | Rota satırının durumu (0 boş, 1 Planlandı, 2 Sürüyor, 3 Bitti) | 79 |
| `Flushing Method` | Enum |  | Otomatik sarf yöntemi (0 Elle, 1 İleri, 2 Geri) | 81 |
| `Expected Operation Cost Amt.` | Decimal |  | Beklenen operasyon maliyeti | 90 |
| `Expected Capacity Need` | Decimal |  | Beklenen kapasite ihtiyacı | 91 |
| `Expected Capacity Ovhd. Cost` | Decimal |  | Beklenen kapasite genel gideri | 96 |
| `Starting Date-Time` | DateTime |  | Başlangıç zamanı | 98 |
| `Ending Date-Time` | DateTime |  | Bitiş zamanı | 99 |
| `Schedule Manually` | Boolean |  | Elle çizelgele | 100 |
| `Location Code` | Code | 10 | Lokasyon (depo) kodu | 101 |
| `Open Shop Floor Bin Code` | Code | 20 | Üretim alanı açık raf kodu | 7301 |
| `To-Production Bin Code` | Code | 20 | Üretime giden raf kodu | 7302 |
| `From-Production Bin Code` | Code | 20 | Üretimden çıkan raf kodu | 7303 |
| `Posted Output Quantity` | Decimal |  | Kaydedilen çıktı miktarı; FlowField, SQL'de yok, kaynağı Capacity Ledger Entry | 7304 |
| `Posted Scrap Quantity` | Decimal |  | Kaydedilen fire miktarı; FlowField, SQL'de yok, kaynağı Capacity Ledger Entry | 7305 |
| `Posted Run Time` | Decimal |  | Kaydedilen işlem süresi; FlowField, SQL'de yok, kaynağı Capacity Ledger Entry | 7306 |
| `Posted Setup Time` | Decimal |  | Kaydedilen hazırlık süresi; FlowField, SQL'de yok, kaynağı Capacity Ledger Entry | 7307 |
| `Sust. Account No.` | Code | 20 | Sürdürülebilirlik hesabı numarası; Sustainability eklentisi | 6210 |
| `Sust. Account Name` | Text | 100 | Sürdürülebilirlik hesabı adı; Sustainability eklentisi | 6211 |
| `Sust. Account Category` | Code | 20 | Sürdürülebilirlik hesabı kategorisi; Sustainability eklentisi | 6212 |
| `Sust. Account Subcategory` | Code | 20 | Sürdürülebilirlik hesabı alt kategorisi; Sustainability eklentisi | 6213 |
| `CO2e per Unit` | Decimal |  | Birim başına CO2 eşdeğeri; Sustainability eklentisi | 6214 |
| `Total CO2e` | Decimal |  | Toplam CO2 eşdeğeri; Sustainability eklentisi | 6215 |
| `Posted Total CO2e` | Decimal |  | Kaydedilmiş toplam CO2 eşdeğeri; Sustainability eklentisi | 6216 |
| `Vendor No. Subc. Price` | Code | 20 | Fasoncu fiyatının satıcı numarası; Subcontracting eklentisi | 20550 |
| `Subcontracting` | Boolean |  | Fason; FlowField, SQL'de yok, kaynağı Work Center; Subcontracting eklentisi | 20551 |
| `Transfer WIP Item` | Boolean |  | Yarı mamul transferi; Subcontracting eklentisi | 20560 |
| `WIP Qty. (Base) at Subc.` | Decimal |  | Fasoncudaki yarı mamul miktarı (temel birimde); FlowField, SQL'de yok, kaynağı Subcontractor WIP Ledger Entry; Subcontracting eklentisi | 20563 |
| `WIP Qty. (Base) in Transit` | Decimal |  | Yoldaki yarı mamul miktarı (temel birimde); FlowField, SQL'de yok, kaynağı Subcontractor WIP Ledger Entry; Subcontracting eklentisi | 20564 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `Routing No.` | [`Routing Header`](#routing-header) | No. ile eşleşir |
| `No.` | [`Work Center`](#work-center) | No. ile eşleşir; Type = Work Center iken |
| `No.` | [`Machine Center`](#machine-center) | No. ile eşleşir; Type = Machine Center iken |
| `Work Center No.` | [`Work Center`](#work-center) | No. ile eşleşir |
| `Work Center Group Code` | [`Work Center Group`](#work-center-group) | Code ile eşleşir |
| `Setup Time Unit of Meas. Code` | [`Capacity Unit of Measure`](#capacity-unit-of-measure) | Code ile eşleşir |
| `Run Time Unit of Meas. Code` | [`Capacity Unit of Measure`](#capacity-unit-of-measure) | Code ile eşleşir |
| `Wait Time Unit of Meas. Code` | [`Capacity Unit of Measure`](#capacity-unit-of-measure) | Code ile eşleşir |
| `Move Time Unit of Meas. Code` | [`Capacity Unit of Measure`](#capacity-unit-of-measure) | Code ile eşleşir |
| `Routing Link Code` | [`Routing Link`](#routing-link) | Code ile eşleşir |
| `Standard Task Code` | [`Standard Task`](#standard-task) | Code ile eşleşir |
| `Prod. Order No.` | [`Production Order`](#production-order) | No. ile eşleşir; Status = Status |
| `Sust. Account No.` | [`Sustainability Account`](27-surdurulebilirlik.md#sustainability-account) | No. ile eşleşir |
| `Sust. Account Category` | [`Sustain. Account Category`](27-surdurulebilirlik.md#sustain-account-category) | Code ile eşleşir |
| `Sust. Account Subcategory` | [`Sustain. Account Subcategory`](27-surdurulebilirlik.md#sustain-account-subcategory) | Code ile eşleşir; Category Code = Sust. Account Category |
| `Vendor No. Subc. Price` | [`Vendor`](03-satici.md#vendor) | No. ile eşleşir |

## Prod. Order Capacity Need

Üretim emirlerinin kapasite ihtiyacı

> Tablo numarası 5410. SQL adı: Business Central'da `[ŞİRKET ADI$Prod_ Order Capacity Need$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$Prod_ Order Capacity Need]`.

**Birincil anahtar:** `Status`, `Prod. Order No.`, `Requested Only`, `Routing No.`, `Routing Reference No.`, `Operation No.`, `Line No.`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Status` | Enum |  | Durum (0 Benzetim, 1 Planlandı, 2 Kesin planlandı, 3 Serbest bırakıldı, 4 Bitti) | 1 |
| `Prod. Order No.` | Code | 20 | Üretim emri numarası | 2 |
| `Routing No.` | Code | 20 | Rota numarası | 3 |
| `Line No.` | Integer |  | Satır numarası | 4 |
| `Operation No.` | Code | 10 | Operasyon numarası | 5 |
| `Type` | Enum |  | Tür (0 İş merkezi, 1 Makine) | 6 |
| `No.` | Code | 20 | Numara | 7 |
| `Work Center No.` | Code | 20 | İş merkezi numarası | 8 |
| `Work Center Group Code` | Code | 10 | İş merkezi grubu kodu | 9 |
| `Routing Reference No.` | Integer |  | Rota referans numarası | 10 |
| `Date` | Date |  | Tarih | 11 |
| `Starting Time` | Time |  | Başlangıç saati | 12 |
| `Ending Time` | Time |  | Bitiş saati | 13 |
| `Allocated Time` | Decimal |  | Ayrılan süre | 14 |
| `Send-Ahead Type` | Option |  | Önden gönderme türü (0 boş, 1 Girdi, 2 Çıktı, 3 İkisi) | 16 |
| `Time Type` | Enum |  | Süre türü (0 Hazırlık süresi, 1 İşlem süresi, 2 Bekleme süresi, 3 Taşıma süresi, 4 Kuyruk süresi) | 17 |
| `Needed Time` | Decimal |  | Gereken süre | 18 |
| `Needed Time (ms)` | Decimal |  | Gereken süre (milisaniye) | 19 |
| `Lot Size` | Decimal |  | Parti büyüklüğü | 21 |
| `Concurrent Capacities` | Decimal |  | Eşzamanlı kapasite sayısı | 22 |
| `Efficiency` | Decimal |  | Verim (%) | 23 |
| `Starting Date-Time` | DateTime |  | Başlangıç zamanı | 26 |
| `Ending Date-Time` | DateTime |  | Bitiş zamanı | 27 |
| `Worksheet Template Name` | Code | 10 | Çalışma sayfası şablonu adı | 31 |
| `Worksheet Batch Name` | Code | 10 | Çalışma sayfası grubu adı | 32 |
| `Worksheet Line No.` | Integer |  | Çalışma sayfası satır numarası | 33 |
| `Active` | Boolean |  | Etkin | 41 |
| `Requested Only` | Boolean |  | Yalnızca talep | 42 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `Prod. Order No.` | [`Production Order`](#production-order) | No. ile eşleşir; Status = Status |
| `Routing No.` | [`Routing Header`](#routing-header) | No. ile eşleşir |
| `No.` | [`Work Center`](#work-center) | No. ile eşleşir; Type = Work Center iken |
| `No.` | [`Machine Center`](#machine-center) | No. ile eşleşir; Type = Machine Center iken |
| `Work Center No.` | [`Work Center`](#work-center) | No. ile eşleşir |
| `Work Center Group Code` | [`Work Center Group`](#work-center-group) | Code ile eşleşir |
| `Worksheet Template Name` | [`Req. Wksh. Template`](11-planlama.md#req-wksh-template) | Name ile eşleşir |
| `Worksheet Batch Name` | [`Requisition Wksh. Name`](11-planlama.md#requisition-wksh-name) | Name ile eşleşir; Worksheet Template Name = Worksheet Template Name |
| `Worksheet Line No.` | [`Requisition Line`](11-planlama.md#requisition-line) | Line No. ile eşleşir; Worksheet Template Name = Worksheet Template Name; Journal Batch Name = Worksheet Batch Name |

## Prod. Order Comment Line

Üretim emri yorumları

> Tablo numarası 5414. SQL adı: Business Central'da `[ŞİRKET ADI$Prod_ Order Comment Line$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$Prod_ Order Comment Line]`.

**Birincil anahtar:** `Status`, `Prod. Order No.`, `Line No.`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Status` | Enum |  | Durum (0 Benzetim, 1 Planlandı, 2 Kesin planlandı, 3 Serbest bırakıldı, 4 Bitti) | 1 |
| `Prod. Order No.` | Code | 20 | Üretim emri numarası | 2 |
| `Line No.` | Integer |  | Satır numarası | 3 |
| `Date` | Date |  | Tarih | 4 |
| `Code` | Code | 10 | Kod | 5 |
| `Comment` | Text | 80 | Yorum | 6 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `Prod. Order No.` | [`Production Order`](#production-order) | No. ile eşleşir; Status = Status |

## Production BOM Header

Üretim ürün ağacı başlıkları (reçete)

> Tablo numarası 99000771. SQL adı: Business Central'da `[ŞİRKET ADI$Production BOM Header$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$Production BOM Header]`.

**Birincil anahtar:** `No.`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `No.` | Code | 20 | Üretim ürün ağacı numarası | 1 |
| `Description` | Text | 100 | Açıklama | 10 |
| `Description 2` | Text | 50 | Açıklamanın devamı | 11 |
| `Search Name` | Code | 100 | Arama adı | 12 |
| `Unit of Measure Code` | Code | 10 | Ölçü birimi kodu | 21 |
| `Low-Level Code` | Integer |  | Ürün ağacı en alt düzeyi | 22 |
| `Comment` | Boolean |  | Yorum var mı; FlowField, SQL'de yok, kaynağı Manufacturing Comment Line | 25 |
| `Creation Date` | Date |  | Oluşturma tarihi | 40 |
| `Last Date Modified` | Date |  | Son değişiklik tarihi | 43 |
| `Status` | Enum |  | Durum (0 Yeni, 1 Onaylandı, 2 Geliştiriliyor, 3 Kapandı) | 45 |
| `Version Nos.` | Code | 20 | Sürüm numara serisi | 50 |
| `No. Series` | Code | 20 | Numara serisi | 51 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `Unit of Measure Code` | [`Unit of Measure`](08-stok.md#unit-of-measure) | Code ile eşleşir |
| `Version Nos.` | [`No. Series`](20-genel.md#no-series) | Code ile eşleşir |
| `No. Series` | [`No. Series`](20-genel.md#no-series) | Code ile eşleşir |

## Production BOM Line

Üretim ürün ağacı satırları (reçete bileşenleri)

> Tablo numarası 99000772. SQL adı: Business Central'da `[ŞİRKET ADI$Production BOM Line$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$Production BOM Line]`.

> Resmî eklentilerin eklediği alanlar listenin sonundadır; yalnızca eklenti kuruluysa bulunur. SQL'de sütun adının sonuna eklenti numarası gelir: Sustainability `$b3780cd9-f8f8-4a83-a4d5-0c2ad87b28af`; Subcontracting `$1f32a50d-0057-4b95-b5df-cc04d7e89470`.

**Birincil anahtar:** `Production BOM No.`, `Version Code`, `Line No.`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Production BOM No.` | Code | 20 | Üretim ürün ağacı numarası | 1 |
| `Line No.` | Integer |  | Satır numarası | 2 |
| `Version Code` | Code | 20 | Sürüm kodu | 3 |
| `Type` | Enum |  | Tür (0 boş, 1 Stok, 2 Üretim ürün ağacı) | 10 |
| `No.` | Code | 20 | Numara | 11 |
| `Description` | Text | 100 | Açıklama | 12 |
| `Unit of Measure Code` | Code | 10 | Ölçü birimi kodu | 13 |
| `Quantity` | Decimal |  | Miktar | 14 |
| `Position` | Code | 10 | Montajdaki konumu | 15 |
| `Position 2` | Code | 10 | İkinci konum | 16 |
| `Position 3` | Code | 10 | Üçüncü konum | 17 |
| `Lead-Time Offset` | DateFormula |  | Tedarik süresi kaydırması | 18 |
| `Routing Link Code` | Code | 10 | Rota bağlantı kodu | 19 |
| `Scrap %` | Decimal |  | Fire (%) | 20 |
| `Variant Code` | Code | 10 | Varyant kodu | 21 |
| `Comment` | Boolean |  | Yorum var mı; FlowField, SQL'de yok, kaynağı Production BOM Comment Line | 22 |
| `Description 2` | Text | 50 | Açıklamanın devamı | 23 |
| `Starting Date` | Date |  | Başlangıç tarihi | 28 |
| `Ending Date` | Date |  | Bitiş tarihi | 29 |
| `Length` | Decimal |  | Uzunluk | 40 |
| `Width` | Decimal |  | Genişlik | 41 |
| `Weight` | Decimal |  | Ağırlık | 42 |
| `Depth` | Decimal |  | Derinlik | 43 |
| `Calculation Formula` | Enum |  | Miktar hesaplama formülü (0 boş, 1 Uzunluk, 2 Uzunluk x genişlik, 3 Uzunluk x genişlik x derinlik, 4 Ağırlık, 5 Sabit miktar) | 44 |
| `Quantity per` | Decimal |  | Birim başına miktar | 45 |
| `CO2e per Unit` | Decimal |  | Birim başına CO2 eşdeğeri; Sustainability eklentisi | 6210 |
| `CO2e Last Date Modified` | Date |  | CO2 eşdeğerinin son değiştiği tarih; Sustainability eklentisi | 6211 |
| `Component Supply Method` | Enum |  | Fasoncuya bileşen verme yöntemi; Subcontracting eklentisi | 20522 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `Production BOM No.` | [`Production BOM Header`](#production-bom-header) | No. ile eşleşir |
| `Version Code` | [`Production BOM Version`](#production-bom-version) | Version Code ile eşleşir; Production BOM No. = Production BOM No. |
| `No.` | [`Item`](08-stok.md#item) | No. ile eşleşir; Type = Item iken |
| `No.` | [`Production BOM Header`](#production-bom-header) | No. ile eşleşir; Type = Production BOM iken |
| `Unit of Measure Code` | [`Item Unit of Measure`](08-stok.md#item-unit-of-measure) | Code ile eşleşir; Item No. = No.; Type = Item iken |
| `Unit of Measure Code` | [`Unit of Measure`](08-stok.md#unit-of-measure) | Code ile eşleşir; Type = Production BOM iken |
| `Routing Link Code` | [`Routing Link`](#routing-link) | Code ile eşleşir |
| `Variant Code` | [`Item Variant`](08-stok.md#item-variant) | Code ile eşleşir; Item No. = No.; Type = Item iken |

## Production BOM Version

Üretim ürün ağacı sürümleri

> Tablo numarası 99000779. SQL adı: Business Central'da `[ŞİRKET ADI$Production BOM Version$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$Production BOM Version]`.

**Birincil anahtar:** `Production BOM No.`, `Version Code`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Production BOM No.` | Code | 20 | Üretim ürün ağacı numarası | 1 |
| `Version Code` | Code | 20 | Sürüm kodu | 2 |
| `Description` | Text | 100 | Açıklama | 3 |
| `Starting Date` | Date |  | Başlangıç tarihi | 10 |
| `Unit of Measure Code` | Code | 10 | Ölçü birimi kodu | 21 |
| `Last Date Modified` | Date |  | Son değişiklik tarihi | 22 |
| `Status` | Enum |  | Durum (0 Yeni, 1 Onaylandı, 2 Geliştiriliyor, 3 Kapandı) | 45 |
| `No. Series` | Code | 20 | Numara serisi | 50 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `Production BOM No.` | [`Production BOM Header`](#production-bom-header) | No. ile eşleşir |
| `Unit of Measure Code` | [`Unit of Measure`](08-stok.md#unit-of-measure) | Code ile eşleşir |
| `No. Series` | [`No. Series`](20-genel.md#no-series) | Code ile eşleşir |

## Routing Header

Rota başlıkları

> Tablo numarası 99000763. SQL adı: Business Central'da `[ŞİRKET ADI$Routing Header$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$Routing Header]`.

**Birincil anahtar:** `No.`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `No.` | Code | 20 | Rota numarası | 1 |
| `Description` | Text | 100 | Açıklama | 2 |
| `Description 2` | Text | 50 | Açıklamanın devamı | 3 |
| `Search Description` | Code | 100 | Arama açıklaması | 4 |
| `Last Date Modified` | Date |  | Son değişiklik tarihi | 10 |
| `Comment` | Boolean |  | Yorum var mı; FlowField, SQL'de yok, kaynağı Manufacturing Comment Line | 12 |
| `Status` | Enum |  | Durum (0 Yeni, 1 Onaylandı, 2 Geliştiriliyor, 3 Kapandı) | 20 |
| `Type` | Option |  | Tür (0 Seri, 1 Paralel) | 21 |
| `Version Nos.` | Code | 20 | Sürüm numara serisi | 50 |
| `No. Series` | Code | 20 | Numara serisi | 51 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `Version Nos.` | [`No. Series`](20-genel.md#no-series) | Code ile eşleşir |
| `No. Series` | [`No. Series`](20-genel.md#no-series) | Code ile eşleşir |

## Routing Line

Rota operasyonları

> Tablo numarası 99000764. SQL adı: Business Central'da `[ŞİRKET ADI$Routing Line$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$Routing Line]`.

> Resmî eklentilerin eklediği alanlar listenin sonundadır; yalnızca eklenti kuruluysa bulunur. SQL'de sütun adının sonuna eklenti numarası gelir: Sustainability `$b3780cd9-f8f8-4a83-a4d5-0c2ad87b28af`; Subcontracting `$1f32a50d-0057-4b95-b5df-cc04d7e89470`.

**Birincil anahtar:** `Routing No.`, `Version Code`, `Operation No.`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Routing No.` | Code | 20 | Rota numarası | 1 |
| `Version Code` | Code | 20 | Sürüm kodu | 2 |
| `Operation No.` | Code | 10 | Operasyon numarası | 4 |
| `Next Operation No.` | Code | 30 | Sonraki operasyon numarası | 5 |
| `Previous Operation No.` | Code | 30 | Önceki operasyon numarası | 6 |
| `Type` | Enum |  | Tür (0 İş merkezi, 1 Makine, 2 boş) | 7 |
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
| `Comment` | Boolean |  | Yorum var mı; FlowField, SQL'de yok, kaynağı Routing Comment Line | 45 |
| `Sequence No. (Forward)` | Integer |  | İleri sıra numarası | 50 |
| `Sequence No. (Backward)` | Integer |  | Geri sıra numarası | 51 |
| `Fixed Scrap Qty. (Accum.)` | Decimal |  | Birikimli sabit fire miktarı | 52 |
| `Scrap Factor % (Accumulated)` | Decimal |  | Birikimli fire oranı (%) | 53 |
| `CO2e per Unit` | Decimal |  | Birim başına CO2 eşdeğeri; Sustainability eklentisi | 6210 |
| `CO2e Last Date Modified` | Date |  | CO2 eşdeğerinin son değiştiği tarih; Sustainability eklentisi | 6211 |
| `Subcontracting` | Boolean |  | Fason; FlowField, SQL'de yok, kaynağı Work Center; Subcontracting eklentisi | 20551 |
| `Transfer WIP Item` | Boolean |  | Yarı mamul transferi; Subcontracting eklentisi | 20560 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `Routing No.` | [`Routing Header`](#routing-header) | No. ile eşleşir |
| `Version Code` | [`Routing Version`](#routing-version) | Version Code ile eşleşir; Routing No. = Routing No. |
| `No.` | [`Work Center`](#work-center) | No. ile eşleşir; Type = Work Center iken |
| `No.` | [`Machine Center`](#machine-center) | No. ile eşleşir; Type = Machine Center iken |
| `Work Center No.` | [`Work Center`](#work-center) | No. ile eşleşir |
| `Work Center Group Code` | [`Work Center Group`](#work-center-group) | Code ile eşleşir |
| `Setup Time Unit of Meas. Code` | [`Capacity Unit of Measure`](#capacity-unit-of-measure) | Code ile eşleşir |
| `Run Time Unit of Meas. Code` | [`Capacity Unit of Measure`](#capacity-unit-of-measure) | Code ile eşleşir |
| `Wait Time Unit of Meas. Code` | [`Capacity Unit of Measure`](#capacity-unit-of-measure) | Code ile eşleşir |
| `Move Time Unit of Meas. Code` | [`Capacity Unit of Measure`](#capacity-unit-of-measure) | Code ile eşleşir |
| `Routing Link Code` | [`Routing Link`](#routing-link) | Code ile eşleşir |
| `Standard Task Code` | [`Standard Task`](#standard-task) | Code ile eşleşir |

## Routing Version

Rota sürümleri

> Tablo numarası 99000786. SQL adı: Business Central'da `[ŞİRKET ADI$Routing Version$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$Routing Version]`.

**Birincil anahtar:** `Routing No.`, `Version Code`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Routing No.` | Code | 20 | Rota numarası | 1 |
| `Version Code` | Code | 20 | Sürüm kodu | 2 |
| `Description` | Text | 100 | Açıklama | 3 |
| `Starting Date` | Date |  | Başlangıç tarihi | 10 |
| `Status` | Enum |  | Durum (0 Yeni, 1 Onaylandı, 2 Geliştiriliyor, 3 Kapandı) | 20 |
| `Type` | Option |  | Tür (0 Seri, 1 Paralel) | 21 |
| `Last Date Modified` | Date |  | Son değişiklik tarihi | 22 |
| `No. Series` | Code | 20 | Numara serisi | 50 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `Routing No.` | [`Routing Header`](#routing-header) | No. ile eşleşir |
| `No. Series` | [`No. Series`](20-genel.md#no-series) | Code ile eşleşir |

## Routing Link

Bileşeni operasyona bağlayan kodlar

> Tablo numarası 99000777. SQL adı: Business Central'da `[ŞİRKET ADI$Routing Link$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$Routing Link]`.

**Birincil anahtar:** `Code`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Code` | Code | 10 | Kod | 1 |
| `Description` | Text | 100 | Açıklama | 2 |

## Work Center

İş merkezleri

> Tablo numarası 99000754. SQL adı: Business Central'da `[ŞİRKET ADI$Work Center$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$Work Center]`.

> Resmî eklentilerin eklediği alanlar listenin sonundadır; yalnızca eklenti kuruluysa bulunur. SQL'de sütun adının sonuna eklenti numarası gelir: Sustainability `$b3780cd9-f8f8-4a83-a4d5-0c2ad87b28af`.

**Birincil anahtar:** `No.`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `No.` | Code | 20 | İş merkezi numarası | 1 |
| `Name` | Text | 100 | Ad | 3 |
| `Search Name` | Code | 100 | Arama adı | 4 |
| `Name 2` | Text | 50 | Adın devamı | 5 |
| `Address` | Text | 100 | Adres | 6 |
| `Address 2` | Text | 50 | Adresin devamı | 7 |
| `City` | Text | 30 | İl/ilçe | 8 |
| `Post Code` | Code | 20 | Posta kodu | 9 |
| `Alternate Work Center` | Code | 20 | Alternatif iş merkezi | 12 |
| `Work Center Group Code` | Code | 10 | İş merkezi grubu kodu | 14 |
| `Global Dimension 1 Code` | Code | 20 | 1. genel boyut değeri kodu | 16 |
| `Global Dimension 2 Code` | Code | 20 | 2. genel boyut değeri kodu | 17 |
| `Subcontractor No.` | Code | 20 | Fasoncu (satıcı) numarası | 18 |
| `Direct Unit Cost` | Decimal |  | Doğrudan birim maliyet (alış fiyatı) | 19 |
| `Indirect Cost %` | Decimal |  | Dolaylı maliyet (%) | 20 |
| `Unit Cost` | Decimal |  | Birim maliyet | 21 |
| `Queue Time` | Decimal |  | Kuyruk süresi | 22 |
| `Queue Time Unit of Meas. Code` | Code | 10 | Kuyruk süresi birimi | 23 |
| `Last Date Modified` | Date |  | Son değişiklik tarihi | 26 |
| `Comment` | Boolean |  | Yorum var mı; FlowField, SQL'de yok, kaynağı Manufacturing Comment Line | 27 |
| `Unit of Measure Code` | Code | 10 | Ölçü birimi kodu | 30 |
| `Capacity` | Decimal |  | Kapasite | 31 |
| `Efficiency` | Decimal |  | Verim (%) | 32 |
| `Maximum Efficiency` | Decimal |  | En çok verim (%) | 33 |
| `Minimum Efficiency` | Decimal |  | En az verim (%) | 34 |
| `Calendar Rounding Precision` | Decimal |  | Takvim yuvarlama hassasiyeti | 35 |
| `Simulation Type` | Option |  | Benzetim türü (0 Taşır, 1 Gerekirse taşır, 2 Kritik) | 36 |
| `Shop Calendar Code` | Code | 10 | Üretim takvimi kodu | 37 |
| `Blocked` | Boolean |  | Bloke | 38 |
| `Date Filter` | Date |  | Tarih süzgeci; FlowFilter, SQL'de yok | 39 |
| `Work Shift Filter` | Code | 10 | Vardiya süzgeci; FlowFilter, SQL'de yok | 40 |
| `Capacity (Total)` | Decimal |  | Toplam kapasite; FlowField, SQL'de yok, kaynağı Calendar Entry | 41 |
| `Capacity (Effective)` | Decimal |  | Etkin kapasite; FlowField, SQL'de yok, kaynağı Calendar Entry | 42 |
| `Prod. Order Need (Qty.)` | Decimal |  | Üretim emri kapasite ihtiyacı; FlowField, SQL'de yok, kaynağı Prod. Order Capacity Need | 44 |
| `Prod. Order Need Amount` | Decimal |  | Üretim emri kapasite ihtiyacı tutarı; FlowField, SQL'de yok, kaynağı Prod. Order Routing Line | 45 |
| `Prod. Order Status Filter` | Enum |  | Üretim emri durumu süzgeci (0 Benzetim, 1 Planlandı, 2 Kesin planlandı, 3 Serbest bırakıldı, 4 Bitti); FlowFilter, SQL'de yok | 47 |
| `Unit Cost Calculation` | Enum |  | Birim maliyet hesabı (0 Süre, 1 Birim) | 50 |
| `Specific Unit Cost` | Boolean |  | Operasyona özel birim maliyet | 51 |
| `Consolidated Calendar` | Boolean |  | Birleştirilmiş takvim | 52 |
| `Flushing Method` | Enum |  | Otomatik sarf yöntemi (0 Elle, 1 İleri, 2 Geri) | 53 |
| `No. Series` | Code | 20 | Numara serisi | 80 |
| `Overhead Rate` | Decimal |  | Genel gider oranı | 81 |
| `Gen. Prod. Posting Group` | Code | 20 | Genel ürün muhasebe grubu | 82 |
| `County` | Text | 30 | Bölge/eyalet | 83 |
| `Country/Region Code` | Code | 10 | Ülke/bölge kodu | 84 |
| `Location Code` | Code | 10 | Lokasyon (depo) kodu | 7300 |
| `Open Shop Floor Bin Code` | Code | 20 | Üretim alanı açık raf kodu | 7301 |
| `To-Production Bin Code` | Code | 20 | Üretime giden raf kodu | 7302 |
| `From-Production Bin Code` | Code | 20 | Üretimden çıkan raf kodu | 7303 |
| `Calendar Entries Avail. Until` | Date |  | Takvimin hesaplandığı son tarih; FlowField, SQL'de yok, kaynağı Calendar Entry | 7304 |
| `Default Sust. Account` | Code | 20 | Varsayılan sürdürülebilirlik hesabı; Sustainability eklentisi | 6210 |
| `Default CO2 Emission` | Decimal |  | Varsayılan CO2 emisyonu; Sustainability eklentisi | 6211 |
| `Default CH4 Emission` | Decimal |  | Varsayılan CH4 emisyonu; Sustainability eklentisi | 6212 |
| `Default N2O Emission` | Decimal |  | Varsayılan N2O emisyonu; Sustainability eklentisi | 6213 |
| `CO2e per Unit` | Decimal |  | Birim başına CO2 eşdeğeri; Sustainability eklentisi | 6214 |
| `CO2e Last Date Modified` | Date |  | CO2 eşdeğerinin son değiştiği tarih; Sustainability eklentisi | 6215 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `City` | [`Post Code`](20-genel.md#post-code) | City ile eşleşir; Country/Region Code = '' iken |
| `Post Code` | [`Post Code`](20-genel.md#post-code) | anahtarla eşleşir; Country/Region Code = '' iken |
| `Alternate Work Center` | [`Work Center`](#work-center) | No. ile eşleşir |
| `Work Center Group Code` | [`Work Center Group`](#work-center-group) | Code ile eşleşir |
| `Global Dimension 1 Code` | [`Dimension Value`](01-finans.md#dimension-value) | Code ile eşleşir; Global Dimension No. = 1 |
| `Global Dimension 2 Code` | [`Dimension Value`](01-finans.md#dimension-value) | Code ile eşleşir; Global Dimension No. = 2 |
| `Subcontractor No.` | [`Vendor`](03-satici.md#vendor) | No. ile eşleşir |
| `Queue Time Unit of Meas. Code` | [`Capacity Unit of Measure`](#capacity-unit-of-measure) | Code ile eşleşir |
| `Unit of Measure Code` | [`Capacity Unit of Measure`](#capacity-unit-of-measure) | Code ile eşleşir |
| `Shop Calendar Code` | [`Shop Calendar`](#shop-calendar) | Code ile eşleşir |
| `No. Series` | [`No. Series`](20-genel.md#no-series) | Code ile eşleşir |
| `Gen. Prod. Posting Group` | [`Gen. Product Posting Group`](01-finans.md#gen-product-posting-group) | Code ile eşleşir |
| `Country/Region Code` | [`Country/Region`](20-genel.md#countryregion) | Code ile eşleşir |
| `Location Code` | [`Location`](08-stok.md#location) | Code ile eşleşir |
| `Open Shop Floor Bin Code` | [`Bin`](09-depo.md#bin) | Code ile eşleşir; Location Code = Location Code |
| `To-Production Bin Code` | [`Bin`](09-depo.md#bin) | Code ile eşleşir; Location Code = Location Code |
| `From-Production Bin Code` | [`Bin`](09-depo.md#bin) | Code ile eşleşir; Location Code = Location Code |
| `Default Sust. Account` | [`Sustainability Account`](27-surdurulebilirlik.md#sustainability-account) | No. ile eşleşir |

## Work Center Group

İş merkezi grupları

> Tablo numarası 99000756. SQL adı: Business Central'da `[ŞİRKET ADI$Work Center Group$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$Work Center Group]`.

**Birincil anahtar:** `Code`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Code` | Code | 10 | Kod | 1 |
| `Name` | Text | 50 | Ad | 2 |
| `Date Filter` | Date |  | Tarih süzgeci; FlowFilter, SQL'de yok | 20 |
| `Work Shift Filter` | Code | 10 | Vardiya süzgeci; FlowFilter, SQL'de yok | 21 |
| `Capacity (Total)` | Decimal |  | Toplam kapasite; FlowField, SQL'de yok, kaynağı Calendar Entry | 22 |
| `Capacity (Effective)` | Decimal |  | Etkin kapasite; FlowField, SQL'de yok, kaynağı Calendar Entry | 23 |
| `Prod. Order Need (Qty.)` | Decimal |  | Üretim emri kapasite ihtiyacı; FlowField, SQL'de yok, kaynağı Prod. Order Capacity Need | 24 |
| `Prod. Order Status Filter` | Enum |  | Üretim emri durumu süzgeci (0 Benzetim, 1 Planlandı, 2 Kesin planlandı, 3 Serbest bırakıldı, 4 Bitti); FlowFilter, SQL'de yok | 47 |

## Machine Center

Makineler

> Tablo numarası 99000758. SQL adı: Business Central'da `[ŞİRKET ADI$Machine Center$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$Machine Center]`.

> Resmî eklentilerin eklediği alanlar listenin sonundadır; yalnızca eklenti kuruluysa bulunur. SQL'de sütun adının sonuna eklenti numarası gelir: Sustainability `$b3780cd9-f8f8-4a83-a4d5-0c2ad87b28af`.

**Birincil anahtar:** `No.`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `No.` | Code | 20 | Makine numarası | 1 |
| `Name` | Text | 100 | Ad | 3 |
| `Search Name` | Code | 100 | Arama adı | 4 |
| `Name 2` | Text | 50 | Adın devamı | 5 |
| `Address` | Text | 100 | Adres | 6 |
| `Address 2` | Text | 50 | Adresin devamı | 7 |
| `City` | Text | 30 | İl/ilçe | 8 |
| `Post Code` | Code | 20 | Posta kodu | 9 |
| `Work Center No.` | Code | 20 | İş merkezi numarası | 14 |
| `Direct Unit Cost` | Decimal |  | Doğrudan birim maliyet (alış fiyatı) | 19 |
| `Indirect Cost %` | Decimal |  | Dolaylı maliyet (%) | 20 |
| `Unit Cost` | Decimal |  | Birim maliyet | 21 |
| `Queue Time` | Decimal |  | Kuyruk süresi | 22 |
| `Queue Time Unit of Meas. Code` | Code | 10 | Kuyruk süresi birimi | 23 |
| `Last Date Modified` | Date |  | Son değişiklik tarihi | 26 |
| `Comment` | Boolean |  | Yorum var mı; FlowField, SQL'de yok, kaynağı Manufacturing Comment Line | 27 |
| `Capacity` | Decimal |  | Kapasite | 31 |
| `Efficiency` | Decimal |  | Verim (%) | 32 |
| `Maximum Efficiency` | Decimal |  | En çok verim (%) | 33 |
| `Minimum Efficiency` | Decimal |  | En az verim (%) | 34 |
| `Blocked` | Boolean |  | Bloke | 38 |
| `Date Filter` | Date |  | Tarih süzgeci; FlowFilter, SQL'de yok | 39 |
| `Work Shift Filter` | Code | 10 | Vardiya süzgeci; FlowFilter, SQL'de yok | 40 |
| `Capacity (Total)` | Decimal |  | Toplam kapasite; FlowField, SQL'de yok, kaynağı Calendar Entry | 41 |
| `Capacity (Effective)` | Decimal |  | Etkin kapasite; FlowField, SQL'de yok, kaynağı Calendar Entry | 42 |
| `Prod. Order Need (Qty.)` | Decimal |  | Üretim emri kapasite ihtiyacı; FlowField, SQL'de yok, kaynağı Prod. Order Capacity Need | 44 |
| `Prod. Order Need Amount` | Decimal |  | Üretim emri kapasite ihtiyacı tutarı; FlowField, SQL'de yok, kaynağı Prod. Order Routing Line | 45 |
| `Prod. Order Status Filter` | Enum |  | Üretim emri durumu süzgeci (0 Benzetim, 1 Planlandı, 2 Kesin planlandı, 3 Serbest bırakıldı, 4 Bitti); FlowFilter, SQL'de yok | 47 |
| `Setup Time` | Decimal |  | Hazırlık süresi | 50 |
| `Wait Time` | Decimal |  | Bekleme süresi | 52 |
| `Move Time` | Decimal |  | Taşıma süresi | 53 |
| `Fixed Scrap Quantity` | Decimal |  | Sabit fire miktarı | 54 |
| `Scrap %` | Decimal |  | Fire (%) | 55 |
| `Setup Time Unit of Meas. Code` | Code | 10 | Hazırlık süresi birimi | 56 |
| `Wait Time Unit of Meas. Code` | Code | 10 | Bekleme süresi birimi | 57 |
| `Send-Ahead Quantity` | Decimal |  | Önden gönderme miktarı | 58 |
| `Move Time Unit of Meas. Code` | Code | 10 | Taşıma süresi birimi | 59 |
| `Flushing Method` | Enum |  | Otomatik sarf yöntemi (0 Elle, 1 İleri, 2 Geri) | 60 |
| `Minimum Process Time` | Decimal |  | En az işlem süresi | 62 |
| `Maximum Process Time` | Decimal |  | En çok işlem süresi | 63 |
| `Concurrent Capacities` | Decimal |  | Eşzamanlı kapasite sayısı | 64 |
| `Item Filter` | Code | 20 | Stok süzgeci; FlowFilter, SQL'de yok | 65 |
| `Stop Code Filter` | Code | 10 | Duruş kodu süzgeci; FlowFilter, SQL'de yok | 66 |
| `Scrap Code Filter` | Code | 10 | Fire kodu süzgeci; FlowFilter, SQL'de yok | 67 |
| `No. Series` | Code | 20 | Numara serisi | 80 |
| `Overhead Rate` | Decimal |  | Genel gider oranı | 81 |
| `Gen. Prod. Posting Group` | Code | 20 | Genel ürün muhasebe grubu | 82 |
| `County` | Text | 30 | Bölge/eyalet | 83 |
| `Country/Region Code` | Code | 10 | Ülke/bölge kodu | 84 |
| `Location Code` | Code | 10 | Lokasyon (depo) kodu | 7300 |
| `Open Shop Floor Bin Code` | Code | 20 | Üretim alanı açık raf kodu | 7301 |
| `To-Production Bin Code` | Code | 20 | Üretime giden raf kodu | 7302 |
| `From-Production Bin Code` | Code | 20 | Üretimden çıkan raf kodu | 7303 |
| `Calendar Entries Avail. Until` | Date |  | Takvimin hesaplandığı son tarih; FlowField, SQL'de yok, kaynağı Calendar Entry | 7304 |
| `Default Sust. Account` | Code | 20 | Varsayılan sürdürülebilirlik hesabı; Sustainability eklentisi | 6210 |
| `Default CO2 Emission` | Decimal |  | Varsayılan CO2 emisyonu; Sustainability eklentisi | 6211 |
| `Default CH4 Emission` | Decimal |  | Varsayılan CH4 emisyonu; Sustainability eklentisi | 6212 |
| `Default N2O Emission` | Decimal |  | Varsayılan N2O emisyonu; Sustainability eklentisi | 6213 |
| `CO2e per Unit` | Decimal |  | Birim başına CO2 eşdeğeri; Sustainability eklentisi | 6214 |
| `CO2e Last Date Modified` | Date |  | CO2 eşdeğerinin son değiştiği tarih; Sustainability eklentisi | 6215 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `City` | [`Post Code`](20-genel.md#post-code) | City ile eşleşir; Country/Region Code = '' iken |
| `Post Code` | [`Post Code`](20-genel.md#post-code) | anahtarla eşleşir; Country/Region Code = '' iken |
| `Work Center No.` | [`Work Center`](#work-center) | No. ile eşleşir |
| `Queue Time Unit of Meas. Code` | [`Capacity Unit of Measure`](#capacity-unit-of-measure) | Code ile eşleşir |
| `Setup Time Unit of Meas. Code` | [`Capacity Unit of Measure`](#capacity-unit-of-measure) | Code ile eşleşir |
| `Wait Time Unit of Meas. Code` | [`Capacity Unit of Measure`](#capacity-unit-of-measure) | Code ile eşleşir |
| `Move Time Unit of Meas. Code` | [`Capacity Unit of Measure`](#capacity-unit-of-measure) | Code ile eşleşir |
| `No. Series` | [`No. Series`](20-genel.md#no-series) | Code ile eşleşir |
| `Gen. Prod. Posting Group` | [`Gen. Product Posting Group`](01-finans.md#gen-product-posting-group) | Code ile eşleşir |
| `Country/Region Code` | [`Country/Region`](20-genel.md#countryregion) | Code ile eşleşir |
| `Location Code` | [`Location`](08-stok.md#location) | Code ile eşleşir |
| `Open Shop Floor Bin Code` | [`Bin`](09-depo.md#bin) | Code ile eşleşir; Location Code = Location Code |
| `To-Production Bin Code` | [`Bin`](09-depo.md#bin) | Code ile eşleşir; Location Code = Location Code |
| `From-Production Bin Code` | [`Bin`](09-depo.md#bin) | Code ile eşleşir; Location Code = Location Code |
| `Default Sust. Account` | [`Sustainability Account`](27-surdurulebilirlik.md#sustainability-account) | No. ile eşleşir |

## Capacity Ledger Entry

Kapasite hareketleri (çalışma, duruş, çıktı)

> Tablo numarası 5832. SQL adı: Business Central'da `[ŞİRKET ADI$Capacity Ledger Entry$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$Capacity Ledger Entry]`.

> Resmî eklentilerin eklediği alanlar listenin sonundadır; yalnızca eklenti kuruluysa bulunur. SQL'de sütun adının sonuna eklenti numarası gelir: Sustainability `$b3780cd9-f8f8-4a83-a4d5-0c2ad87b28af`; Subcontracting `$1f32a50d-0057-4b95-b5df-cc04d7e89470`.

**Birincil anahtar:** `Entry No.`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Entry No.` | Integer |  | Kayıt numarası | 1 |
| `No.` | Code | 20 | Numara | 2 |
| `Posting Date` | Date |  | Kayıt (muhasebeleştirme) tarihi | 3 |
| `Type` | Enum |  | Tür (0 İş merkezi, 1 Makine, 2 boş, 3 Kaynak) | 4 |
| `Document No.` | Code | 20 | Belge numarası | 6 |
| `Description` | Text | 100 | Açıklama | 7 |
| `Quantity` | Decimal |  | Miktar | 10 |
| `Invoiced Quantity` | Decimal |  | Faturalanan miktar | 15 |
| `Item Register No.` | Integer |  | Stok kayıt defteri numarası | 20 |
| `SIFT Bucket No.` | Integer |  | Toplam (SIFT) kovası numarası | 21 |
| `Cap. Unit of Measure Code` | Code | 10 | Kapasite ölçü birimi kodu | 28 |
| `Qty. per Cap. Unit of Measure` | Decimal |  | Kapasite ölçü birimindeki temel miktar | 29 |
| `Global Dimension 1 Code` | Code | 20 | 1. genel boyut değeri kodu | 33 |
| `Global Dimension 2 Code` | Code | 20 | 2. genel boyut değeri kodu | 34 |
| `Completely Invoiced` | Boolean |  | Tamamı faturalandı | 42 |
| `Item No.` | Code | 20 | Stok numarası | 56 |
| `Variant Code` | Code | 10 | Varyant kodu | 57 |
| `Unit of Measure Code` | Code | 10 | Ölçü birimi kodu | 58 |
| `Qty. per Unit of Measure` | Decimal |  | Ölçü birimindeki temel miktar | 59 |
| `Document Date` | Date |  | Belge tarihi | 60 |
| `External Document No.` | Code | 35 | Dış belge numarası | 61 |
| `Direct Cost` | Decimal |  | Doğrudan maliyet; FlowField, SQL'de yok, kaynağı Value Entry | 71 |
| `Overhead Cost` | Decimal |  | Genel gider maliyeti; FlowField, SQL'de yok, kaynağı Value Entry | 72 |
| `Direct Cost (ACY)` | Decimal |  | Doğrudan maliyet, ek raporlama para biriminde; FlowField, SQL'de yok, kaynağı Value Entry | 76 |
| `Overhead Cost (ACY)` | Decimal |  | Genel gider maliyeti, ek raporlama para biriminde; FlowField, SQL'de yok, kaynağı Value Entry | 77 |
| `Subcontracting` | Boolean |  | Fason | 78 |
| `Reversed` | Boolean |  | Ters kaydı yapıldı | 87 |
| `Reversed by Entry No.` | Integer |  | Bu kaydı ters çeviren kayıt numarası | 88 |
| `Reversed Entry No.` | Integer |  | Ters çevrilen kayıt numarası | 89 |
| `Order Type` | Enum |  | Emir türü (0 boş, 1 Üretim, 2 Transfer, 3 Servis, 4 Montaj) | 90 |
| `Order No.` | Code | 20 | Sipariş numarası | 91 |
| `Order Line No.` | Integer |  | Sipariş satır numarası | 92 |
| `Dimension Set ID` | Integer |  | Boyut kümesi numarası | 480 |
| `Shortcut Dimension 3 Code` | Code | 20 | 3. kısayol boyutu değeri kodu; FlowField, SQL'de yok, kaynağı Dimension Set Entry | 481 |
| `Shortcut Dimension 4 Code` | Code | 20 | 4. kısayol boyutu değeri kodu; FlowField, SQL'de yok, kaynağı Dimension Set Entry | 482 |
| `Shortcut Dimension 5 Code` | Code | 20 | 5. kısayol boyutu değeri kodu; FlowField, SQL'de yok, kaynağı Dimension Set Entry | 483 |
| `Shortcut Dimension 6 Code` | Code | 20 | 6. kısayol boyutu değeri kodu; FlowField, SQL'de yok, kaynağı Dimension Set Entry | 484 |
| `Shortcut Dimension 7 Code` | Code | 20 | 7. kısayol boyutu değeri kodu; FlowField, SQL'de yok, kaynağı Dimension Set Entry | 485 |
| `Shortcut Dimension 8 Code` | Code | 20 | 8. kısayol boyutu değeri kodu; FlowField, SQL'de yok, kaynağı Dimension Set Entry | 486 |
| `Operation No.` | Code | 10 | Operasyon numarası | 8 |
| `Work Center No.` | Code | 20 | İş merkezi numarası | 9 |
| `Setup Time` | Decimal |  | Hazırlık süresi | 11 |
| `Run Time` | Decimal |  | İşlem süresi | 12 |
| `Stop Time` | Decimal |  | Duruş süresi | 13 |
| `Output Quantity` | Decimal |  | Çıktı miktarı | 16 |
| `Scrap Quantity` | Decimal |  | Fire miktarı | 17 |
| `Concurrent Capacity` | Decimal |  | Eşzamanlı kapasite | 19 |
| `Last Output Line` | Boolean |  | Son çıktı satırı | 39 |
| `Starting Time` | Time |  | Başlangıç saati | 43 |
| `Ending Time` | Time |  | Bitiş saati | 44 |
| `Routing No.` | Code | 20 | Rota numarası | 52 |
| `Routing Reference No.` | Integer |  | Rota referans numarası | 53 |
| `Stop Code` | Code | 10 | Duruş kodu | 65 |
| `Scrap Code` | Code | 10 | Fire kodu | 66 |
| `Work Center Group Code` | Code | 10 | İş merkezi grubu kodu | 68 |
| `Work Shift Code` | Code | 10 | Vardiya kodu | 69 |
| `Sust. Account No.` | Code | 20 | Sürdürülebilirlik hesabı numarası; Sustainability eklentisi | 6210 |
| `Sust. Account Name` | Text | 100 | Sürdürülebilirlik hesabı adı; Sustainability eklentisi | 6211 |
| `Sust. Account Category` | Code | 20 | Sürdürülebilirlik hesabı kategorisi; Sustainability eklentisi | 6212 |
| `Sust. Account Subcategory` | Code | 20 | Sürdürülebilirlik hesabı alt kategorisi; Sustainability eklentisi | 6213 |
| `CO2e per Unit` | Decimal |  | Birim başına CO2 eşdeğeri; Sustainability eklentisi | 6214 |
| `Total CO2e` | Decimal |  | Toplam CO2 eşdeğeri; Sustainability eklentisi | 6215 |
| `Subc. Subcontractor No.` | Code | 20 | Fasoncu satıcı numarası; Subcontracting eklentisi | 20500 |
| `Subc. Purch. Order No.` | Code | 20 | Fason satınalma siparişi numarası; Subcontracting eklentisi | 20512 |
| `Subc. Purch. Order Line No.` | Integer |  | Fason satınalma siparişi satır numarası; Subcontracting eklentisi | 20513 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `No.` | [`Resource`](12-proje-kaynak.md#resource) | No. ile eşleşir; Type = Resource iken |
| `No.` | [`Machine Center`](#machine-center) | No. ile eşleşir; Type = Machine Center iken |
| `No.` | [`Work Center`](#work-center) | No. ile eşleşir; Type = Work Center iken |
| `Item Register No.` | [`Item Register`](08-stok.md#item-register) | No. ile eşleşir |
| `Cap. Unit of Measure Code` | [`Capacity Unit of Measure`](#capacity-unit-of-measure) | Code ile eşleşir |
| `Global Dimension 1 Code` | [`Dimension Value`](01-finans.md#dimension-value) | Code ile eşleşir; Global Dimension No. = 1 |
| `Global Dimension 2 Code` | [`Dimension Value`](01-finans.md#dimension-value) | Code ile eşleşir; Global Dimension No. = 2 |
| `Item No.` | [`Item`](08-stok.md#item) | No. ile eşleşir |
| `Variant Code` | [`Item Variant`](08-stok.md#item-variant) | Code ile eşleşir; Item No. = Item No. |
| `Unit of Measure Code` | [`Item Unit of Measure`](08-stok.md#item-unit-of-measure) | Code ile eşleşir; Item No. = Item No. |
| `Reversed by Entry No.` | [`Capacity Ledger Entry`](#capacity-ledger-entry) | Entry No. ile eşleşir |
| `Reversed Entry No.` | [`Capacity Ledger Entry`](#capacity-ledger-entry) | Entry No. ile eşleşir |
| `Order No.` | [`Production Order`](#production-order) | No. ile eşleşir; Order Type = Production iken |
| `Order Line No.` | [`Prod. Order Line`](#prod-order-line) | Line No. ile eşleşir; Prod. Order No. = Order No.; Order Type = Production iken |
| `Dimension Set ID` | [`Dimension Set Entry`](01-finans.md#dimension-set-entry) | Dimension Set ID ile eşleşir |
| `Work Center No.` | [`Work Center`](#work-center) | No. ile eşleşir |
| `Routing No.` | [`Routing Header`](#routing-header) | No. ile eşleşir |
| `Stop Code` | [`Stop`](#stop) | Code ile eşleşir |
| `Scrap Code` | [`Scrap`](#scrap) | Code ile eşleşir |
| `Work Center Group Code` | [`Work Center Group`](#work-center-group) | Code ile eşleşir |
| `Work Shift Code` | [`Work Shift`](#work-shift) | Code ile eşleşir |
| `Sust. Account No.` | [`Sustainability Account`](27-surdurulebilirlik.md#sustainability-account) | No. ile eşleşir |
| `Sust. Account Category` | [`Sustain. Account Category`](27-surdurulebilirlik.md#sustain-account-category) | Code ile eşleşir |
| `Sust. Account Subcategory` | [`Sustain. Account Subcategory`](27-surdurulebilirlik.md#sustain-account-subcategory) | Code ile eşleşir; Category Code = Sust. Account Category |
| `Subc. Purch. Order No.` | [`Purchase Header`](06-satinalma.md#purchase-header) | No. ile eşleşir |
| `Subc. Purch. Order Line No.` | [`Purchase Line`](06-satinalma.md#purchase-line) | Line No. ile eşleşir; Document No. = Subc. Purch. Order No. |

## Capacity Unit of Measure

Kapasite ölçü birimleri

> Tablo numarası 99000780. SQL adı: Business Central'da `[ŞİRKET ADI$Capacity Unit of Measure$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$Capacity Unit of Measure]`.

**Birincil anahtar:** `Code`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Code` | Code | 10 | Kod | 1 |
| `Description` | Text | 100 | Açıklama | 2 |
| `Type` | Enum |  | Tür (0 Milisaniye, 1 Saatin yüzde biri, 2 Dakika, 3 Saat, 4 Gün, 5 Saniye) | 3 |

## Calendar Entry

İş merkezi ve makine takvimi kayıtları

> Tablo numarası 99000757. SQL adı: Business Central'da `[ŞİRKET ADI$Calendar Entry$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$Calendar Entry]`.

**Birincil anahtar:** `Capacity Type`, `No.`, `Date`, `Starting Time`, `Ending Time`, `Work Shift Code`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Capacity Type` | Enum |  | Kapasite türü (0 İş merkezi, 1 Makine) | 1 |
| `No.` | Code | 20 | Numara | 2 |
| `Date` | Date |  | Tarih | 4 |
| `Work Shift Code` | Code | 10 | Vardiya kodu | 5 |
| `Starting Time` | Time |  | Başlangıç saati | 6 |
| `Ending Time` | Time |  | Bitiş saati | 7 |
| `Work Center No.` | Code | 20 | İş merkezi numarası | 8 |
| `Work Center Group Code` | Code | 10 | İş merkezi grubu kodu | 9 |
| `Capacity (Total)` | Decimal |  | Toplam kapasite | 10 |
| `Capacity (Effective)` | Decimal |  | Etkin kapasite | 11 |
| `Efficiency` | Decimal |  | Verim (%) | 20 |
| `Capacity` | Decimal |  | Kapasite | 21 |
| `Absence Efficiency` | Decimal |  | Devamsızlıkta verim (%) | 22 |
| `Absence Capacity` | Decimal |  | Devamsızlık kapasitesi | 23 |
| `Starting Date-Time` | DateTime |  | Başlangıç zamanı | 24 |
| `Ending Date-Time` | DateTime |  | Bitiş zamanı | 25 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `No.` | [`Work Center`](#work-center) | No. ile eşleşir; Capacity Type = Work Center iken |
| `No.` | [`Machine Center`](#machine-center) | No. ile eşleşir; Capacity Type = Machine Center iken |
| `Work Shift Code` | [`Work Shift`](#work-shift) | Code ile eşleşir |
| `Work Center No.` | [`Work Center`](#work-center) | No. ile eşleşir |
| `Work Center Group Code` | [`Work Center Group`](#work-center-group) | Code ile eşleşir |

## Calendar Absence Entry

Takvimdeki duruş kayıtları

> Tablo numarası 99000760. SQL adı: Business Central'da `[ŞİRKET ADI$Calendar Absence Entry$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$Calendar Absence Entry]`.

**Birincil anahtar:** `Capacity Type`, `No.`, `Date`, `Starting Time`, `Ending Time`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Capacity Type` | Enum |  | Kapasite türü (0 İş merkezi, 1 Makine) | 1 |
| `No.` | Code | 20 | Numara | 2 |
| `Date` | Date |  | Tarih | 4 |
| `Starting Time` | Time |  | Başlangıç saati | 6 |
| `Ending Time` | Time |  | Bitiş saati | 7 |
| `Work Center No.` | Code | 20 | İş merkezi numarası | 8 |
| `Work Center Group Code` | Code | 10 | İş merkezi grubu kodu | 9 |
| `Capacity` | Decimal |  | Kapasite | 21 |
| `Starting Date-Time` | DateTime |  | Başlangıç zamanı | 24 |
| `Ending Date-Time` | DateTime |  | Bitiş zamanı | 25 |
| `Description` | Text | 100 | Açıklama | 31 |
| `Updated` | Boolean |  | Güncellendi | 32 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `No.` | [`Work Center`](#work-center) | No. ile eşleşir; Capacity Type = Work Center iken |
| `No.` | [`Machine Center`](#machine-center) | No. ile eşleşir; Capacity Type = Machine Center iken |
| `Work Center No.` | [`Work Center`](#work-center) | No. ile eşleşir |
| `Work Center Group Code` | [`Work Center Group`](#work-center-group) | Code ile eşleşir |

## Shop Calendar

Üretim takvimleri

> Tablo numarası 99000751. SQL adı: Business Central'da `[ŞİRKET ADI$Shop Calendar$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$Shop Calendar]`.

**Birincil anahtar:** `Code`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Code` | Code | 10 | Kod | 1 |
| `Description` | Text | 100 | Açıklama | 2 |

## Shop Calendar Working Days

Üretim takviminin çalışma günleri

> Tablo numarası 99000752. SQL adı: Business Central'da `[ŞİRKET ADI$Shop Calendar Working Days$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$Shop Calendar Working Days]`.

**Birincil anahtar:** `Shop Calendar Code`, `Day`, `Starting Time`, `Ending Time`, `Work Shift Code`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Shop Calendar Code` | Code | 10 | Üretim takvimi kodu | 1 |
| `Day` | Option |  | Gün (0 Pazartesi, 1 Salı, 2 Çarşamba, 3 Perşembe, 4 Cuma, 5 Cumartesi, 6 Pazar) | 2 |
| `Work Shift Code` | Code | 10 | Vardiya kodu | 3 |
| `Starting Time` | Time |  | Başlangıç saati | 4 |
| `Ending Time` | Time |  | Bitiş saati | 5 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `Shop Calendar Code` | [`Shop Calendar`](#shop-calendar) | Code ile eşleşir |
| `Work Shift Code` | [`Work Shift`](#work-shift) | Code ile eşleşir |

## Shop Calendar Holiday

Üretim takviminin tatilleri

> Tablo numarası 99000753. SQL adı: Business Central'da `[ŞİRKET ADI$Shop Calendar Holiday$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$Shop Calendar Holiday]`.

**Birincil anahtar:** `Shop Calendar Code`, `Date`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Shop Calendar Code` | Code | 10 | Üretim takvimi kodu | 1 |
| `Date` | Date |  | Tarih | 2 |
| `Starting Time` | Time |  | Başlangıç saati | 3 |
| `Ending Time` | Time |  | Bitiş saati | 4 |
| `Starting Date-Time` | DateTime |  | Başlangıç zamanı | 5 |
| `Ending Date-Time` | DateTime |  | Bitiş zamanı | 6 |
| `Description` | Text | 100 | Açıklama | 10 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `Shop Calendar Code` | [`Shop Calendar`](#shop-calendar) | Code ile eşleşir |

## Work Shift

Vardiyalar

> Tablo numarası 99000750. SQL adı: Business Central'da `[ŞİRKET ADI$Work Shift$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$Work Shift]`.

**Birincil anahtar:** `Code`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Code` | Code | 10 | Kod | 1 |
| `Description` | Text | 100 | Açıklama | 2 |

## Capacity Constrained Resource

Kapasitesi kısıtlı iş merkezi ve makineler

> Tablo numarası 99000866. SQL adı: Business Central'da `[ŞİRKET ADI$Capacity Constrained Resource$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$Capacity Constrained Resource]`.

**Birincil anahtar:** `Capacity Type`, `Capacity No.`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Capacity No.` | Code | 20 | Kapasite numarası | 1 |
| `Capacity Type` | Enum |  | Kapasite türü (0 İş merkezi, 1 Makine) | 2 |
| `Name` | Text | 100 | Ad | 3 |
| `Critical Load %` | Decimal |  | Kritik yük (%) | 10 |
| `Dampener (% of Total Capacity)` | Decimal |  | Tolerans (toplam kapasitenin yüzdesi) | 11 |
| `Work Center No.` | Code | 20 | İş merkezi numarası | 14 |
| `Date Filter` | Date |  | Tarih süzgeci; FlowFilter, SQL'de yok | 39 |
| `Work Shift Filter` | Code | 10 | Vardiya süzgeci; FlowFilter, SQL'de yok | 40 |
| `Capacity (Effective)` | Decimal |  | Etkin kapasite; FlowField, SQL'de yok, kaynağı Calendar Entry | 42 |
| `Prod. Order Need Qty.` | Decimal |  | Üretim emri kapasite ihtiyacı; FlowField, SQL'de yok, kaynağı Prod. Order Capacity Need | 44 |
| `Work Center Load Qty.` | Decimal |  | İş merkezi yükü; FlowField, SQL'de yok, kaynağı Prod. Order Capacity Need | 46 |
| `Prod. Order Need Qty. for Plan` | Decimal |  | Plan için üretim emri kapasite ihtiyacı; FlowField, SQL'de yok, kaynağı Prod. Order Capacity Need | 48 |
| `Work Center Load Qty. for Plan` | Decimal |  | Plan için iş merkezi yükü; FlowField, SQL'de yok, kaynağı Prod. Order Capacity Need | 49 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `Capacity No.` | [`Work Center`](#work-center) | No. ile eşleşir; Capacity Type = Work Center iken |
| `Capacity No.` | [`Machine Center`](#machine-center) | No. ile eşleşir; Capacity Type = Machine Center iken |
| `Work Center No.` | [`Work Center`](#work-center) | No. ile eşleşir |

## Family

Üretim aileleri (birlikte üretilen ürünler)

> Tablo numarası 99000773. SQL adı: Business Central'da `[ŞİRKET ADI$Family$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$Family]`.

**Birincil anahtar:** `No.`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `No.` | Code | 20 | Numara | 1 |
| `Description` | Text | 100 | Açıklama | 10 |
| `Description 2` | Text | 50 | Açıklamanın devamı | 11 |
| `Search Name` | Code | 100 | Arama adı | 12 |
| `Blocked` | Boolean |  | Bloke | 13 |
| `Last Date Modified` | Date |  | Son değişiklik tarihi | 14 |
| `Routing No.` | Code | 20 | Rota numarası | 20 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `Routing No.` | [`Routing Header`](#routing-header) | No. ile eşleşir |

## Family Line

Üretim ailesinin ürünleri

> Tablo numarası 99000774. SQL adı: Business Central'da `[ŞİRKET ADI$Family Line$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$Family Line]`.

**Birincil anahtar:** `Family No.`, `Line No.`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Family No.` | Code | 20 | Üretim ailesi numarası | 1 |
| `Line No.` | Integer |  | Satır numarası | 2 |
| `Item No.` | Code | 20 | Stok numarası | 8 |
| `Description` | Text | 100 | Açıklama | 10 |
| `Description 2` | Text | 50 | Açıklamanın devamı | 11 |
| `Unit of Measure Code` | Code | 10 | Ölçü birimi kodu | 12 |
| `Quantity` | Decimal |  | Miktar | 20 |
| `Low-Level Code` | Integer |  | Ürün ağacı en alt düzeyi | 25 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `Family No.` | [`Family`](#family) | No. ile eşleşir |
| `Item No.` | [`Item`](08-stok.md#item) | No. ile eşleşir |
| `Unit of Measure Code` | [`Item Unit of Measure`](08-stok.md#item-unit-of-measure) | Code ile eşleşir; Item No. = Item No. |

## Standard Task

Standart operasyon görevleri

> Tablo numarası 99000778. SQL adı: Business Central'da `[ŞİRKET ADI$Standard Task$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$Standard Task]`.

**Birincil anahtar:** `Code`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Code` | Code | 10 | Kod | 1 |
| `Description` | Text | 100 | Açıklama | 2 |
| `Description 2` | Text | 50 | Açıklamanın devamı | 3 |

## Scrap

Fire kodları

> Tablo numarası 99000762. SQL adı: Business Central'da `[ŞİRKET ADI$Scrap$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$Scrap]`.

**Birincil anahtar:** `Code`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Code` | Code | 10 | Kod | 1 |
| `Description` | Text | 100 | Açıklama | 2 |

## Stop

Duruş kodları

> Tablo numarası 99000761. SQL adı: Business Central'da `[ŞİRKET ADI$Stop$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$Stop]`.

**Birincil anahtar:** `Code`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Code` | Code | 10 | Kod | 1 |
| `Description` | Text | 100 | Açıklama | 2 |

## Quality Measure

Kalite ölçütleri

> Tablo numarası 99000785. SQL adı: Business Central'da `[ŞİRKET ADI$Quality Measure$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$Quality Measure]`.

**Birincil anahtar:** `Code`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Code` | Code | 10 | Kod | 1 |
| `Description` | Text | 100 | Açıklama | 2 |

## Routing Quality Measure

Rota operasyonlarının kalite ölçütleri

> Tablo numarası 99000805. SQL adı: Business Central'da `[ŞİRKET ADI$Routing Quality Measure$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$Routing Quality Measure]`.

**Birincil anahtar:** `Routing No.`, `Version Code`, `Operation No.`, `Line No.`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Routing No.` | Code | 20 | Rota numarası | 1 |
| `Line No.` | Integer |  | Satır numarası | 2 |
| `Qlty Measure Code` | Code | 10 | Kalite ölçütü kodu | 9 |
| `Description` | Text | 100 | Açıklama | 10 |
| `Min. Value` | Decimal |  | En küçük değer | 11 |
| `Max. Value` | Decimal |  | En büyük değer | 12 |
| `Mean Tolerance` | Decimal |  | Ortalama tolerans | 13 |
| `Version Code` | Code | 20 | Sürüm kodu | 20 |
| `Operation No.` | Code | 10 | Operasyon numarası | 21 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `Routing No.` | [`Routing Header`](#routing-header) | No. ile eşleşir |
| `Qlty Measure Code` | [`Quality Measure`](#quality-measure) | Code ile eşleşir |
| `Version Code` | [`Routing Version`](#routing-version) | Version Code ile eşleşir; Routing No. = Routing No. |
| `Operation No.` | [`Routing Line`](#routing-line) | Operation No. ile eşleşir; Routing No. = Routing No.; Version Code = Version Code |

## Routing Tool

Rota operasyonlarının takımları

> Tablo numarası 99000802. SQL adı: Business Central'da `[ŞİRKET ADI$Routing Tool$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$Routing Tool]`.

**Birincil anahtar:** `Routing No.`, `Version Code`, `Operation No.`, `Line No.`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Routing No.` | Code | 20 | Rota numarası | 1 |
| `Line No.` | Integer |  | Satır numarası | 2 |
| `No.` | Code | 20 | Numara | 4 |
| `Description` | Text | 100 | Açıklama | 5 |
| `Version Code` | Code | 20 | Sürüm kodu | 20 |
| `Operation No.` | Code | 10 | Operasyon numarası | 21 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `Routing No.` | [`Routing Header`](#routing-header) | No. ile eşleşir |
| `Version Code` | [`Routing Version`](#routing-version) | Version Code ile eşleşir; Routing No. = Routing No. |
| `Operation No.` | [`Routing Line`](#routing-line) | Operation No. ile eşleşir; Routing No. = Routing No.; Version Code = Version Code |

## Routing Personnel

Rota operasyonlarının personeli

> Tablo numarası 99000803. SQL adı: Business Central'da `[ŞİRKET ADI$Routing Personnel$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$Routing Personnel]`.

**Birincil anahtar:** `Routing No.`, `Version Code`, `Operation No.`, `Line No.`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Routing No.` | Code | 20 | Rota numarası | 1 |
| `Line No.` | Integer |  | Satır numarası | 2 |
| `No.` | Code | 20 | Numara | 4 |
| `Description` | Text | 100 | Açıklama | 5 |
| `Version Code` | Code | 20 | Sürüm kodu | 20 |
| `Operation No.` | Code | 10 | Operasyon numarası | 21 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `Routing No.` | [`Routing Header`](#routing-header) | No. ile eşleşir |
| `Version Code` | [`Routing Version`](#routing-version) | Version Code ile eşleşir; Routing No. = Routing No. |
| `Operation No.` | [`Routing Line`](#routing-line) | Operation No. ile eşleşir; Routing No. = Routing No.; Version Code = Version Code |

## Manufacturing Setup

Üretim kurulumu (tek satır)

> Tablo numarası 99000765. SQL adı: Business Central'da `[ŞİRKET ADI$Manufacturing Setup$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$Manufacturing Setup]`.

> Resmî eklentilerin eklediği alanlar listenin sonundadır; yalnızca eklenti kuruluysa bulunur. SQL'de sütun adının sonuna eklenti numarası gelir: Subcontracting `$1f32a50d-0057-4b95-b5df-cc04d7e89470`.

**Birincil anahtar:** `Primary Key`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Primary Key` | Code | 10 | Birincil anahtar (tabloda tek satır vardır, değeri boştur) | 1 |
| `Normal Starting Time` | Time |  | Olağan başlangıç saati | 7 |
| `Normal Ending Time` | Time |  | Olağan bitiş saati | 8 |
| `Doc. No. Is Prod. Order No.` | Boolean |  | Belge numarası üretim emri numarasıdır | 9 |
| `Cost Incl. Setup` | Boolean |  | Maliyete hazırlık dahil | 11 |
| `Dynamic Low-Level Code` | Boolean |  | Ürün ağacı düzeyini anında hesapla | 12 |
| `Planning Warning` | Boolean |  | Planlama uyarısı | 18 |
| `Simulated Order Nos.` | Code | 20 | Benzetim emri numara serisi | 20 |
| `Planned Order Nos.` | Code | 20 | Planlanan emir numara serisi | 21 |
| `Firm Planned Order Nos.` | Code | 20 | Kesin planlanan emir numara serisi | 22 |
| `Released Order Nos.` | Code | 20 | Serbest emir numara serisi | 23 |
| `Work Center Nos.` | Code | 20 | İş merkezi numara serisi | 29 |
| `Machine Center Nos.` | Code | 20 | Makine numara serisi | 30 |
| `Production BOM Nos.` | Code | 20 | Üretim ürün ağacı numara serisi | 31 |
| `Routing Nos.` | Code | 20 | Rota numara serisi | 32 |
| `Current Production Forecast` | Code | 10 | Geçerli üretim tahmini; kaldırılacak | 35 |
| `Use Forecast on Variants` | Boolean |  | Tahmini varyant bazında kullan; kaldırılacak | 36 |
| `Use Forecast on Locations` | Boolean |  | Tahmini lokasyon bazında kullan; kaldırılacak | 37 |
| `Combined MPS/MRP Calculation` | Boolean |  | Ana plan ve malzeme planını birlikte hesapla; kaldırılacak | 38 |
| `Components at Location` | Code | 10 | Bileşenlerin bulunduğu lokasyon | 39 |
| `Default Dampener Period` | DateFormula |  | Varsayılan küçük değişiklik süresi; kaldırılacak | 40 |
| `Default Dampener %` | Decimal |  | Varsayılan küçük değişiklik eşiği (%); kaldırılacak | 41 |
| `Default Safety Lead Time` | DateFormula |  | Varsayılan güvenlik süresi; kaldırılacak | 42 |
| `Blank Overflow Level` | Option |  | Boş taşma düzeyinin anlamı (0 Varsayılan hesaba izin ver, 1 Yalnızca stok değerleri); kaldırılacak | 43 |
| `Show Capacity In` | Code | 10 | Kapasite gösterim birimi | 50 |
| `Default Consum. Calc. Based on` | Option |  | Sarf hesabının varsayılan dayanağı (0 Gerçekleşen çıktı, 1 Beklenen çıktı) | 55 |
| `Finish Order without Output` | Boolean |  | Çıktısız emir bitirmeye izin ver | 210 |
| `Inc. Non. Inv. Cost To Prod` | Boolean |  | Stok dışı maliyeti üretime ekle | 250 |
| `Load SKU Cost on Manufacturing` | Boolean |  | Üretimde stok tutma birimi maliyetini kullan | 260 |
| `Manual Scheduling` | Boolean |  | Elle çizelgeleme | 270 |
| `Safety Lead Time for Man. Sch.` | DateFormula |  | Elle çizelgelemede güvenlik süresi | 271 |
| `Default Gen. Bus. Post. Group` | Code | 20 | Varsayılan genel iş muhasebe grubu | 280 |
| `Copy Loc. to Cap. Val. Entries` | Boolean |  | Lokasyonu kapasite değer hareketine kopyala | 290 |
| `Default Flushing Method` | Enum |  | Varsayılan otomatik sarf yöntemi (0 Elle, 1 İleri, 2 Geri, 3 Toplama ve ileri, 4 Toplama ve geri, 6 Toplama ve elle) | 300 |
| `Preset Output Quantity` | Option |  | Çıktı miktarı önceden doldurulsun (0 Beklenen miktar, 1 Bütün operasyonlarda sıfır, 2 Son operasyonda sıfır) | 5500 |
| `Legacy Subcontracting` | Boolean |  | Eski fason yapısını kullan; kaldırılacak | 5600 |
| `Create Prod. Order Info Line` | Boolean |  | Üretim emri bilgi satırı oluştur; Subcontracting eklentisi | 20500 |
| `Subcontracting Template Name` | Code | 10 | Fason çalışma sayfası şablonu; Subcontracting eklentisi | 20501 |
| `Subcontracting Batch Name` | Code | 10 | Fason çalışma sayfası grubu; Subcontracting eklentisi | 20502 |
| `Component Direct Unit Cost` | Option |  | Bileşenin doğrudan birim maliyeti; Subcontracting eklentisi | 20504 |
| `Subc. Comp. Transfer Lead Time` | DateFormula |  | Fasoncuya bileşen gönderme süresi; Subcontracting eklentisi | 20505 |
| `Subc. Default Comp. Location` | Enum |  | Fason bileşenlerinin varsayılan lokasyonu; Subcontracting eklentisi | 20509 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `Simulated Order Nos.` | [`No. Series`](20-genel.md#no-series) | Code ile eşleşir |
| `Planned Order Nos.` | [`No. Series`](20-genel.md#no-series) | Code ile eşleşir |
| `Firm Planned Order Nos.` | [`No. Series`](20-genel.md#no-series) | Code ile eşleşir |
| `Released Order Nos.` | [`No. Series`](20-genel.md#no-series) | Code ile eşleşir |
| `Work Center Nos.` | [`No. Series`](20-genel.md#no-series) | Code ile eşleşir |
| `Machine Center Nos.` | [`No. Series`](20-genel.md#no-series) | Code ile eşleşir |
| `Production BOM Nos.` | [`No. Series`](20-genel.md#no-series) | Code ile eşleşir |
| `Routing Nos.` | [`No. Series`](20-genel.md#no-series) | Code ile eşleşir |
| `Current Production Forecast` | [`Production Forecast Name`](11-planlama.md#production-forecast-name) | Name ile eşleşir |
| `Components at Location` | [`Location`](08-stok.md#location) | Code ile eşleşir |
| `Show Capacity In` | [`Capacity Unit of Measure`](#capacity-unit-of-measure) | Code ile eşleşir |
| `Default Gen. Bus. Post. Group` | [`Gen. Business Posting Group`](01-finans.md#gen-business-posting-group) | Code ile eşleşir |
| `Subcontracting Template Name` | [`Req. Wksh. Template`](11-planlama.md#req-wksh-template) | Name ile eşleşir |
| `Subcontracting Batch Name` | [`Requisition Wksh. Name`](11-planlama.md#requisition-wksh-name) | Name ile eşleşir; Worksheet Template Name = Subcontracting Template Name |

## BOM Component

Montaj ürün ağacı bileşenleri

> Tablo numarası 90. SQL adı: Business Central'da `[ŞİRKET ADI$BOM Component$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$BOM Component]`.

**Birincil anahtar:** `Parent Item No.`, `Line No.`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Parent Item No.` | Code | 20 | Üst stok numarası | 1 |
| `Line No.` | Integer |  | Satır numarası | 2 |
| `Type` | Enum |  | Tür (0 boş, 1 Stok, 2 Kaynak) | 3 |
| `No.` | Code | 20 | Numara | 4 |
| `Assembly BOM` | Boolean |  | Montaj ürün ağacı var; FlowField, SQL'de yok, kaynağı BOM Component | 5 |
| `Description` | Text | 100 | Açıklama | 6 |
| `Unit of Measure Code` | Code | 10 | Ölçü birimi kodu | 7 |
| `Quantity per` | Decimal |  | Birim başına miktar | 8 |
| `Position` | Code | 10 | Montajdaki konumu | 9 |
| `Position 2` | Code | 10 | İkinci konum | 10 |
| `Position 3` | Code | 10 | Üçüncü konum | 11 |
| `Machine No.` | Code | 10 | Makine numarası | 12 |
| `Lead-Time Offset` | DateFormula |  | Tedarik süresi kaydırması | 13 |
| `BOM Description` | Text | 100 | Ürün ağacı açıklaması; FlowField, SQL'de yok, kaynağı Item | 14 |
| `Resource Usage Type` | Option |  | Kaynak kullanım türü (0 Doğrudan, 1 Sabit) | 20 |
| `Variant Code` | Code | 10 | Varyant kodu | 5402 |
| `Installed in Line No.` | Integer |  | Takıldığı satır numarası | 5900 |
| `Installed in Item No.` | Code | 20 | Takıldığı stok numarası | 5901 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `Parent Item No.` | [`Item`](08-stok.md#item) | No. ile eşleşir |
| `No.` | [`Item`](08-stok.md#item) | No. ile eşleşir; Type = Item iken |
| `No.` | [`Resource`](12-proje-kaynak.md#resource) | No. ile eşleşir; Type = Resource iken |
| `Unit of Measure Code` | [`Item Unit of Measure`](08-stok.md#item-unit-of-measure) | Code ile eşleşir; Item No. = No.; Type = Item iken |
| `Unit of Measure Code` | [`Resource Unit of Measure`](12-proje-kaynak.md#resource-unit-of-measure) | Code ile eşleşir; Resource No. = No.; Type = Resource iken |
| `Variant Code` | [`Item Variant`](08-stok.md#item-variant) | Code ile eşleşir; Item No. = No.; Type = Item iken |
| `Installed in Item No.` | [`Item`](08-stok.md#item) | No. ile eşleşir; Type = Item iken |

## Assembly Header

Açık montaj emri başlıkları

> Tablo numarası 900. SQL adı: Business Central'da `[ŞİRKET ADI$Assembly Header$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$Assembly Header]`.

> Resmî eklentilerin eklediği alanlar listenin sonundadır; yalnızca eklenti kuruluysa bulunur. SQL'de sütun adının sonuna eklenti numarası gelir: Sustainability `$b3780cd9-f8f8-4a83-a4d5-0c2ad87b28af`.

**Birincil anahtar:** `Document Type`, `No.`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Document Type` | Enum |  | Belge türü (0 Teklif, 1 Sipariş, 4 Çerçeve sipariş) | 1 |
| `No.` | Code | 20 | Numara | 2 |
| `Description` | Text | 100 | Açıklama | 3 |
| `Search Description` | Code | 100 | Arama açıklaması | 4 |
| `Description 2` | Text | 50 | Açıklamanın devamı | 5 |
| `Creation Date` | Date |  | Oluşturma tarihi | 6 |
| `Last Date Modified` | Date |  | Son değişiklik tarihi | 7 |
| `Item No.` | Code | 20 | Stok numarası | 10 |
| `Variant Code` | Code | 10 | Varyant kodu | 12 |
| `Inventory Posting Group` | Code | 20 | Stok muhasebe grubu | 15 |
| `Gen. Prod. Posting Group` | Code | 20 | Genel ürün muhasebe grubu | 16 |
| `Gen. Bus. Posting Group` | Code | 20 | Genel iş muhasebe grubu | 17 |
| `Comment` | Boolean |  | Yorum var mı; FlowField, SQL'de yok, kaynağı Assembly Comment Line | 19 |
| `Location Code` | Code | 10 | Lokasyon (depo) kodu | 20 |
| `Shortcut Dimension 1 Code` | Code | 20 | 1. kısayol boyutu değeri kodu | 21 |
| `Shortcut Dimension 2 Code` | Code | 20 | 2. kısayol boyutu değeri kodu | 22 |
| `Posting Date` | Date |  | Kayıt (muhasebeleştirme) tarihi | 23 |
| `Due Date` | Date |  | Vade tarihi | 24 |
| `Starting Date` | Date |  | Başlangıç tarihi | 25 |
| `Ending Date` | Date |  | Bitiş tarihi | 27 |
| `Bin Code` | Code | 20 | Raf (bin) kodu | 33 |
| `Quantity` | Decimal |  | Miktar | 40 |
| `Quantity (Base)` | Decimal |  | Miktar (temel birimde) | 41 |
| `Remaining Quantity` | Decimal |  | Kalan miktar | 42 |
| `Remaining Quantity (Base)` | Decimal |  | Kalan miktar (temel birimde) | 43 |
| `Assembled Quantity` | Decimal |  | Montajı yapılan miktar | 44 |
| `Assembled Quantity (Base)` | Decimal |  | Montajı yapılan miktar (temel birimde) | 45 |
| `Quantity to Assemble` | Decimal |  | Montajı yapılacak miktar | 46 |
| `Quantity to Assemble (Base)` | Decimal |  | Montajı yapılacak miktar (temel birimde) | 47 |
| `Reserved Quantity` | Decimal |  | Rezerve miktar; FlowField, SQL'de yok, kaynağı Reservation Entry | 48 |
| `Reserved Qty. (Base)` | Decimal |  | Rezerve miktar (temel birimde); FlowField, SQL'de yok, kaynağı Reservation Entry | 49 |
| `Planning Flexibility` | Enum |  | Planlama esnekliği (0 Sınırsız, 1 Yok) | 50 |
| `MPS Order` | Boolean |  | Ana üretim planı siparişi | 51 |
| `Assemble to Order` | Boolean |  | Siparişe montaj; FlowField, SQL'de yok, kaynağı Assemble-to-Order Link | 54 |
| `Posting No.` | Code | 20 | Oluşacak kayıtlı belge numarası | 63 |
| `Unit Cost` | Decimal |  | Birim maliyet | 65 |
| `Cost Amount` | Decimal |  | Maliyet tutarı | 67 |
| `Rolled-up Assembly Cost` | Decimal |  | Alt düzeylerle montaj maliyeti; FlowField, SQL'de yok, kaynağı Assembly Line | 68 |
| `Indirect Cost %` | Decimal |  | Dolaylı maliyet (%) | 75 |
| `Overhead Rate` | Decimal |  | Genel gider oranı | 76 |
| `Unit of Measure Code` | Code | 10 | Ölçü birimi kodu | 80 |
| `Qty. per Unit of Measure` | Decimal |  | Ölçü birimindeki temel miktar | 81 |
| `Qty. Rounding Precision` | Decimal |  | Miktar yuvarlama hassasiyeti | 82 |
| `Qty. Rounding Precision (Base)` | Decimal |  | Miktar yuvarlama hassasiyeti (temel birimde) | 83 |
| `No. Series` | Code | 20 | Numara serisi | 107 |
| `Posting No. Series` | Code | 20 | Kayıt numara serisi | 108 |
| `Status` | Option |  | Durum (0 Açık, 1 Serbest bırakıldı) | 120 |
| `Dimension Set ID` | Integer |  | Boyut kümesi numarası | 480 |
| `Assigned User ID` | Code | 50 | Atanan kullanıcı | 9000 |
| `Sust. Account No.` | Code | 20 | Sürdürülebilirlik hesabı numarası; Sustainability eklentisi | 6210 |
| `Sust. Account Name` | Text | 100 | Sürdürülebilirlik hesabı adı; Sustainability eklentisi | 6211 |
| `Sust. Account Category` | Code | 20 | Sürdürülebilirlik hesabı kategorisi; Sustainability eklentisi | 6212 |
| `Sust. Account Subcategory` | Code | 20 | Sürdürülebilirlik hesabı alt kategorisi; Sustainability eklentisi | 6213 |
| `CO2e per Unit` | Decimal |  | Birim başına CO2 eşdeğeri; Sustainability eklentisi | 6214 |
| `Total CO2e` | Decimal |  | Toplam CO2 eşdeğeri; Sustainability eklentisi | 6215 |
| `Posted Total CO2e` | Decimal |  | Kaydedilmiş toplam CO2 eşdeğeri; Sustainability eklentisi | 6216 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `Item No.` | [`Item`](08-stok.md#item) | No. ile eşleşir |
| `Variant Code` | [`Item Variant`](08-stok.md#item-variant) | Code ile eşleşir; Item No. = Item No.; Code = Variant Code |
| `Inventory Posting Group` | [`Inventory Posting Group`](08-stok.md#inventory-posting-group) | Code ile eşleşir |
| `Gen. Prod. Posting Group` | [`Gen. Product Posting Group`](01-finans.md#gen-product-posting-group) | Code ile eşleşir |
| `Gen. Bus. Posting Group` | [`Gen. Business Posting Group`](01-finans.md#gen-business-posting-group) | Code ile eşleşir |
| `Location Code` | [`Location`](08-stok.md#location) | Code ile eşleşir |
| `Shortcut Dimension 1 Code` | [`Dimension Value`](01-finans.md#dimension-value) | Code ile eşleşir; Global Dimension No. = 1 |
| `Shortcut Dimension 2 Code` | [`Dimension Value`](01-finans.md#dimension-value) | Code ile eşleşir; Global Dimension No. = 2 |
| `Bin Code` | [`Bin Content`](09-depo.md#bin-content) | Bin Code ile eşleşir; Location Code = Location Code; Item No. = Item No.; Variant Code = Variant Code; Quantity = < 0 iken |
| `Bin Code` | [`Bin`](09-depo.md#bin) | Code ile eşleşir; Location Code = Location Code |
| `Unit of Measure Code` | [`Item Unit of Measure`](08-stok.md#item-unit-of-measure) | Code ile eşleşir; Item No. = Item No. |
| `No. Series` | [`No. Series`](20-genel.md#no-series) | Code ile eşleşir |
| `Posting No. Series` | [`No. Series`](20-genel.md#no-series) | Code ile eşleşir |
| `Dimension Set ID` | [`Dimension Set Entry`](01-finans.md#dimension-set-entry) | Dimension Set ID ile eşleşir |
| `Assigned User ID` | [`User Setup`](21-sistem.md#user-setup) | User ID ile eşleşir |
| `Sust. Account No.` | [`Sustainability Account`](27-surdurulebilirlik.md#sustainability-account) | No. ile eşleşir |
| `Sust. Account Category` | [`Sustain. Account Category`](27-surdurulebilirlik.md#sustain-account-category) | Code ile eşleşir |
| `Sust. Account Subcategory` | [`Sustain. Account Subcategory`](27-surdurulebilirlik.md#sustain-account-subcategory) | Code ile eşleşir; Category Code = Sust. Account Category |

## Assembly Line

Açık montaj emri satırları

> Tablo numarası 901. SQL adı: Business Central'da `[ŞİRKET ADI$Assembly Line$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$Assembly Line]`.

> Resmî eklentilerin eklediği alanlar listenin sonundadır; yalnızca eklenti kuruluysa bulunur. SQL'de sütun adının sonuna eklenti numarası gelir: Sustainability `$b3780cd9-f8f8-4a83-a4d5-0c2ad87b28af`.

**Birincil anahtar:** `Document Type`, `Document No.`, `Line No.`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Document Type` | Enum |  | Belge türü (0 Teklif, 1 Sipariş, 4 Çerçeve sipariş) | 1 |
| `Document No.` | Code | 20 | Belge numarası | 2 |
| `Line No.` | Integer |  | Satır numarası | 3 |
| `Type` | Enum |  | Tür (0 boş, 1 Stok, 2 Kaynak) | 10 |
| `No.` | Code | 20 | Numara | 11 |
| `Variant Code` | Code | 10 | Varyant kodu | 12 |
| `Description` | Text | 100 | Açıklama | 13 |
| `Description 2` | Text | 50 | Açıklamanın devamı | 14 |
| `Lead-Time Offset` | DateFormula |  | Tedarik süresi kaydırması | 18 |
| `Resource Usage Type` | Option |  | Kaynak kullanım türü (0 boş, 1 Doğrudan, 2 Sabit) | 19 |
| `Location Code` | Code | 10 | Lokasyon (depo) kodu | 20 |
| `Shortcut Dimension 1 Code` | Code | 20 | 1. kısayol boyutu değeri kodu | 21 |
| `Shortcut Dimension 2 Code` | Code | 20 | 2. kısayol boyutu değeri kodu | 22 |
| `Bin Code` | Code | 20 | Raf (bin) kodu | 23 |
| `Position` | Code | 10 | Montajdaki konumu | 25 |
| `Position 2` | Code | 10 | İkinci konum | 26 |
| `Position 3` | Code | 10 | Üçüncü konum | 27 |
| `Appl.-to Item Entry` | Integer |  | Kapatılacak stok hareketi numarası | 38 |
| `Appl.-from Item Entry` | Integer |  | Kaynak stok hareketi numarası (iadede maliyet için) | 39 |
| `Quantity` | Decimal |  | Miktar | 40 |
| `Quantity (Base)` | Decimal |  | Miktar (temel birimde) | 41 |
| `Remaining Quantity` | Decimal |  | Kalan miktar | 42 |
| `Remaining Quantity (Base)` | Decimal |  | Kalan miktar (temel birimde) | 43 |
| `Consumed Quantity` | Decimal |  | Tüketilen miktar | 44 |
| `Consumed Quantity (Base)` | Decimal |  | Tüketilen miktar (temel birimde) | 45 |
| `Quantity to Consume` | Decimal |  | Tüketilecek miktar | 46 |
| `Quantity to Consume (Base)` | Decimal |  | Tüketilecek miktar (temel birimde) | 47 |
| `Reserved Quantity` | Decimal |  | Rezerve miktar; FlowField, SQL'de yok, kaynağı Reservation Entry | 48 |
| `Reserved Qty. (Base)` | Decimal |  | Rezerve miktar (temel birimde); FlowField, SQL'de yok, kaynağı Reservation Entry | 49 |
| `Avail. Warning` | Boolean |  | Yetersiz stok uyarısı | 50 |
| `Substitution Available` | Boolean |  | İkamesi var; FlowField, SQL'de yok, kaynağı Item Substitution | 51 |
| `Due Date` | Date |  | Vade tarihi | 52 |
| `Reserve` | Enum |  | Rezervasyon ayarı (0 Hiçbir zaman, 1 İsteğe bağlı, 2 Her zaman) | 53 |
| `Quantity per` | Decimal |  | Birim başına miktar | 60 |
| `Qty. per Unit of Measure` | Decimal |  | Ölçü birimindeki temel miktar | 61 |
| `Inventory Posting Group` | Code | 20 | Stok muhasebe grubu | 62 |
| `Gen. Prod. Posting Group` | Code | 20 | Genel ürün muhasebe grubu | 63 |
| `Gen. Bus. Posting Group` | Code | 20 | Genel iş muhasebe grubu | 64 |
| `Unit Cost` | Decimal |  | Birim maliyet | 65 |
| `Cost Amount` | Decimal |  | Maliyet tutarı | 67 |
| `Date Filter` | Date |  | Tarih süzgeci; FlowFilter, SQL'de yok | 72 |
| `Unit of Measure Code` | Code | 10 | Ölçü birimi kodu | 80 |
| `Qty. Rounding Precision` | Decimal |  | Miktar yuvarlama hassasiyeti | 82 |
| `Qty. Rounding Precision (Base)` | Decimal |  | Miktar yuvarlama hassasiyeti (temel birimde) | 83 |
| `Dimension Set ID` | Integer |  | Boyut kümesi numarası | 480 |
| `Pick Qty.` | Decimal |  | Toplama miktarı; FlowField, SQL'de yok, kaynağı Warehouse Activity Line | 7301 |
| `Pick Qty. (Base)` | Decimal |  | Toplama miktarı (temel birimde); FlowField, SQL'de yok, kaynağı Warehouse Activity Line | 7302 |
| `Qty. Picked` | Decimal |  | Toplanan miktar | 7303 |
| `Qty. Picked (Base)` | Decimal |  | Toplanan miktar (temel birimde) | 7304 |
| `Sust. Account No.` | Code | 20 | Sürdürülebilirlik hesabı numarası; Sustainability eklentisi | 6210 |
| `Sust. Account Name` | Text | 100 | Sürdürülebilirlik hesabı adı; Sustainability eklentisi | 6211 |
| `Sust. Account Category` | Code | 20 | Sürdürülebilirlik hesabı kategorisi; Sustainability eklentisi | 6212 |
| `Sust. Account Subcategory` | Code | 20 | Sürdürülebilirlik hesabı alt kategorisi; Sustainability eklentisi | 6213 |
| `CO2e per Unit` | Decimal |  | Birim başına CO2 eşdeğeri; Sustainability eklentisi | 6214 |
| `Total CO2e` | Decimal |  | Toplam CO2 eşdeğeri; Sustainability eklentisi | 6215 |
| `Posted Total CO2e` | Decimal |  | Kaydedilmiş toplam CO2 eşdeğeri; Sustainability eklentisi | 6216 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `Document No.` | [`Assembly Header`](#assembly-header) | No. ile eşleşir; Document Type = Document Type |
| `No.` | [`Item`](08-stok.md#item) | No. ile eşleşir; Type = Item iken |
| `No.` | [`Resource`](12-proje-kaynak.md#resource) | No. ile eşleşir; Type = Resource iken |
| `Variant Code` | [`Item Variant`](08-stok.md#item-variant) | Code ile eşleşir; Item No. = No.; Code = Variant Code; Type = Item iken |
| `Location Code` | [`Location`](08-stok.md#location) | Code ile eşleşir |
| `Shortcut Dimension 1 Code` | [`Dimension Value`](01-finans.md#dimension-value) | Code ile eşleşir; Global Dimension No. = 1 |
| `Shortcut Dimension 2 Code` | [`Dimension Value`](01-finans.md#dimension-value) | Code ile eşleşir; Global Dimension No. = 2 |
| `Bin Code` | [`Bin`](09-depo.md#bin) | Code ile eşleşir; Location Code = Location Code |
| `Inventory Posting Group` | [`Inventory Posting Group`](08-stok.md#inventory-posting-group) | Code ile eşleşir |
| `Gen. Prod. Posting Group` | [`Gen. Product Posting Group`](01-finans.md#gen-product-posting-group) | Code ile eşleşir |
| `Gen. Bus. Posting Group` | [`Gen. Business Posting Group`](01-finans.md#gen-business-posting-group) | Code ile eşleşir |
| `Unit of Measure Code` | [`Item Unit of Measure`](08-stok.md#item-unit-of-measure) | Code ile eşleşir; Item No. = No.; Type = Item iken |
| `Unit of Measure Code` | [`Resource Unit of Measure`](12-proje-kaynak.md#resource-unit-of-measure) | Code ile eşleşir; Resource No. = No.; Type = Resource iken |
| `Dimension Set ID` | [`Dimension Set Entry`](01-finans.md#dimension-set-entry) | Dimension Set ID ile eşleşir |
| `Sust. Account No.` | [`Sustainability Account`](27-surdurulebilirlik.md#sustainability-account) | No. ile eşleşir |
| `Sust. Account Category` | [`Sustain. Account Category`](27-surdurulebilirlik.md#sustain-account-category) | Code ile eşleşir |
| `Sust. Account Subcategory` | [`Sustain. Account Subcategory`](27-surdurulebilirlik.md#sustain-account-subcategory) | Code ile eşleşir; Category Code = Sust. Account Category |

## Posted Assembly Header

Kaydedilmiş montaj emri başlıkları

> Tablo numarası 910. SQL adı: Business Central'da `[ŞİRKET ADI$Posted Assembly Header$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$Posted Assembly Header]`.

> Resmî eklentilerin eklediği alanlar listenin sonundadır; yalnızca eklenti kuruluysa bulunur. SQL'de sütun adının sonuna eklenti numarası gelir: Sustainability `$b3780cd9-f8f8-4a83-a4d5-0c2ad87b28af`.

**Birincil anahtar:** `No.`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `No.` | Code | 20 | Numara | 2 |
| `Description` | Text | 100 | Açıklama | 3 |
| `Search Description` | Code | 100 | Arama açıklaması | 4 |
| `Description 2` | Text | 50 | Açıklamanın devamı | 5 |
| `Order No.` | Code | 20 | Sipariş numarası | 9 |
| `Item No.` | Code | 20 | Stok numarası | 10 |
| `Variant Code` | Code | 10 | Varyant kodu | 12 |
| `Inventory Posting Group` | Code | 20 | Stok muhasebe grubu | 15 |
| `Gen. Prod. Posting Group` | Code | 20 | Genel ürün muhasebe grubu | 16 |
| `Gen. Bus. Posting Group` | Code | 20 | Genel iş muhasebe grubu | 17 |
| `Comment` | Boolean |  | Yorum var mı; FlowField, SQL'de yok, kaynağı Assembly Comment Line | 19 |
| `Location Code` | Code | 10 | Lokasyon (depo) kodu | 20 |
| `Shortcut Dimension 1 Code` | Code | 20 | 1. kısayol boyutu değeri kodu | 21 |
| `Shortcut Dimension 2 Code` | Code | 20 | 2. kısayol boyutu değeri kodu | 22 |
| `Posting Date` | Date |  | Kayıt (muhasebeleştirme) tarihi | 23 |
| `Due Date` | Date |  | Vade tarihi | 24 |
| `Starting Date` | Date |  | Başlangıç tarihi | 25 |
| `Ending Date` | Date |  | Bitiş tarihi | 27 |
| `Bin Code` | Code | 20 | Raf (bin) kodu | 33 |
| `Item Rcpt. Entry No.` | Integer |  | Girişin stok hareketi numarası | 39 |
| `Quantity` | Decimal |  | Miktar | 40 |
| `Quantity (Base)` | Decimal |  | Miktar (temel birimde) | 41 |
| `Assemble to Order` | Boolean |  | Siparişe montaj; FlowField, SQL'de yok, kaynağı Posted Assemble-to-Order Link | 54 |
| `Unit Cost` | Decimal |  | Birim maliyet | 65 |
| `Cost Amount` | Decimal |  | Maliyet tutarı | 67 |
| `Indirect Cost %` | Decimal |  | Dolaylı maliyet (%) | 75 |
| `Overhead Rate` | Decimal |  | Genel gider oranı | 76 |
| `Unit of Measure Code` | Code | 10 | Ölçü birimi kodu | 80 |
| `Qty. per Unit of Measure` | Decimal |  | Ölçü birimindeki temel miktar | 81 |
| `Reversed` | Boolean |  | Ters kaydı yapıldı | 100 |
| `No. Series` | Code | 20 | Numara serisi | 107 |
| `Posting No. Series` | Code | 20 | Kayıt numara serisi | 108 |
| `Order No. Series` | Code | 20 | Sipariş numara serisi | 109 |
| `Dimension Set ID` | Integer |  | Boyut kümesi numarası | 480 |
| `User ID` | Code | 50 | Kullanıcı | 9010 |
| `Source Code` | Code | 10 | Kaynak kodu | 9020 |
| `Sust. Account No.` | Code | 20 | Sürdürülebilirlik hesabı numarası; Sustainability eklentisi | 6210 |
| `Sust. Account Name` | Text | 100 | Sürdürülebilirlik hesabı adı; Sustainability eklentisi | 6211 |
| `Sust. Account Category` | Code | 20 | Sürdürülebilirlik hesabı kategorisi; Sustainability eklentisi | 6212 |
| `Sust. Account Subcategory` | Code | 20 | Sürdürülebilirlik hesabı alt kategorisi; Sustainability eklentisi | 6213 |
| `CO2e per Unit` | Decimal |  | Birim başına CO2 eşdeğeri; Sustainability eklentisi | 6214 |
| `Total CO2e` | Decimal |  | Toplam CO2 eşdeğeri; Sustainability eklentisi | 6215 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `Item No.` | [`Item`](08-stok.md#item) | No. ile eşleşir |
| `Variant Code` | [`Item Variant`](08-stok.md#item-variant) | Code ile eşleşir; Item No. = Item No.; Code = Variant Code |
| `Inventory Posting Group` | [`Inventory Posting Group`](08-stok.md#inventory-posting-group) | Code ile eşleşir |
| `Gen. Prod. Posting Group` | [`Gen. Product Posting Group`](01-finans.md#gen-product-posting-group) | Code ile eşleşir |
| `Gen. Bus. Posting Group` | [`Gen. Business Posting Group`](01-finans.md#gen-business-posting-group) | Code ile eşleşir |
| `Location Code` | [`Location`](08-stok.md#location) | Code ile eşleşir |
| `Shortcut Dimension 1 Code` | [`Dimension Value`](01-finans.md#dimension-value) | Code ile eşleşir; Global Dimension No. = 1 |
| `Shortcut Dimension 2 Code` | [`Dimension Value`](01-finans.md#dimension-value) | Code ile eşleşir; Global Dimension No. = 2 |
| `Unit of Measure Code` | [`Item Unit of Measure`](08-stok.md#item-unit-of-measure) | Code ile eşleşir; Item No. = Item No. |
| `No. Series` | [`No. Series`](20-genel.md#no-series) | Code ile eşleşir |
| `Posting No. Series` | [`No. Series`](20-genel.md#no-series) | Code ile eşleşir |
| `Dimension Set ID` | [`Dimension Set Entry`](01-finans.md#dimension-set-entry) | Dimension Set ID ile eşleşir |
| `User ID` | [`User`](30-platform.md#user) | User Name ile eşleşir |
| `Source Code` | [`Source Code`](20-genel.md#source-code) | Code ile eşleşir |
| `Sust. Account No.` | [`Sustainability Account`](27-surdurulebilirlik.md#sustainability-account) | No. ile eşleşir |
| `Sust. Account Category` | [`Sustain. Account Category`](27-surdurulebilirlik.md#sustain-account-category) | Code ile eşleşir |
| `Sust. Account Subcategory` | [`Sustain. Account Subcategory`](27-surdurulebilirlik.md#sustain-account-subcategory) | Code ile eşleşir; Category Code = Sust. Account Category |

## Posted Assembly Line

Kaydedilmiş montaj emri satırları

> Tablo numarası 911. SQL adı: Business Central'da `[ŞİRKET ADI$Posted Assembly Line$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$Posted Assembly Line]`.

> Resmî eklentilerin eklediği alanlar listenin sonundadır; yalnızca eklenti kuruluysa bulunur. SQL'de sütun adının sonuna eklenti numarası gelir: Sustainability `$b3780cd9-f8f8-4a83-a4d5-0c2ad87b28af`.

**Birincil anahtar:** `Document No.`, `Line No.`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Document No.` | Code | 20 | Belge numarası | 2 |
| `Line No.` | Integer |  | Satır numarası | 3 |
| `Order No.` | Code | 20 | Sipariş numarası | 8 |
| `Order Line No.` | Integer |  | Sipariş satır numarası | 9 |
| `Type` | Enum |  | Tür (0 boş, 1 Stok, 2 Kaynak) | 10 |
| `No.` | Code | 20 | Numara | 11 |
| `Variant Code` | Code | 10 | Varyant kodu | 12 |
| `Description` | Text | 100 | Açıklama | 13 |
| `Description 2` | Text | 50 | Açıklamanın devamı | 14 |
| `Lead-Time Offset` | DateFormula |  | Tedarik süresi kaydırması | 18 |
| `Resource Usage Type` | Option |  | Kaynak kullanım türü (0 boş, 1 Doğrudan, 2 Sabit) | 19 |
| `Location Code` | Code | 10 | Lokasyon (depo) kodu | 20 |
| `Shortcut Dimension 1 Code` | Code | 20 | 1. kısayol boyutu değeri kodu | 21 |
| `Shortcut Dimension 2 Code` | Code | 20 | 2. kısayol boyutu değeri kodu | 22 |
| `Bin Code` | Code | 20 | Raf (bin) kodu | 23 |
| `Position` | Code | 10 | Montajdaki konumu | 25 |
| `Position 2` | Code | 10 | İkinci konum | 26 |
| `Position 3` | Code | 10 | Üçüncü konum | 27 |
| `Item Shpt. Entry No.` | Integer |  | Sevkiyatın stok hareketi numarası | 39 |
| `Quantity` | Decimal |  | Miktar | 40 |
| `Quantity (Base)` | Decimal |  | Miktar (temel birimde) | 41 |
| `Due Date` | Date |  | Vade tarihi | 52 |
| `Quantity per` | Decimal |  | Birim başına miktar | 60 |
| `Qty. per Unit of Measure` | Decimal |  | Ölçü birimindeki temel miktar | 61 |
| `Inventory Posting Group` | Code | 20 | Stok muhasebe grubu | 62 |
| `Gen. Prod. Posting Group` | Code | 20 | Genel ürün muhasebe grubu | 63 |
| `Gen. Bus. Posting Group` | Code | 20 | Genel iş muhasebe grubu | 64 |
| `Unit Cost` | Decimal |  | Birim maliyet | 65 |
| `Cost Amount` | Decimal |  | Maliyet tutarı | 67 |
| `Unit of Measure Code` | Code | 10 | Ölçü birimi kodu | 80 |
| `Dimension Set ID` | Integer |  | Boyut kümesi numarası | 480 |
| `Sust. Account No.` | Code | 20 | Sürdürülebilirlik hesabı numarası; Sustainability eklentisi | 6210 |
| `Sust. Account Name` | Text | 100 | Sürdürülebilirlik hesabı adı; Sustainability eklentisi | 6211 |
| `Sust. Account Category` | Code | 20 | Sürdürülebilirlik hesabı kategorisi; Sustainability eklentisi | 6212 |
| `Sust. Account Subcategory` | Code | 20 | Sürdürülebilirlik hesabı alt kategorisi; Sustainability eklentisi | 6213 |
| `CO2e per Unit` | Decimal |  | Birim başına CO2 eşdeğeri; Sustainability eklentisi | 6214 |
| `Total CO2e` | Decimal |  | Toplam CO2 eşdeğeri; Sustainability eklentisi | 6215 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `No.` | [`Item`](08-stok.md#item) | No. ile eşleşir; Type = Item iken |
| `No.` | [`Resource`](12-proje-kaynak.md#resource) | No. ile eşleşir; Type = Resource iken |
| `Variant Code` | [`Item Variant`](08-stok.md#item-variant) | Code ile eşleşir; Item No. = No.; Code = Variant Code; Type = Item iken |
| `Location Code` | [`Location`](08-stok.md#location) | Code ile eşleşir |
| `Shortcut Dimension 1 Code` | [`Dimension Value`](01-finans.md#dimension-value) | Code ile eşleşir; Global Dimension No. = 1 |
| `Shortcut Dimension 2 Code` | [`Dimension Value`](01-finans.md#dimension-value) | Code ile eşleşir; Global Dimension No. = 2 |
| `Inventory Posting Group` | [`Inventory Posting Group`](08-stok.md#inventory-posting-group) | Code ile eşleşir |
| `Gen. Prod. Posting Group` | [`Gen. Product Posting Group`](01-finans.md#gen-product-posting-group) | Code ile eşleşir |
| `Gen. Bus. Posting Group` | [`Gen. Business Posting Group`](01-finans.md#gen-business-posting-group) | Code ile eşleşir |
| `Unit of Measure Code` | [`Item Unit of Measure`](08-stok.md#item-unit-of-measure) | Code ile eşleşir; Item No. = No.; Type = Item iken |
| `Unit of Measure Code` | [`Resource Unit of Measure`](12-proje-kaynak.md#resource-unit-of-measure) | Code ile eşleşir; Resource No. = No.; Type = Resource iken |
| `Dimension Set ID` | [`Dimension Set Entry`](01-finans.md#dimension-set-entry) | Dimension Set ID ile eşleşir |
| `Sust. Account No.` | [`Sustainability Account`](27-surdurulebilirlik.md#sustainability-account) | No. ile eşleşir |
| `Sust. Account Category` | [`Sustain. Account Category`](27-surdurulebilirlik.md#sustain-account-category) | Code ile eşleşir |
| `Sust. Account Subcategory` | [`Sustain. Account Subcategory`](27-surdurulebilirlik.md#sustain-account-subcategory) | Code ile eşleşir; Category Code = Sust. Account Category |

## Assemble-to-Order Link

Satış satırı ile montaj emrinin bağı

> Tablo numarası 904. SQL adı: Business Central'da `[ŞİRKET ADI$Assemble-to-Order Link$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$Assemble-to-Order Link]`.

**Birincil anahtar:** `Assembly Document Type`, `Assembly Document No.`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Assembly Document Type` | Enum |  | Montaj belgesi türü (0 Teklif, 1 Sipariş, 4 Çerçeve sipariş) | 1 |
| `Assembly Document No.` | Code | 20 | Montaj belgesi numarası | 2 |
| `Type` | Enum |  | Tür (0 boş, 1 Satış, 2 Proje) | 11 |
| `Document Type` | Enum |  | Belge türü (0 Teklif, 1 Sipariş, 2 Fatura, 3 Alacak dekontu, 4 Çerçeve sipariş, 5 İade siparişi) | 12 |
| `Document No.` | Code | 20 | Belge numarası | 13 |
| `Document Line No.` | Integer |  | Belge satır numarası | 14 |
| `Assembled Quantity` | Decimal |  | Montajı yapılan miktar | 20 |
| `Job No.` | Code | 20 | Proje numarası | 40 |
| `Job Task No.` | Code | 20 | Proje görevi numarası | 41 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `Assembly Document No.` | [`Assembly Header`](#assembly-header) | anahtarla eşleşir; Document Type = Assembly Document Type; No. = Assembly Document No. |
| `Document No.` | [`Sales Line`](05-satis.md#sales-line) | Document No. ile eşleşir; Document Type = Document Type; Document No. = Document No.; Line No. = Document Line No.; Type = Sale iken |
| `Document No.` | [`Job Planning Line`](12-proje-kaynak.md#job-planning-line) | Document No. ile eşleşir; Job No. = Job No.; Job Task No. = Job Task No.; Line No. = Document Line No.; Type = Job iken |
| `Job No.` | [`Job`](12-proje-kaynak.md#job) | No. ile eşleşir |
| `Job Task No.` | [`Job Task`](12-proje-kaynak.md#job-task) | Job Task No. ile eşleşir; Job No. = Job No. |

## Assembly Setup

Montaj kurulumu (tek satır)

> Tablo numarası 905. SQL adı: Business Central'da `[ŞİRKET ADI$Assembly Setup$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$Assembly Setup]`.

**Birincil anahtar:** `Primary Key`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Primary Key` | Code | 10 | Birincil anahtar (tabloda tek satır vardır, değeri boştur) | 1 |
| `Stockout Warning` | Boolean |  | Stok yetersizliği uyarısı | 5 |
| `Assembly Order Nos.` | Code | 20 | Montaj emri numara serisi | 10 |
| `Assembly Quote Nos.` | Code | 20 | Montaj teklifi numara serisi | 20 |
| `Blanket Assembly Order Nos.` | Code | 20 | Çerçeve montaj emri numara serisi | 30 |
| `Posted Assembly Order Nos.` | Code | 20 | Kaydedilmiş montaj emri numara serisi | 50 |
| `Copy Component Dimensions from` | Option |  | Bileşen boyutları nereden kopyalansın (0 Stok veya kaynak kartı, 1 Emir başlığı) | 100 |
| `Default Location for Orders` | Code | 10 | Emirler için varsayılan lokasyon | 110 |
| `Copy Comments when Posting` | Boolean |  | Kayıtta yorumları kopyala | 120 |
| `Create Movements Automatically` | Boolean |  | Taşımaları kendiliğinden oluştur | 130 |
| `Default Gen. Bus. Post. Group` | Code | 20 | Varsayılan genel iş muhasebe grubu | 140 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `Assembly Order Nos.` | [`No. Series`](20-genel.md#no-series) | Code ile eşleşir |
| `Assembly Quote Nos.` | [`No. Series`](20-genel.md#no-series) | Code ile eşleşir |
| `Blanket Assembly Order Nos.` | [`No. Series`](20-genel.md#no-series) | Code ile eşleşir |
| `Posted Assembly Order Nos.` | [`No. Series`](20-genel.md#no-series) | Code ile eşleşir |
| `Default Location for Orders` | [`Location`](08-stok.md#location) | Code ile eşleşir |
| `Default Gen. Bus. Post. Group` | [`Gen. Business Posting Group`](01-finans.md#gen-business-posting-group) | Code ile eşleşir |

## Prod. Order Comp. Cmt Line

Üretim emri bileşenlerinin yorumları

> Tablo numarası 5416. SQL adı: Business Central'da `[ŞİRKET ADI$Prod_ Order Comp_ Cmt Line$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$Prod_ Order Comp_ Cmt Line]`.

**Birincil anahtar:** `Status`, `Prod. Order No.`, `Prod. Order Line No.`, `Prod. Order BOM Line No.`, `Line No.`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Prod. Order BOM Line No.` | Integer |  | Bileşen satır numarası | 2 |
| `Line No.` | Integer |  | Satır numarası | 3 |
| `Date` | Date |  | Tarih | 10 |
| `Comment` | Text | 80 | Yorum | 12 |
| `Code` | Code | 10 | Kod | 13 |
| `Status` | Enum |  | Durum (0 Benzetim, 1 Planlandı, 2 Kesin planlandı, 3 Serbest bırakıldı, 4 Bitti) | 22 |
| `Prod. Order No.` | Code | 20 | Üretim emri numarası | 23 |
| `Prod. Order Line No.` | Integer |  | Üretim emri satır numarası | 24 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `Prod. Order BOM Line No.` | [`Prod. Order Component`](#prod-order-component) | Line No. ile eşleşir; Status = Status; Prod. Order No. = Prod. Order No.; Prod. Order Line No. = Prod. Order Line No. |
| `Prod. Order No.` | [`Production Order`](#production-order) | No. ile eşleşir; Status = Status |
| `Prod. Order Line No.` | [`Prod. Order Line`](#prod-order-line) | Line No. ile eşleşir; Status = Status; Prod. Order No. = Prod. Order No. |

## Prod. Order Rtng Comment Line

Üretim emri operasyonlarının yorumları

> Tablo numarası 5415. SQL adı: Business Central'da `[ŞİRKET ADI$Prod_ Order Rtng Comment Line$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$Prod_ Order Rtng Comment Line]`.

**Birincil anahtar:** `Status`, `Prod. Order No.`, `Routing Reference No.`, `Routing No.`, `Operation No.`, `Line No.`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Routing No.` | Code | 20 | Rota numarası | 1 |
| `Operation No.` | Code | 10 | Operasyon numarası | 2 |
| `Line No.` | Integer |  | Satır numarası | 3 |
| `Date` | Date |  | Tarih | 10 |
| `Comment` | Text | 80 | Yorum | 12 |
| `Code` | Code | 10 | Kod | 13 |
| `Status` | Enum |  | Durum (0 Benzetim, 1 Planlandı, 2 Kesin planlandı, 3 Serbest bırakıldı, 4 Bitti) | 22 |
| `Prod. Order No.` | Code | 20 | Üretim emri numarası | 23 |
| `Routing Reference No.` | Integer |  | Rota referans numarası | 24 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `Routing No.` | [`Routing Header`](#routing-header) | No. ile eşleşir |
| `Operation No.` | [`Prod. Order Routing Line`](#prod-order-routing-line) | Operation No. ile eşleşir; Status = Status; Prod. Order No. = Prod. Order No.; Routing No. = Routing No. |
| `Prod. Order No.` | [`Production Order`](#production-order) | No. ile eşleşir; Status = Status |
| `Routing Reference No.` | [`Prod. Order Routing Line`](#prod-order-routing-line) | Routing Reference No. ile eşleşir; Routing No. = Routing No.; Operation No. = Operation No.; Prod. Order No. = Prod. Order No.; Status = Status |

## Prod. Order Routing Personnel

Üretim emri operasyonlarının personeli

> Tablo numarası 5412. SQL adı: Business Central'da `[ŞİRKET ADI$Prod_ Order Routing Personnel$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$Prod_ Order Routing Personnel]`.

**Birincil anahtar:** `Status`, `Prod. Order No.`, `Routing Reference No.`, `Routing No.`, `Operation No.`, `Line No.`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Routing No.` | Code | 20 | Rota numarası | 1 |
| `Line No.` | Integer |  | Satır numarası | 2 |
| `No.` | Code | 20 | Numara | 4 |
| `Description` | Text | 100 | Açıklama | 5 |
| `Operation No.` | Code | 10 | Operasyon numarası | 21 |
| `Status` | Enum |  | Durum (0 Benzetim, 1 Planlandı, 2 Kesin planlandı, 3 Serbest bırakıldı, 4 Bitti) | 22 |
| `Prod. Order No.` | Code | 20 | Üretim emri numarası | 23 |
| `Routing Reference No.` | Integer |  | Rota referans numarası | 24 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `Routing No.` | [`Routing Header`](#routing-header) | No. ile eşleşir |
| `Operation No.` | [`Prod. Order Routing Line`](#prod-order-routing-line) | Operation No. ile eşleşir; Status = Status; Prod. Order No. = Prod. Order No.; Routing No. = Routing No. |
| `Prod. Order No.` | [`Production Order`](#production-order) | No. ile eşleşir; Status = Status |
| `Routing Reference No.` | [`Prod. Order Routing Line`](#prod-order-routing-line) | Routing Reference No. ile eşleşir; Routing No. = Routing No.; Operation No. = Operation No.; Prod. Order No. = Prod. Order No.; Status = Status |

## Prod. Order Routing Tool

Üretim emri operasyonlarının takımları

> Tablo numarası 5411. SQL adı: Business Central'da `[ŞİRKET ADI$Prod_ Order Routing Tool$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$Prod_ Order Routing Tool]`.

**Birincil anahtar:** `Status`, `Prod. Order No.`, `Routing Reference No.`, `Routing No.`, `Operation No.`, `Line No.`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Routing No.` | Code | 20 | Rota numarası | 1 |
| `Line No.` | Integer |  | Satır numarası | 2 |
| `No.` | Code | 20 | Numara | 4 |
| `Description` | Text | 100 | Açıklama | 5 |
| `Operation No.` | Code | 10 | Operasyon numarası | 21 |
| `Status` | Enum |  | Durum (0 Benzetim, 1 Planlandı, 2 Kesin planlandı, 3 Serbest bırakıldı, 4 Bitti) | 22 |
| `Prod. Order No.` | Code | 20 | Üretim emri numarası | 23 |
| `Routing Reference No.` | Integer |  | Rota referans numarası | 24 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `Routing No.` | [`Routing Header`](#routing-header) | No. ile eşleşir |
| `Operation No.` | [`Prod. Order Routing Line`](#prod-order-routing-line) | Operation No. ile eşleşir; Status = Status; Prod. Order No. = Prod. Order No.; Routing No. = Routing No. |
| `Prod. Order No.` | [`Production Order`](#production-order) | No. ile eşleşir; Status = Status |
| `Routing Reference No.` | [`Prod. Order Routing Line`](#prod-order-routing-line) | Routing Reference No. ile eşleşir; Routing No. = Routing No.; Operation No. = Operation No.; Prod. Order No. = Prod. Order No.; Status = Status |

## Prod. Order Rtng Qlty Meas.

Üretim emri operasyonlarının kalite ölçütleri

> Tablo numarası 5413. SQL adı: Business Central'da `[ŞİRKET ADI$Prod_ Order Rtng Qlty Meas_$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$Prod_ Order Rtng Qlty Meas_]`.

**Birincil anahtar:** `Status`, `Prod. Order No.`, `Routing Reference No.`, `Routing No.`, `Operation No.`, `Line No.`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Routing No.` | Code | 20 | Rota numarası | 1 |
| `Line No.` | Integer |  | Satır numarası | 2 |
| `Qlty Measure Code` | Code | 10 | Kalite ölçütü kodu | 9 |
| `Description` | Text | 100 | Açıklama | 10 |
| `Min. Value` | Decimal |  | En küçük değer | 11 |
| `Max. Value` | Decimal |  | En büyük değer | 12 |
| `Mean Tolerance` | Decimal |  | Ortalama tolerans | 13 |
| `Operation No.` | Code | 10 | Operasyon numarası | 21 |
| `Status` | Enum |  | Durum (0 Benzetim, 1 Planlandı, 2 Kesin planlandı, 3 Serbest bırakıldı, 4 Bitti) | 22 |
| `Prod. Order No.` | Code | 20 | Üretim emri numarası | 23 |
| `Routing Reference No.` | Integer |  | Rota referans numarası | 24 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `Routing No.` | [`Routing Header`](#routing-header) | No. ile eşleşir |
| `Qlty Measure Code` | [`Quality Measure`](#quality-measure) | Code ile eşleşir |
| `Operation No.` | [`Prod. Order Routing Line`](#prod-order-routing-line) | Operation No. ile eşleşir; Status = Status; Prod. Order No. = Prod. Order No.; Routing No. = Routing No. |
| `Prod. Order No.` | [`Production Order`](#production-order) | No. ile eşleşir; Status = Status |
| `Routing Reference No.` | [`Prod. Order Routing Line`](#prod-order-routing-line) | Routing Reference No. ile eşleşir; Routing No. = Routing No.; Operation No. = Operation No.; Prod. Order No. = Prod. Order No.; Status = Status |

## Production BOM Comment Line

Üretim ürün ağacı satırlarının yorumları

> Tablo numarası 99000776. SQL adı: Business Central'da `[ŞİRKET ADI$Production BOM Comment Line$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$Production BOM Comment Line]`.

**Birincil anahtar:** `Production BOM No.`, `BOM Line No.`, `Version Code`, `Line No.`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Production BOM No.` | Code | 20 | Üretim ürün ağacı numarası | 1 |
| `BOM Line No.` | Integer |  | Ürün ağacı satır numarası | 2 |
| `Line No.` | Integer |  | Satır numarası | 3 |
| `Version Code` | Code | 20 | Sürüm kodu | 4 |
| `Date` | Date |  | Tarih | 10 |
| `Comment` | Text | 80 | Yorum | 12 |
| `Code` | Code | 10 | Kod | 13 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `Production BOM No.` | [`Production BOM Header`](#production-bom-header) | No. ile eşleşir |
| `BOM Line No.` | [`Production BOM Line`](#production-bom-line) | Line No. ile eşleşir; Production BOM No. = Production BOM No. |
| `Version Code` | [`Production BOM Version`](#production-bom-version) | Version Code ile eşleşir; Production BOM No. = Production BOM No.; Version Code = Version Code |

## Routing Comment Line

Rota operasyonlarının yorumları

> Tablo numarası 99000775. SQL adı: Business Central'da `[ŞİRKET ADI$Routing Comment Line$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$Routing Comment Line]`.

**Birincil anahtar:** `Routing No.`, `Version Code`, `Operation No.`, `Line No.`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Routing No.` | Code | 20 | Rota numarası | 1 |
| `Operation No.` | Code | 10 | Operasyon numarası | 2 |
| `Line No.` | Integer |  | Satır numarası | 3 |
| `Version Code` | Code | 20 | Sürüm kodu | 4 |
| `Date` | Date |  | Tarih | 10 |
| `Comment` | Text | 80 | Yorum | 12 |
| `Code` | Code | 10 | Kod | 13 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `Routing No.` | [`Routing Header`](#routing-header) | No. ile eşleşir |
| `Operation No.` | [`Routing Line`](#routing-line) | Operation No. ile eşleşir; Routing No. = Routing No.; Version Code = Version Code |
| `Version Code` | [`Routing Version`](#routing-version) | Version Code ile eşleşir; Routing No. = Routing No. |

## Manufacturing Comment Line

İş merkezi, makine, reçete ve rota yorumları

> Tablo numarası 99000770. SQL adı: Business Central'da `[ŞİRKET ADI$Manufacturing Comment Line$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$Manufacturing Comment Line]`.

**Birincil anahtar:** `Table Name`, `No.`, `Line No.`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Table Name` | Enum |  | Tablo adı (0 İş merkezi, 1 Makine, 2 Rota, 3 Üretim reçetesi) | 1 |
| `No.` | Code | 20 | Numara | 2 |
| `Line No.` | Integer |  | Satır numarası | 3 |
| `Date` | Date |  | Tarih | 4 |
| `Code` | Code | 10 | Kod | 5 |
| `Comment` | Text | 80 | Yorum | 6 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `No.` | [`Work Center`](#work-center) | No. ile eşleşir; Table Name = Work Center iken |
| `No.` | [`Machine Center`](#machine-center) | No. ile eşleşir; Table Name = Machine Center iken |
| `No.` | [`Routing Header`](#routing-header) | No. ile eşleşir; Table Name = Routing Header iken |
| `No.` | [`Production BOM Header`](#production-bom-header) | No. ile eşleşir; Table Name = Production BOM Header iken |

## Standard Task Description

Standart görevlerin açıklama metinleri

> Tablo numarası 99000783. SQL adı: Business Central'da `[ŞİRKET ADI$Standard Task Description$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$Standard Task Description]`.

**Birincil anahtar:** `Standard Task Code`, `Line No.`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Standard Task Code` | Code | 10 | Standart görev kodu | 1 |
| `Line No.` | Integer |  | Satır numarası | 2 |
| `Text` | Text | 50 | Metin | 10 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `Standard Task Code` | [`Standard Task`](#standard-task) | Code ile eşleşir |

## Standard Task Personnel

Standart görevlerin personeli

> Tablo numarası 99000782. SQL adı: Business Central'da `[ŞİRKET ADI$Standard Task Personnel$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$Standard Task Personnel]`.

**Birincil anahtar:** `Standard Task Code`, `Line No.`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Standard Task Code` | Code | 10 | Standart görev kodu | 1 |
| `Line No.` | Integer |  | Satır numarası | 2 |
| `No.` | Code | 20 | Numara | 4 |
| `Description` | Text | 100 | Açıklama | 5 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `Standard Task Code` | [`Standard Task`](#standard-task) | Code ile eşleşir |

## Standard Task Tool

Standart görevlerin takımları

> Tablo numarası 99000781. SQL adı: Business Central'da `[ŞİRKET ADI$Standard Task Tool$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$Standard Task Tool]`.

**Birincil anahtar:** `Standard Task Code`, `Line No.`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Standard Task Code` | Code | 10 | Standart görev kodu | 1 |
| `Line No.` | Integer |  | Satır numarası | 2 |
| `No.` | Code | 20 | Numara | 4 |
| `Description` | Text | 100 | Açıklama | 5 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `Standard Task Code` | [`Standard Task`](#standard-task) | Code ile eşleşir |

## Standard Task Quality Measure

Standart görevlerin kalite ölçütleri

> Tablo numarası 99000784. SQL adı: Business Central'da `[ŞİRKET ADI$Standard Task Quality Measure$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$Standard Task Quality Measure]`.

**Birincil anahtar:** `Standard Task Code`, `Line No.`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Standard Task Code` | Code | 10 | Standart görev kodu | 1 |
| `Line No.` | Integer |  | Satır numarası | 2 |
| `Qlty Measure Code` | Code | 10 | Kalite ölçütü kodu | 9 |
| `Description` | Text | 100 | Açıklama | 10 |
| `Min. Value` | Decimal |  | En küçük değer | 11 |
| `Max. Value` | Decimal |  | En büyük değer | 12 |
| `Mean Tolerance` | Decimal |  | Ortalama tolerans | 13 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `Standard Task Code` | [`Standard Task`](#standard-task) | Code ile eşleşir |
| `Qlty Measure Code` | [`Quality Measure`](#quality-measure) | Code ile eşleşir |

## Registered Absence

İş merkezi ve makine için kaydedilen duruşlar

> Tablo numarası 99000848. SQL adı: Business Central'da `[ŞİRKET ADI$Registered Absence$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$Registered Absence]`.

**Birincil anahtar:** `Capacity Type`, `No.`, `Date`, `Starting Time`, `Ending Time`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Capacity Type` | Enum |  | Kapasite türü (0 İş merkezi, 1 Makine) | 1 |
| `No.` | Code | 20 | Numara | 2 |
| `Date` | Date |  | Tarih | 3 |
| `Starting Time` | Time |  | Başlangıç saati | 4 |
| `Ending Time` | Time |  | Bitiş saati | 5 |
| `Description` | Text | 100 | Açıklama | 6 |
| `Capacity` | Decimal |  | Kapasite | 7 |
| `Starting Date-Time` | DateTime |  | Başlangıç zamanı | 8 |
| `Ending Date-Time` | DateTime |  | Bitiş zamanı | 9 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `No.` | [`Work Center`](#work-center) | No. ile eşleşir; Capacity Type = Work Center iken |
| `No.` | [`Machine Center`](#machine-center) | No. ile eşleşir; Capacity Type = Machine Center iken |

## Assembly Comment Line

Montaj emirlerinin yorumları

> Tablo numarası 906. SQL adı: Business Central'da `[ŞİRKET ADI$Assembly Comment Line$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$Assembly Comment Line]`.

**Birincil anahtar:** `Document Type`, `Document No.`, `Document Line No.`, `Line No.`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Document Type` | Enum |  | Belge türü (0 Teklif, 1 Montaj emri, 4 Çerçeve sipariş, 5 Kaydedilmiş montaj) | 1 |
| `Document No.` | Code | 20 | Belge numarası | 2 |
| `Document Line No.` | Integer |  | Belge satır numarası | 3 |
| `Line No.` | Integer |  | Satır numarası | 4 |
| `Date` | Date |  | Tarih | 10 |
| `Code` | Code | 10 | Kod | 11 |
| `Comment` | Text | 80 | Yorum | 12 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `Document No.` | [`Posted Assembly Header`](#posted-assembly-header) | No. ile eşleşir; Document Type = Posted Assembly iken |
| `Document No.` | [`Assembly Header`](#assembly-header) | No. ile eşleşir; Document Type = Document Type |

## Posted Assemble-to-Order Link

Kaydedilmiş satış satırı ile kaydedilmiş montajın bağı

> Tablo numarası 914. SQL adı: Business Central'da `[ŞİRKET ADI$Posted Assemble-to-Order Link$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$Posted Assemble-to-Order Link]`.

**Birincil anahtar:** `Assembly Document Type`, `Assembly Document No.`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Assembly Document Type` | Option |  | Montaj belgesi türü (0 boş, 1 Montaj) | 1 |
| `Assembly Document No.` | Code | 20 | Montaj belgesi numarası | 2 |
| `Document Type` | Enum |  | Belge türü (0 boş, 1 Satış sevkiyatı) | 12 |
| `Document No.` | Code | 20 | Belge numarası | 13 |
| `Document Line No.` | Integer |  | Belge satır numarası | 14 |
| `Assembled Quantity` | Decimal |  | Montajı yapılan miktar | 20 |
| `Assembled Quantity (Base)` | Decimal |  | Montajı yapılan miktar (temel birimde) | 21 |
| `Assembly Order No.` | Code | 20 | Montaj emri numarası | 32 |
| `Order No.` | Code | 20 | Sipariş numarası | 33 |
| `Order Line No.` | Integer |  | Sipariş satır numarası | 34 |
| `Job No.` | Code | 20 | Proje numarası | 40 |
| `Job Task No.` | Code | 20 | Proje görevi numarası | 41 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `Assembly Document No.` | [`Posted Assembly Header`](#posted-assembly-header) | No. ile eşleşir; No. = Assembly Document No.; Assembly Document Type = Assembly iken |
| `Document No.` | [`Sales Shipment Line`](05-satis.md#sales-shipment-line) | Document No. ile eşleşir; Document No. = Document No.; Line No. = Document Line No.; Document Type = Sales Shipment iken |
| `Job No.` | [`Job`](12-proje-kaynak.md#job) | No. ile eşleşir |
| `Job Task No.` | [`Job Task`](12-proje-kaynak.md#job-task) | Job Task No. ile eşleşir; Job No. = Job No. |
