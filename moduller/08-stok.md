# Stok Modülü

[← Ana sayfa](../README.md) · 108 tablo

| Tablo | Açıklama | Alan |
|---|---|---|
| [`Item`](#item) | Stok (malzeme, hizmet) kartı | 261 |
| [`Item Ledger Entry`](#item-ledger-entry) | Stok hareketleri (miktar) | 100 |
| [`Value Entry`](#value-entry) | Değer hareketleri: stok hareketlerinin maliyet ve satış tutarları | 81 |
| [`Item Application Entry`](#item-application-entry) | Giriş ve çıkış hareketlerinin eşleşmesi | 19 |
| [`Item Journal Line`](#item-journal-line) | Kaydedilmemiş stok günlüğü satırları | 187 |
| [`Item Journal Batch`](#item-journal-batch) | Stok günlüğü grupları | 10 |
| [`Item Journal Template`](#item-journal-template) | Stok günlüğü şablonları | 18 |
| [`Standard Item Journal`](#standard-item-journal) | Tekrar kullanılan stok günlüğü başlıkları | 3 |
| [`Standard Item Journal Line`](#standard-item-journal-line) | Tekrar kullanılan stok günlüğü satırları | 50 |
| [`Item Register`](#item-register) | Stok kayıt defteri: her kayıt işleminin ilk ve son numaraları | 15 |
| [`Item Variant`](#item-variant) | Stok varyantları (renk, beden vb.) | 11 |
| [`Item Unit of Measure`](#item-unit-of-measure) | Stokun ölçü birimleri ve çevrim katsayıları | 10 |
| [`Item Category`](#item-category) | Stok kategorileri | 8 |
| [`Item Translation`](#item-translation) | Stok açıklamalarının çevirileri | 5 |
| [`Item Reference`](#item-reference) | Stok referansları: barkod, müşteri ve satıcı ürün numaraları | 11 |
| [`Item Vendor`](#item-vendor) | Stokun satıcıları ve tedarik süreleri | 6 |
| [`Item Substitution`](#item-substitution) | İkame (muadil) ürünler | 15 |
| [`Item Charge`](#item-charge) | Ek maliyet türleri (navlun, sigorta, gümrük) | 18 |
| [`Item Templ.`](#item-templ) | Yeni stok açarken kullanılan şablonlar | 109 |
| [`Item Attribute`](#item-attribute) | Stok özellikleri | 6 |
| [`Item Attribute Value`](#item-attribute-value) | Stok özelliklerinin değerleri | 7 |
| [`Item Attribute Value Mapping`](#item-attribute-value-mapping) | Stok veya kategoriye bağlanan özellik değerleri | 4 |
| [`Nonstock Item`](#nonstock-item) | Katalog ürünleri (stok kartı henüz açılmamış) | 18 |
| [`Manufacturer`](#manufacturer) | Üretici firmalar | 2 |
| [`Purchasing`](#purchasing) | Satınalma kodları (doğrudan sevkiyat, özel sipariş) | 4 |
| [`Location`](#location) | Lokasyonlar (depolar) | 62 |
| [`Stockkeeping Unit`](#stockkeeping-unit) | Stok tutma birimi: stokun lokasyon ve varyant bazındaki ayarları | 91 |
| [`Responsibility Center`](#responsibility-center) | Sorumluluk merkezleri | 20 |
| [`Inventory Posting Group`](#inventory-posting-group) | Stok muhasebe grupları | 2 |
| [`Inventory Posting Setup`](#inventory-posting-setup) | Stok muhasebe kurulumu: lokasyon ve gruba göre stok hesapları | 13 |
| [`Inventory Setup`](#inventory-setup) | Stok kurulumu (tek satır) | 56 |
| [`Inventory Period`](#inventory-period) | Stok dönemleri | 3 |
| [`Inventory Comment Line`](#inventory-comment-line) | Stok belgelerinin yorumları | 6 |
| [`Transfer Header`](#transfer-header) | Açık transfer siparişi başlıkları | 66 |
| [`Transfer Line`](#transfer-line) | Açık transfer siparişi satırları | 83 |
| [`Transfer Shipment Header`](#transfer-shipment-header) | Kaydedilmiş transfer sevkiyatı başlıkları | 52 |
| [`Transfer Shipment Line`](#transfer-shipment-line) | Kaydedilmiş transfer sevkiyatı satırları | 51 |
| [`Transfer Receipt Header`](#transfer-receipt-header) | Kaydedilmiş transfer girişi başlıkları | 50 |
| [`Transfer Receipt Line`](#transfer-receipt-line) | Kaydedilmiş transfer girişi satırları | 42 |
| [`Direct Trans. Header`](#direct-trans-header) | Kaydedilmiş doğrudan transfer başlıkları | 38 |
| [`Direct Trans. Line`](#direct-trans-line) | Kaydedilmiş doğrudan transfer satırları | 40 |
| [`Transfer Route`](#transfer-route) | Lokasyonlar arası transfer rotaları | 7 |
| [`Invt. Document Header`](#invt-document-header) | Açık stok giriş ve çıkış belgesi başlıkları | 23 |
| [`Invt. Document Line`](#invt-document-line) | Açık stok giriş ve çıkış belgesi satırları | 57 |
| [`Invt. Receipt Header`](#invt-receipt-header) | Kaydedilmiş stok girişi başlıkları | 20 |
| [`Invt. Receipt Line`](#invt-receipt-line) | Kaydedilmiş stok girişi satırları | 47 |
| [`Invt. Shipment Header`](#invt-shipment-header) | Kaydedilmiş stok çıkışı başlıkları | 20 |
| [`Invt. Shipment Line`](#invt-shipment-line) | Kaydedilmiş stok çıkışı satırları | 50 |
| [`Phys. Inventory Ledger Entry`](#phys-inventory-ledger-entry) | Sayım hareketleri | 38 |
| [`Phys. Invt. Counting Period`](#phys-invt-counting-period) | Dönemsel sayım kodları | 3 |
| [`Phys. Invt. Order Header`](#phys-invt-order-header) | Sayım emri başlıkları | 19 |
| [`Phys. Invt. Order Line`](#phys-invt-order-line) | Sayım emri satırları | 40 |
| [`Phys. Invt. Record Header`](#phys-invt-record-header) | Sayım tutanağı başlıkları | 13 |
| [`Phys. Invt. Record Line`](#phys-invt-record-line) | Sayım tutanağı satırları | 32 |
| [`Item Tracking Code`](#item-tracking-code) | Seri, lot ve paket izleme kuralları | 60 |
| [`Serial No. Information`](#serial-no-information) | Seri numarası kartları | 13 |
| [`Lot No. Information`](#lot-no-information) | Lot kartları | 15 |
| [`Package No. Information`](#package-no-information) | Paket kartları | 14 |
| [`Tracking Specification`](#tracking-specification) | Belge satırlarına girilen seri, lot ve paket bilgileri | 47 |
| [`Item Entry Relation`](#item-entry-relation) | Stok hareketinin kaydedilmiş belge satırıyla bağı (izlemeli stoklar) | 12 |
| [`Value Entry Relation`](#value-entry-relation) | Değer hareketinin kaydedilmiş fatura satırıyla bağı (izlemeli stoklar) | 2 |
| [`G/L - Item Ledger Relation`](#gl---item-ledger-relation) | Muhasebe kaydı ile değer hareketinin bağı | 3 |
| [`Post Value Entry to G/L`](#post-value-entry-to-gl) | Muhasebeleşmeyi bekleyen değer hareketleri | 3 |
| [`Avg. Cost Adjmt. Entry Point`](#avg-cost-adjmt-entry-point) | Ortalama maliyeti düzeltilecek stok ve tarihler | 5 |
| [`Inventory Adjmt. Entry (Order)`](#inventory-adjmt-entry-order) | Üretim ve montaj emirlerinin maliyet düzeltme durumu | 31 |
| [`Item Budget Name`](#item-budget-name) | Satış ve satınalma bütçesi başlıkları | 7 |
| [`Item Budget Entry`](#item-budget-entry) | Satış ve satınalma bütçesi kayıtları | 19 |
| [`Item Analysis View`](#item-analysis-view) | Stok analizi görünümleri | 17 |
| [`Item Analysis View Entry`](#item-analysis-view-entry) | Stok analizi için özetlenen kayıtlar | 20 |
| [`Tariff Number`](#tariff-number) | Gümrük tarife numaraları (GTİP) | 5 |
| [`Unit of Measure`](#unit-of-measure) | Ölçü birimleri | 6 |
| [`Unit of Measure Translation`](#unit-of-measure-translation) | Ölçü birimi açıklamalarının çevirileri | 3 |
| [`Item Attribute Translation`](#item-attribute-translation) | Stok özelliği adlarının çevirileri | 3 |
| [`Item Attr. Value Translation`](#item-attr-value-translation) | Stok özelliği değerlerinin çevirileri | 4 |
| [`Item Var. Attr. Value Mapping`](#item-var-attr-value-mapping) | Stok varyantına bağlanan özellik değerleri | 6 |
| [`Substitution Condition`](#substitution-condition) | İkame ürün kullanım koşulları | 8 |
| [`Nonstock Item Setup`](#nonstock-item-setup) | Katalog ürününden stok numarası oluşturma ayarı (tek satır) | 3 |
| [`Unit Group`](#unit-group) | Dataverse'e eşlenen ölçü birimi grupları | 4 |
| [`Item Application Entry History`](#item-application-entry-history) | Silinen veya değişen stok kapamalarının geçmişi | 16 |
| [`Stockkeeping Unit Comment Line`](#stockkeeping-unit-comment-line) | Stok tutma birimi yorumları | 7 |
| [`Item Tracking Comment`](#item-tracking-comment) | Seri, lot ve paket kartlarının yorumları | 7 |
| [`Phys. Invt. Comment Line`](#phys-invt-comment-line) | Sayım emirlerinin yorumları | 7 |
| [`Pstd. Phys. Invt. Order Hdr`](#pstd-phys-invt-order-hdr) | Kaydedilmiş sayım emri başlıkları | 20 |
| [`Pstd. Phys. Invt. Order Line`](#pstd-phys-invt-order-line) | Kaydedilmiş sayım emri satırları | 38 |
| [`Pstd. Phys. Invt. Record Hdr`](#pstd-phys-invt-record-hdr) | Kaydedilmiş sayım tutanağı başlıkları | 12 |
| [`Pstd. Phys. Invt. Record Line`](#pstd-phys-invt-record-line) | Kaydedilmiş sayım tutanağı satırları | 25 |
| [`Pstd. Phys. Invt. Tracking`](#pstd-phys-invt-tracking) | Kaydedilmiş sayımda seri ve lot bazında farklar | 15 |
| [`Exp. Invt. Order Tracking`](#exp-invt-order-tracking) | Sayım emrinde beklenen seri, lot ve paketler | 7 |
| [`Pstd.Exp.Invt.Order.Tracking`](#pstdexpinvtordertracking) | Kaydedilmiş sayım emrinde beklenen seri, lot ve paketler | 7 |
| [`Invt. Order Tracking`](#invt-order-tracking) | Sayım emrinde seri, lot ve paket bazında sayılan ve beklenen miktar | 10 |
| [`Inventory Period Entry`](#inventory-period-entry) | Stok dönemini kapatma ve yeniden açma geçmişi | 8 |
| [`Standard Cost Worksheet Name`](#standard-cost-worksheet-name) | Standart maliyet çalışma sayfası adları | 2 |
| [`Standard Cost Worksheet`](#standard-cost-worksheet) | Standart maliyeti toplu değiştirme sayfası satırları | 32 |
| [`Cost Adjustment Log`](#cost-adjustment-log) | Maliyet düzeltme çalıştırmalarının günlüğü | 10 |
| [`Cost Adjmt. Action Message`](#cost-adjmt-action-message) | Maliyet düzeltmesiyle ilgili uyarılar ve öneriler | 9 |
| [`Inventory Report Header`](#inventory-report-header) | Stok-muhasebe mutabakat raporunun başlığı | 8 |
| [`Inventory Report Entry`](#inventory-report-entry) | Stok-muhasebe mutabakat raporunun satırları | 41 |
| [`Item Analysis View Filter`](#item-analysis-view-filter) | Stok analizi görünümünün boyut süzgeçleri | 4 |
| [`Item Analysis View Budg. Entry`](#item-analysis-view-budg-entry) | Stok analizi için özetlenen bütçe kayıtları | 15 |
| [`Analysis Report Name`](#analysis-report-name) | Satış, alış ve stok analiz raporları | 5 |
| [`Analysis Line Template`](#analysis-line-template) | Analiz raporu satır şablonları | 5 |
| [`Analysis Line`](#analysis-line) | Analiz raporu satır tanımları | 26 |
| [`Analysis Column Template`](#analysis-column-template) | Analiz raporu sütun şablonları | 3 |
| [`Analysis Column`](#analysis-column) | Analiz raporu sütun tanımları | 19 |
| [`Analysis Type`](#analysis-type) | Analiz sütunlarında kullanılan ölçüler | 5 |
| [`ABC Analysis Setup`](#abc-analysis-setup) | ABC analizi sınıf payları (tek satır) | 4 |
| [`Matched Order Line`](#matched-order-line) | Fatura satırı ile eşleşen sipariş satırlarının bağı | 6 |
| [`Posted Matched Order Line`](#posted-matched-order-line) | Kaydedilmiş fatura satırı ile sipariş satırlarının bağı | 6 |

## Item

Stok (malzeme, hizmet) kartı

> Tablo numarası 27. SQL adı: Business Central'da `[ŞİRKET ADI$Item$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$Item]`.

> Eldeki stok (`Inventory`) FlowField'dır, `Item Ledger Entry` tablosundaki `Quantity` toplanarak bulunur.

> Resmî eklentilerin eklediği alanlar listenin sonundadır; yalnızca eklenti kuruluysa bulunur. SQL'de sütun adının sonuna eklenti numarası gelir: Subscription Billing `$3099ffc7-4cf7-4df6-9b96-7e4bc2bb587c`; Sustainability `$b3780cd9-f8f8-4a83-a4d5-0c2ad87b28af`; Intrastat Core `$70912191-3c4c-49fc-a1de-bc6ea1ac9da6`; Service Declaration `$e2ae191d-8829-44c3-a373-3749a2742d4d`; Withholding Tax `$c31ee575-3fc7-4388-98ee-d75aa2fc5f87`; Sales and Inventory Forecast `$c526b3e9-b8ca-4683-81ba-fcd5f6b1472a`; Excise Taxes `$a7bd3b4e-5469-4185-88b5-06745dd4c153`.

**Birincil anahtar:** `No.`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `No.` | Code | 20 | Stok numarası | 1 |
| `No. 2` | Code | 20 | İkinci numara | 2 |
| `Description` | Text | 100 | Açıklama | 3 |
| `Search Description` | Code | 100 | Arama açıklaması | 4 |
| `Description 2` | Text | 50 | Açıklamanın devamı | 5 |
| `Assembly BOM` | Boolean |  | Montaj ürün ağacı var; FlowField, SQL'de yok, kaynağı BOM Component | 6 |
| `Base Unit of Measure` | Code | 10 | Temel ölçü birimi | 8 |
| `Price Unit Conversion` | Integer |  | Fiyat birimi çevrimi | 9 |
| `Type` | Enum |  | Stok türü (0 Stok, 1 Servis, 2 Stok dışı) | 10 |
| `Inventory Posting Group` | Code | 20 | Stok muhasebe grubu | 11 |
| `Shelf No.` | Code | 10 | Raf numarası | 12 |
| `Item Disc. Group` | Code | 20 | Stok iskonto grubu | 14 |
| `Allow Invoice Disc.` | Boolean |  | Fatura iskontosuna izin ver | 15 |
| `Statistics Group` | Integer |  | İstatistik grubu | 16 |
| `Commission Group` | Integer |  | Komisyon grubu | 17 |
| `Unit Price` | Decimal |  | Birim satış fiyatı | 18 |
| `Price/Profit Calculation` | Enum |  | Fiyat/kâr hesaplama ilişkisi (0 Kâr = fiyat - maliyet, 1 Fiyat = maliyet + kâr, 2 İlişki yok) | 19 |
| `Profit %` | Decimal |  | Kâr oranı (%) | 20 |
| `Costing Method` | Enum |  | Maliyet yöntemi (0 FIFO, 1 LIFO, 2 Özel tanımlı, 3 Ortalama, 4 Standart) | 21 |
| `Unit Cost` | Decimal |  | Birim maliyet | 22 |
| `Standard Cost` | Decimal |  | Standart maliyet | 24 |
| `Last Direct Cost` | Decimal |  | Son doğrudan maliyet | 25 |
| `Indirect Cost %` | Decimal |  | Dolaylı maliyet (%) | 28 |
| `Cost is Adjusted` | Boolean |  | Maliyeti düzeltildi | 29 |
| `Allow Online Adjustment` | Boolean |  | Çevrimiçi maliyet düzeltmeye izin ver | 30 |
| `Vendor No.` | Code | 20 | Satıcı numarası | 31 |
| `Vendor Item No.` | Text | 50 | Satıcının ürün numarası | 32 |
| `Lead Time Calculation` | DateFormula |  | Tedarik süresi formülü | 33 |
| `Reorder Point` | Decimal |  | Yeniden sipariş noktası | 34 |
| `Maximum Inventory` | Decimal |  | En çok stok | 35 |
| `Reorder Quantity` | Decimal |  | Yeniden sipariş miktarı | 36 |
| `Alternative Item No.` | Code | 20 | Alternatif stok numarası | 37 |
| `Unit List Price` | Decimal |  | Birim liste fiyatı | 38 |
| `Duty Due %` | Decimal |  | Gümrük vergisi (%) | 39 |
| `Duty Code` | Code | 10 | Gümrük vergisi kodu | 40 |
| `Gross Weight` | Decimal |  | Brüt ağırlık | 41 |
| `Net Weight` | Decimal |  | Net ağırlık | 42 |
| `Units per Parcel` | Decimal |  | Koli başına birim | 43 |
| `Unit Volume` | Decimal |  | Birim hacim | 44 |
| `Durability` | Code | 10 | Dayanıklılık | 45 |
| `Freight Type` | Code | 10 | Navlun türü | 46 |
| `Tariff No.` | Code | 20 | Gümrük tarife numarası | 47 |
| `Duty Unit Conversion` | Decimal |  | Gümrük birimi çevrimi | 48 |
| `Country/Region Purchased Code` | Code | 10 | Satın alınan ülke/bölge kodu | 49 |
| `Budget Quantity` | Decimal |  | Bütçe miktarı | 50 |
| `Budgeted Amount` | Decimal |  | Bütçelenen tutar | 51 |
| `Budget Profit` | Decimal |  | Bütçe kârı | 52 |
| `Comment` | Boolean |  | Yorum var mı; FlowField, SQL'de yok, kaynağı Comment Line | 53 |
| `Blocked` | Boolean |  | Bloke | 54 |
| `Cost is Posted to G/L` | Boolean |  | Maliyeti muhasebeleşti; FlowField, SQL'de yok, kaynağı Post Value Entry to G/L | 55 |
| `Block Reason` | Text | 250 | Bloke nedeni | 56 |
| `Last DateTime Modified` | DateTime |  | Son değişiklik tarihi ve saati | 61 |
| `Last Date Modified` | Date |  | Son değişiklik tarihi | 62 |
| `Last Time Modified` | Time |  | Son değişiklik saati | 63 |
| `Date Filter` | Date |  | Tarih süzgeci; FlowFilter, SQL'de yok | 64 |
| `Global Dimension 1 Filter` | Code | 20 | 1. genel boyut süzgeci; FlowFilter, SQL'de yok | 65 |
| `Global Dimension 2 Filter` | Code | 20 | 2. genel boyut süzgeci; FlowFilter, SQL'de yok | 66 |
| `Location Filter` | Code | 10 | Lokasyon süzgeci; FlowFilter, SQL'de yok | 67 |
| `Inventory` | Decimal |  | Eldeki stok; FlowField, SQL'de yok, kaynağı Item Ledger Entry | 68 |
| `Net Invoiced Qty.` | Decimal |  | Faturalanan net miktar; FlowField, SQL'de yok, kaynağı Item Ledger Entry | 69 |
| `Net Change` | Decimal |  | Dönem net değişimi; FlowField, SQL'de yok, kaynağı Item Ledger Entry | 70 |
| `Purchases (Qty.)` | Decimal |  | Alış miktarı; FlowField, SQL'de yok, kaynağı Item Ledger Entry | 71 |
| `Sales (Qty.)` | Decimal |  | Satış miktarı; FlowField, SQL'de yok, kaynağı Value Entry | 72 |
| `Positive Adjmt. (Qty.)` | Decimal |  | Artı düzeltme miktarı; FlowField, SQL'de yok, kaynağı Item Ledger Entry | 73 |
| `Negative Adjmt. (Qty.)` | Decimal |  | Eksi düzeltme miktarı; FlowField, SQL'de yok, kaynağı Item Ledger Entry | 74 |
| `Purchases (LCY)` | Decimal |  | Alış tutarı, yerel para biriminde; FlowField, SQL'de yok, kaynağı Value Entry | 77 |
| `Sales (LCY)` | Decimal |  | Satış tutarı, yerel para biriminde; FlowField, SQL'de yok, kaynağı Value Entry | 78 |
| `Positive Adjmt. (LCY)` | Decimal |  | Artı düzeltme, yerel para biriminde; FlowField, SQL'de yok, kaynağı Value Entry | 79 |
| `Negative Adjmt. (LCY)` | Decimal |  | Eksi düzeltme, yerel para biriminde; FlowField, SQL'de yok, kaynağı Value Entry | 80 |
| `COGS (LCY)` | Decimal |  | Satılan malın maliyeti, yerel para biriminde; FlowField, SQL'de yok, kaynağı Value Entry | 83 |
| `Qty. on Purch. Order` | Decimal |  | Satınalma siparişlerindeki miktar; FlowField, SQL'de yok, kaynağı Purchase Line | 84 |
| `Qty. on Sales Order` | Decimal |  | Satış siparişlerindeki miktar; FlowField, SQL'de yok, kaynağı Sales Line | 85 |
| `Price Includes VAT` | Boolean |  | Fiyat KDV dahil | 87 |
| `Drop Shipment Filter` | Boolean |  | Doğrudan sevkiyat (satıcıdan müşteriye) süzgeci; FlowFilter, SQL'de yok | 89 |
| `VAT Bus. Posting Gr. (Price)` | Code | 20 | Fiyatta kullanılacak KDV iş muhasebe grubu | 90 |
| `Gen. Prod. Posting Group` | Code | 20 | Genel ürün muhasebe grubu | 91 |
| `Picture` | MediaSet |  | Resim | 92 |
| `Transferred (Qty.)` | Decimal |  | Transfer edilen miktar; FlowField, SQL'de yok, kaynağı Item Ledger Entry | 93 |
| `Transferred (LCY)` | Decimal |  | Transfer edilen, yerel para biriminde; FlowField, SQL'de yok, kaynağı Value Entry | 94 |
| `Country/Region of Origin Code` | Code | 10 | Menşe ülke/bölge kodu | 95 |
| `Automatic Ext. Texts` | Boolean |  | Ek metinler kendiliğinden eklensin mi | 96 |
| `No. Series` | Code | 20 | Numara serisi | 97 |
| `Tax Group Code` | Code | 20 | Satış vergisi grubu kodu | 98 |
| `VAT Prod. Posting Group` | Code | 20 | KDV ürün muhasebe grubu | 99 |
| `Reserve` | Enum |  | Rezervasyon ayarı (0 Hiçbir zaman, 1 İsteğe bağlı, 2 Her zaman) | 100 |
| `Reserved Qty. on Inventory` | Decimal |  | Stoktan rezerve edilen miktar; FlowField, SQL'de yok, kaynağı Reservation Entry | 101 |
| `Reserved Qty. on Purch. Orders` | Decimal |  | Satınalma siparişlerinden rezerve miktar; FlowField, SQL'de yok, kaynağı Reservation Entry | 102 |
| `Reserved Qty. on Sales Orders` | Decimal |  | Satış siparişlerine rezerve miktar; FlowField, SQL'de yok, kaynağı Reservation Entry | 103 |
| `Global Dimension 1 Code` | Code | 20 | 1. genel boyut değeri kodu | 105 |
| `Global Dimension 2 Code` | Code | 20 | 2. genel boyut değeri kodu | 106 |
| `Res. Qty. on Outbound Transfer` | Decimal |  | Çıkış transferine rezerve miktar; FlowField, SQL'de yok, kaynağı Reservation Entry | 107 |
| `Res. Qty. on Inbound Transfer` | Decimal |  | Giriş transferinden rezerve miktar; FlowField, SQL'de yok, kaynağı Reservation Entry | 108 |
| `Res. Qty. on Sales Returns` | Decimal |  | Satış iadelerinden rezerve miktar; FlowField, SQL'de yok, kaynağı Reservation Entry | 109 |
| `Res. Qty. on Purch. Returns` | Decimal |  | Alış iadelerine rezerve miktar; FlowField, SQL'de yok, kaynağı Reservation Entry | 110 |
| `Stockout Warning` | Option |  | Stok yetersizliği uyarısı (0 Varsayılan, 1 Hayır, 2 Evet) | 120 |
| `Prevent Negative Inventory` | Option |  | Eksi stoku engelle (0 Varsayılan, 1 Hayır, 2 Evet) | 121 |
| `Variant Mandatory if Exists` | Option |  | Varyant varsa zorunlu (0 Varsayılan, 1 Hayır, 2 Evet) | 122 |
| `Application Wksh. User ID` | Code | 128 | Kapama çalışma sayfasını kullanan | 521 |
| `Coupled to Dataverse` | Boolean |  | Dataverse ile eşlendi; FlowField, SQL'de yok, kaynağı CRM Integration Record | 721 |
| `Assembly Policy` | Enum |  | Montaj politikası (0 Stoka montaj, 1 Siparişe montaj) | 910 |
| `Qty. on Job Order` | Decimal |  | Projelerdeki miktar; FlowField, SQL'de yok, kaynağı Job Planning Line | 1001 |
| `Res. Qty. on Job Order` | Decimal |  | Projelere rezerve miktar; FlowField, SQL'de yok, kaynağı Reservation Entry | 1002 |
| `GTIN` | Code | 14 | Küresel ürün numarası (GTIN, barkod) | 1217 |
| `Default Deferral Template Code` | Code | 10 | Varsayılan erteleme şablonu kodu | 1700 |
| `Low-Level Code` | Integer |  | Ürün ağacı en alt düzeyi | 5400 |
| `Lot Size` | Decimal |  | Parti büyüklüğü | 5401 |
| `Serial Nos.` | Code | 20 | Seri numarası numara serisi | 5402 |
| `Last Unit Cost Calc. Date` | Date |  | Son birim maliyet hesaplama tarihi | 5403 |
| `Rolled-up Material Cost` | Decimal |  | Alt düzeylerle malzeme maliyeti | 5404 |
| `Rolled-up Capacity Cost` | Decimal |  | Alt düzeylerle kapasite maliyeti | 5405 |
| `Scrap %` | Decimal |  | Fire (%) | 5407 |
| `Rolled-up Mat. Non-Invt. Cost` | Decimal |  | Alt düzeylerle stok dışı malzeme maliyeti | 5408 |
| `Inventory Value Zero` | Boolean |  | Stok değeri sıfır | 5409 |
| `Discrete Order Quantity` | Integer |  | Ayrık sipariş miktarı | 5410 |
| `Minimum Order Quantity` | Decimal |  | En az sipariş miktarı | 5411 |
| `Maximum Order Quantity` | Decimal |  | En çok sipariş miktarı | 5412 |
| `Safety Stock Quantity` | Decimal |  | Güvenlik stoku miktarı | 5413 |
| `Order Multiple` | Decimal |  | Sipariş katı | 5414 |
| `Safety Lead Time` | DateFormula |  | Güvenlik süresi | 5415 |
| `Flushing Method` | Enum |  | Otomatik sarf yöntemi (0 Elle, 1 İleri, 2 Geri, 3 Toplama ve ileri, 4 Toplama ve geri, 6 Toplama ve elle) | 5417 |
| `Replenishment System` | Enum |  | Tedarik sistemi (0 Alış, 1 Üretim emri, 2 Transfer, 3 Montaj, 4 boş) | 5419 |
| `Rounding Precision` | Decimal |  | Yuvarlama hassasiyeti | 5422 |
| `Bin Filter` | Code | 20 | Raf (bin) süzgeci; FlowFilter, SQL'de yok | 5423 |
| `Variant Filter` | Code | 10 | Varyant süzgeci; FlowFilter, SQL'de yok | 5424 |
| `Sales Unit of Measure` | Code | 10 | Satış ölçü birimi | 5425 |
| `Purch. Unit of Measure` | Code | 10 | Satınalma ölçü birimi | 5426 |
| `Unit of Measure Filter` | Code | 10 | Ölçü birimi süzgeci; FlowFilter, SQL'de yok | 5427 |
| `Time Bucket` | DateFormula |  | Zaman dilimi | 5428 |
| `Res. Qty. on Req. Line` | Decimal |  | Talep satırlarından rezerve miktar; FlowField, SQL'de yok, kaynağı Reservation Entry | 5431 |
| `Reordering Policy` | Enum |  | Yeniden sipariş politikası (0 boş, 1 Sabit sipariş miktarı, 2 En çok miktar, 3 Sipariş, 4 İhtiyaç kadar) | 5440 |
| `Include Inventory` | Boolean |  | Planlamada eldeki stoku hesaba kat | 5441 |
| `Manufacturing Policy` | Enum |  | Üretim politikası (0 Stoka üretim, 1 Siparişe üretim) | 5442 |
| `Rescheduling Period` | DateFormula |  | Yeniden zamanlama dönemi | 5443 |
| `Lot Accumulation Period` | DateFormula |  | Lot biriktirme dönemi | 5444 |
| `Dampener Period` | DateFormula |  | Küçük değişiklik eşiği (süre) | 5445 |
| `Dampener Quantity` | Decimal |  | Küçük değişiklik eşiği (miktar) | 5446 |
| `Overflow Level` | Decimal |  | Taşma düzeyi | 5447 |
| `Planning Transfer Ship. (Qty).` | Decimal |  | Planlanan transfer sevk miktarı; FlowField, SQL'de yok, kaynağı Requisition Line | 5449 |
| `Planning Worksheet (Qty.)` | Decimal |  | Planlama sayfasındaki miktar; FlowField, SQL'de yok, kaynağı Requisition Line | 5450 |
| `Stockkeeping Unit Exists` | Boolean |  | Stok tutma birimi var; FlowField, SQL'de yok, kaynağı Stockkeeping Unit | 5700 |
| `Manufacturer Code` | Code | 10 | Üretici firma kodu | 5701 |
| `Item Category Code` | Code | 20 | Stok kategorisi kodu | 5702 |
| `Created From Nonstock Item` | Boolean |  | Katalog ürününden oluşturuldu | 5703 |
| `Substitutes Exist` | Boolean |  | İkamesi var; FlowField, SQL'de yok, kaynağı Item Substitution | 5706 |
| `Qty. in Transit` | Decimal |  | Yoldaki miktar; FlowField, SQL'de yok, kaynağı Transfer Line | 5707 |
| `Trans. Ord. Receipt (Qty.)` | Decimal |  | Transfer siparişi giriş miktarı; FlowField, SQL'de yok, kaynağı Transfer Line | 5708 |
| `Trans. Ord. Shipment (Qty.)` | Decimal |  | Transfer siparişi çıkış miktarı; FlowField, SQL'de yok, kaynağı Transfer Line | 5709 |
| `Purchasing Code` | Code | 10 | Satınalma kodu | 5711 |
| `Qty. Assigned to ship` | Decimal |  | Sevkiyata ayrılan miktar; FlowField, SQL'de yok, kaynağı Warehouse Shipment Line | 5776 |
| `Qty. Picked` | Decimal |  | Toplanan miktar; FlowField, SQL'de yok, kaynağı Warehouse Shipment Line | 5777 |
| `Excluded from Cost Adjustment` | Boolean |  | Maliyet düzeltme dışında | 5801 |
| `Item Tracking Code` | Code | 10 | Stok izleme kodu | 6500 |
| `Lot Nos.` | Code | 20 | Lot numara serisi | 6501 |
| `Expiration Calculation` | DateFormula |  | Son kullanma tarihi formülü | 6502 |
| `Lot No. Filter` | Code | 50 | Lot numarası süzgeci; FlowFilter, SQL'de yok | 6503 |
| `Serial No. Filter` | Code | 50 | Seri numarası süzgeci; FlowFilter, SQL'de yok | 6504 |
| `Package No. Filter` | Code | 50 | Paket numarası süzgeci; FlowFilter, SQL'de yok | 6515 |
| `Qty. on Purch. Return` | Decimal |  | Alış iadesindeki miktar; FlowField, SQL'de yok, kaynağı Purchase Line | 6650 |
| `Qty. on Sales Return` | Decimal |  | Satış iadesindeki miktar; FlowField, SQL'de yok, kaynağı Sales Line | 6660 |
| `No. of Substitutes` | Integer |  | İkame sayısı; FlowField, SQL'de yok, kaynağı Item Substitution | 7171 |
| `Warehouse Class Code` | Code | 10 | Depo sınıfı kodu | 7300 |
| `Special Equipment Code` | Code | 10 | Özel ekipman kodu | 7301 |
| `Put-away Template Code` | Code | 10 | Yerleştirme şablonu kodu | 7302 |
| `Put-away Unit of Measure Code` | Code | 10 | Yerleştirme ölçü birimi kodu | 7307 |
| `Phys Invt Counting Period Code` | Code | 10 | Dönemsel sayım kodu | 7380 |
| `Last Counting Period Update` | Date |  | Son sayım dönemi güncellemesi | 7381 |
| `Last Phys. Invt. Date` | Date |  | Son sayım tarihi; FlowField, SQL'de yok, kaynağı Phys. Inventory Ledger Entry | 7383 |
| `Use Cross-Docking` | Boolean |  | Çapraz sevkiyat kullan | 7384 |
| `Next Counting Start Date` | Date |  | Sonraki sayım başlangıcı | 7385 |
| `Next Counting End Date` | Date |  | Sonraki sayım bitişi | 7386 |
| `Unit Group Exists` | Boolean |  | Birim grubu var; FlowField, SQL'de yok, kaynağı Unit Group | 7387 |
| `Identifier Code` | Code | 20 | Tanımlayıcı (barkod) kodu; FlowField, SQL'de yok, kaynağı Item Identifier | 7700 |
| `Unit of Measure Id` | Guid |  | Ölçü birimi kaydının SystemId değeri | 8001 |
| `Tax Group Id` | Guid |  | Vergi grubu kaydının SystemId değeri | 8002 |
| `Sales Blocked` | Boolean |  | Satışa kapalı | 8003 |
| `Purchasing Blocked` | Boolean |  | Satınalmaya kapalı | 8004 |
| `Item Category Id` | Guid |  | Stok kategorisi kaydının SystemId değeri | 8005 |
| `Inventory Posting Group Id` | Guid |  | Stok muhasebe grubu kaydının SystemId değeri | 8006 |
| `Gen. Prod. Posting Group Id` | Guid |  | Genel ürün muhasebe grubu kaydının SystemId değeri | 8007 |
| `Service Blocked` | Boolean |  | Servise kapalı | 8010 |
| `Over-Receipt Code` | Code | 20 | Fazla teslim alma kodu | 8510 |
| `Qty. on Blanket Sales Order` | Decimal |  | Çerçeve satış siparişindeki miktar; FlowField, SQL'de yok, kaynağı Sales Line | 9110 |
| `Qty. on Blanket Purch. Order` | Decimal |  | Çerçeve satınalma siparişindeki miktar; FlowField, SQL'de yok, kaynağı Purchase Line | 9210 |
| `Single-Level Material Cost` | Decimal |  | Tek düzey malzeme maliyeti | 99000752 |
| `Single-Level Capacity Cost` | Decimal |  | Tek düzey kapasite maliyeti | 99000753 |
| `Single-Level Subcontrd. Cost` | Decimal |  | Tek düzey fason maliyeti | 99000754 |
| `Single-Level Cap. Ovhd Cost` | Decimal |  | Tek düzey kapasite genel gideri | 99000755 |
| `Single-Level Mfg. Ovhd Cost` | Decimal |  | Tek düzey üretim genel gideri | 99000756 |
| `Overhead Rate` | Decimal |  | Genel gider oranı | 99000757 |
| `Rolled-up Subcontracted Cost` | Decimal |  | Alt düzeylerle fason maliyeti | 99000758 |
| `Rolled-up Mfg. Ovhd Cost` | Decimal |  | Alt düzeylerle üretim genel gideri | 99000759 |
| `Rolled-up Cap. Overhead Cost` | Decimal |  | Alt düzeylerle kapasite genel gideri | 99000760 |
| `Planning Issues (Qty.)` | Decimal |  | Planlanan sarf miktarı; FlowField, SQL'de yok, kaynağı Planning Component | 99000761 |
| `Planning Receipt (Qty.)` | Decimal |  | Planlanan giriş miktarı; FlowField, SQL'de yok, kaynağı Requisition Line | 99000762 |
| `Planning Release (Qty.)` | Decimal |  | Planlanan serbest bırakma miktarı; FlowField, SQL'de yok, kaynağı Requisition Line | 99000768 |
| `Purch. Req. Receipt (Qty.)` | Decimal |  | Satınalma talebi giriş miktarı; FlowField, SQL'de yok, kaynağı Requisition Line | 99000770 |
| `Purch. Req. Release (Qty.)` | Decimal |  | Satınalma talebi serbest bırakma miktarı; FlowField, SQL'de yok, kaynağı Requisition Line | 99000771 |
| `Order Tracking Policy` | Enum |  | Sipariş izleme politikası (0 Yok, 1 Yalnızca izleme, 2 İzleme ve eylem mesajı) | 99000773 |
| `Prod. Forecast Quantity (Base)` | Decimal |  | Üretim tahmini miktarı (temel birimde); FlowField, SQL'de yok, kaynağı Microsoft | 99000774 |
| `Production Forecast Name` | Code | 10 | Üretim tahmini adı; FlowFilter, SQL'de yok | 99000775 |
| `Component Forecast` | Boolean |  | Bileşen tahmini; FlowFilter, SQL'de yok | 99000776 |
| `Critical` | Boolean |  | Kritik bileşen | 99000875 |
| `Single-Lvl Mat. Non-Invt. Cost` | Decimal |  | Tek düzey stok dışı malzeme maliyeti | 99000779 |
| `Allow Whse. Overpick` | Boolean |  | Depoda fazla toplamaya izin ver | 99000780 |
| `Common Item No.` | Code | 20 | Ortak stok numarası | 99008500 |
| `Res. Qty. on Assembly Order` | Decimal |  | Montaj emrinden rezerve miktar; FlowField, SQL'de yok, kaynağı Reservation Entry | 929 |
| `Res. Qty. on  Asm. Comp.` | Decimal |  | Montaj bileşenine rezerve miktar; FlowField, SQL'de yok, kaynağı Reservation Entry | 930 |
| `Qty. on Assembly Order` | Decimal |  | Montaj emirlerindeki miktar; FlowField, SQL'de yok, kaynağı Assembly Header | 977 |
| `Qty. on Asm. Component` | Decimal |  | Montaj bileşenlerindeki miktar; FlowField, SQL'de yok, kaynağı Assembly Line | 978 |
| `Cost of Open Production Orders` | Decimal |  | Açık üretim emirlerinin maliyeti; FlowField, SQL'de yok, kaynağı Prod. Order Line | 200 |
| `Scheduled Receipt (Qty.)` | Decimal |  | Üretimden beklenen giriş miktarı; FlowField, SQL'de yok, kaynağı Prod. Order Line | 5420 |
| `Reserved Qty. on Prod. Order` | Decimal |  | Üretim emrinden rezerve miktar; FlowField, SQL'de yok, kaynağı Reservation Entry | 5429 |
| `Res. Qty. on Prod. Order Comp.` | Decimal |  | Üretim bileşenine rezerve miktar; FlowField, SQL'de yok, kaynağı Reservation Entry | 5430 |
| `Production Blocked` | Enum |  | Üretime kapalı (0 boş, 1 Çıktı) | 8011 |
| `Routing No.` | Code | 20 | Rota numarası | 99000750 |
| `Production BOM No.` | Code | 20 | Üretim ürün ağacı numarası | 99000751 |
| `Planned Order Receipt (Qty.)` | Decimal |  | Planlanan sipariş girişi; FlowField, SQL'de yok, kaynağı Prod. Order Line | 99000765 |
| `FP Order Receipt (Qty.)` | Decimal |  | Kesin planlanan emirlerden giriş miktarı; FlowField, SQL'de yok, kaynağı Prod. Order Line | 99000766 |
| `Rel. Order Receipt (Qty.)` | Decimal |  | Serbest bırakılmış emirlerden giriş miktarı; FlowField, SQL'de yok, kaynağı Prod. Order Line | 99000767 |
| `Planned Order Release (Qty.)` | Decimal |  | Planlanan emirlerin serbest bırakma miktarı; FlowField, SQL'de yok, kaynağı Prod. Order Line | 99000769 |
| `Qty. on Prod. Order` | Decimal |  | Üretim emirlerindeki miktar; FlowField, SQL'de yok, kaynağı Prod. Order Line | 99000777 |
| `Qty. on Component Lines` | Decimal |  | Üretim bileşen satırlarındaki miktar; FlowField, SQL'de yok, kaynağı Prod. Order Component | 99000778 |
| `Service Item Group` | Code | 10 | Servis ürünü grubu | 5900 |
| `Qty. on Service Order` | Decimal |  | Servis siparişlerindeki miktar; FlowField, SQL'de yok, kaynağı Service Line | 5901 |
| `Res. Qty. on Service Orders` | Decimal |  | Servis siparişlerine rezerve miktar; FlowField, SQL'de yok, kaynağı Reservation Entry | 5902 |
| `Subscription Option` | Enum |  | Stokun abonelikte kullanımı; Subscription Billing eklentisi | 8052 |
| `Sust. Cert. No.` | Code | 50 | Sürdürülebilirlik sertifikası numarası; Sustainability eklentisi | 6210 |
| `Sust. Cert. Name` | Text | 100 | Sürdürülebilirlik sertifikası adı; Sustainability eklentisi | 6211 |
| `GHG Credit` | Boolean |  | Karbon kredisi olan stok; Sustainability eklentisi | 6212 |
| `Carbon Credit Per UOM` | Decimal |  | Birim başına karbon kredisi; Sustainability eklentisi | 6213 |
| `Default Sust. Account` | Code | 20 | Varsayılan sürdürülebilirlik hesabı; Sustainability eklentisi | 6214 |
| `Default CO2 Emission` | Decimal |  | Varsayılan CO2 emisyonu; Sustainability eklentisi | 6215 |
| `Default CH4 Emission` | Decimal |  | Varsayılan CH4 emisyonu; Sustainability eklentisi | 6216 |
| `Default N2O Emission` | Decimal |  | Varsayılan N2O emisyonu; Sustainability eklentisi | 6217 |
| `CO2e per Unit` | Decimal |  | Birim başına CO2 eşdeğeri; Sustainability eklentisi | 6218 |
| `CO2e Last Date Modified` | Date |  | CO2 eşdeğerinin son değiştiği tarih; Sustainability eklentisi | 6219 |
| `Source of Emission Data` | Enum |  | Emisyon verisinin kaynağı (0 boş, 1 Satıcı, 2 Hesaplama, 3 Diğer); Sustainability eklentisi | 6220 |
| `Emission Verified` | Boolean |  | Emisyon doğrulandı; Sustainability eklentisi | 6221 |
| `CBAM Compliance` | Boolean |  | Sınırda karbon düzenlemesine (CBAM) uygun; Sustainability eklentisi | 6222 |
| `EPR Category` | Enum |  | Üretici sorumluluğu kategorisi; Sustainability eklentisi | 6223 |
| `Material Composition No.` | Code | 20 | Malzeme bileşimi numarası; Sustainability eklentisi | 6224 |
| `Total EPR Weight` | Decimal |  | Üretici sorumluluğuna giren toplam ağırlık; FlowField, SQL'de yok, kaynağı Sust. Item Mat. Comp. Line; Sustainability eklentisi | 6225 |
| `EPR Fees Per Unit` | Decimal |  | Birim başına üretici sorumluluğu ücreti; Sustainability eklentisi | 6226 |
| `End-of-Life Disposal Req.` | Text | 50 | Ömür sonunda bertaraf gerekli; Sustainability eklentisi | 6227 |
| `Item of Concern` | Boolean |  | Dikkat gerektiren stok (sürdürülebilirlik); Sustainability eklentisi | 6230 |
| `Recyclability Percentage` | Decimal |  | Geri dönüştürülebilirlik yüzdesi; Sustainability eklentisi | 6231 |
| `Energy Efficiency Rating` | Code | 10 | Enerji verimlilik sınıfı; Sustainability eklentisi | 6232 |
| `End-of-Life Information` | Text | 50 | Ömür sonu bilgisi; Sustainability eklentisi | 6233 |
| `Product Classification Type` | Enum |  | Ürün sınıflama türü (0 boş, 1 UNSPSC ürün ve hizmet kodu); Sustainability eklentisi | 6235 |
| `Product Classification Code` | Code | 50 | Ürün sınıflama kodu; Sustainability eklentisi | 6236 |
| `Product Classification Name` | Text | 250 | Ürün sınıflama adı; FlowField, SQL'de yok, kaynağı Product Classification Code; Sustainability eklentisi | 6237 |
| `Carbon Tracking Method` | Enum |  | Karbon izleme yöntemi (0 Ortalama, 1 Özel tanımlı); Sustainability eklentisi | 6250 |
| `Exclude from Intrastat Report` | Boolean |  | Intrastat bildirimi dışında tut; Intrastat Core eklentisi | 4810 |
| `Supplementary Unit of Measure` | Code | 10 | Tamamlayıcı ölçü birimi (Intrastat); Intrastat Core eklentisi | 4811 |
| `Service Transaction Type Code` | Code | 20 | Hizmet işlem türü kodu; Service Declaration eklentisi | 5010 |
| `Exclude From Service Decl.` | Boolean |  | Hizmet beyanı dışında tut; Service Declaration eklentisi | 5011 |
| `Wthldg. Tax Prod. Post. Group` | Code | 20 | Stopaj ürün muhasebe grubu; Withholding Tax eklentisi | 6784 |
| `Has Sales Forecast` | Boolean |  | Satış tahmini var; Sales and Inventory Forecast eklentisi | 21850 |
| `Excise Tax Type` | Code | 20 | Özel tüketim vergisi türü; Excise Taxes eklentisi | 7412 |
| `Quantity for Excise Tax` | Decimal |  | Vergiye esas miktar; Excise Taxes eklentisi | 7413 |
| `Excise Unit of Measure Code` | Code | 10 | Vergiye esas ölçü birimi; Excise Taxes eklentisi | 7414 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `Base Unit of Measure` | [`Unit of Measure`](#unit-of-measure) | Code ile eşleşir |
| `Inventory Posting Group` | [`Inventory Posting Group`](#inventory-posting-group) | Code ile eşleşir |
| `Item Disc. Group` | [`Item Discount Group`](07-fiyat.md#item-discount-group) | Code ile eşleşir |
| `Vendor No.` | [`Vendor`](03-satici.md#vendor) | No. ile eşleşir |
| `Alternative Item No.` | [`Item`](#item) | No. ile eşleşir |
| `Tariff No.` | [`Tariff Number`](#tariff-number) | No. ile eşleşir |
| `Country/Region Purchased Code` | [`Country/Region`](20-genel.md#countryregion) | Code ile eşleşir |
| `VAT Bus. Posting Gr. (Price)` | [`VAT Business Posting Group`](17-kdv-vergi.md#vat-business-posting-group) | Code ile eşleşir |
| `Gen. Prod. Posting Group` | [`Gen. Product Posting Group`](01-finans.md#gen-product-posting-group) | Code ile eşleşir |
| `Country/Region of Origin Code` | [`Country/Region`](20-genel.md#countryregion) | Code ile eşleşir |
| `No. Series` | [`No. Series`](20-genel.md#no-series) | Code ile eşleşir |
| `Tax Group Code` | [`Tax Group`](17-kdv-vergi.md#tax-group) | Code ile eşleşir |
| `VAT Prod. Posting Group` | [`VAT Product Posting Group`](17-kdv-vergi.md#vat-product-posting-group) | Code ile eşleşir |
| `Global Dimension 1 Code` | [`Dimension Value`](01-finans.md#dimension-value) | Code ile eşleşir; Global Dimension No. = 1 |
| `Global Dimension 2 Code` | [`Dimension Value`](01-finans.md#dimension-value) | Code ile eşleşir; Global Dimension No. = 2 |
| `Default Deferral Template Code` | [`Deferral Template`](01-finans.md#deferral-template) | Deferral Code ile eşleşir |
| `Serial Nos.` | [`No. Series`](20-genel.md#no-series) | Code ile eşleşir |
| `Sales Unit of Measure` | [`Item Unit of Measure`](#item-unit-of-measure) | Code ile eşleşir; Item No. = No. |
| `Purch. Unit of Measure` | [`Item Unit of Measure`](#item-unit-of-measure) | Code ile eşleşir; Item No. = No. |
| `Manufacturer Code` | [`Manufacturer`](#manufacturer) | Code ile eşleşir |
| `Item Category Code` | [`Item Category`](#item-category) | Code ile eşleşir |
| `Purchasing Code` | [`Purchasing`](#purchasing) | Code ile eşleşir |
| `Item Tracking Code` | [`Item Tracking Code`](#item-tracking-code) | Code ile eşleşir |
| `Lot Nos.` | [`No. Series`](20-genel.md#no-series) | Code ile eşleşir |
| `Warehouse Class Code` | [`Warehouse Class`](09-depo.md#warehouse-class) | Code ile eşleşir |
| `Special Equipment Code` | [`Special Equipment`](09-depo.md#special-equipment) | Code ile eşleşir |
| `Put-away Template Code` | [`Put-away Template Header`](09-depo.md#put-away-template-header) | Code ile eşleşir |
| `Put-away Unit of Measure Code` | [`Item Unit of Measure`](#item-unit-of-measure) | Code ile eşleşir; Item No. = No.; No. ≠ '' iken |
| `Put-away Unit of Measure Code` | [`Unit of Measure`](#unit-of-measure) | Code ile eşleşir |
| `Phys Invt Counting Period Code` | [`Phys. Invt. Counting Period`](#phys-invt-counting-period) | Code ile eşleşir |
| `Unit of Measure Id` | [`Unit of Measure`](#unit-of-measure) | SystemId ile eşleşir |
| `Tax Group Id` | [`Tax Group`](17-kdv-vergi.md#tax-group) | SystemId ile eşleşir |
| `Item Category Id` | [`Item Category`](#item-category) | SystemId ile eşleşir |
| `Inventory Posting Group Id` | [`Inventory Posting Group`](#inventory-posting-group) | SystemId ile eşleşir |
| `Gen. Prod. Posting Group Id` | [`Gen. Product Posting Group`](01-finans.md#gen-product-posting-group) | SystemId ile eşleşir |
| `Over-Receipt Code` | [`Over-Receipt Code`](06-satinalma.md#over-receipt-code) | Code ile eşleşir |
| `Routing No.` | [`Routing Header`](10-uretim.md#routing-header) | No. ile eşleşir |
| `Production BOM No.` | [`Production BOM Header`](10-uretim.md#production-bom-header) | No. ile eşleşir |
| `Service Item Group` | [`Service Item Group`](15-servis.md#service-item-group) | Code ile eşleşir |
| `Sust. Cert. No.` | [`Sustainability Certificate`](27-surdurulebilirlik.md#sustainability-certificate) | No. ile eşleşir |
| `Default Sust. Account` | [`Sustainability Account`](27-surdurulebilirlik.md#sustainability-account) | No. ile eşleşir |
| `Material Composition No.` | [`Sust. Item Mat. Comp. Header`](27-surdurulebilirlik.md#sust-item-mat-comp-header) | No. ile eşleşir |
| `Product Classification Code` | [`Product Classification Code`](27-surdurulebilirlik.md#product-classification-code) | Code ile eşleşir; Type = Product Classification Type |
| `Supplementary Unit of Measure` | [`Item Unit of Measure`](#item-unit-of-measure) | Code ile eşleşir; Item No. = No. |
| `Service Transaction Type Code` | [`Service Transaction Type`](29-diger-eklentiler.md#service-transaction-type) | Code ile eşleşir |
| `Wthldg. Tax Prod. Post. Group` | [`Wthldg. Tax Prod. Post. Group`](29-diger-eklentiler.md#wthldg-tax-prod-post-group) | Code ile eşleşir |
| `Excise Tax Type` | [`Excise Tax Type`](29-diger-eklentiler.md#excise-tax-type) | Code ile eşleşir |
| `Excise Unit of Measure Code` | [`Unit of Measure`](#unit-of-measure) | Code ile eşleşir |

## Item Ledger Entry

Stok hareketleri (miktar)

> Tablo numarası 32. SQL adı: Business Central'da `[ŞİRKET ADI$Item Ledger Entry$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$Item Ledger Entry]`.

> Yalnızca miktarı tutar. Maliyet ve satış tutarları `Value Entry` tablosundadır; buradaki tutar alanları FlowField'dır.

> Giriş artı, çıkış eksi miktardır. Satışta miktar eksi gelir.

> Resmî eklentilerin eklediği alanlar listenin sonundadır; yalnızca eklenti kuruluysa bulunur. SQL'de sütun adının sonuna eklenti numarası gelir: Sustainability `$b3780cd9-f8f8-4a83-a4d5-0c2ad87b28af`; Subcontracting `$1f32a50d-0057-4b95-b5df-cc04d7e89470`; Service Declaration `$e2ae191d-8829-44c3-a373-3749a2742d4d`; Excise Taxes `$a7bd3b4e-5469-4185-88b5-06745dd4c153`.

**Birincil anahtar:** `Entry No.`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Entry No.` | Integer |  | Kayıt numarası | 1 |
| `Item No.` | Code | 20 | Stok numarası | 2 |
| `Posting Date` | Date |  | Kayıt (muhasebeleştirme) tarihi | 3 |
| `Entry Type` | Enum |  | Hareket türü (0 Alış, 1 Satış, 2 Artı düzeltme, 3 Eksi düzeltme, 4 Transfer, 5 Sarf, 6 Çıktı, 7 boş, 8 Montaj sarfı, 9 Montaj çıktısı) | 4 |
| `Source No.` | Code | 20 | Kaynak numarası | 5 |
| `Document No.` | Code | 20 | Belge numarası | 6 |
| `Description` | Text | 100 | Açıklama | 7 |
| `Location Code` | Code | 10 | Lokasyon (depo) kodu | 8 |
| `Quantity` | Decimal |  | Miktar (giriş artı, çıkış eksi) | 12 |
| `Remaining Quantity` | Decimal |  | Kalan miktar | 13 |
| `Invoiced Quantity` | Decimal |  | Faturalanan miktar | 14 |
| `Item Register No.` | Integer |  | Stok kayıt defteri numarası | 20 |
| `SIFT Bucket No.` | Integer |  | Toplam (SIFT) kovası numarası | 21 |
| `Applies-to Entry` | Integer |  | Kapattığı giriş hareketinin numarası | 28 |
| `Open` | Boolean |  | Açık mı | 29 |
| `Global Dimension 1 Code` | Code | 20 | 1. genel boyut değeri kodu | 33 |
| `Global Dimension 2 Code` | Code | 20 | 2. genel boyut değeri kodu | 34 |
| `Positive` | Boolean |  | Artı tutarlı mı | 36 |
| `Shpt. Method Code` | Code | 10 | Teslim şekli kodu | 40 |
| `Source Type` | Enum |  | Kaynak türü (0 boş, 1 Müşteri, 2 Satıcı, 3 Stok) | 41 |
| `Drop Shipment` | Boolean |  | Doğrudan sevkiyat (satıcıdan müşteriye) | 47 |
| `Transaction Type` | Code | 10 | İşlem türü (Intrastat) | 50 |
| `Transport Method` | Code | 10 | Taşıma yöntemi (Intrastat) | 51 |
| `Country/Region Code` | Code | 10 | Ülke/bölge kodu | 52 |
| `Entry/Exit Point` | Code | 10 | Giriş/çıkış noktası | 59 |
| `Document Date` | Date |  | Belge tarihi | 60 |
| `External Document No.` | Code | 35 | Dış belge numarası | 61 |
| `Area` | Code | 10 | Alan (Intrastat) | 62 |
| `Transaction Specification` | Code | 10 | İşlem ayrıntısı (Intrastat) | 63 |
| `No. Series` | Code | 20 | Numara serisi | 64 |
| `Reserved Quantity` | Decimal |  | Rezerve miktar; FlowField, SQL'de yok, kaynağı Reservation Entry | 70 |
| `Document Type` | Enum |  | Belge türü | 79 |
| `Document Line No.` | Integer |  | Belge satır numarası | 80 |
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
| `Assemble to Order` | Boolean |  | Siparişe montaj | 904 |
| `Job No.` | Code | 20 | Proje numarası | 1000 |
| `Job Task No.` | Code | 20 | Proje görevi numarası | 1001 |
| `Job Purchase` | Boolean |  | Proje için alış | 1002 |
| `Variant Code` | Code | 10 | Varyant kodu | 5402 |
| `Qty. per Unit of Measure` | Decimal |  | Ölçü birimindeki temel miktar | 5404 |
| `Unit of Measure Code` | Code | 10 | Ölçü birimi kodu | 5407 |
| `Derived from Blanket Order` | Boolean |  | Çerçeve siparişten türedi | 5408 |
| `Originally Ordered No.` | Code | 20 | İlk istenen ürün numarası | 5701 |
| `Originally Ordered Var. Code` | Code | 10 | İlk istenen varyant kodu | 5702 |
| `Out-of-Stock Substitution` | Boolean |  | Stokta olmadığı için ikame kullanıldı | 5703 |
| `Item Category Code` | Code | 20 | Stok kategorisi kodu | 5704 |
| `Nonstock` | Boolean |  | Katalog ürünü | 5705 |
| `Purchasing Code` | Code | 10 | Satınalma kodu | 5706 |
| `Item Reference No.` | Code | 50 | Ürün referans numarası | 5725 |
| `Completely Invoiced` | Boolean |  | Tamamı faturalandı | 5800 |
| `Last Invoice Date` | Date |  | Son fatura tarihi | 5801 |
| `Applied Entry to Adjust` | Boolean |  | Bağlı kayıtların maliyeti düzeltilecek | 5802 |
| `Cost Amount (Expected)` | Decimal |  | Maliyet tutarı (beklenen); FlowField, SQL'de yok, kaynağı Value Entry | 5803 |
| `Cost Amount (Actual)` | Decimal |  | Maliyet tutarı (gerçekleşen); FlowField, SQL'de yok, kaynağı Value Entry | 5804 |
| `Cost Amount (Non-Invtbl.)` | Decimal |  | Stoklanmayan maliyet tutarı; FlowField, SQL'de yok, kaynağı Value Entry | 5805 |
| `Cost Amount (Expected) (ACY)` | Decimal |  | Maliyet tutarı (beklenen), ek raporlama para biriminde; FlowField, SQL'de yok, kaynağı Value Entry | 5806 |
| `Cost Amount (Actual) (ACY)` | Decimal |  | Maliyet tutarı (gerçekleşen), ek raporlama para biriminde; FlowField, SQL'de yok, kaynağı Value Entry | 5807 |
| `Cost Amount (Non-Invtbl.)(ACY)` | Decimal |  | Stoklanmayan maliyet tutarı, ek raporlama para biriminde; FlowField, SQL'de yok, kaynağı Value Entry | 5808 |
| `Purchase Amount (Expected)` | Decimal |  | Alış tutarı (beklenen); FlowField, SQL'de yok, kaynağı Value Entry | 5813 |
| `Purchase Amount (Actual)` | Decimal |  | Alış tutarı (gerçekleşen); FlowField, SQL'de yok, kaynağı Value Entry | 5814 |
| `Sales Amount (Expected)` | Decimal |  | Satış tutarı (beklenen); FlowField, SQL'de yok, kaynağı Value Entry | 5815 |
| `Sales Amount (Actual)` | Decimal |  | Satış tutarı (gerçekleşen); FlowField, SQL'de yok, kaynağı Value Entry | 5816 |
| `Correction` | Boolean |  | Düzeltme kaydı (borç/alacak eksi tutarla) | 5817 |
| `Shipped Qty. Not Returned` | Decimal |  | Sevk edilip iade edilmeyen miktar | 5818 |
| `Item Ledger Entry Quantity` | Decimal |  | Stok hareketinin miktarı; FlowField, SQL'de yok, kaynağı Value Entry | 5819 |
| `Remaining Qty. by Date` | Decimal |  | Tarihe göre kalan miktar; FlowField, SQL'de yok, kaynağı Item Application Entry | 5820 |
| `Date Filter` | Date |  | Tarih süzgeci; FlowFilter, SQL'de yok | 5821 |
| `Prod. Order Comp. Line No.` | Integer |  | Üretim emri bileşen satırı numarası | 5833 |
| `Serial No.` | Code | 50 | Seri numarası | 6500 |
| `Lot No.` | Code | 50 | Lot numarası | 6501 |
| `Warranty Date` | Date |  | Garanti bitiş tarihi | 6502 |
| `Expiration Date` | Date |  | Bitiş veya son kullanma tarihi | 6503 |
| `Item Tracking` | Enum |  | İzleme türü (0 Yok, 1 Lot numarası, 2 Lot ve seri numarası, 3 Seri numarası, 4 Paket numarası, 5 Lot ve paket numarası, 6 Seri ve paket numarası, 7 Lot, seri ve paket numarası) | 6510 |
| `Package No.` | Code | 50 | Paket numarası | 6515 |
| `Return Reason Code` | Code | 10 | İade nedeni kodu | 6602 |
| `Item Description` | Text | 100 | Stok açıklaması; FlowField, SQL'de yok, kaynağı Item | 6603 |
| `Sust. Account No.` | Code | 20 | Sürdürülebilirlik hesabı numarası; Sustainability eklentisi | 6210 |
| `Sust. Account Name` | Text | 100 | Sürdürülebilirlik hesabı adı; Sustainability eklentisi | 6211 |
| `Sust. Account Category` | Code | 20 | Sürdürülebilirlik hesabı kategorisi; Sustainability eklentisi | 6212 |
| `Sust. Account Subcategory` | Code | 20 | Sürdürülebilirlik hesabı alt kategorisi; Sustainability eklentisi | 6213 |
| `EPR Fee per Unit` | Decimal |  | Birim başına üretici sorumluluğu ücreti; Sustainability eklentisi | 6219 |
| `Total EPR Fee` | Decimal |  | Toplam üretici sorumluluğu ücreti; Sustainability eklentisi | 6220 |
| `EPR Reported` | Boolean |  | Üretici sorumluluğu bildirimine girdi; Sustainability eklentisi | 6250 |
| `Subc. Prod. Order No.` | Code | 20 | Üretim emri numarası (fason); Subcontracting eklentisi | 20510 |
| `Subc. Prod. Order Line No.` | Integer |  | Üretim emri satır numarası (fason); Subcontracting eklentisi | 20511 |
| `Subc. Purch. Order No.` | Code | 20 | Fason satınalma siparişi numarası; Subcontracting eklentisi | 20512 |
| `Subc. Purch. Order Line No.` | Integer |  | Fason satınalma siparişi satır numarası; Subcontracting eklentisi | 20513 |
| `Subc. Operation No.` | Code | 10 | Fason operasyon numarası; Subcontracting eklentisi | 20514 |
| `Service Transaction Type Code` | Code | 20 | Hizmet işlem türü kodu; Service Declaration eklentisi | 5010 |
| `Applicable For Serv. Decl.` | Boolean |  | Hizmet beyanına girer; Service Declaration eklentisi | 5011 |
| `Excise Tax Posted` | Boolean |  | Özel tüketim vergisi kaydedildi; Excise Taxes eklentisi | 7412 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `Item No.` | [`Item`](#item) | No. ile eşleşir |
| `Source No.` | [`Customer`](02-musteri.md#customer) | No. ile eşleşir; Source Type = Customer iken |
| `Source No.` | [`Vendor`](03-satici.md#vendor) | No. ile eşleşir; Source Type = Vendor iken |
| `Source No.` | [`Item`](#item) | No. ile eşleşir; Source Type = Item iken |
| `Location Code` | [`Location`](#location) | Code ile eşleşir |
| `Item Register No.` | [`Item Register`](#item-register) | No. ile eşleşir |
| `Global Dimension 1 Code` | [`Dimension Value`](01-finans.md#dimension-value) | Code ile eşleşir; Global Dimension No. = 1 |
| `Global Dimension 2 Code` | [`Dimension Value`](01-finans.md#dimension-value) | Code ile eşleşir; Global Dimension No. = 2 |
| `Shpt. Method Code` | [`Shipment Method`](20-genel.md#shipment-method) | Code ile eşleşir |
| `Transaction Type` | [`Transaction Type`](20-genel.md#transaction-type) | Code ile eşleşir |
| `Transport Method` | [`Transport Method`](20-genel.md#transport-method) | Code ile eşleşir |
| `Country/Region Code` | [`Country/Region`](20-genel.md#countryregion) | Code ile eşleşir |
| `Entry/Exit Point` | [`Entry/Exit Point`](20-genel.md#entryexit-point) | Code ile eşleşir |
| `Area` | [`Area`](20-genel.md#area) | Code ile eşleşir |
| `Transaction Specification` | [`Transaction Specification`](20-genel.md#transaction-specification) | Code ile eşleşir |
| `No. Series` | [`No. Series`](20-genel.md#no-series) | Code ile eşleşir |
| `Dimension Set ID` | [`Dimension Set Entry`](01-finans.md#dimension-set-entry) | Dimension Set ID ile eşleşir |
| `Job No.` | [`Job`](12-proje-kaynak.md#job) | No. ile eşleşir |
| `Job Task No.` | [`Job Task`](12-proje-kaynak.md#job-task) | Job Task No. ile eşleşir; Job No. = Job No. |
| `Variant Code` | [`Item Variant`](#item-variant) | Code ile eşleşir; Item No. = Item No. |
| `Unit of Measure Code` | [`Item Unit of Measure`](#item-unit-of-measure) | Code ile eşleşir; Item No. = Item No. |
| `Originally Ordered No.` | [`Item`](#item) | No. ile eşleşir |
| `Originally Ordered Var. Code` | [`Item Variant`](#item-variant) | Code ile eşleşir; Item No. = Originally Ordered No. |
| `Item Category Code` | [`Item Category`](#item-category) | Code ile eşleşir |
| `Purchasing Code` | [`Purchasing`](#purchasing) | Code ile eşleşir |
| `Return Reason Code` | [`Return Reason`](20-genel.md#return-reason) | Code ile eşleşir |
| `Sust. Account No.` | [`Sustainability Account`](27-surdurulebilirlik.md#sustainability-account) | No. ile eşleşir |
| `Sust. Account Category` | [`Sustain. Account Category`](27-surdurulebilirlik.md#sustain-account-category) | Code ile eşleşir |
| `Sust. Account Subcategory` | [`Sustain. Account Subcategory`](27-surdurulebilirlik.md#sustain-account-subcategory) | Code ile eşleşir; Category Code = Sust. Account Category |
| `Subc. Purch. Order No.` | [`Purchase Header`](06-satinalma.md#purchase-header) | No. ile eşleşir |
| `Subc. Purch. Order Line No.` | [`Purchase Line`](06-satinalma.md#purchase-line) | Line No. ile eşleşir; Document No. = Subc. Purch. Order No. |
| `Service Transaction Type Code` | [`Service Transaction Type`](29-diger-eklentiler.md#service-transaction-type) | Code ile eşleşir |

## Value Entry

Değer hareketleri: stok hareketlerinin maliyet ve satış tutarları

> Tablo numarası 5802. SQL adı: Business Central'da `[ŞİRKET ADI$Value Entry$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$Value Entry]`.

> Bir stok hareketinin birden çok değer hareketi olabilir: beklenen maliyet, fatura, yeniden değerleme, düzeltme.

> Satışta `Sales Amount (Actual)` artı, `Cost Amount (Actual)` eksidir.

> Resmî eklentilerin eklediği alanlar listenin sonundadır; yalnızca eklenti kuruluysa bulunur. SQL'de sütun adının sonuna eklenti numarası gelir: Service Declaration `$e2ae191d-8829-44c3-a373-3749a2742d4d`.

**Birincil anahtar:** `Entry No.`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Entry No.` | Integer |  | Kayıt numarası | 1 |
| `Item No.` | Code | 20 | Stok numarası | 2 |
| `Posting Date` | Date |  | Kayıt (muhasebeleştirme) tarihi | 3 |
| `Item Ledger Entry Type` | Enum |  | Stok hareketi türü (0 Alış, 1 Satış, 2 Artı düzeltme, 3 Eksi düzeltme, 4 Transfer, 5 Sarf, 6 Çıktı, 7 boş, 8 Montaj sarfı, 9 Montaj çıktısı) | 4 |
| `Source No.` | Code | 20 | Kaynak numarası | 5 |
| `Document No.` | Code | 20 | Belge numarası | 6 |
| `Description` | Text | 100 | Açıklama | 7 |
| `Location Code` | Code | 10 | Lokasyon (depo) kodu | 8 |
| `Inventory Posting Group` | Code | 20 | Stok muhasebe grubu | 9 |
| `Source Posting Group` | Code | 20 | Kaynağın muhasebe grubu | 10 |
| `Item Ledger Entry No.` | Integer |  | Stok hareketi numarası | 11 |
| `Valued Quantity` | Decimal |  | Değerlenen miktar | 12 |
| `Item Ledger Entry Quantity` | Decimal |  | Stok hareketinin miktarı | 13 |
| `Invoiced Quantity` | Decimal |  | Faturalanan miktar | 14 |
| `Cost per Unit` | Decimal |  | Birim başına maliyet | 15 |
| `Sales Amount (Actual)` | Decimal |  | Satış tutarı (gerçekleşen) | 17 |
| `Item Register No.` | Integer |  | Stok kayıt defteri numarası | 20 |
| `SIFT Bucket No.` | Integer |  | Toplam (SIFT) kovası numarası | 21 |
| `Salespers./Purch. Code` | Code | 20 | Satış veya satınalma temsilcisi kodu | 22 |
| `Discount Amount` | Decimal |  | İskonto tutarı | 23 |
| `User ID` | Code | 50 | Kullanıcı | 24 |
| `Source Code` | Code | 10 | Kaynak kodu | 25 |
| `Applies-to Entry` | Integer |  | Kapattığı giriş hareketinin numarası | 28 |
| `Global Dimension 1 Code` | Code | 20 | 1. genel boyut değeri kodu | 33 |
| `Global Dimension 2 Code` | Code | 20 | 2. genel boyut değeri kodu | 34 |
| `Source Type` | Enum |  | Kaynak türü (0 boş, 1 Müşteri, 2 Satıcı, 3 Stok) | 41 |
| `Cost Amount (Actual)` | Decimal |  | Maliyet tutarı (gerçekleşen) | 43 |
| `Cost Posted to G/L` | Decimal |  | Muhasebeleşen maliyet | 45 |
| `Reason Code` | Code | 10 | Neden kodu | 46 |
| `Drop Shipment` | Boolean |  | Doğrudan sevkiyat (satıcıdan müşteriye) | 47 |
| `Journal Batch Name` | Code | 10 | Günlük grubu adı | 48 |
| `Gen. Bus. Posting Group` | Code | 20 | Genel iş muhasebe grubu | 57 |
| `Gen. Prod. Posting Group` | Code | 20 | Genel ürün muhasebe grubu | 58 |
| `Document Date` | Date |  | Belge tarihi | 60 |
| `External Document No.` | Code | 35 | Dış belge numarası | 61 |
| `Cost Amount (Actual) (ACY)` | Decimal |  | Maliyet tutarı (gerçekleşen), ek raporlama para biriminde | 68 |
| `Cost Posted to G/L (ACY)` | Decimal |  | Muhasebeleşen maliyet, ek raporlama para biriminde | 70 |
| `Cost per Unit (ACY)` | Decimal |  | Birim başına maliyet, ek raporlama para biriminde | 72 |
| `Document Type` | Enum |  | Belge türü | 79 |
| `Document Line No.` | Integer |  | Belge satır numarası | 80 |
| `VAT Reporting Date` | Date |  | KDV raporlama tarihi | 86 |
| `Order Type` | Enum |  | Emir türü (0 boş, 1 Üretim, 2 Transfer, 3 Servis, 4 Montaj) | 90 |
| `Order No.` | Code | 20 | Sipariş numarası | 91 |
| `Order Line No.` | Integer |  | Sipariş satır numarası | 92 |
| `Expected Cost` | Boolean |  | Beklenen (kesinleşmemiş) maliyet | 98 |
| `Item Charge No.` | Code | 20 | Ek maliyet numarası | 99 |
| `Valued By Average Cost` | Boolean |  | Ortalama maliyetle değerlendi | 100 |
| `Partial Revaluation` | Boolean |  | Kısmi yeniden değerleme | 102 |
| `Inventoriable` | Boolean |  | Stok değerine katılır | 103 |
| `Valuation Date` | Date |  | Değerleme tarihi | 104 |
| `Entry Type` | Enum |  | Hareket türü (0 Doğrudan maliyet, 1 Yeniden değerleme, 2 Yuvarlama, 3 Dolaylı maliyet, 4 Sapma, 5 Toplam, 10 Stok dışı doğrudan maliyet) | 105 |
| `Variance Type` | Enum |  | Sapma türü (0 boş, 1 Alış, 2 Malzeme, 3 Kapasite, 4 Kapasite genel gideri, 5 Üretim genel gideri, 6 Fason, 7 Stok dışı malzeme) | 106 |
| `Purchase Amount (Actual)` | Decimal |  | Alış tutarı (gerçekleşen) | 148 |
| `Purchase Amount (Expected)` | Decimal |  | Alış tutarı (beklenen) | 149 |
| `Sales Amount (Expected)` | Decimal |  | Satış tutarı (beklenen) | 150 |
| `Cost Amount (Expected)` | Decimal |  | Maliyet tutarı (beklenen) | 151 |
| `Cost Amount (Non-Invtbl.)` | Decimal |  | Stoklanmayan maliyet tutarı | 152 |
| `Cost Amount (Expected) (ACY)` | Decimal |  | Maliyet tutarı (beklenen), ek raporlama para biriminde | 156 |
| `Cost Amount (Non-Invtbl.)(ACY)` | Decimal |  | Stoklanmayan maliyet tutarı, ek raporlama para biriminde | 157 |
| `Expected Cost Posted to G/L` | Decimal |  | Muhasebeleşen beklenen maliyet | 158 |
| `Exp. Cost Posted to G/L (ACY)` | Decimal |  | Muhasebeleşen beklenen maliyet, ek raporlama para biriminde | 159 |
| `Dimension Set ID` | Integer |  | Boyut kümesi numarası | 480 |
| `Shortcut Dimension 3 Code` | Code | 20 | 3. kısayol boyutu değeri kodu; FlowField, SQL'de yok, kaynağı Dimension Set Entry | 481 |
| `Shortcut Dimension 4 Code` | Code | 20 | 4. kısayol boyutu değeri kodu; FlowField, SQL'de yok, kaynağı Dimension Set Entry | 482 |
| `Shortcut Dimension 5 Code` | Code | 20 | 5. kısayol boyutu değeri kodu; FlowField, SQL'de yok, kaynağı Dimension Set Entry | 483 |
| `Shortcut Dimension 6 Code` | Code | 20 | 6. kısayol boyutu değeri kodu; FlowField, SQL'de yok, kaynağı Dimension Set Entry | 484 |
| `Shortcut Dimension 7 Code` | Code | 20 | 7. kısayol boyutu değeri kodu; FlowField, SQL'de yok, kaynağı Dimension Set Entry | 485 |
| `Shortcut Dimension 8 Code` | Code | 20 | 8. kısayol boyutu değeri kodu; FlowField, SQL'de yok, kaynağı Dimension Set Entry | 486 |
| `Job No.` | Code | 20 | Proje numarası | 1000 |
| `Job Task No.` | Code | 20 | Proje görevi numarası | 1001 |
| `Job Ledger Entry No.` | Integer |  | Proje hareketi numarası | 1002 |
| `Variant Code` | Code | 10 | Varyant kodu | 5402 |
| `Adjustment` | Boolean |  | Maliyet düzeltme kaydı | 5818 |
| `Average Cost Exception` | Boolean |  | Ortalama maliyet istisnası | 5819 |
| `Capacity Ledger Entry No.` | Integer |  | Kapasite hareketi numarası | 5831 |
| `Type` | Enum |  | Tür (0 İş merkezi, 1 Makine, 2 boş, 3 Kaynak) | 5832 |
| `No.` | Code | 20 | Numara | 5834 |
| `Return Reason Code` | Code | 10 | İade nedeni kodu | 6602 |
| `Item Description` | Text | 100 | Stok açıklaması; FlowField, SQL'de yok, kaynağı Item | 6603 |
| `Service Transaction Type Code` | Code | 20 | Hizmet işlem türü kodu; Service Declaration eklentisi | 5010 |
| `Applicable For Serv. Decl.` | Boolean |  | Hizmet beyanına girer; Service Declaration eklentisi | 5011 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `Item No.` | [`Item`](#item) | No. ile eşleşir |
| `Source No.` | [`Customer`](02-musteri.md#customer) | No. ile eşleşir; Source Type = Customer iken |
| `Source No.` | [`Vendor`](03-satici.md#vendor) | No. ile eşleşir; Source Type = Vendor iken |
| `Source No.` | [`Item`](#item) | No. ile eşleşir; Source Type = Item iken |
| `Location Code` | [`Location`](#location) | Code ile eşleşir |
| `Inventory Posting Group` | [`Inventory Posting Group`](#inventory-posting-group) | Code ile eşleşir |
| `Source Posting Group` | [`Customer Posting Group`](02-musteri.md#customer-posting-group) | Code ile eşleşir; Source Type = Customer iken |
| `Source Posting Group` | [`Vendor Posting Group`](03-satici.md#vendor-posting-group) | Code ile eşleşir; Source Type = Vendor iken |
| `Source Posting Group` | [`Inventory Posting Group`](#inventory-posting-group) | Code ile eşleşir; Source Type = Item iken |
| `Item Ledger Entry No.` | [`Item Ledger Entry`](#item-ledger-entry) | Entry No. ile eşleşir |
| `Item Register No.` | [`Item Register`](#item-register) | No. ile eşleşir |
| `Salespers./Purch. Code` | [`Salesperson/Purchaser`](16-crm.md#salespersonpurchaser) | Code ile eşleşir |
| `User ID` | [`User`](30-platform.md#user) | User Name ile eşleşir |
| `Source Code` | [`Source Code`](20-genel.md#source-code) | Code ile eşleşir |
| `Global Dimension 1 Code` | [`Dimension Value`](01-finans.md#dimension-value) | Code ile eşleşir; Global Dimension No. = 1 |
| `Global Dimension 2 Code` | [`Dimension Value`](01-finans.md#dimension-value) | Code ile eşleşir; Global Dimension No. = 2 |
| `Reason Code` | [`Reason Code`](20-genel.md#reason-code) | Code ile eşleşir |
| `Gen. Bus. Posting Group` | [`Gen. Business Posting Group`](01-finans.md#gen-business-posting-group) | Code ile eşleşir |
| `Gen. Prod. Posting Group` | [`Gen. Product Posting Group`](01-finans.md#gen-product-posting-group) | Code ile eşleşir |
| `Item Charge No.` | [`Item Charge`](#item-charge) | No. ile eşleşir |
| `Dimension Set ID` | [`Dimension Set Entry`](01-finans.md#dimension-set-entry) | Dimension Set ID ile eşleşir |
| `Job No.` | [`Job`](12-proje-kaynak.md#job) | No. ile eşleşir |
| `Job Task No.` | [`Job Task`](12-proje-kaynak.md#job-task) | Job Task No. ile eşleşir; Job No. = Job No. |
| `Job Ledger Entry No.` | [`Job Ledger Entry`](12-proje-kaynak.md#job-ledger-entry) | Entry No. ile eşleşir |
| `Variant Code` | [`Item Variant`](#item-variant) | Code ile eşleşir; Item No. = Item No. |
| `Capacity Ledger Entry No.` | [`Capacity Ledger Entry`](10-uretim.md#capacity-ledger-entry) | Entry No. ile eşleşir |
| `No.` | [`Resource`](12-proje-kaynak.md#resource) | No. ile eşleşir; Type = Resource iken |
| `No.` | [`Machine Center`](10-uretim.md#machine-center) | No. ile eşleşir; Type = Machine Center iken |
| `No.` | [`Work Center`](10-uretim.md#work-center) | No. ile eşleşir; Type = Work Center iken |
| `Return Reason Code` | [`Return Reason`](20-genel.md#return-reason) | Code ile eşleşir |
| `Service Transaction Type Code` | [`Service Transaction Type`](29-diger-eklentiler.md#service-transaction-type) | Code ile eşleşir |

## Item Application Entry

Giriş ve çıkış hareketlerinin eşleşmesi

> Tablo numarası 339. SQL adı: Business Central'da `[ŞİRKET ADI$Item Application Entry$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$Item Application Entry]`.

**Birincil anahtar:** `Entry No.`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Entry No.` | Integer |  | Kayıt numarası | 1 |
| `Item Ledger Entry No.` | Integer |  | Stok hareketi numarası | 2 |
| `Inbound Item Entry No.` | Integer |  | Giriş hareketi numarası | 3 |
| `Outbound Item Entry No.` | Integer |  | Çıkış hareketi numarası | 4 |
| `Quantity` | Decimal |  | Miktar | 11 |
| `Item Register No.` | Integer |  | Stok kayıt defteri numarası | 20 |
| `Posting Date` | Date |  | Kayıt (muhasebeleştirme) tarihi | 21 |
| `Transferred-from Entry No.` | Integer |  | Transferin çıktığı hareket numarası | 23 |
| `Creation Date` | DateTime |  | Oluşturma tarihi | 25 |
| `Created By User` | Code | 50 | Oluşturan kullanıcı | 26 |
| `Last Modified Date` | DateTime |  | Son değişiklik tarihi | 27 |
| `Last Modified By User` | Code | 50 | Son değiştiren kullanıcı | 28 |
| `Item No.` | Code | 20 | Stok numarası; FlowField, SQL'de yok, kaynağı Item Ledger Entry | 101 |
| `Location Code` | Code | 10 | Lokasyon (depo) kodu; FlowField, SQL'de yok, kaynağı Item Ledger Entry | 102 |
| `Variant Code` | Code | 10 | Varyant kodu; FlowField, SQL'de yok, kaynağı Item Ledger Entry | 103 |
| `Latest Valuation Date` | Date |  | En son değerleme tarihi; FlowField, SQL'de yok, kaynağı Value Entry | 111 |
| `Cost Application` | Boolean |  | Maliyet kapaması | 5800 |
| `Output Completely Invd. Date` | Date |  | Üretim çıktısının tam faturalandığı tarih | 5804 |
| `Outbound Entry is Updated` | Boolean |  | Çıkış hareketi güncellendi | 5805 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `Item Ledger Entry No.` | [`Item Ledger Entry`](#item-ledger-entry) | Entry No. ile eşleşir |
| `Inbound Item Entry No.` | [`Item Ledger Entry`](#item-ledger-entry) | Entry No. ile eşleşir |
| `Outbound Item Entry No.` | [`Item Ledger Entry`](#item-ledger-entry) | Entry No. ile eşleşir |
| `Item Register No.` | [`Item Register`](#item-register) | No. ile eşleşir |
| `Transferred-from Entry No.` | [`Item Ledger Entry`](#item-ledger-entry) | Entry No. ile eşleşir |
| `Created By User` | [`User`](30-platform.md#user) | User Name ile eşleşir |
| `Last Modified By User` | [`User`](30-platform.md#user) | User Name ile eşleşir |

## Item Journal Line

Kaydedilmemiş stok günlüğü satırları

> Tablo numarası 83. SQL adı: Business Central'da `[ŞİRKET ADI$Item Journal Line$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$Item Journal Line]`.

> Resmî eklentilerin eklediği alanlar listenin sonundadır; yalnızca eklenti kuruluysa bulunur. SQL'de sütun adının sonuna eklenti numarası gelir: Sustainability `$b3780cd9-f8f8-4a83-a4d5-0c2ad87b28af`; Subcontracting `$1f32a50d-0057-4b95-b5df-cc04d7e89470`; Service Declaration `$e2ae191d-8829-44c3-a373-3749a2742d4d`.

**Birincil anahtar:** `Journal Template Name`, `Journal Batch Name`, `Line No.`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Journal Template Name` | Code | 10 | Günlük şablonu adı | 1 |
| `Line No.` | Integer |  | Satır numarası | 2 |
| `Item No.` | Code | 20 | Stok numarası | 3 |
| `Posting Date` | Date |  | Kayıt (muhasebeleştirme) tarihi | 4 |
| `Entry Type` | Enum |  | Hareket türü (0 Alış, 1 Satış, 2 Artı düzeltme, 3 Eksi düzeltme, 4 Transfer, 5 Sarf, 6 Çıktı, 7 boş, 8 Montaj sarfı, 9 Montaj çıktısı) | 5 |
| `Source No.` | Code | 20 | Kaynak numarası | 6 |
| `Document No.` | Code | 20 | Belge numarası | 7 |
| `Description` | Text | 100 | Açıklama | 8 |
| `Location Code` | Code | 10 | Lokasyon (depo) kodu | 9 |
| `Inventory Posting Group` | Code | 20 | Stok muhasebe grubu | 10 |
| `Source Posting Group` | Code | 20 | Kaynağın muhasebe grubu | 11 |
| `Quantity` | Decimal |  | Miktar | 13 |
| `Invoiced Quantity` | Decimal |  | Faturalanan miktar | 15 |
| `Unit Amount` | Decimal |  | Birim tutar | 16 |
| `Unit Cost` | Decimal |  | Birim maliyet | 17 |
| `Amount` | Decimal |  | Tutar | 18 |
| `Discount Amount` | Decimal |  | İskonto tutarı | 22 |
| `Salespers./Purch. Code` | Code | 20 | Satış veya satınalma temsilcisi kodu | 23 |
| `Source Code` | Code | 10 | Kaynak kodu | 26 |
| `Applies-to Entry` | Integer |  | Kapattığı giriş hareketinin numarası | 29 |
| `Item Shpt. Entry No.` | Integer |  | Sevkiyatın stok hareketi numarası | 32 |
| `Shortcut Dimension 1 Code` | Code | 20 | 1. kısayol boyutu değeri kodu | 34 |
| `Shortcut Dimension 2 Code` | Code | 20 | 2. kısayol boyutu değeri kodu | 35 |
| `Indirect Cost %` | Decimal |  | Dolaylı maliyet (%) | 37 |
| `Source Type` | Enum |  | Kaynak türü (0 boş, 1 Müşteri, 2 Satıcı, 3 Stok) | 39 |
| `Shpt. Method Code` | Code | 10 | Teslim şekli kodu | 40 |
| `Journal Batch Name` | Code | 10 | Günlük grubu adı | 41 |
| `Reason Code` | Code | 10 | Neden kodu | 42 |
| `Recurring Method` | Option |  | Yineleme yöntemi (0 boş, 1 Sabit, 2 Değişken) | 43 |
| `Expiration Date` | Date |  | Bitiş veya son kullanma tarihi | 44 |
| `Recurring Frequency` | DateFormula |  | Yineleme sıklığı | 45 |
| `Drop Shipment` | Boolean |  | Doğrudan sevkiyat (satıcıdan müşteriye) | 46 |
| `Transaction Type` | Code | 10 | İşlem türü (Intrastat) | 47 |
| `Transport Method` | Code | 10 | Taşıma yöntemi (Intrastat) | 48 |
| `Country/Region Code` | Code | 10 | Ülke/bölge kodu | 49 |
| `New Location Code` | Code | 10 | Yeni lokasyon kodu | 50 |
| `New Shortcut Dimension 1 Code` | Code | 20 | Yeni 1. kısayol boyutu değeri kodu | 51 |
| `New Shortcut Dimension 2 Code` | Code | 20 | Yeni 2. kısayol boyutu değeri kodu | 52 |
| `Qty. (Calculated)` | Decimal |  | Hesaplanan miktar | 53 |
| `Qty. (Phys. Inventory)` | Decimal |  | Sayılan miktar | 54 |
| `Last Item Ledger Entry No.` | Integer |  | Son stok hareketi numarası | 55 |
| `Phys. Inventory` | Boolean |  | Sayım satırı | 56 |
| `Gen. Bus. Posting Group` | Code | 20 | Genel iş muhasebe grubu | 57 |
| `Gen. Prod. Posting Group` | Code | 20 | Genel ürün muhasebe grubu | 58 |
| `Entry/Exit Point` | Code | 10 | Giriş/çıkış noktası | 59 |
| `Document Date` | Date |  | Belge tarihi | 60 |
| `External Document No.` | Code | 35 | Dış belge numarası | 62 |
| `Area` | Code | 10 | Alan (Intrastat) | 63 |
| `Transaction Specification` | Code | 10 | İşlem ayrıntısı (Intrastat) | 64 |
| `Posting No. Series` | Code | 20 | Kayıt numara serisi | 65 |
| `Reserved Quantity` | Decimal |  | Rezerve miktar; FlowField, SQL'de yok, kaynağı Reservation Entry | 68 |
| `Unit Cost (ACY)` | Decimal |  | Birim maliyet, ek raporlama para biriminde | 72 |
| `Source Currency Code` | Code | 10 | Kaynak para birimi kodu | 73 |
| `Document Type` | Enum |  | Belge türü | 79 |
| `Document Line No.` | Integer |  | Belge satır numarası | 80 |
| `VAT Reporting Date` | Date |  | KDV raporlama tarihi | 86 |
| `Order Type` | Enum |  | Emir türü (0 boş, 1 Üretim, 2 Transfer, 3 Servis, 4 Montaj) | 90 |
| `Order No.` | Code | 20 | Sipariş numarası | 91 |
| `Order Line No.` | Integer |  | Sipariş satır numarası | 92 |
| `Applies-to Rem. Quantity` | Decimal |  | Kapatılacak hareketin kalan miktarı; FlowField, SQL'de yok, kaynağı Item Application Entry | 101 |
| `Dimension Set ID` | Integer |  | Boyut kümesi numarası | 480 |
| `New Dimension Set ID` | Integer |  | Yeni boyut kümesi numarası | 481 |
| `Assemble to Order` | Boolean |  | Siparişe montaj | 904 |
| `Job No.` | Code | 20 | Proje numarası | 1000 |
| `Job Task No.` | Code | 20 | Proje görevi numarası | 1001 |
| `Job Purchase` | Boolean |  | Proje için alış | 1002 |
| `Job Contract Entry No.` | Integer |  | Proje sözleşme kaydı numarası | 1030 |
| `Variant Code` | Code | 10 | Varyant kodu | 5402 |
| `Bin Code` | Code | 20 | Raf (bin) kodu | 5403 |
| `Qty. per Unit of Measure` | Decimal |  | Ölçü birimindeki temel miktar | 5404 |
| `New Bin Code` | Code | 20 | Yeni raf (bin) kodu | 5406 |
| `Unit of Measure Code` | Code | 10 | Ölçü birimi kodu | 5407 |
| `Derived from Blanket Order` | Boolean |  | Çerçeve siparişten türedi | 5408 |
| `Qty. Rounding Precision` | Decimal |  | Miktar yuvarlama hassasiyeti | 5410 |
| `Qty. Rounding Precision (Base)` | Decimal |  | Miktar yuvarlama hassasiyeti (temel birimde) | 5411 |
| `Quantity (Base)` | Decimal |  | Miktar (temel birimde) | 5413 |
| `Invoiced Qty. (Base)` | Decimal |  | Faturalanan miktar (temel birimde) | 5415 |
| `Reserved Qty. (Base)` | Decimal |  | Rezerve miktar (temel birimde); FlowField, SQL'de yok, kaynağı Reservation Entry | 5468 |
| `Level` | Integer |  | Düzey | 5560 |
| `Flushing Method` | Enum |  | Otomatik sarf yöntemi (0 Elle, 1 İleri, 2 Geri, 3 Toplama ve ileri, 4 Toplama ve geri, 6 Toplama ve elle) | 5561 |
| `Changed by User` | Boolean |  | Kullanıcı değiştirdi | 5562 |
| `Originally Ordered No.` | Code | 20 | İlk istenen ürün numarası | 5701 |
| `Originally Ordered Var. Code` | Code | 10 | İlk istenen varyant kodu | 5702 |
| `Out-of-Stock Substitution` | Boolean |  | Stokta olmadığı için ikame kullanıldı | 5703 |
| `Item Category Code` | Code | 20 | Stok kategorisi kodu | 5704 |
| `Nonstock` | Boolean |  | Katalog ürünü | 5705 |
| `Purchasing Code` | Code | 10 | Satınalma kodu | 5706 |
| `Item Reference No.` | Code | 50 | Ürün referans numarası | 5725 |
| `Item Reference Unit of Measure` | Code | 10 | Ürün referansının ölçü birimi | 5726 |
| `Item Reference Type` | Enum |  | Ürün referansı türü (0 boş, 1 Müşteri, 2 Satıcı, 3 Barkod) | 5727 |
| `Item Reference Type No.` | Code | 30 | Ürün referansı türünün numarası | 5728 |
| `Planned Delivery Date` | Date |  | Planlanan teslim tarihi | 5791 |
| `Order Date` | Date |  | Sipariş tarihi | 5793 |
| `Value Entry Type` | Enum |  | Değer hareketinin türü (0 Doğrudan maliyet, 1 Yeniden değerleme, 2 Yuvarlama, 3 Dolaylı maliyet, 4 Sapma, 5 Toplam, 10 Stok dışı doğrudan maliyet) | 5800 |
| `Item Charge No.` | Code | 20 | Ek maliyet numarası | 5801 |
| `Inventory Value (Calculated)` | Decimal |  | Hesaplanan stok değeri | 5802 |
| `Inventory Value (Revalued)` | Decimal |  | Yeniden değerlenen stok değeri | 5803 |
| `Variance Type` | Enum |  | Sapma türü (0 boş, 1 Alış, 2 Malzeme, 3 Kapasite, 4 Kapasite genel gideri, 5 Üretim genel gideri, 6 Fason, 7 Stok dışı malzeme) | 5804 |
| `Inventory Value Per` | Option |  | Stok değeri hangi ayrıntıda (0 boş, 1 Stok, 2 Lokasyon, 3 Varyant, 4 Lokasyon ve varyant) | 5805 |
| `Partial Revaluation` | Boolean |  | Kısmi yeniden değerleme | 5806 |
| `Applies-from Entry` | Integer |  | Kaynak alınan hareket numarası | 5807 |
| `Invoice No.` | Code | 20 | Fatura numarası | 5808 |
| `Unit Cost (Calculated)` | Decimal |  | Hesaplanan birim maliyet | 5809 |
| `Unit Cost (Revalued)` | Decimal |  | Yeniden değerlenen birim maliyet | 5810 |
| `Applied Amount` | Decimal |  | Eşleştirilen tutar | 5811 |
| `Update Standard Cost` | Boolean |  | Standart maliyeti güncelle | 5812 |
| `Amount (ACY)` | Decimal |  | Tutar, ek raporlama para biriminde | 5813 |
| `Correction` | Boolean |  | Düzeltme kaydı (borç/alacak eksi tutarla) | 5817 |
| `Adjustment` | Boolean |  | Maliyet düzeltme kaydı | 5818 |
| `Applies-to Value Entry` | Integer |  | Uygulanacak değer hareketi | 5819 |
| `Invoice-to Source No.` | Code | 20 | Fatura tarafının numarası | 5820 |
| `Type` | Enum |  | Tür (0 İş merkezi, 1 Makine, 2 boş, 3 Kaynak) | 5830 |
| `No.` | Code | 20 | Numara | 5831 |
| `Cap. Unit of Measure Code` | Code | 10 | Kapasite ölçü birimi kodu | 5858 |
| `Qty. per Cap. Unit of Measure` | Decimal |  | Kapasite ölçü birimindeki temel miktar | 5859 |
| `Unit Cost Calculation` | Enum |  | Birim maliyet hesabı (0 Süre, 1 Birim) | 5887 |
| `Subcontracting` | Boolean |  | Fason | 5888 |
| `Serial No.` | Code | 50 | Seri numarası | 6500 |
| `Lot No.` | Code | 50 | Lot numarası | 6501 |
| `Warranty Date` | Date |  | Garanti bitiş tarihi | 6502 |
| `New Serial No.` | Code | 50 | Yeni seri numarası | 6503 |
| `New Lot No.` | Code | 50 | Yeni lot numarası | 6504 |
| `New Item Expiration Date` | Date |  | Yeni son kullanma tarihi | 6505 |
| `Item Expiration Date` | Date |  | Son kullanma tarihi | 6506 |
| `Package No.` | Code | 50 | Paket numarası | 6515 |
| `New Package No.` | Code | 50 | Yeni paket numarası | 6516 |
| `Return Reason Code` | Code | 10 | İade nedeni kodu | 6600 |
| `Price Calculation Method` | Enum |  | Fiyat hesaplama yöntemi (0 boş, 1 En düşük fiyat) | 7000 |
| `Warehouse Adjustment` | Boolean |  | Depo düzeltmesi | 7315 |
| `Direct Transfer` | Boolean |  | Doğrudan transfer | 7316 |
| `Phys Invt Counting Period Code` | Code | 10 | Dönemsel sayım kodu | 7380 |
| `Phys Invt Counting Period Type` | Option |  | Sayım döneminin türü (0 boş, 1 Stok, 2 Stok tutma birimi) | 7381 |
| `Overhead Rate` | Decimal |  | Genel gider oranı | 99000755 |
| `Single-Level Material Cost` | Decimal |  | Tek düzey malzeme maliyeti | 99000756 |
| `Single-Level Capacity Cost` | Decimal |  | Tek düzey kapasite maliyeti | 99000757 |
| `Single-Level Subcontrd. Cost` | Decimal |  | Tek düzey fason maliyeti | 99000758 |
| `Single-Level Cap. Ovhd Cost` | Decimal |  | Tek düzey kapasite genel gideri | 99000759 |
| `Single-Level Mfg. Ovhd Cost` | Decimal |  | Tek düzey üretim genel gideri | 99000760 |
| `Rolled-up Material Cost` | Decimal |  | Alt düzeylerle malzeme maliyeti | 99000761 |
| `Rolled-up Capacity Cost` | Decimal |  | Alt düzeylerle kapasite maliyeti | 99000762 |
| `Rolled-up Subcontracted Cost` | Decimal |  | Alt düzeylerle fason maliyeti | 99000763 |
| `Rolled-up Mfg. Ovhd Cost` | Decimal |  | Alt düzeylerle üretim genel gideri | 99000764 |
| `Rolled-up Cap. Overhead Cost` | Decimal |  | Alt düzeylerle kapasite genel gideri | 99000765 |
| `Single-Lvl Mat. Non-Invt. Cost` | Decimal |  | Tek düzey stok dışı malzeme maliyeti | 99000766 |
| `Rolled-up Mat. Non-Invt. Cost` | Decimal |  | Alt düzeylerle stok dışı malzeme maliyeti | 99000767 |
| `Operation No.` | Code | 10 | Operasyon numarası | 5838 |
| `Concurrent Capacity` | Decimal |  | Eşzamanlı kapasite | 5849 |
| `Work Center No.` | Code | 20 | İş merkezi numarası | 5839 |
| `Setup Time` | Decimal |  | Hazırlık süresi | 5841 |
| `Run Time` | Decimal |  | İşlem süresi | 5842 |
| `Stop Time` | Decimal |  | Duruş süresi | 5843 |
| `Output Quantity` | Decimal |  | Çıktı miktarı | 5846 |
| `Scrap Quantity` | Decimal |  | Fire miktarı | 5847 |
| `Setup Time (Base)` | Decimal |  | Hazırlık süresi (temel birimde) | 5851 |
| `Run Time (Base)` | Decimal |  | İşlem süresi (temel birimde) | 5852 |
| `Stop Time (Base)` | Decimal |  | Duruş süresi (temel birimde) | 5853 |
| `Output Quantity (Base)` | Decimal |  | Çıktı miktarı (temel birimde) | 5856 |
| `Scrap Quantity (Base)` | Decimal |  | Fire miktarı (temel birimde) | 5857 |
| `Starting Time` | Time |  | Başlangıç saati | 5873 |
| `Ending Time` | Time |  | Bitiş saati | 5874 |
| `Routing No.` | Code | 20 | Rota numarası | 5882 |
| `Routing Reference No.` | Integer |  | Rota referans numarası | 5883 |
| `Prod. Order Comp. Line No.` | Integer |  | Üretim emri bileşen satırı numarası | 5884 |
| `Finished` | Boolean |  | Bitti | 5885 |
| `Stop Code` | Code | 10 | Duruş kodu | 5895 |
| `Scrap Code` | Code | 10 | Fire kodu | 5896 |
| `Work Center Group Code` | Code | 10 | İş merkezi grubu kodu | 5898 |
| `Work Shift Code` | Code | 10 | Vardiya kodu | 5899 |
| `Rev. Capacity Ledger Entry No.` | Integer |  | Ters çevrilen kapasite hareketi numarası | 5900 |
| `Sust. Account No.` | Code | 20 | Sürdürülebilirlik hesabı numarası; Sustainability eklentisi | 6210 |
| `Sust. Account Name` | Text | 100 | Sürdürülebilirlik hesabı adı; Sustainability eklentisi | 6211 |
| `Sust. Account Category` | Code | 20 | Sürdürülebilirlik hesabı kategorisi; Sustainability eklentisi | 6212 |
| `Sust. Account Subcategory` | Code | 20 | Sürdürülebilirlik hesabı alt kategorisi; Sustainability eklentisi | 6213 |
| `Emission CO2` | Decimal |  | CO2 emisyonu; Sustainability eklentisi | 6214 |
| `Emission CH4` | Decimal |  | CH4 emisyonu; Sustainability eklentisi | 6215 |
| `Emission N2O` | Decimal |  | N2O emisyonu; Sustainability eklentisi | 6216 |
| `CO2e per Unit` | Decimal |  | Birim başına CO2 eşdeğeri; Sustainability eklentisi | 6217 |
| `Total CO2e` | Decimal |  | Toplam CO2 eşdeğeri; Sustainability eklentisi | 6218 |
| `EPR Fee per Unit` | Decimal |  | Birim başına üretici sorumluluğu ücreti; Sustainability eklentisi | 6219 |
| `Total EPR Fee` | Decimal |  | Toplam üretici sorumluluğu ücreti; Sustainability eklentisi | 6220 |
| `Subc. Prod. Order No.` | Code | 20 | Üretim emri numarası (fason); Subcontracting eklentisi | 20510 |
| `Subc. Prod. Order Line No.` | Integer |  | Üretim emri satır numarası (fason); Subcontracting eklentisi | 20511 |
| `Subc. Purch. Order No.` | Code | 20 | Fason satınalma siparişi numarası; Subcontracting eklentisi | 20512 |
| `Subc. Purch. Order Line No.` | Integer |  | Fason satınalma siparişi satır numarası; Subcontracting eklentisi | 20513 |
| `Subc. Operation No.` | Code | 10 | Fason operasyon numarası; Subcontracting eklentisi | 20514 |
| `Service Transaction Type Code` | Code | 20 | Hizmet işlem türü kodu; Service Declaration eklentisi | 5010 |
| `Applicable For Serv. Decl.` | Boolean |  | Hizmet beyanına girer; Service Declaration eklentisi | 5011 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `Journal Template Name` | [`Item Journal Template`](#item-journal-template) | Name ile eşleşir |
| `Item No.` | [`Item`](#item) | No. ile eşleşir |
| `Source No.` | [`Customer`](02-musteri.md#customer) | No. ile eşleşir; Source Type = Customer iken |
| `Source No.` | [`Vendor`](03-satici.md#vendor) | No. ile eşleşir; Source Type = Vendor iken |
| `Source No.` | [`Item`](#item) | No. ile eşleşir; Source Type = Item iken |
| `Location Code` | [`Location`](#location) | Code ile eşleşir |
| `Inventory Posting Group` | [`Inventory Posting Group`](#inventory-posting-group) | Code ile eşleşir |
| `Source Posting Group` | [`Customer Posting Group`](02-musteri.md#customer-posting-group) | Code ile eşleşir; Source Type = Customer iken |
| `Source Posting Group` | [`Vendor Posting Group`](03-satici.md#vendor-posting-group) | Code ile eşleşir; Source Type = Vendor iken |
| `Source Posting Group` | [`Inventory Posting Group`](#inventory-posting-group) | Code ile eşleşir; Source Type = Item iken |
| `Salespers./Purch. Code` | [`Salesperson/Purchaser`](16-crm.md#salespersonpurchaser) | Code ile eşleşir |
| `Source Code` | [`Source Code`](20-genel.md#source-code) | Code ile eşleşir |
| `Shortcut Dimension 1 Code` | [`Dimension Value`](01-finans.md#dimension-value) | Code ile eşleşir; Global Dimension No. = 1 |
| `Shortcut Dimension 2 Code` | [`Dimension Value`](01-finans.md#dimension-value) | Code ile eşleşir; Global Dimension No. = 2 |
| `Shpt. Method Code` | [`Shipment Method`](20-genel.md#shipment-method) | Code ile eşleşir |
| `Journal Batch Name` | [`Item Journal Batch`](#item-journal-batch) | Name ile eşleşir; Journal Template Name = Journal Template Name |
| `Reason Code` | [`Reason Code`](20-genel.md#reason-code) | Code ile eşleşir |
| `Transaction Type` | [`Transaction Type`](20-genel.md#transaction-type) | Code ile eşleşir |
| `Transport Method` | [`Transport Method`](20-genel.md#transport-method) | Code ile eşleşir |
| `Country/Region Code` | [`Country/Region`](20-genel.md#countryregion) | Code ile eşleşir |
| `New Location Code` | [`Location`](#location) | Code ile eşleşir |
| `New Shortcut Dimension 1 Code` | [`Dimension Value`](01-finans.md#dimension-value) | Code ile eşleşir; Global Dimension No. = 1 |
| `New Shortcut Dimension 2 Code` | [`Dimension Value`](01-finans.md#dimension-value) | Code ile eşleşir; Global Dimension No. = 2 |
| `Last Item Ledger Entry No.` | [`Item Ledger Entry`](#item-ledger-entry) | Entry No. ile eşleşir |
| `Gen. Bus. Posting Group` | [`Gen. Business Posting Group`](01-finans.md#gen-business-posting-group) | Code ile eşleşir |
| `Gen. Prod. Posting Group` | [`Gen. Product Posting Group`](01-finans.md#gen-product-posting-group) | Code ile eşleşir |
| `Entry/Exit Point` | [`Entry/Exit Point`](20-genel.md#entryexit-point) | Code ile eşleşir |
| `Area` | [`Area`](20-genel.md#area) | Code ile eşleşir |
| `Transaction Specification` | [`Transaction Specification`](20-genel.md#transaction-specification) | Code ile eşleşir |
| `Posting No. Series` | [`No. Series`](20-genel.md#no-series) | Code ile eşleşir |
| `Source Currency Code` | [`Currency`](01-finans.md#currency) | Code ile eşleşir |
| `Order No.` | [`Production Order`](10-uretim.md#production-order) | No. ile eşleşir; Order Type = Production iken |
| `Order Line No.` | [`Prod. Order Line`](10-uretim.md#prod-order-line) | Line No. ile eşleşir; Prod. Order No. = Order No.; Order Type = Production iken |
| `Dimension Set ID` | [`Dimension Set Entry`](01-finans.md#dimension-set-entry) | Dimension Set ID ile eşleşir |
| `New Dimension Set ID` | [`Dimension Set Entry`](01-finans.md#dimension-set-entry) | anahtarla eşleşir |
| `Variant Code` | [`Item Variant`](#item-variant) | Code ile eşleşir; Item No. = Item No. |
| `Bin Code` | [`Bin`](09-depo.md#bin) | Code ile eşleşir; Location Code = Location Code; Item Filter = Item No.; Variant Filter = Variant Code; Entry Type = Purchase | Positive Adjmt. | Output iken; Quantity = >= 0 iken |
| `Bin Code` | [`Bin Content`](09-depo.md#bin-content) | Bin Code ile eşleşir; Location Code = Location Code; Item No. = Item No.; Variant Code = Variant Code; Entry Type = Purchase | Positive Adjmt. | Output iken; Quantity = < 0 iken |
| `New Bin Code` | [`Bin`](09-depo.md#bin) | Code ile eşleşir; Location Code = New Location Code; Item Filter = Item No.; Variant Filter = Variant Code |
| `Unit of Measure Code` | [`Item Unit of Measure`](#item-unit-of-measure) | Code ile eşleşir; Item No. = Item No. |
| `Originally Ordered No.` | [`Item`](#item) | No. ile eşleşir |
| `Originally Ordered Var. Code` | [`Item Variant`](#item-variant) | Code ile eşleşir; Item No. = Originally Ordered No. |
| `Item Category Code` | [`Item Category`](#item-category) | Code ile eşleşir |
| `Purchasing Code` | [`Purchasing`](#purchasing) | Code ile eşleşir |
| `Item Reference Unit of Measure` | [`Item Unit of Measure`](#item-unit-of-measure) | Code ile eşleşir; Item No. = Item No. |
| `Item Charge No.` | [`Item Charge`](#item-charge) | No. ile eşleşir |
| `Invoice-to Source No.` | [`Customer`](02-musteri.md#customer) | No. ile eşleşir; Source Type = Customer iken |
| `Invoice-to Source No.` | [`Vendor`](03-satici.md#vendor) | No. ile eşleşir; Source Type = Vendor iken |
| `No.` | [`Resource`](12-proje-kaynak.md#resource) | No. ile eşleşir; Type = Resource iken |
| `No.` | [`Machine Center`](10-uretim.md#machine-center) | No. ile eşleşir; Type = Machine Center iken |
| `No.` | [`Work Center`](10-uretim.md#work-center) | No. ile eşleşir; Type = Work Center iken |
| `Cap. Unit of Measure Code` | [`Resource Unit of Measure`](12-proje-kaynak.md#resource-unit-of-measure) | Code ile eşleşir; Resource No. = No.; Type = Resource iken |
| `Cap. Unit of Measure Code` | [`Capacity Unit of Measure`](10-uretim.md#capacity-unit-of-measure) | Code ile eşleşir |
| `Return Reason Code` | [`Return Reason`](20-genel.md#return-reason) | Code ile eşleşir |
| `Phys Invt Counting Period Code` | [`Phys. Invt. Counting Period`](#phys-invt-counting-period) | Code ile eşleşir |
| `Operation No.` | [`Prod. Order Routing Line`](10-uretim.md#prod-order-routing-line) | Operation No. ile eşleşir; Prod. Order No. = Order No.; Routing No. = Routing No.; Routing Reference No. = Routing Reference No.; Order Type = Production iken |
| `Work Center No.` | [`Work Center`](10-uretim.md#work-center) | No. ile eşleşir |
| `Routing No.` | [`Routing Header`](10-uretim.md#routing-header) | No. ile eşleşir |
| `Prod. Order Comp. Line No.` | [`Prod. Order Component`](10-uretim.md#prod-order-component) | Line No. ile eşleşir; Prod. Order No. = Order No.; Prod. Order Line No. = Order Line No.; Order Type = Production iken |
| `Stop Code` | [`Stop`](10-uretim.md#stop) | Code ile eşleşir |
| `Scrap Code` | [`Scrap`](10-uretim.md#scrap) | Code ile eşleşir |
| `Work Center Group Code` | [`Work Center Group`](10-uretim.md#work-center-group) | Code ile eşleşir |
| `Work Shift Code` | [`Work Shift`](10-uretim.md#work-shift) | Code ile eşleşir |
| `Rev. Capacity Ledger Entry No.` | [`Capacity Ledger Entry`](10-uretim.md#capacity-ledger-entry) | Entry No. ile eşleşir |
| `Sust. Account No.` | [`Sustainability Account`](27-surdurulebilirlik.md#sustainability-account) | No. ile eşleşir |
| `Sust. Account Category` | [`Sustain. Account Category`](27-surdurulebilirlik.md#sustain-account-category) | Code ile eşleşir |
| `Sust. Account Subcategory` | [`Sustain. Account Subcategory`](27-surdurulebilirlik.md#sustain-account-subcategory) | Code ile eşleşir; Category Code = Sust. Account Category |
| `Subc. Purch. Order No.` | [`Purchase Header`](06-satinalma.md#purchase-header) | No. ile eşleşir |
| `Subc. Purch. Order Line No.` | [`Purchase Line`](06-satinalma.md#purchase-line) | Line No. ile eşleşir; Document No. = Subc. Purch. Order No. |
| `Service Transaction Type Code` | [`Service Transaction Type`](29-diger-eklentiler.md#service-transaction-type) | Code ile eşleşir |

## Item Journal Batch

Stok günlüğü grupları

> Tablo numarası 233. SQL adı: Business Central'da `[ŞİRKET ADI$Item Journal Batch$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$Item Journal Batch]`.

**Birincil anahtar:** `Journal Template Name`, `Name`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Journal Template Name` | Code | 10 | Günlük şablonu adı | 1 |
| `Name` | Code | 10 | Ad | 2 |
| `Description` | Text | 100 | Açıklama | 3 |
| `Reason Code` | Code | 10 | Neden kodu | 4 |
| `No. Series` | Code | 20 | Numara serisi | 5 |
| `Posting No. Series` | Code | 20 | Kayıt numara serisi | 6 |
| `Template Type` | Enum |  | Şablon türü (0 Stok, 1 Transfer, 2 Sayım, 3 Yeniden değerleme, 4 Sarf, 5 Çıktı, 6 Kapasite, 7 Üretim emri); FlowField, SQL'de yok, kaynağı Item Journal Template | 21 |
| `Recurring` | Boolean |  | Yinelenen; FlowField, SQL'de yok, kaynağı Item Journal Template | 22 |
| `No. of Lines` | Integer |  | Satır sayısı; FlowField, SQL'de yok, kaynağı Item Journal Line | 40 |
| `Item Tracking on Lines` | Boolean |  | Satırlarda stok izleme | 6500 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `Journal Template Name` | [`Item Journal Template`](#item-journal-template) | Name ile eşleşir |
| `Reason Code` | [`Reason Code`](20-genel.md#reason-code) | Code ile eşleşir |
| `No. Series` | [`No. Series`](20-genel.md#no-series) | Code ile eşleşir |
| `Posting No. Series` | [`No. Series`](20-genel.md#no-series) | Code ile eşleşir |

## Item Journal Template

Stok günlüğü şablonları

> Tablo numarası 82. SQL adı: Business Central'da `[ŞİRKET ADI$Item Journal Template$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$Item Journal Template]`.

**Birincil anahtar:** `Name`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Name` | Code | 10 | Ad | 1 |
| `Description` | Text | 80 | Açıklama | 2 |
| `Test Report ID` | Integer |  | Deneme raporu numarası | 5 |
| `Page ID` | Integer |  | Sayfa numarası | 6 |
| `Posting Report ID` | Integer |  | Kayıt raporu numarası | 7 |
| `Force Posting Report` | Boolean |  | Kayıt raporunu zorunlu yazdır | 8 |
| `Type` | Enum |  | Tür (0 Stok, 1 Transfer, 2 Sayım, 3 Yeniden değerleme, 4 Sarf, 5 Çıktı, 6 Kapasite, 7 Üretim emri) | 9 |
| `Source Code` | Code | 10 | Kaynak kodu | 10 |
| `Reason Code` | Code | 10 | Neden kodu | 11 |
| `Recurring` | Boolean |  | Yinelenen | 12 |
| `Test Report Caption` | Text | 250 | Deneme raporu adı; FlowField, SQL'de yok, kaynağı AllObjWithCaption | 15 |
| `Page Caption` | Text | 250 | Sayfa adı; FlowField, SQL'de yok, kaynağı AllObjWithCaption | 16 |
| `Posting Report Caption` | Text | 250 | Kayıt raporu adı; FlowField, SQL'de yok, kaynağı AllObjWithCaption | 17 |
| `No. Series` | Code | 20 | Numara serisi | 19 |
| `Posting No. Series` | Code | 20 | Kayıt numara serisi | 20 |
| `Whse. Register Report ID` | Integer |  | Depo defteri raporu numarası | 21 |
| `Whse. Register Report Caption` | Text | 250 | Depo defteri raporu adı; FlowField, SQL'de yok, kaynağı AllObjWithCaption | 22 |
| `Increment Batch Name` | Boolean |  | Grup adını artır | 30 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `Source Code` | [`Source Code`](20-genel.md#source-code) | Code ile eşleşir |
| `Reason Code` | [`Reason Code`](20-genel.md#reason-code) | Code ile eşleşir |
| `No. Series` | [`No. Series`](20-genel.md#no-series) | Code ile eşleşir |
| `Posting No. Series` | [`No. Series`](20-genel.md#no-series) | Code ile eşleşir |

## Standard Item Journal

Tekrar kullanılan stok günlüğü başlıkları

> Tablo numarası 752. SQL adı: Business Central'da `[ŞİRKET ADI$Standard Item Journal$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$Standard Item Journal]`.

**Birincil anahtar:** `Journal Template Name`, `Code`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Journal Template Name` | Code | 10 | Günlük şablonu adı | 1 |
| `Code` | Code | 10 | Kod | 2 |
| `Description` | Text | 100 | Açıklama | 3 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `Journal Template Name` | [`Item Journal Template`](#item-journal-template) | Name ile eşleşir |

## Standard Item Journal Line

Tekrar kullanılan stok günlüğü satırları

> Tablo numarası 753. SQL adı: Business Central'da `[ŞİRKET ADI$Standard Item Journal Line$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$Standard Item Journal Line]`.

**Birincil anahtar:** `Journal Template Name`, `Standard Journal Code`, `Line No.`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Journal Template Name` | Code | 10 | Günlük şablonu adı | 1 |
| `Line No.` | Integer |  | Satır numarası | 2 |
| `Item No.` | Code | 20 | Stok numarası | 3 |
| `Entry Type` | Enum |  | Hareket türü (0 Alış, 1 Satış, 2 Artı düzeltme, 3 Eksi düzeltme, 4 Transfer, 5 Sarf, 6 Çıktı, 7 boş, 8 Montaj sarfı, 9 Montaj çıktısı) | 5 |
| `Description` | Text | 100 | Açıklama | 8 |
| `Location Code` | Code | 10 | Lokasyon (depo) kodu | 9 |
| `Inventory Posting Group` | Code | 20 | Stok muhasebe grubu | 10 |
| `Quantity` | Decimal |  | Miktar | 13 |
| `Unit Amount` | Decimal |  | Birim tutar | 16 |
| `Unit Cost` | Decimal |  | Birim maliyet | 17 |
| `Amount` | Decimal |  | Tutar | 18 |
| `Salespers./Purch. Code` | Code | 20 | Satış veya satınalma temsilcisi kodu | 23 |
| `Source Code` | Code | 10 | Kaynak kodu | 26 |
| `Shortcut Dimension 1 Code` | Code | 20 | 1. kısayol boyutu değeri kodu | 34 |
| `Shortcut Dimension 2 Code` | Code | 20 | 2. kısayol boyutu değeri kodu | 35 |
| `Indirect Cost %` | Decimal |  | Dolaylı maliyet (%) | 37 |
| `Standard Journal Code` | Code | 10 | Standart günlük kodu | 41 |
| `Reason Code` | Code | 10 | Neden kodu | 42 |
| `Transaction Type` | Code | 10 | İşlem türü (Intrastat) | 47 |
| `Transport Method` | Code | 10 | Taşıma yöntemi (Intrastat) | 48 |
| `Country/Region Code` | Code | 10 | Ülke/bölge kodu | 49 |
| `Qty. (Calculated)` | Decimal |  | Hesaplanan miktar | 53 |
| `Qty. (Phys. Inventory)` | Decimal |  | Sayılan miktar | 54 |
| `Phys. Inventory` | Boolean |  | Sayım satırı | 56 |
| `Gen. Bus. Posting Group` | Code | 20 | Genel iş muhasebe grubu | 57 |
| `Gen. Prod. Posting Group` | Code | 20 | Genel ürün muhasebe grubu | 58 |
| `Entry/Exit Point` | Code | 10 | Giriş/çıkış noktası | 59 |
| `Area` | Code | 10 | Alan (Intrastat) | 63 |
| `Transaction Specification` | Code | 10 | İşlem ayrıntısı (Intrastat) | 64 |
| `Posting No. Series` | Code | 20 | Kayıt numara serisi | 65 |
| `Dimension Set ID` | Integer |  | Boyut kümesi numarası | 480 |
| `Variant Code` | Code | 10 | Varyant kodu | 5402 |
| `Bin Code` | Code | 20 | Raf (bin) kodu | 5403 |
| `Qty. per Unit of Measure` | Decimal |  | Ölçü birimindeki temel miktar | 5404 |
| `Unit of Measure Code` | Code | 10 | Ölçü birimi kodu | 5407 |
| `Qty. Rounding Precision` | Decimal |  | Miktar yuvarlama hassasiyeti | 5410 |
| `Qty. Rounding Precision (Base)` | Decimal |  | Miktar yuvarlama hassasiyeti (temel birimde) | 5411 |
| `Quantity (Base)` | Decimal |  | Miktar (temel birimde) | 5413 |
| `Originally Ordered No.` | Code | 20 | İlk istenen ürün numarası | 5701 |
| `Originally Ordered Var. Code` | Code | 10 | İlk istenen varyant kodu | 5702 |
| `Item Category Code` | Code | 20 | Stok kategorisi kodu | 5704 |
| `Nonstock` | Boolean |  | Katalog ürünü | 5705 |
| `Purchasing Code` | Code | 10 | Satınalma kodu | 5706 |
| `Value Entry Type` | Enum |  | Değer hareketinin türü (0 Doğrudan maliyet, 1 Yeniden değerleme, 2 Yuvarlama, 3 Dolaylı maliyet, 4 Sapma, 5 Toplam, 10 Stok dışı doğrudan maliyet) | 5800 |
| `Item Charge No.` | Code | 20 | Ek maliyet numarası | 5801 |
| `Correction` | Boolean |  | Düzeltme kaydı (borç/alacak eksi tutarla) | 5817 |
| `Return Reason Code` | Code | 10 | İade nedeni kodu | 6600 |
| `Price Calculation Method` | Enum |  | Fiyat hesaplama yöntemi (0 boş, 1 En düşük fiyat) | 7000 |
| `Overhead Rate` | Decimal |  | Genel gider oranı | 99000755 |
| `Work Center No.` | Code | 20 | İş merkezi numarası | 5839 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `Journal Template Name` | [`Item Journal Template`](#item-journal-template) | Name ile eşleşir |
| `Item No.` | [`Item`](#item) | No. ile eşleşir |
| `Location Code` | [`Location`](#location) | Code ile eşleşir |
| `Inventory Posting Group` | [`Inventory Posting Group`](#inventory-posting-group) | Code ile eşleşir |
| `Salespers./Purch. Code` | [`Salesperson/Purchaser`](16-crm.md#salespersonpurchaser) | Code ile eşleşir |
| `Source Code` | [`Source Code`](20-genel.md#source-code) | Code ile eşleşir |
| `Shortcut Dimension 1 Code` | [`Dimension Value`](01-finans.md#dimension-value) | Code ile eşleşir; Global Dimension No. = 1 |
| `Shortcut Dimension 2 Code` | [`Dimension Value`](01-finans.md#dimension-value) | Code ile eşleşir; Global Dimension No. = 2 |
| `Standard Journal Code` | [`Standard Item Journal`](#standard-item-journal) | Code ile eşleşir |
| `Reason Code` | [`Reason Code`](20-genel.md#reason-code) | Code ile eşleşir |
| `Transaction Type` | [`Transaction Type`](20-genel.md#transaction-type) | Code ile eşleşir |
| `Transport Method` | [`Transport Method`](20-genel.md#transport-method) | Code ile eşleşir |
| `Country/Region Code` | [`Country/Region`](20-genel.md#countryregion) | Code ile eşleşir |
| `Gen. Bus. Posting Group` | [`Gen. Business Posting Group`](01-finans.md#gen-business-posting-group) | Code ile eşleşir |
| `Gen. Prod. Posting Group` | [`Gen. Product Posting Group`](01-finans.md#gen-product-posting-group) | Code ile eşleşir |
| `Entry/Exit Point` | [`Entry/Exit Point`](20-genel.md#entryexit-point) | Code ile eşleşir |
| `Area` | [`Area`](20-genel.md#area) | Code ile eşleşir |
| `Transaction Specification` | [`Transaction Specification`](20-genel.md#transaction-specification) | Code ile eşleşir |
| `Posting No. Series` | [`No. Series`](20-genel.md#no-series) | Code ile eşleşir |
| `Dimension Set ID` | [`Dimension Set Entry`](01-finans.md#dimension-set-entry) | Dimension Set ID ile eşleşir |
| `Variant Code` | [`Item Variant`](#item-variant) | Code ile eşleşir; Item No. = Item No. |
| `Bin Code` | [`Bin`](09-depo.md#bin) | Code ile eşleşir; Location Code = Location Code; Item Filter = Item No.; Variant Filter = Variant Code; Entry Type = Purchase | Positive Adjmt. | Output iken; Quantity = >= 0 iken |
| `Bin Code` | [`Bin Content`](09-depo.md#bin-content) | Bin Code ile eşleşir; Location Code = Location Code; Item No. = Item No.; Variant Code = Variant Code; Entry Type = Purchase | Positive Adjmt. | Output iken; Quantity = < 0 iken |
| `Unit of Measure Code` | [`Item Unit of Measure`](#item-unit-of-measure) | Code ile eşleşir; Item No. = Item No. |
| `Originally Ordered No.` | [`Item`](#item) | No. ile eşleşir |
| `Originally Ordered Var. Code` | [`Item Variant`](#item-variant) | Code ile eşleşir; Item No. = Originally Ordered No. |
| `Item Category Code` | [`Item Category`](#item-category) | Code ile eşleşir |
| `Purchasing Code` | [`Purchasing`](#purchasing) | Code ile eşleşir |
| `Item Charge No.` | [`Item Charge`](#item-charge) | No. ile eşleşir |
| `Return Reason Code` | [`Return Reason`](20-genel.md#return-reason) | Code ile eşleşir |
| `Work Center No.` | [`Work Center`](10-uretim.md#work-center) | No. ile eşleşir |

## Item Register

Stok kayıt defteri: her kayıt işleminin ilk ve son numaraları

> Tablo numarası 46. SQL adı: Business Central'da `[ŞİRKET ADI$Item Register$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$Item Register]`.

**Birincil anahtar:** `No.`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `No.` | Integer |  | Numara | 1 |
| `From Entry No.` | Integer |  | İlk kayıt numarası | 2 |
| `To Entry No.` | Integer |  | Son kayıt numarası | 3 |
| `Creation Date` | Date |  | Oluşturma tarihi | 4 |
| `Source Code` | Code | 10 | Kaynak kodu | 5 |
| `User ID` | Code | 50 | Kullanıcı | 6 |
| `Journal Batch Name` | Code | 10 | Günlük grubu adı | 7 |
| `Creation Time` | Time |  | Oluşturma saati | 9 |
| `From Phys. Inventory Entry No.` | Integer |  | İlk sayım hareketi numarası | 10 |
| `To Phys. Inventory Entry No.` | Integer |  | Son sayım hareketi numarası | 11 |
| `From Value Entry No.` | Integer |  | İlk değer hareketi numarası | 5800 |
| `To Value Entry No.` | Integer |  | Son değer hareketi numarası | 5801 |
| `From Capacity Entry No.` | Integer |  | İlk kapasite hareketi numarası | 5831 |
| `To Capacity Entry No.` | Integer |  | Son kapasite hareketi numarası | 5832 |
| `Cost Adjustment Run Guid` | Guid |  | Maliyet düzeltme çalıştırmasının GUID değeri | 5895 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `From Entry No.` | [`Item Ledger Entry`](#item-ledger-entry) | Entry No. ile eşleşir |
| `To Entry No.` | [`Item Ledger Entry`](#item-ledger-entry) | Entry No. ile eşleşir |
| `Source Code` | [`Source Code`](20-genel.md#source-code) | Code ile eşleşir |
| `User ID` | [`User`](30-platform.md#user) | User Name ile eşleşir |
| `Journal Batch Name` | [`Item Journal Batch`](#item-journal-batch) | Name ile eşleşir |
| `From Phys. Inventory Entry No.` | [`Phys. Inventory Ledger Entry`](#phys-inventory-ledger-entry) | Entry No. ile eşleşir |
| `To Phys. Inventory Entry No.` | [`Phys. Inventory Ledger Entry`](#phys-inventory-ledger-entry) | Entry No. ile eşleşir |
| `From Value Entry No.` | [`Value Entry`](#value-entry) | Entry No. ile eşleşir |
| `To Value Entry No.` | [`Value Entry`](#value-entry) | Entry No. ile eşleşir |
| `From Capacity Entry No.` | [`Capacity Ledger Entry`](10-uretim.md#capacity-ledger-entry) | Entry No. ile eşleşir |
| `To Capacity Entry No.` | [`Capacity Ledger Entry`](10-uretim.md#capacity-ledger-entry) | Entry No. ile eşleşir |

## Item Variant

Stok varyantları (renk, beden vb.)

> Tablo numarası 5401. SQL adı: Business Central'da `[ŞİRKET ADI$Item Variant$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$Item Variant]`.

**Birincil anahtar:** `Item No.`, `Code`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Code` | Code | 10 | Kod | 1 |
| `Item No.` | Code | 20 | Stok numarası | 2 |
| `Description` | Text | 100 | Açıklama | 3 |
| `Description 2` | Text | 50 | Açıklamanın devamı | 4 |
| `Item Id` | Guid |  | Stok kaydının SystemId değeri | 5 |
| `Blocked` | Boolean |  | Bloke | 54 |
| `Picture` | MediaSet |  | Resim | 92 |
| `Sales Blocked` | Boolean |  | Satışa kapalı | 8003 |
| `Purchasing Blocked` | Boolean |  | Satınalmaya kapalı | 8004 |
| `Service Blocked` | Boolean |  | Servise kapalı | 8010 |
| `Production Blocked` | Enum |  | Üretime kapalı (0 boş, 1 Çıktı) | 8020 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `Item No.` | [`Item`](#item) | No. ile eşleşir |
| `Item Id` | [`Item`](#item) | SystemId ile eşleşir |

## Item Unit of Measure

Stokun ölçü birimleri ve çevrim katsayıları

> Tablo numarası 5404. SQL adı: Business Central'da `[ŞİRKET ADI$Item Unit of Measure$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$Item Unit of Measure]`.

**Birincil anahtar:** `Item No.`, `Code`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Item No.` | Code | 20 | Stok numarası | 1 |
| `Code` | Code | 10 | Kod | 2 |
| `Qty. per Unit of Measure` | Decimal |  | Ölçü birimindeki temel miktar | 3 |
| `Qty. Rounding Precision` | Decimal |  | Miktar yuvarlama hassasiyeti | 4 |
| `Coupled to Dataverse` | Boolean |  | Dataverse ile eşlendi; FlowField, SQL'de yok, kaynağı CRM Integration Record | 721 |
| `Length` | Decimal |  | Uzunluk | 7300 |
| `Width` | Decimal |  | Genişlik | 7301 |
| `Height` | Decimal |  | Yükseklik | 7302 |
| `Cubage` | Decimal |  | Hacim | 7303 |
| `Weight` | Decimal |  | Ağırlık | 7304 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `Item No.` | [`Item`](#item) | No. ile eşleşir |
| `Code` | [`Unit of Measure`](#unit-of-measure) | Code ile eşleşir |

## Item Category

Stok kategorileri

> Tablo numarası 5722. SQL adı: Business Central'da `[ŞİRKET ADI$Item Category$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$Item Category]`.

> Resmî eklentilerin eklediği alanlar listenin sonundadır; yalnızca eklenti kuruluysa bulunur. SQL'de sütun adının sonuna eklenti numarası gelir: Sustainability `$b3780cd9-f8f8-4a83-a4d5-0c2ad87b28af`.

**Birincil anahtar:** `Code`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Code` | Code | 20 | Kod | 1 |
| `Parent Category` | Code | 20 | Üst kategori | 2 |
| `Description` | Text | 100 | Açıklama | 3 |
| `Indentation` | Integer |  | Girinti düzeyi | 9 |
| `Presentation Order` | Integer |  | Gösterim sırası | 10 |
| `Has Children` | Boolean |  | Alt kaydı var | 11 |
| `Last Modified Date Time` | DateTime |  | Son değişiklik tarihi ve saati | 12 |
| `Default Sust. Account` | Code | 20 | Varsayılan sürdürülebilirlik hesabı; Sustainability eklentisi | 6210 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `Parent Category` | [`Item Category`](#item-category) | Code ile eşleşir |
| `Default Sust. Account` | [`Sustainability Account`](27-surdurulebilirlik.md#sustainability-account) | No. ile eşleşir |

## Item Translation

Stok açıklamalarının çevirileri

> Tablo numarası 30. SQL adı: Business Central'da `[ŞİRKET ADI$Item Translation$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$Item Translation]`.

**Birincil anahtar:** `Item No.`, `Variant Code`, `Language Code`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Item No.` | Code | 20 | Stok numarası | 1 |
| `Language Code` | Code | 10 | Dil kodu | 2 |
| `Description` | Text | 100 | Açıklama | 3 |
| `Description 2` | Text | 50 | Açıklamanın devamı | 4 |
| `Variant Code` | Code | 10 | Varyant kodu | 5400 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `Item No.` | [`Item`](#item) | No. ile eşleşir |
| `Language Code` | [`Language`](20-genel.md#language) | Code ile eşleşir |
| `Variant Code` | [`Item Variant`](#item-variant) | Code ile eşleşir; Item No. = Item No. |

## Item Reference

Stok referansları: barkod, müşteri ve satıcı ürün numaraları

> Tablo numarası 5777. SQL adı: Business Central'da `[ŞİRKET ADI$Item Reference$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$Item Reference]`.

> Barkodlar `Reference Type` = 3 olan satırlardadır. Bu tablo eski `Item Cross Reference` tablosunun yerini alır.

> Resmî eklentilerin eklediği alanlar listenin sonundadır; yalnızca eklenti kuruluysa bulunur. SQL'de sütun adının sonuna eklenti numarası gelir: Subscription Billing `$3099ffc7-4cf7-4df6-9b96-7e4bc2bb587c`.

**Birincil anahtar:** `Item No.`, `Variant Code`, `Unit of Measure`, `Reference Type`, `Reference Type No.`, `Reference No.`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Item No.` | Code | 20 | Stok numarası | 1 |
| `Variant Code` | Code | 10 | Varyant kodu | 2 |
| `Unit of Measure` | Code | 10 | Ölçü birimi | 3 |
| `Reference Type` | Enum |  | Referans türü (0 boş, 1 Müşteri, 2 Satıcı, 3 Barkod) | 4 |
| `Reference Type No.` | Code | 20 | Müşteri veya satıcı numarası | 5 |
| `Reference No.` | Code | 50 | Referans numarası (barkod burada durur) | 6 |
| `Description` | Text | 100 | Açıklama | 7 |
| `Description 2` | Text | 50 | Açıklamanın devamı | 9 |
| `Starting Date` | Date |  | Başlangıç tarihi | 10 |
| `Ending Date` | Date |  | Bitiş tarihi | 11 |
| `Supplier Ref. Entry No.` | Integer |  | Tedarikçi referansının kayıt numarası; Subscription Billing eklentisi | 8000 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `Item No.` | [`Item`](#item) | No. ile eşleşir |
| `Variant Code` | [`Item Variant`](#item-variant) | Code ile eşleşir; Item No. = Item No. |
| `Unit of Measure` | [`Item Unit of Measure`](#item-unit-of-measure) | Code ile eşleşir; Item No. = Item No. |
| `Reference Type No.` | [`Customer`](02-musteri.md#customer) | No. ile eşleşir; Reference Type = Customer iken |
| `Reference Type No.` | [`Vendor`](03-satici.md#vendor) | No. ile eşleşir; Reference Type = Vendor iken |
| `Supplier Ref. Entry No.` | [`Usage Data Supplier Reference`](25-abonelik.md#usage-data-supplier-reference) | Entry No. ile eşleşir |

## Item Vendor

Stokun satıcıları ve tedarik süreleri

> Tablo numarası 99. SQL adı: Business Central'da `[ŞİRKET ADI$Item Vendor$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$Item Vendor]`.

> Resmî eklentilerin eklediği alanlar listenin sonundadır; yalnızca eklenti kuruluysa bulunur. SQL'de sütun adının sonuna eklenti numarası gelir: Subscription Billing `$3099ffc7-4cf7-4df6-9b96-7e4bc2bb587c`.

**Birincil anahtar:** `Vendor No.`, `Item No.`, `Variant Code`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Item No.` | Code | 20 | Stok numarası | 1 |
| `Vendor No.` | Code | 20 | Satıcı numarası | 2 |
| `Lead Time Calculation` | DateFormula |  | Tedarik süresi formülü | 6 |
| `Vendor Item No.` | Text | 50 | Satıcının ürün numarası | 7 |
| `Variant Code` | Code | 10 | Varyant kodu | 5700 |
| `Supplier Ref. Entry No.` | Integer |  | Tedarikçi referansının kayıt numarası; Subscription Billing eklentisi | 8000 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `Item No.` | [`Item`](#item) | No. ile eşleşir |
| `Vendor No.` | [`Vendor`](03-satici.md#vendor) | No. ile eşleşir |
| `Variant Code` | [`Item Variant`](#item-variant) | Code ile eşleşir; Item No. = Item No. |
| `Supplier Ref. Entry No.` | [`Usage Data Supplier Reference`](25-abonelik.md#usage-data-supplier-reference) | Entry No. ile eşleşir |

## Item Substitution

İkame (muadil) ürünler

> Tablo numarası 5715. SQL adı: Business Central'da `[ŞİRKET ADI$Item Substitution$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$Item Substitution]`.

**Birincil anahtar:** `Type`, `No.`, `Variant Code`, `Substitute Type`, `Substitute No.`, `Substitute Variant Code`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `No.` | Code | 20 | Numara | 1 |
| `Variant Code` | Code | 10 | Varyant kodu | 2 |
| `Substitute No.` | Code | 20 | İkame numarası | 3 |
| `Substitute Variant Code` | Code | 10 | İkamenin varyant kodu | 4 |
| `Description` | Text | 100 | Açıklama | 5 |
| `Inventory` | Decimal |  | Eldeki stok | 6 |
| `Interchangeable` | Boolean |  | Karşılıklı değiştirilebilir | 7 |
| `Condition` | Boolean |  | Koşul var; FlowField, SQL'de yok, kaynağı Substitution Condition | 8 |
| `Location Filter` | Code | 10 | Lokasyon süzgeci; FlowFilter, SQL'de yok | 9 |
| `Type` | Enum |  | Tür (0 Stok, 1 Katalog ürünü) | 100 |
| `Substitute Type` | Enum |  | İkame türü (0 Stok, 1 Katalog ürünü) | 101 |
| `Sub. Item No.` | Code | 20 | İkame stok numarası; FlowField, SQL'de yok, kaynağı Nonstock Item | 102 |
| `Relations Level` | Integer |  | İlişki düzeyi | 103 |
| `Quantity Avail. on Shpt. Date` | Decimal |  | Sevk tarihindeki kullanılabilir miktar | 104 |
| `Shipment Date` | Date |  | Sevk tarihi | 105 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `No.` | [`Item`](#item) | No. ile eşleşir; Type = Item iken |
| `No.` | [`Nonstock Item`](#nonstock-item) | Entry No. ile eşleşir; Type = Nonstock Item iken |
| `Variant Code` | [`Item Variant`](#item-variant) | Code ile eşleşir; Item No. = No. |
| `Substitute No.` | [`Item`](#item) | No. ile eşleşir; Substitute Type = Item iken |
| `Substitute No.` | [`Nonstock Item`](#nonstock-item) | Entry No. ile eşleşir; Substitute Type = Nonstock Item iken |
| `Substitute Variant Code` | [`Item Variant`](#item-variant) | Code ile eşleşir; Item No. = Substitute No.; Substitute Type = Item iken |

## Item Charge

Ek maliyet türleri (navlun, sigorta, gümrük)

> Tablo numarası 5800. SQL adı: Business Central'da `[ŞİRKET ADI$Item Charge$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$Item Charge]`.

> Resmî eklentilerin eklediği alanlar listenin sonundadır; yalnızca eklenti kuruluysa bulunur. SQL'de sütun adının sonuna eklenti numarası gelir: E-Document Core `$e1d97edc-c239-46b4-8d84-6368bdf67c8b`; Sustainability `$b3780cd9-f8f8-4a83-a4d5-0c2ad87b28af`; Service Declaration `$e2ae191d-8829-44c3-a373-3749a2742d4d`.

**Birincil anahtar:** `No.`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `No.` | Code | 20 | Ek maliyet numarası | 1 |
| `Description` | Text | 100 | Açıklama | 2 |
| `Gen. Prod. Posting Group` | Code | 20 | Genel ürün muhasebe grubu | 3 |
| `Tax Group Code` | Code | 20 | Satış vergisi grubu kodu | 4 |
| `VAT Prod. Posting Group` | Code | 20 | KDV ürün muhasebe grubu | 5 |
| `Search Description` | Code | 100 | Arama açıklaması | 6 |
| `Global Dimension 1 Code` | Code | 20 | 1. genel boyut değeri kodu | 7 |
| `Global Dimension 2 Code` | Code | 20 | 2. genel boyut değeri kodu | 8 |
| `E-Invoice Mapping` | Enum |  | E-faturada gösterim biçimi (0 boş, 1 Otomatik, 2 Belge düzeyinde indirim/ek ücret, 3 Satır düzeyinde indirim/ek ücret, 4 Birim kodlu fatura satırı); E-Document Core eklentisi | 6530 |
| `E-Invoice Reason Text` | Text | 100 | E-fatura neden metni; E-Document Core eklentisi | 6531 |
| `E-Invoice Reason Code` | Code | 10 | E-fatura neden kodu; E-Document Core eklentisi | 6532 |
| `E-Invoice Unit Code` | Code | 10 | E-fatura birim kodu; E-Document Core eklentisi | 6533 |
| `Default Sust. Account` | Code | 20 | Varsayılan sürdürülebilirlik hesabı; Sustainability eklentisi | 6210 |
| `Default CO2 Emission` | Decimal |  | Varsayılan CO2 emisyonu; Sustainability eklentisi | 6211 |
| `Default CH4 Emission` | Decimal |  | Varsayılan CH4 emisyonu; Sustainability eklentisi | 6212 |
| `Default N2O Emission` | Decimal |  | Varsayılan N2O emisyonu; Sustainability eklentisi | 6213 |
| `Service Transaction Type Code` | Code | 20 | Hizmet işlem türü kodu; Service Declaration eklentisi | 5010 |
| `Exclude From Service Decl.` | Boolean |  | Hizmet beyanı dışında tut; Service Declaration eklentisi | 5011 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `Gen. Prod. Posting Group` | [`Gen. Product Posting Group`](01-finans.md#gen-product-posting-group) | Code ile eşleşir |
| `Tax Group Code` | [`Tax Group`](17-kdv-vergi.md#tax-group) | Code ile eşleşir |
| `VAT Prod. Posting Group` | [`VAT Product Posting Group`](17-kdv-vergi.md#vat-product-posting-group) | Code ile eşleşir |
| `Global Dimension 1 Code` | [`Dimension Value`](01-finans.md#dimension-value) | Code ile eşleşir; Global Dimension No. = 1 |
| `Global Dimension 2 Code` | [`Dimension Value`](01-finans.md#dimension-value) | Code ile eşleşir; Global Dimension No. = 2 |
| `Default Sust. Account` | [`Sustainability Account`](27-surdurulebilirlik.md#sustainability-account) | No. ile eşleşir |
| `Service Transaction Type Code` | [`Service Transaction Type`](29-diger-eklentiler.md#service-transaction-type) | Code ile eşleşir |

## Item Templ.

Yeni stok açarken kullanılan şablonlar

> Tablo numarası 1382. SQL adı: Business Central'da `[ŞİRKET ADI$Item Templ_$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$Item Templ_]`.

> Resmî eklentilerin eklediği alanlar listenin sonundadır; yalnızca eklenti kuruluysa bulunur. SQL'de sütun adının sonuna eklenti numarası gelir: Subscription Billing `$3099ffc7-4cf7-4df6-9b96-7e4bc2bb587c`; Intrastat Core `$70912191-3c4c-49fc-a1de-bc6ea1ac9da6`.

**Birincil anahtar:** `Code`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Code` | Code | 20 | Kod | 1 |
| `Description` | Text | 100 | Açıklama | 2 |
| `Base Unit of Measure` | Code | 10 | Temel ölçü birimi | 8 |
| `Price Unit Conversion` | Integer |  | Fiyat birimi çevrimi | 9 |
| `Type` | Enum |  | Tür (0 Stok, 1 Servis, 2 Stok dışı) | 10 |
| `Inventory Posting Group` | Code | 20 | Stok muhasebe grubu | 11 |
| `Shelf No.` | Code | 10 | Raf numarası | 12 |
| `Item Disc. Group` | Code | 20 | Stok iskonto grubu | 14 |
| `Allow Invoice Disc.` | Boolean |  | Fatura iskontosuna izin ver | 15 |
| `Statistics Group` | Integer |  | İstatistik grubu | 16 |
| `Commission Group` | Integer |  | Komisyon grubu | 17 |
| `Unit Price` | Decimal |  | Birim satış fiyatı | 18 |
| `Price/Profit Calculation` | Enum |  | Fiyat/kâr hesaplama ilişkisi (0 Kâr = fiyat - maliyet, 1 Fiyat = maliyet + kâr, 2 İlişki yok) | 19 |
| `Profit %` | Decimal |  | Kâr oranı (%) | 20 |
| `Costing Method` | Enum |  | Maliyet yöntemi (0 FIFO, 1 LIFO, 2 Özel tanımlı, 3 Ortalama, 4 Standart) | 21 |
| `Unit Cost` | Decimal |  | Birim maliyet | 22 |
| `Standard Cost` | Decimal |  | Standart maliyet | 24 |
| `Indirect Cost %` | Decimal |  | Dolaylı maliyet (%) | 28 |
| `Vendor No.` | Code | 20 | Satıcı numarası | 31 |
| `Vendor Item No.` | Text | 50 | Satıcının ürün numarası | 32 |
| `Lead Time Calculation` | DateFormula |  | Tedarik süresi formülü | 33 |
| `Reorder Point` | Decimal |  | Yeniden sipariş noktası | 34 |
| `Maximum Inventory` | Decimal |  | En çok stok | 35 |
| `Reorder Quantity` | Decimal |  | Yeniden sipariş miktarı | 36 |
| `Alternative Item No.` | Code | 20 | Alternatif stok numarası | 37 |
| `Unit List Price` | Decimal |  | Birim liste fiyatı | 38 |
| `Duty Due %` | Decimal |  | Gümrük vergisi (%) | 39 |
| `Duty Code` | Code | 10 | Gümrük vergisi kodu | 40 |
| `Gross Weight` | Decimal |  | Brüt ağırlık | 41 |
| `Net Weight` | Decimal |  | Net ağırlık | 42 |
| `Units per Parcel` | Decimal |  | Koli başına birim | 43 |
| `Unit Volume` | Decimal |  | Birim hacim | 44 |
| `Durability` | Code | 10 | Dayanıklılık | 45 |
| `Freight Type` | Code | 10 | Navlun türü | 46 |
| `Tariff No.` | Code | 20 | Gümrük tarife numarası | 47 |
| `Duty Unit Conversion` | Decimal |  | Gümrük birimi çevrimi | 48 |
| `Country/Region Purchased Code` | Code | 10 | Satın alınan ülke/bölge kodu | 49 |
| `Budget Quantity` | Decimal |  | Bütçe miktarı | 50 |
| `Budgeted Amount` | Decimal |  | Bütçelenen tutar | 51 |
| `Budget Profit` | Decimal |  | Bütçe kârı | 52 |
| `Blocked` | Boolean |  | Bloke | 54 |
| `Block Reason` | Text | 250 | Bloke nedeni | 56 |
| `Price Includes VAT` | Boolean |  | Fiyat KDV dahil | 87 |
| `VAT Bus. Posting Gr. (Price)` | Code | 20 | Fiyatta kullanılacak KDV iş muhasebe grubu | 90 |
| `Gen. Prod. Posting Group` | Code | 20 | Genel ürün muhasebe grubu | 91 |
| `Country/Region of Origin Code` | Code | 10 | Menşe ülke/bölge kodu | 95 |
| `Automatic Ext. Texts` | Boolean |  | Ek metinler kendiliğinden eklensin mi | 96 |
| `No. Series` | Code | 20 | Numara serisi | 97 |
| `Tax Group Code` | Code | 20 | Satış vergisi grubu kodu | 98 |
| `VAT Prod. Posting Group` | Code | 20 | KDV ürün muhasebe grubu | 99 |
| `Reserve` | Enum |  | Rezervasyon ayarı (0 Hiçbir zaman, 1 İsteğe bağlı, 2 Her zaman) | 100 |
| `Global Dimension 1 Code` | Code | 20 | 1. genel boyut değeri kodu | 105 |
| `Global Dimension 2 Code` | Code | 20 | 2. genel boyut değeri kodu | 106 |
| `Stockout Warning` | Option |  | Stok yetersizliği uyarısı (0 Varsayılan, 1 Hayır, 2 Evet) | 120 |
| `Prevent Negative Inventory` | Option |  | Eksi stoku engelle (0 Varsayılan, 1 Hayır, 2 Evet) | 121 |
| `Variant Mandatory if Exists` | Option |  | Varyant varsa zorunlu (0 Varsayılan, 1 Hayır, 2 Evet) | 122 |
| `Assembly Policy` | Enum |  | Montaj politikası (0 Stoka montaj, 1 Siparişe montaj) | 910 |
| `GTIN` | Code | 14 | Küresel ürün numarası (GTIN, barkod) | 1217 |
| `Default Deferral Template Code` | Code | 10 | Varsayılan erteleme şablonu kodu | 1700 |
| `Lot Size` | Decimal |  | Parti büyüklüğü | 5401 |
| `Serial Nos.` | Code | 20 | Seri numarası numara serisi | 5402 |
| `Scrap %` | Decimal |  | Fire (%) | 5407 |
| `Rolled-up Mat. Non-Invt. Cost` | Decimal |  | Alt düzeylerle stok dışı malzeme maliyeti | 5408 |
| `Inventory Value Zero` | Boolean |  | Stok değeri sıfır | 5409 |
| `Discrete Order Quantity` | Integer |  | Ayrık sipariş miktarı | 5410 |
| `Minimum Order Quantity` | Decimal |  | En az sipariş miktarı | 5411 |
| `Maximum Order Quantity` | Decimal |  | En çok sipariş miktarı | 5412 |
| `Safety Stock Quantity` | Decimal |  | Güvenlik stoku miktarı | 5413 |
| `Order Multiple` | Decimal |  | Sipariş katı | 5414 |
| `Safety Lead Time` | DateFormula |  | Güvenlik süresi | 5415 |
| `Flushing Method` | Enum |  | Otomatik sarf yöntemi (0 Elle, 1 İleri, 2 Geri, 3 Toplama ve ileri, 4 Toplama ve geri, 6 Toplama ve elle) | 5417 |
| `Replenishment System` | Enum |  | Tedarik sistemi (0 Alış, 1 Üretim emri, 2 Transfer, 3 Montaj, 4 boş) | 5419 |
| `Rounding Precision` | Decimal |  | Yuvarlama hassasiyeti | 5422 |
| `Time Bucket` | DateFormula |  | Zaman dilimi | 5428 |
| `Reordering Policy` | Enum |  | Yeniden sipariş politikası (0 boş, 1 Sabit sipariş miktarı, 2 En çok miktar, 3 Sipariş, 4 İhtiyaç kadar) | 5440 |
| `Include Inventory` | Boolean |  | Planlamada eldeki stoku hesaba kat | 5441 |
| `Manufacturing Policy` | Enum |  | Üretim politikası (0 Stoka üretim, 1 Siparişe üretim) | 5442 |
| `Rescheduling Period` | DateFormula |  | Yeniden zamanlama dönemi | 5443 |
| `Lot Accumulation Period` | DateFormula |  | Lot biriktirme dönemi | 5444 |
| `Dampener Period` | DateFormula |  | Küçük değişiklik eşiği (süre) | 5445 |
| `Dampener Quantity` | Decimal |  | Küçük değişiklik eşiği (miktar) | 5446 |
| `Overflow Level` | Decimal |  | Taşma düzeyi | 5447 |
| `Manufacturer Code` | Code | 10 | Üretici firma kodu | 5701 |
| `Item Category Code` | Code | 20 | Stok kategorisi kodu | 5702 |
| `Purchasing Code` | Code | 10 | Satınalma kodu | 5711 |
| `Expiration Calculation` | DateFormula |  | Son kullanma tarihi formülü | 6502 |
| `Item Tracking Code` | Code | 10 | Stok izleme kodu | 6500 |
| `Lot Nos.` | Code | 20 | Lot numara serisi | 6501 |
| `Special Equipment Code` | Code | 10 | Özel ekipman kodu | 7301 |
| `Put-away Template Code` | Code | 10 | Yerleştirme şablonu kodu | 7302 |
| `Warehouse Class Code` | Code | 10 | Depo sınıfı kodu | 7300 |
| `Phys Invt Counting Period Code` | Code | 10 | Dönemsel sayım kodu | 7380 |
| `Use Cross-Docking` | Boolean |  | Çapraz sevkiyat kullan | 7384 |
| `Sales Blocked` | Boolean |  | Satışa kapalı | 8003 |
| `Purchasing Blocked` | Boolean |  | Satınalmaya kapalı | 8004 |
| `Service Blocked` | Boolean |  | Servise kapalı | 8010 |
| `Over-Receipt Code` | Code | 20 | Fazla teslim alma kodu | 8510 |
| `Overhead Rate` | Decimal |  | Genel gider oranı | 99000757 |
| `Order Tracking Policy` | Enum |  | Sipariş izleme politikası (0 Yok, 1 Yalnızca izleme, 2 İzleme ve eylem mesajı) | 99000773 |
| `Critical` | Boolean |  | Kritik bileşen | 99000875 |
| `Common Item No.` | Code | 20 | Ortak stok numarası | 99008500 |
| `Production Blocked` | Enum |  | Üretime kapalı (0 boş, 1 Çıktı) | 8011 |
| `Routing No.` | Code | 20 | Rota numarası | 99000750 |
| `Production BOM No.` | Code | 20 | Üretim ürün ağacı numarası | 99000751 |
| `Single-Lvl Mat. Non-Invt. Cost` | Decimal |  | Tek düzey stok dışı malzeme maliyeti | 99000779 |
| `Allow Whse. Overpick` | Boolean |  | Depoda fazla toplamaya izin ver | 99000780 |
| `Service Item Group` | Code | 10 | Servis ürünü grubu | 5900 |
| `Subscription Option` | Enum |  | Stokun abonelikte kullanımı; Subscription Billing eklentisi | 8052 |
| `Exclude from Intrastat Report` | Boolean |  | Intrastat bildirimi dışında tut; Intrastat Core eklentisi | 4810 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `Base Unit of Measure` | [`Unit of Measure`](#unit-of-measure) | Code ile eşleşir |
| `Inventory Posting Group` | [`Inventory Posting Group`](#inventory-posting-group) | Code ile eşleşir |
| `Item Disc. Group` | [`Item Discount Group`](07-fiyat.md#item-discount-group) | Code ile eşleşir |
| `Vendor No.` | [`Vendor`](03-satici.md#vendor) | No. ile eşleşir |
| `Alternative Item No.` | [`Item`](#item) | No. ile eşleşir |
| `Tariff No.` | [`Tariff Number`](#tariff-number) | No. ile eşleşir |
| `Country/Region Purchased Code` | [`Country/Region`](20-genel.md#countryregion) | Code ile eşleşir |
| `VAT Bus. Posting Gr. (Price)` | [`VAT Business Posting Group`](17-kdv-vergi.md#vat-business-posting-group) | Code ile eşleşir |
| `Gen. Prod. Posting Group` | [`Gen. Product Posting Group`](01-finans.md#gen-product-posting-group) | Code ile eşleşir |
| `Country/Region of Origin Code` | [`Country/Region`](20-genel.md#countryregion) | Code ile eşleşir |
| `No. Series` | [`No. Series`](20-genel.md#no-series) | Code ile eşleşir |
| `Tax Group Code` | [`Tax Group`](17-kdv-vergi.md#tax-group) | Code ile eşleşir |
| `VAT Prod. Posting Group` | [`VAT Product Posting Group`](17-kdv-vergi.md#vat-product-posting-group) | Code ile eşleşir |
| `Global Dimension 1 Code` | [`Dimension Value`](01-finans.md#dimension-value) | Code ile eşleşir; Global Dimension No. = 1 |
| `Global Dimension 2 Code` | [`Dimension Value`](01-finans.md#dimension-value) | Code ile eşleşir; Global Dimension No. = 2 |
| `Default Deferral Template Code` | [`Deferral Template`](01-finans.md#deferral-template) | Deferral Code ile eşleşir |
| `Serial Nos.` | [`No. Series`](20-genel.md#no-series) | Code ile eşleşir |
| `Manufacturer Code` | [`Manufacturer`](#manufacturer) | Code ile eşleşir |
| `Item Category Code` | [`Item Category`](#item-category) | Code ile eşleşir |
| `Purchasing Code` | [`Purchasing`](#purchasing) | Code ile eşleşir |
| `Item Tracking Code` | [`Item Tracking Code`](#item-tracking-code) | Code ile eşleşir |
| `Lot Nos.` | [`No. Series`](20-genel.md#no-series) | Code ile eşleşir |
| `Special Equipment Code` | [`Special Equipment`](09-depo.md#special-equipment) | Code ile eşleşir |
| `Put-away Template Code` | [`Put-away Template Header`](09-depo.md#put-away-template-header) | Code ile eşleşir |
| `Warehouse Class Code` | [`Warehouse Class`](09-depo.md#warehouse-class) | Code ile eşleşir |
| `Phys Invt Counting Period Code` | [`Phys. Invt. Counting Period`](#phys-invt-counting-period) | Code ile eşleşir |
| `Over-Receipt Code` | [`Over-Receipt Code`](06-satinalma.md#over-receipt-code) | Code ile eşleşir |
| `Routing No.` | [`Routing Header`](10-uretim.md#routing-header) | No. ile eşleşir |
| `Production BOM No.` | [`Production BOM Header`](10-uretim.md#production-bom-header) | No. ile eşleşir |
| `Service Item Group` | [`Service Item Group`](15-servis.md#service-item-group) | Code ile eşleşir |

## Item Attribute

Stok özellikleri

> Tablo numarası 7500. SQL adı: Business Central'da `[ŞİRKET ADI$Item Attribute$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$Item Attribute]`.

> Resmî eklentilerin eklediği alanlar listenin sonundadır; yalnızca eklenti kuruluysa bulunur. SQL'de sütun adının sonuna eklenti numarası gelir: Shopify Connector `$ec255f57-31d0-4ca2-b751-f2fa7c745abb`.

**Birincil anahtar:** `ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `ID` | Integer |  | Kimlik numarası | 1 |
| `Name` | Text | 250 | Ad | 2 |
| `Blocked` | Boolean |  | Bloke | 6 |
| `Type` | Option |  | Tür (0 Seçenek, 1 Metin, 2 Tam sayı, 3 Ondalık sayı, 4 Tarih) | 7 |
| `Unit of Measure` | Text | 30 | Ölçü birimi | 8 |
| `Shpfy Incl. in Product Sync` | Enum |  | Shopify ürün eşitlemesine girer; Shopify Connector eklentisi | 30100 |

## Item Attribute Value

Stok özelliklerinin değerleri

> Tablo numarası 7501. SQL adı: Business Central'da `[ŞİRKET ADI$Item Attribute Value$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$Item Attribute Value]`.

**Birincil anahtar:** `Attribute ID`, `ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Attribute ID` | Integer |  | Özellik numarası | 1 |
| `ID` | Integer |  | Kimlik numarası | 2 |
| `Value` | Text | 250 | Değer | 3 |
| `Numeric Value` | Decimal |  | Sayısal değer | 4 |
| `Date Value` | Date |  | Tarih değeri | 5 |
| `Blocked` | Boolean |  | Bloke | 6 |
| `Attribute Name` | Text | 250 | Özellik adı; FlowField, SQL'de yok, kaynağı Item Attribute | 10 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `Attribute ID` | [`Item Attribute`](#item-attribute) | ID ile eşleşir |

## Item Attribute Value Mapping

Stok veya kategoriye bağlanan özellik değerleri

> Tablo numarası 7505. SQL adı: Business Central'da `[ŞİRKET ADI$Item Attribute Value Mapping$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$Item Attribute Value Mapping]`.

**Birincil anahtar:** `Table ID`, `No.`, `Item Attribute ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Table ID` | Integer |  | Tablo numarası | 1 |
| `No.` | Code | 20 | Numara | 2 |
| `Item Attribute ID` | Integer |  | Stok özelliği numarası | 3 |
| `Item Attribute Value ID` | Integer |  | Stok özelliği değeri numarası | 4 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `Item Attribute ID` | [`Item Attribute`](#item-attribute) | ID ile eşleşir |
| `Item Attribute Value ID` | [`Item Attribute Value`](#item-attribute-value) | ID ile eşleşir |

## Nonstock Item

Katalog ürünleri (stok kartı henüz açılmamış)

> Tablo numarası 5718. SQL adı: Business Central'da `[ŞİRKET ADI$Nonstock Item$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$Nonstock Item]`.

**Birincil anahtar:** `Entry No.`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Entry No.` | Code | 20 | Kayıt numarası | 1 |
| `Manufacturer Code` | Code | 10 | Üretici firma kodu | 2 |
| `Vendor No.` | Code | 20 | Satıcı numarası | 3 |
| `Vendor Item No.` | Code | 50 | Satıcının ürün numarası | 4 |
| `Description` | Text | 100 | Açıklama | 5 |
| `Unit of Measure` | Code | 10 | Ölçü birimi | 6 |
| `Published Cost` | Decimal |  | Liste maliyeti | 7 |
| `Negotiated Cost` | Decimal |  | Anlaşılan maliyet | 8 |
| `Unit Price` | Decimal |  | Birim satış fiyatı | 9 |
| `Gross Weight` | Decimal |  | Brüt ağırlık | 10 |
| `Net Weight` | Decimal |  | Net ağırlık | 11 |
| `Last Date Modified` | Date |  | Son değişiklik tarihi | 14 |
| `Bar Code` | Code | 20 | Barkod | 15 |
| `Item No.` | Code | 20 | Stok numarası | 16 |
| `Item No. Series` | Code | 20 | Stok numara serisi | 17 |
| `Comment` | Boolean |  | Yorum var mı; FlowField, SQL'de yok, kaynağı Comment Line | 53 |
| `No. Series` | Code | 20 | Numara serisi | 97 |
| `Item Templ. Code` | Code | 20 | Stok şablonu kodu | 98 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `Manufacturer Code` | [`Manufacturer`](#manufacturer) | Code ile eşleşir |
| `Vendor No.` | [`Vendor`](03-satici.md#vendor) | No. ile eşleşir |
| `Unit of Measure` | [`Unit of Measure`](#unit-of-measure) | Code ile eşleşir |
| `Item No.` | [`Item`](#item) | No. ile eşleşir |
| `Item No. Series` | [`No. Series`](20-genel.md#no-series) | Code ile eşleşir |
| `No. Series` | [`No. Series`](20-genel.md#no-series) | Code ile eşleşir |
| `Item Templ. Code` | [`Item Templ.`](#item-templ) | Code ile eşleşir |

## Manufacturer

Üretici firmalar

> Tablo numarası 5720. SQL adı: Business Central'da `[ŞİRKET ADI$Manufacturer$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$Manufacturer]`.

**Birincil anahtar:** `Code`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Code` | Code | 10 | Kod | 10 |
| `Name` | Text | 50 | Ad | 20 |

## Purchasing

Satınalma kodları (doğrudan sevkiyat, özel sipariş)

> Tablo numarası 5721. SQL adı: Business Central'da `[ŞİRKET ADI$Purchasing$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$Purchasing]`.

**Birincil anahtar:** `Code`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Code` | Code | 10 | Kod | 1 |
| `Description` | Text | 100 | Açıklama | 2 |
| `Drop Shipment` | Boolean |  | Doğrudan sevkiyat (satıcıdan müşteriye) | 3 |
| `Special Order` | Boolean |  | Özel sipariş | 4 |

## Location

Lokasyonlar (depolar)

> Tablo numarası 14. SQL adı: Business Central'da `[ŞİRKET ADI$Location$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$Location]`.

> Resmî eklentilerin eklediği alanlar listenin sonundadır; yalnızca eklenti kuruluysa bulunur. SQL'de sütun adının sonuna eklenti numarası gelir: E-Document Core `$e1d97edc-c239-46b4-8d84-6368bdf67c8b`; Field Service Integration `$1ba1031e-eae9-4f20-b9d2-d19b6d1e3f29`; Excise Taxes `$a7bd3b4e-5469-4185-88b5-06745dd4c153`.

**Birincil anahtar:** `Code`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Code` | Code | 10 | Kod | 1 |
| `Name` | Text | 100 | Ad | 2 |
| `Default Bin Code` | Code | 20 | Varsayılan raf (bin) kodu | 130 |
| `Name 2` | Text | 50 | Adın devamı | 5700 |
| `Address` | Text | 100 | Adres | 5701 |
| `Address 2` | Text | 50 | Adresin devamı | 5702 |
| `City` | Text | 30 | İl/ilçe | 5703 |
| `Phone No.` | Text | 30 | Telefon | 5704 |
| `Phone No. 2` | Text | 30 | İkinci telefon | 5705 |
| `Telex No.` | Text | 30 | Teleks | 5706 |
| `Fax No.` | Text | 30 | Faks | 5707 |
| `Contact` | Text | 100 | İlgili kişi | 5713 |
| `Post Code` | Code | 20 | Posta kodu | 5714 |
| `County` | Text | 30 | Bölge/eyalet | 5715 |
| `E-Mail` | Text | 80 | E-posta | 5718 |
| `Home Page` | Text | 255 | Web sitesi | 5719 |
| `Country/Region Code` | Code | 10 | Ülke/bölge kodu | 5720 |
| `Use As In-Transit` | Boolean |  | Yoldaki stok için kullanılıyor | 5724 |
| `Require Put-away` | Boolean |  | Yerleştirme belgesi zorunlu | 5726 |
| `Require Pick` | Boolean |  | Toplama belgesi zorunlu | 5727 |
| `Cross-Dock Due Date Calc.` | DateFormula |  | Çapraz sevkiyat vade hesabı | 5728 |
| `Use Cross-Docking` | Boolean |  | Çapraz sevkiyat kullan | 5729 |
| `Require Receive` | Boolean |  | Depo mal girişi belgesi zorunlu | 5730 |
| `Require Shipment` | Boolean |  | Depo sevkiyat belgesi zorunlu | 5731 |
| `Bin Mandatory` | Boolean |  | Raf (bin) zorunlu | 5732 |
| `Directed Put-away and Pick` | Boolean |  | Yönlendirmeli yerleştirme ve toplama | 5733 |
| `Default Bin Selection` | Enum |  | Varsayılan raf seçimi (0 boş, 1 Sabit raf, 2 Son kullanılan raf) | 5734 |
| `Outbound Whse. Handling Time` | DateFormula |  | Depo çıkış hazırlık süresi | 5790 |
| `Inbound Whse. Handling Time` | DateFormula |  | Depo giriş hazırlık süresi | 5791 |
| `Put-away Template Code` | Code | 10 | Yerleştirme şablonu kodu | 7305 |
| `Use Put-away Worksheet` | Boolean |  | Yerleştirme çalışma sayfası kullan | 7306 |
| `Pick According to FEFO` | Boolean |  | Son kullanma tarihine göre topla (FEFO) | 7307 |
| `Allow Breakbulk` | Boolean |  | Koli bozmaya izin ver | 7308 |
| `Bin Capacity Policy` | Option |  | Raf kapasitesi kuralı (0 Kapasiteyi denetleme, 1 Fazlasına izin ver, 2 Fazlasını engelle) | 7309 |
| `Pick Bin Policy` | Enum |  | Toplama rafı kuralı (100 Varsayılan raf, 200 Raf sıralaması) | 7310 |
| `Check Whse. Class` | Boolean |  | Depo sınıfını denetle | 7311 |
| `Put-away Bin Policy` | Enum |  | Yerleştirme rafı kuralı (100 Varsayılan raf, 200 Yerleştirme şablonu) | 7312 |
| `Open Shop Floor Bin Code` | Code | 20 | Üretim alanı açık raf kodu | 7313 |
| `Adjustment Bin Code` | Code | 20 | Düzeltme rafı kodu | 7317 |
| `Always Create Put-away Line` | Boolean |  | Her zaman yerleştirme satırı oluştur | 7319 |
| `Always Create Pick Line` | Boolean |  | Her zaman toplama satırı oluştur | 7320 |
| `Special Equipment` | Option |  | Özel ekipman kuralı (0 boş, 1 Rafa göre, 2 Stok kartına göre) | 7321 |
| `Receipt Bin Code` | Code | 20 | Mal kabul rafı kodu | 7323 |
| `Shipment Bin Code` | Code | 20 | Sevkiyat rafı kodu | 7325 |
| `Cross-Dock Bin Code` | Code | 20 | Çapraz sevkiyat rafı kodu | 7326 |
| `To-Assembly Bin Code` | Code | 20 | Montaja giden raf kodu | 7330 |
| `From-Assembly Bin Code` | Code | 20 | Montajdan çıkan raf kodu | 7331 |
| `Asm.-to-Order Shpt. Bin Code` | Code | 20 | Siparişe montaj sevkiyat rafı kodu | 7332 |
| `To-Job Bin Code` | Code | 20 | Projeye giden raf kodu | 7333 |
| `Asm. Consump. Whse. Handling` | Enum |  | Montaj sarfında depo işlemi (0 Depo işlemi yok, 10 Depo toplama, isteğe bağlı, 20 Stok taşıma, 30 Depo toplama, zorunlu) | 7334 |
| `Job Consump. Whse. Handling` | Enum |  | Proje sarfında depo işlemi (0 Depo işlemi yok, 10 Depo toplama, isteğe bağlı, 20 Stok toplama, 30 Depo toplama, zorunlu) | 7335 |
| `Base Calendar Code` | Code | 10 | Temel takvim kodu | 7600 |
| `Use ADCS` | Boolean |  | El terminali (ADCS) kullan | 7700 |
| `To-Production Bin Code` | Code | 20 | Üretime giden raf kodu | 7314 |
| `From-Production Bin Code` | Code | 20 | Üretimden çıkan raf kodu | 7315 |
| `Prod. Consump. Whse. Handling` | Enum |  | Üretim sarfında depo işlemi (0 Depo işlemi yok, 10 Depo toplama, isteğe bağlı, 20 Stok toplama/taşıma, 30 Depo toplama, zorunlu) | 7316 |
| `Prod. Output Whse. Handling` | Enum |  | Üretim çıktısında depo işlemi (0 Depo işlemi yok, 20 Stok yerleştirme, 40 Depo yerleştirme) | 7318 |
| `Missing SKU Planning Policy` | Enum |  | Stok tutma birimi yoksa planlama kuralı (0 En az bilgi, 1 Stok kartı, 3 Planlama) | 7350 |
| `SKU Creation Policy` | Enum |  | Stok tutma birimi oluşturma kuralı (0 İzinli, 1 Bloke) | 7351 |
| `Transfer Doc. Sending Profile` | Code | 20 | Transfer belgesi gönderme profili; E-Document Core eklentisi | 6100 |
| `Coupled to FS` | Boolean |  | Field Service kaydıyla eşlendi; FlowField, SQL'de yok, kaynağı CRM Integration Record; Field Service Integration eklentisi | 12000 |
| `Excise Bonded Location` | Enum |  | Özel tüketim vergisi askıya alınan lokasyon; Excise Taxes eklentisi | 7412 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `Default Bin Code` | [`Bin`](09-depo.md#bin) | Code ile eşleşir; Location Code = Code |
| `City` | [`Post Code`](20-genel.md#post-code) | City ile eşleşir; Country/Region Code = '' iken |
| `Post Code` | [`Post Code`](20-genel.md#post-code) | anahtarla eşleşir; Country/Region Code = '' iken |
| `Country/Region Code` | [`Country/Region`](20-genel.md#countryregion) | Code ile eşleşir |
| `Put-away Template Code` | [`Put-away Template Header`](09-depo.md#put-away-template-header) | Code ile eşleşir |
| `Open Shop Floor Bin Code` | [`Bin`](09-depo.md#bin) | Code ile eşleşir; Location Code = Code |
| `Adjustment Bin Code` | [`Bin`](09-depo.md#bin) | Code ile eşleşir; Location Code = Code |
| `Receipt Bin Code` | [`Bin`](09-depo.md#bin) | Code ile eşleşir; Location Code = Code |
| `Shipment Bin Code` | [`Bin`](09-depo.md#bin) | Code ile eşleşir; Location Code = Code |
| `Cross-Dock Bin Code` | [`Bin`](09-depo.md#bin) | Code ile eşleşir; Location Code = Code |
| `To-Assembly Bin Code` | [`Bin`](09-depo.md#bin) | Code ile eşleşir; Location Code = Code |
| `From-Assembly Bin Code` | [`Bin`](09-depo.md#bin) | Code ile eşleşir; Location Code = Code |
| `Asm.-to-Order Shpt. Bin Code` | [`Bin`](09-depo.md#bin) | Code ile eşleşir; Location Code = Code |
| `To-Job Bin Code` | [`Bin`](09-depo.md#bin) | Code ile eşleşir; Location Code = Code |
| `Base Calendar Code` | [`Base Calendar`](20-genel.md#base-calendar) | Code ile eşleşir |
| `To-Production Bin Code` | [`Bin`](09-depo.md#bin) | Code ile eşleşir; Location Code = Code |
| `From-Production Bin Code` | [`Bin`](09-depo.md#bin) | Code ile eşleşir; Location Code = Code |
| `Transfer Doc. Sending Profile` | [`Document Sending Profile`](20-genel.md#document-sending-profile) | Code ile eşleşir |

## Stockkeeping Unit

Stok tutma birimi: stokun lokasyon ve varyant bazındaki ayarları

> Tablo numarası 5700. SQL adı: Business Central'da `[ŞİRKET ADI$Stockkeeping Unit$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$Stockkeeping Unit]`.

**Birincil anahtar:** `Location Code`, `Item No.`, `Variant Code`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Item No.` | Code | 20 | Stok numarası | 1 |
| `Variant Code` | Code | 10 | Varyant kodu | 2 |
| `Location Code` | Code | 10 | Lokasyon (depo) kodu | 3 |
| `Description` | Text | 100 | Açıklama; FlowField, SQL'de yok, kaynağı Item | 4 |
| `Description 2` | Text | 50 | Açıklamanın devamı; FlowField, SQL'de yok, kaynağı Item | 5 |
| `Assembly BOM` | Boolean |  | Montaj ürün ağacı var; FlowField, SQL'de yok, kaynağı BOM Component | 6 |
| `Shelf No.` | Code | 10 | Raf numarası | 12 |
| `Unit Cost` | Decimal |  | Birim maliyet | 22 |
| `Standard Cost` | Decimal |  | Standart maliyet | 24 |
| `Last Direct Cost` | Decimal |  | Son doğrudan maliyet | 25 |
| `Vendor No.` | Code | 20 | Satıcı numarası | 31 |
| `Vendor Item No.` | Text | 50 | Satıcının ürün numarası | 32 |
| `Lead Time Calculation` | DateFormula |  | Tedarik süresi formülü | 33 |
| `Reorder Point` | Decimal |  | Yeniden sipariş noktası | 34 |
| `Maximum Inventory` | Decimal |  | En çok stok | 35 |
| `Reorder Quantity` | Decimal |  | Yeniden sipariş miktarı | 36 |
| `Comment` | Boolean |  | Yorum var mı; FlowField, SQL'de yok, kaynağı Stockkeeping Unit Comment Line | 53 |
| `Last Date Modified` | Date |  | Son değişiklik tarihi | 62 |
| `Date Filter` | Date |  | Tarih süzgeci; FlowFilter, SQL'de yok | 64 |
| `Global Dimension 1 Filter` | Code | 20 | 1. genel boyut süzgeci; FlowFilter, SQL'de yok | 65 |
| `Global Dimension 2 Filter` | Code | 20 | 2. genel boyut süzgeci; FlowFilter, SQL'de yok | 66 |
| `Inventory` | Decimal |  | Eldeki stok; FlowField, SQL'de yok, kaynağı Item Ledger Entry | 68 |
| `Qty. on Purch. Order` | Decimal |  | Satınalma siparişlerindeki miktar; FlowField, SQL'de yok, kaynağı Purchase Line | 84 |
| `Qty. on Sales Order` | Decimal |  | Satış siparişlerindeki miktar; FlowField, SQL'de yok, kaynağı Sales Line | 85 |
| `Drop Shipment Filter` | Boolean |  | Doğrudan sevkiyat (satıcıdan müşteriye) süzgeci; FlowFilter, SQL'de yok | 89 |
| `Assembly Policy` | Enum |  | Montaj politikası (0 Stoka montaj, 1 Siparişe montaj) | 910 |
| `Qty. on Assembly Order` | Decimal |  | Montaj emirlerindeki miktar; FlowField, SQL'de yok, kaynağı Assembly Header | 977 |
| `Qty. on Asm. Component` | Decimal |  | Montaj bileşenlerindeki miktar; FlowField, SQL'de yok, kaynağı Assembly Line | 978 |
| `Qty. on Job Order` | Decimal |  | Projelerdeki miktar; FlowField, SQL'de yok, kaynağı Job Planning Line | 1001 |
| `Transfer-Level Code` | Integer |  | Transfer düzeyi kodu | 5400 |
| `Lot Size` | Decimal |  | Parti büyüklüğü | 5401 |
| `Discrete Order Quantity` | Integer |  | Ayrık sipariş miktarı | 5410 |
| `Minimum Order Quantity` | Decimal |  | En az sipariş miktarı | 5411 |
| `Maximum Order Quantity` | Decimal |  | En çok sipariş miktarı | 5412 |
| `Safety Stock Quantity` | Decimal |  | Güvenlik stoku miktarı | 5413 |
| `Order Multiple` | Decimal |  | Sipariş katı | 5414 |
| `Safety Lead Time` | DateFormula |  | Güvenlik süresi | 5415 |
| `Components at Location` | Code | 10 | Bileşenlerin bulunduğu lokasyon | 5416 |
| `Flushing Method` | Enum |  | Otomatik sarf yöntemi (0 Elle, 1 İleri, 2 Geri, 3 Toplama ve ileri, 4 Toplama ve geri, 6 Toplama ve elle) | 5417 |
| `Replenishment System` | Enum |  | Tedarik sistemi (0 Alış, 1 Üretim emri, 2 Transfer, 3 Montaj, 4 boş) | 5419 |
| `Bin Filter` | Code | 20 | Raf (bin) süzgeci; FlowFilter, SQL'de yok | 5423 |
| `Time Bucket` | DateFormula |  | Zaman dilimi | 5428 |
| `Reordering Policy` | Enum |  | Yeniden sipariş politikası (0 boş, 1 Sabit sipariş miktarı, 2 En çok miktar, 3 Sipariş, 4 İhtiyaç kadar) | 5440 |
| `Include Inventory` | Boolean |  | Planlamada eldeki stoku hesaba kat | 5441 |
| `Manufacturing Policy` | Enum |  | Üretim politikası (0 Stoka üretim, 1 Siparişe üretim) | 5442 |
| `Rescheduling Period` | DateFormula |  | Yeniden zamanlama dönemi | 5443 |
| `Lot Accumulation Period` | DateFormula |  | Lot biriktirme dönemi | 5444 |
| `Dampener Period` | DateFormula |  | Küçük değişiklik eşiği (süre) | 5445 |
| `Dampener Quantity` | Decimal |  | Küçük değişiklik eşiği (miktar) | 5446 |
| `Overflow Level` | Decimal |  | Taşma düzeyi | 5447 |
| `Plan Minimal Supply` | Boolean |  | En az tedariği planla | 5448 |
| `Transfer-from Code` | Code | 10 | Çıkış lokasyonu kodu | 5700 |
| `Qty. in Transit` | Decimal |  | Yoldaki miktar; FlowField, SQL'de yok, kaynağı Transfer Line | 5701 |
| `Trans. Ord. Receipt (Qty.)` | Decimal |  | Transfer siparişi giriş miktarı; FlowField, SQL'de yok, kaynağı Transfer Line | 5702 |
| `Trans. Ord. Shipment (Qty.)` | Decimal |  | Transfer siparişi çıkış miktarı; FlowField, SQL'de yok, kaynağı Transfer Line | 5703 |
| `Special Equipment Code` | Code | 10 | Özel ekipman kodu | 7301 |
| `Put-away Template Code` | Code | 10 | Yerleştirme şablonu kodu | 7302 |
| `Put-away Unit of Measure Code` | Code | 10 | Yerleştirme ölçü birimi kodu | 7307 |
| `Phys Invt Counting Period Code` | Code | 10 | Dönemsel sayım kodu | 7380 |
| `Last Counting Period Update` | Date |  | Son sayım dönemi güncellemesi | 7381 |
| `Last Phys. Invt. Date` | Date |  | Son sayım tarihi; FlowField, SQL'de yok, kaynağı Phys. Inventory Ledger Entry | 7383 |
| `Use Cross-Docking` | Boolean |  | Çapraz sevkiyat kullan | 7384 |
| `Next Counting Start Date` | Date |  | Sonraki sayım başlangıcı | 7385 |
| `Next Counting End Date` | Date |  | Sonraki sayım bitişi | 7386 |
| `Qty. on Blanket Sales Order` | Decimal |  | Çerçeve satış siparişindeki miktar; FlowField, SQL'de yok, kaynağı Sales Line | 9110 |
| `Qty. on Blanket Purch. Order` | Decimal |  | Çerçeve satınalma siparişindeki miktar; FlowField, SQL'de yok, kaynağı Purchase Line | 9210 |
| `Purch. Req. Receipt (Qty.)` | Decimal |  | Satınalma talebi giriş miktarı; FlowField, SQL'de yok, kaynağı Requisition Line | 99000770 |
| `Purch. Req. Release (Qty.)` | Decimal |  | Satınalma talebi serbest bırakma miktarı; FlowField, SQL'de yok, kaynağı Requisition Line | 99000771 |
| `Rolled-up Material Cost` | Decimal |  | Alt düzeylerle malzeme maliyeti | 5404 |
| `Rolled-up Capacity Cost` | Decimal |  | Alt düzeylerle kapasite maliyeti | 5405 |
| `Scrap %` | Decimal |  | Fire (%) | 5407 |
| `Rolled-up Mat. Non-Invt. Cost` | Decimal |  | Alt düzeylerle stok dışı malzeme maliyeti | 5408 |
| `Single-Level Material Cost` | Decimal |  | Tek düzey malzeme maliyeti | 99000752 |
| `Single-Level Capacity Cost` | Decimal |  | Tek düzey kapasite maliyeti | 99000753 |
| `Single-Level Subcontrd. Cost` | Decimal |  | Tek düzey fason maliyeti | 99000754 |
| `Single-Level Cap. Ovhd Cost` | Decimal |  | Tek düzey kapasite genel gideri | 99000755 |
| `Single-Level Mfg. Ovhd Cost` | Decimal |  | Tek düzey üretim genel gideri | 99000756 |
| `Rolled-up Subcontracted Cost` | Decimal |  | Alt düzeylerle fason maliyeti | 99000758 |
| `Rolled-up Mfg. Ovhd Cost` | Decimal |  | Alt düzeylerle üretim genel gideri | 99000759 |
| `Rolled-up Cap. Overhead Cost` | Decimal |  | Alt düzeylerle kapasite genel gideri | 99000760 |
| `Single-Lvl Mat. Non-Invt. Cost` | Decimal |  | Tek düzey stok dışı malzeme maliyeti | 99000779 |
| `Scheduled Receipt (Qty.)` | Decimal |  | Üretimden beklenen giriş miktarı; FlowField, SQL'de yok, kaynağı Prod. Order Line | 5420 |
| `Routing No.` | Code | 20 | Rota numarası | 99000750 |
| `Production BOM No.` | Code | 20 | Üretim ürün ağacı numarası | 99000751 |
| `Planned Order Receipt (Qty.)` | Decimal |  | Planlanan sipariş girişi; FlowField, SQL'de yok, kaynağı Prod. Order Line | 99000765 |
| `FP Order Receipt (Qty.)` | Decimal |  | Kesin planlanan emirlerden giriş miktarı; FlowField, SQL'de yok, kaynağı Prod. Order Line | 99000766 |
| `Rel. Order Receipt (Qty.)` | Decimal |  | Serbest bırakılmış emirlerden giriş miktarı; FlowField, SQL'de yok, kaynağı Prod. Order Line | 99000767 |
| `Planned Order Release (Qty.)` | Decimal |  | Planlanan emirlerin serbest bırakma miktarı; FlowField, SQL'de yok, kaynağı Prod. Order Line | 99000769 |
| `Qty. on Prod. Order` | Decimal |  | Üretim emirlerindeki miktar; FlowField, SQL'de yok, kaynağı Prod. Order Line | 99000777 |
| `Qty. on Component Lines` | Decimal |  | Üretim bileşen satırlarındaki miktar; FlowField, SQL'de yok, kaynağı Prod. Order Component | 99000778 |
| `Qty. on Service Order` | Decimal |  | Servis siparişlerindeki miktar; FlowField, SQL'de yok, kaynağı Service Line | 5901 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `Item No.` | [`Item`](#item) | No. ile eşleşir |
| `Variant Code` | [`Item Variant`](#item-variant) | Code ile eşleşir; Item No. = Item No. |
| `Location Code` | [`Location`](#location) | Code ile eşleşir |
| `Vendor No.` | [`Vendor`](03-satici.md#vendor) | No. ile eşleşir |
| `Components at Location` | [`Location`](#location) | Code ile eşleşir |
| `Transfer-from Code` | [`Location`](#location) | Code ile eşleşir |
| `Special Equipment Code` | [`Special Equipment`](09-depo.md#special-equipment) | Code ile eşleşir |
| `Put-away Template Code` | [`Put-away Template Header`](09-depo.md#put-away-template-header) | Code ile eşleşir |
| `Put-away Unit of Measure Code` | [`Item Unit of Measure`](#item-unit-of-measure) | Code ile eşleşir; Item No. = Item No. |
| `Phys Invt Counting Period Code` | [`Phys. Invt. Counting Period`](#phys-invt-counting-period) | Code ile eşleşir |
| `Routing No.` | [`Routing Header`](10-uretim.md#routing-header) | No. ile eşleşir |
| `Production BOM No.` | [`Production BOM Header`](10-uretim.md#production-bom-header) | No. ile eşleşir |

## Responsibility Center

Sorumluluk merkezleri

> Tablo numarası 5714. SQL adı: Business Central'da `[ŞİRKET ADI$Responsibility Center$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$Responsibility Center]`.

> Resmî eklentilerin eklediği alanlar listenin sonundadır; yalnızca eklenti kuruluysa bulunur. SQL'de sütun adının sonuna eklenti numarası gelir: Sustainability `$b3780cd9-f8f8-4a83-a4d5-0c2ad87b28af`.

**Birincil anahtar:** `Code`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Code` | Code | 10 | Kod | 1 |
| `Name` | Text | 100 | Ad | 2 |
| `Address` | Text | 100 | Adres | 3 |
| `Address 2` | Text | 50 | Adresin devamı | 4 |
| `City` | Text | 30 | İl/ilçe | 5 |
| `Post Code` | Code | 20 | Posta kodu | 6 |
| `Country/Region Code` | Code | 10 | Ülke/bölge kodu | 7 |
| `Phone No.` | Text | 30 | Telefon | 8 |
| `Fax No.` | Text | 30 | Faks | 9 |
| `Name 2` | Text | 50 | Adın devamı | 10 |
| `Contact` | Text | 100 | İlgili kişi | 11 |
| `Global Dimension 1 Code` | Code | 20 | 1. genel boyut değeri kodu | 12 |
| `Global Dimension 2 Code` | Code | 20 | 2. genel boyut değeri kodu | 13 |
| `Location Code` | Code | 10 | Lokasyon (depo) kodu | 14 |
| `County` | Text | 30 | Bölge/eyalet | 15 |
| `E-Mail` | Text | 80 | E-posta | 102 |
| `Home Page` | Text | 255 | Web sitesi | 103 |
| `Date Filter` | Date |  | Tarih süzgeci; FlowFilter, SQL'de yok | 5900 |
| `Contract Gain/Loss Amount` | Decimal |  | Sözleşme kâr/zarar tutarı; FlowField, SQL'de yok, kaynağı Contract Gain/Loss Entry | 5901 |
| `Water Capacity Unit` | Code | 10 | Su kapasitesi birimi; Sustainability eklentisi | 6212 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `City` | [`Post Code`](20-genel.md#post-code) | City ile eşleşir; Country/Region Code = '' iken |
| `Post Code` | [`Post Code`](20-genel.md#post-code) | anahtarla eşleşir; Country/Region Code = '' iken |
| `Country/Region Code` | [`Country/Region`](20-genel.md#countryregion) | Code ile eşleşir |
| `Global Dimension 1 Code` | [`Dimension Value`](01-finans.md#dimension-value) | Code ile eşleşir; Global Dimension No. = 1 |
| `Global Dimension 2 Code` | [`Dimension Value`](01-finans.md#dimension-value) | Code ile eşleşir; Global Dimension No. = 2 |
| `Location Code` | [`Location`](#location) | Code ile eşleşir |
| `Water Capacity Unit` | [`Unit of Measure`](#unit-of-measure) | Code ile eşleşir |

## Inventory Posting Group

Stok muhasebe grupları

> Tablo numarası 94. SQL adı: Business Central'da `[ŞİRKET ADI$Inventory Posting Group$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$Inventory Posting Group]`.

**Birincil anahtar:** `Code`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Code` | Code | 20 | Kod | 1 |
| `Description` | Text | 100 | Açıklama | 2 |

## Inventory Posting Setup

Stok muhasebe kurulumu: lokasyon ve gruba göre stok hesapları

> Tablo numarası 5813. SQL adı: Business Central'da `[ŞİRKET ADI$Inventory Posting Setup$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$Inventory Posting Setup]`.

**Birincil anahtar:** `Location Code`, `Invt. Posting Group Code`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Location Code` | Code | 10 | Lokasyon (depo) kodu | 1 |
| `Invt. Posting Group Code` | Code | 20 | Stok muhasebe grubu kodu | 2 |
| `Inventory Account` | Code | 20 | Stok hesabı | 6 |
| `Description` | Text | 100 | Açıklama | 20 |
| `View All Accounts on Lookup` | Boolean |  | Aramada bütün hesapları göster | 21 |
| `Inventory Account (Interim)` | Code | 20 | Stok ara hesabı (beklenen maliyet) | 5800 |
| `WIP Account` | Code | 20 | Yarı mamul hesabı | 99000750 |
| `Material Variance Account` | Code | 20 | Malzeme sapması hesabı | 99000753 |
| `Capacity Variance Account` | Code | 20 | Kapasite sapması hesabı | 99000754 |
| `Mfg. Overhead Variance Account` | Code | 20 | Üretim genel gideri sapması hesabı | 99000755 |
| `Cap. Overhead Variance Account` | Code | 20 | Kapasite genel gideri sapması hesabı | 99000756 |
| `Subcontracted Variance Account` | Code | 20 | Fason sapması hesabı | 99000757 |
| `Mat. Non-Inv. Variance Acc.` | Code | 20 | Stok dışı malzeme sapması hesabı | 99000758 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `Location Code` | [`Location`](#location) | Code ile eşleşir |
| `Invt. Posting Group Code` | [`Inventory Posting Group`](#inventory-posting-group) | Code ile eşleşir |
| `Inventory Account` | [`G/L Account`](01-finans.md#gl-account) | No. ile eşleşir |
| `Inventory Account (Interim)` | [`G/L Account`](01-finans.md#gl-account) | No. ile eşleşir |
| `WIP Account` | [`G/L Account`](01-finans.md#gl-account) | No. ile eşleşir |
| `Material Variance Account` | [`G/L Account`](01-finans.md#gl-account) | No. ile eşleşir |
| `Capacity Variance Account` | [`G/L Account`](01-finans.md#gl-account) | No. ile eşleşir |
| `Mfg. Overhead Variance Account` | [`G/L Account`](01-finans.md#gl-account) | No. ile eşleşir |
| `Cap. Overhead Variance Account` | [`G/L Account`](01-finans.md#gl-account) | No. ile eşleşir |
| `Subcontracted Variance Account` | [`G/L Account`](01-finans.md#gl-account) | No. ile eşleşir |
| `Mat. Non-Inv. Variance Acc.` | [`G/L Account`](01-finans.md#gl-account) | No. ile eşleşir |

## Inventory Setup

Stok kurulumu (tek satır)

> Tablo numarası 313. SQL adı: Business Central'da `[ŞİRKET ADI$Inventory Setup$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$Inventory Setup]`.

**Birincil anahtar:** `Primary Key`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Primary Key` | Code | 10 | Birincil anahtar (tabloda tek satır vardır, değeri boştur) | 1 |
| `Automatic Cost Posting` | Boolean |  | Maliyeti kendiliğinden muhasebeleştir | 2 |
| `Location Mandatory` | Boolean |  | Lokasyon zorunlu | 3 |
| `Item Nos.` | Code | 20 | Stok numara serisi | 4 |
| `Automatic Cost Adjustment` | Enum |  | Otomatik maliyet düzeltme (0 Hiçbir zaman, 1 Gün, 2 Hafta, 3 Ay, 4 Çeyrek, 5 Yıl, 6 Her zaman) | 30 |
| `Cost Adjustment Logging` | Enum |  | Maliyet düzeltme günlüğü (0 Kapalı, 1 Yalnızca hatalar, 2 Hepsi) | 31 |
| `Earliest Allowed Val. Date` | Date |  | İzin verilen en erken değerleme tarihi | 32 |
| `Current Demand Forecast` | Code | 10 | Geçerli talep tahmini | 35 |
| `Use Forecast on Variants` | Boolean |  | Tahmini varyant bazında kullan | 36 |
| `Use Forecast on Locations` | Boolean |  | Tahmini lokasyon bazında kullan | 37 |
| `Combined MPS/MRP Calculation` | Boolean |  | Ana plan ve malzeme planını birlikte hesapla | 38 |
| `Prevent Negative Inventory` | Boolean |  | Eksi stoku engelle | 40 |
| `Default Dampener %` | Decimal |  | Varsayılan küçük değişiklik eşiği (%) | 41 |
| `Default Safety Lead Time` | DateFormula |  | Varsayılan güvenlik süresi | 42 |
| `Blank Overflow Level` | Option |  | Boş taşma düzeyinin anlamı (0 Varsayılan hesaba izin ver, 1 Yalnızca stok değerleri) | 43 |
| `Default Dampener Period` | DateFormula |  | Varsayılan küçük değişiklik süresi | 44 |
| `Variant Mandatory if Exists` | Boolean |  | Varyant varsa zorunlu | 45 |
| `Skip Prompt to Create Item` | Boolean |  | Stok kartı oluşturma sorusunu atla | 50 |
| `Copy Item Descr. to Entries` | Boolean |  | Stok açıklamasını hareketlere kopyala | 51 |
| `Allow Inventory Adjustment` | Boolean |  | Stok düzeltmesine izin | 60 |
| `Invt. Cost Jnl. Template Name` | Code | 10 | Stok maliyeti kaydının günlük şablonu | 180 |
| `Invt. Cost Jnl. Batch Name` | Code | 10 | Stok maliyeti kaydının günlük grubu | 181 |
| `Transfer Order Nos.` | Code | 20 | Transfer siparişi numara serisi | 5700 |
| `Posted Transfer Shpt. Nos.` | Code | 20 | Kaydedilmiş transfer sevkiyatı numara serisi | 5701 |
| `Posted Transfer Rcpt. Nos.` | Code | 20 | Kaydedilmiş transfer girişi numara serisi | 5702 |
| `Copy Comments Order to Shpt.` | Boolean |  | Yorumları siparişten sevkiyata kopyala | 5703 |
| `Copy Comments Order to Rcpt.` | Boolean |  | Yorumları siparişten mal girişine kopyala | 5704 |
| `Nonstock Item Nos.` | Code | 20 | Katalog ürünü numara serisi | 5718 |
| `Outbound Whse. Handling Time` | DateFormula |  | Depo çıkış hazırlık süresi | 5790 |
| `Inbound Whse. Handling Time` | DateFormula |  | Depo giriş hazırlık süresi | 5791 |
| `Expected Cost Posting to G/L` | Boolean |  | Beklenen maliyeti muhasebeleştir | 5800 |
| `Default Costing Method` | Enum |  | Varsayılan maliyet yöntemi (0 FIFO, 1 LIFO, 2 Özel tanımlı, 3 Ortalama, 4 Standart) | 5801 |
| `Average Cost Calc. Type` | Enum |  | Ortalama maliyet hesaplama türü (0 boş, 1 Stok, 2 Stok, lokasyon ve varyant) | 5804 |
| `Average Cost Period` | Enum |  | Ortalama maliyet dönemi (0 boş, 1 Gün, 2 Hafta, 3 Ay, 4 Çeyrek, 5 Yıl, 6 Muhasebe dönemi) | 5805 |
| `Allow Invt. Doc. Reservation` | Boolean |  | Stok belgelerinde rezervasyona izin ver | 5849 |
| `Invt. Receipt Nos.` | Code | 20 | Stok giriş belgesi numara serisi | 5850 |
| `Posted Invt. Receipt Nos.` | Code | 20 | Kaydedilmiş stok girişi numara serisi | 5851 |
| `Invt. Shipment Nos.` | Code | 20 | Stok çıkış belgesi numara serisi | 5852 |
| `Posted Invt. Shipment Nos.` | Code | 20 | Kaydedilmiş stok çıkışı numara serisi | 5853 |
| `Copy Comments to Invt. Doc.` | Boolean |  | Yorumları stok belgesine kopyala | 5854 |
| `Direct Transfer Posting` | Option |  | Doğrudan transfer kaydı (0 Giriş ve sevkiyat, 1 Doğrudan transfer); kaldırılacak | 5855 |
| `Posted Direct Trans. Nos.` | Code | 20 | Kaydedilmiş doğrudan transfer numara serisi | 5856 |
| `Direct Transfer Posting Type` | Enum |  | Doğrudan transferin kaydedilme biçimi (0 boş, 10 Sevkiyat ve giriş, 20 Doğrudan transfer) | 5857 |
| `Package Nos.` | Code | 20 | Paket numarası numara serisi | 5860 |
| `Phys. Invt. Order Nos.` | Code | 20 | Sayım emri numara serisi | 5875 |
| `Posted Phys. Invt. Order Nos.` | Code | 20 | Kaydedilmiş sayım emri numara serisi | 5876 |
| `Package Caption` | Text | 30 | Paket alanının başlığı | 6500 |
| `Item Group Dimension Code` | Code | 20 | Stok grubu boyutu kodu | 7101 |
| `Inventory Put-away Nos.` | Code | 20 | Stok yerleştirme numara serisi | 7300 |
| `Inventory Pick Nos.` | Code | 20 | Stok toplama numara serisi | 7301 |
| `Posted Invt. Put-away Nos.` | Code | 20 | Kaydedilmiş yerleştirme numara serisi | 7302 |
| `Posted Invt. Pick Nos.` | Code | 20 | Kaydedilmiş toplama numara serisi | 7303 |
| `Inventory Movement Nos.` | Code | 20 | Stok taşıma numara serisi | 7304 |
| `Registered Invt. Movement Nos.` | Code | 20 | Kaydedilmiş stok taşıma numara serisi | 7305 |
| `Internal Movement Nos.` | Code | 20 | Depo içi taşıma numara serisi | 7306 |
| `Disable Cost Adjmt. Signals` | Boolean |  | Maliyet düzeltme uyarılarını kapat | 5840 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `Item Nos.` | [`No. Series`](20-genel.md#no-series) | Code ile eşleşir |
| `Current Demand Forecast` | [`Production Forecast Name`](11-planlama.md#production-forecast-name) | Name ile eşleşir |
| `Invt. Cost Jnl. Template Name` | [`Gen. Journal Template`](01-finans.md#gen-journal-template) | Name ile eşleşir |
| `Invt. Cost Jnl. Batch Name` | [`Gen. Journal Batch`](01-finans.md#gen-journal-batch) | Name ile eşleşir; Journal Template Name = Invt. Cost Jnl. Template Name; Invt. Cost Jnl. Template Name ≠ '' iken |
| `Transfer Order Nos.` | [`No. Series`](20-genel.md#no-series) | Code ile eşleşir |
| `Posted Transfer Shpt. Nos.` | [`No. Series`](20-genel.md#no-series) | Code ile eşleşir |
| `Posted Transfer Rcpt. Nos.` | [`No. Series`](20-genel.md#no-series) | Code ile eşleşir |
| `Nonstock Item Nos.` | [`No. Series`](20-genel.md#no-series) | Code ile eşleşir |
| `Invt. Receipt Nos.` | [`No. Series`](20-genel.md#no-series) | Code ile eşleşir |
| `Posted Invt. Receipt Nos.` | [`No. Series`](20-genel.md#no-series) | Code ile eşleşir |
| `Invt. Shipment Nos.` | [`No. Series`](20-genel.md#no-series) | Code ile eşleşir |
| `Posted Invt. Shipment Nos.` | [`No. Series`](20-genel.md#no-series) | Code ile eşleşir |
| `Posted Direct Trans. Nos.` | [`No. Series`](20-genel.md#no-series) | Code ile eşleşir |
| `Package Nos.` | [`No. Series`](20-genel.md#no-series) | Code ile eşleşir |
| `Phys. Invt. Order Nos.` | [`No. Series`](20-genel.md#no-series) | Code ile eşleşir |
| `Posted Phys. Invt. Order Nos.` | [`No. Series`](20-genel.md#no-series) | Code ile eşleşir |
| `Item Group Dimension Code` | [`Dimension`](01-finans.md#dimension) | Code ile eşleşir |
| `Inventory Put-away Nos.` | [`No. Series`](20-genel.md#no-series) | Code ile eşleşir |
| `Inventory Pick Nos.` | [`No. Series`](20-genel.md#no-series) | Code ile eşleşir |
| `Posted Invt. Put-away Nos.` | [`No. Series`](20-genel.md#no-series) | Code ile eşleşir |
| `Posted Invt. Pick Nos.` | [`No. Series`](20-genel.md#no-series) | Code ile eşleşir |
| `Inventory Movement Nos.` | [`No. Series`](20-genel.md#no-series) | Code ile eşleşir |
| `Registered Invt. Movement Nos.` | [`No. Series`](20-genel.md#no-series) | Code ile eşleşir |
| `Internal Movement Nos.` | [`No. Series`](20-genel.md#no-series) | Code ile eşleşir |

## Inventory Period

Stok dönemleri

> Tablo numarası 5814. SQL adı: Business Central'da `[ŞİRKET ADI$Inventory Period$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$Inventory Period]`.

**Birincil anahtar:** `Ending Date`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Ending Date` | Date |  | Bitiş tarihi | 1 |
| `Name` | Text | 50 | Ad | 2 |
| `Closed` | Boolean |  | Kapandı | 3 |

## Inventory Comment Line

Stok belgelerinin yorumları

> Tablo numarası 5748. SQL adı: Business Central'da `[ŞİRKET ADI$Inventory Comment Line$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$Inventory Comment Line]`.

**Birincil anahtar:** `Document Type`, `No.`, `Line No.`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Document Type` | Enum |  | Belge türü (0 boş, 1 Transfer siparişi, 2 Kaydedilmiş transfer sevkiyatı, 3 Kaydedilmiş transfer girişi, 4 Stok girişi, 5 Stok çıkışı, 6 Kaydedilmiş stok girişi, 7 Kaydedilmiş stok çıkışı, 8 Kaydedilmiş doğrudan transfer) | 1 |
| `No.` | Code | 20 | Numara | 2 |
| `Line No.` | Integer |  | Satır numarası | 3 |
| `Date` | Date |  | Tarih | 4 |
| `Code` | Code | 10 | Kod | 5 |
| `Comment` | Text | 80 | Yorum | 6 |

## Transfer Header

Açık transfer siparişi başlıkları

> Tablo numarası 5740. SQL adı: Business Central'da `[ŞİRKET ADI$Transfer Header$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$Transfer Header]`.

> Resmî eklentilerin eklediği alanlar listenin sonundadır; yalnızca eklenti kuruluysa bulunur. SQL'de sütun adının sonuna eklenti numarası gelir: Quality Management `$bc7b3891-f61b-4883-bbb3-384cdef88bec`; Sustainability `$b3780cd9-f8f8-4a83-a4d5-0c2ad87b28af`; Subcontracting `$1f32a50d-0057-4b95-b5df-cc04d7e89470`.

**Birincil anahtar:** `No.`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `No.` | Code | 20 | Transfer siparişi numarası | 1 |
| `Transfer-from Code` | Code | 10 | Çıkış lokasyonu kodu | 2 |
| `Transfer-from Name` | Text | 100 | Çıkış lokasyonu: ad | 3 |
| `Transfer-from Name 2` | Text | 50 | Çıkış lokasyonu: adın devamı | 4 |
| `Transfer-from Address` | Text | 100 | Çıkış lokasyonu: adres | 5 |
| `Transfer-from Address 2` | Text | 50 | Çıkış lokasyonu: adresin devamı | 6 |
| `Transfer-from Post Code` | Code | 20 | Çıkış lokasyonu: posta kodu | 7 |
| `Transfer-from City` | Text | 30 | Çıkış lokasyonu: il/ilçe | 8 |
| `Transfer-from County` | Text | 30 | Çıkış lokasyonu: bölge/eyalet | 9 |
| `Trsf.-from Country/Region Code` | Code | 10 | Çıkış ülke/bölge kodu | 10 |
| `Transfer-to Code` | Code | 10 | Varış lokasyonu kodu | 11 |
| `Transfer-to Name` | Text | 100 | Varış lokasyonu: ad | 12 |
| `Transfer-to Name 2` | Text | 50 | Varış lokasyonu: adın devamı | 13 |
| `Transfer-to Address` | Text | 100 | Varış lokasyonu: adres | 14 |
| `Transfer-to Address 2` | Text | 50 | Varış lokasyonu: adresin devamı | 15 |
| `Transfer-to Post Code` | Code | 20 | Varış lokasyonu: posta kodu | 16 |
| `Transfer-to City` | Text | 30 | Varış lokasyonu: il/ilçe | 17 |
| `Transfer-to County` | Text | 30 | Varış lokasyonu: bölge/eyalet | 18 |
| `Trsf.-to Country/Region Code` | Code | 10 | Varış ülke/bölge kodu | 19 |
| `Posting Date` | Date |  | Kayıt (muhasebeleştirme) tarihi | 20 |
| `Shipment Date` | Date |  | Sevk tarihi | 21 |
| `Receipt Date` | Date |  | Teslim alma tarihi | 22 |
| `Status` | Option |  | Durum (0 Açık, 1 Serbest bırakıldı) | 23 |
| `Comment` | Boolean |  | Yorum var mı; FlowField, SQL'de yok, kaynağı Inventory Comment Line | 24 |
| `Shortcut Dimension 1 Code` | Code | 20 | 1. kısayol boyutu değeri kodu | 25 |
| `Shortcut Dimension 2 Code` | Code | 20 | 2. kısayol boyutu değeri kodu | 26 |
| `In-Transit Code` | Code | 10 | Yoldaki stok lokasyonu kodu | 27 |
| `No. Series` | Code | 20 | Numara serisi | 28 |
| `Last Shipment No.` | Code | 20 | Son sevkiyat numarası | 29 |
| `Last Receipt No.` | Code | 20 | Son mal girişi numarası | 30 |
| `Transfer-from Contact` | Text | 100 | Çıkış lokasyonu: ilgili kişi | 31 |
| `Transfer-to Contact` | Text | 100 | Varış lokasyonu: ilgili kişi | 32 |
| `External Document No.` | Code | 35 | Dış belge numarası | 33 |
| `Shipping Agent Code` | Code | 10 | Nakliyeci kodu | 34 |
| `Shipping Agent Service Code` | Code | 10 | Nakliyeci hizmet kodu | 35 |
| `Shipping Time` | DateFormula |  | Nakliye süresi | 36 |
| `Shipment Method Code` | Code | 10 | Teslim şekli kodu | 37 |
| `Transaction Type` | Code | 10 | İşlem türü (Intrastat) | 47 |
| `Transport Method` | Code | 10 | Taşıma yöntemi (Intrastat) | 48 |
| `Partner VAT ID` | Code | 20 | Karşı tarafın vergi numarası | 49 |
| `Entry/Exit Point` | Code | 10 | Giriş/çıkış noktası | 59 |
| `Area` | Code | 10 | Alan (Intrastat) | 63 |
| `Transaction Specification` | Code | 10 | İşlem ayrıntısı (Intrastat) | 64 |
| `Direct Transfer` | Boolean |  | Doğrudan transfer | 70 |
| `Direct Transfer Posting` | Enum |  | Doğrudan transfer kaydı (0 boş, 10 Sevkiyat ve giriş, 20 Doğrudan transfer) | 5858 |
| `Dimension Set ID` | Integer |  | Boyut kümesi numarası | 480 |
| `Shipping Advice` | Enum |  | Sevk şekli (0 Kısmi, 1 Tam) | 5750 |
| `Posting from Whse. Ref.` | Integer |  | Kayıt depodan yapılıyor | 5751 |
| `Completely Shipped` | Boolean |  | Tamamı sevk edildi; FlowField, SQL'de yok, kaynağı Transfer Line | 5752 |
| `Completely Received` | Boolean |  | Tamamı teslim alındı; FlowField, SQL'de yok, kaynağı Transfer Line | 5753 |
| `Location Filter` | Code | 10 | Lokasyon süzgeci; FlowFilter, SQL'de yok | 5754 |
| `Outbound Whse. Handling Time` | DateFormula |  | Depo çıkış hazırlık süresi | 5793 |
| `Inbound Whse. Handling Time` | DateFormula |  | Depo giriş hazırlık süresi | 5794 |
| `Date Filter` | Date |  | Tarih süzgeci; FlowFilter, SQL'de yok | 5796 |
| `Has Shipped Lines` | Boolean |  | Sevk edilmiş satırı var; FlowField, SQL'de yok, kaynağı Transfer Line | 8000 |
| `Assigned User ID` | Code | 50 | Atanan kullanıcı | 9000 |
| `Qlty. Inspection No.` | Code | 20 | Kalite muayenesi numarası; Quality Management eklentisi | 20400 |
| `Qlty. Re-inspection No.` | Integer |  | Yeniden muayene numarası; Quality Management eklentisi | 20401 |
| `Sustainability Lines Exist` | Boolean |  | Sürdürülebilirlik satırı var; FlowField, SQL'de yok, kaynağı Transfer Line; Sustainability eklentisi | 6210 |
| `Total CO2e` | Decimal |  | Toplam CO2 eşdeğeri; FlowField, SQL'de yok, kaynağı Transfer Line; Sustainability eklentisi | 6211 |
| `Posted Shipped Total CO2e` | Decimal |  | Kaydedilmiş sevkiyatın toplam CO2 eşdeğeri; FlowField, SQL'de yok, kaynağı Transfer Line; Sustainability eklentisi | 6212 |
| `Subcontr. Purch. Order No.` | Code | 20 | Fason satınalma siparişi numarası; Subcontracting eklentisi | 20530 |
| `Subcontr. PO Line No.` | Integer |  | Fason satınalma siparişi satır numarası; Subcontracting eklentisi | 20531 |
| `Source ID` | Code | 20 | Kaynak belge numarası; Subcontracting eklentisi | 20536 |
| `Source Ref. No.` | Integer |  | Kaynak satır numarası; Subcontracting eklentisi | 20537 |
| `Subc. Return Order` | Boolean |  | Fason iade siparişi mi; Subcontracting eklentisi | 20541 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `Transfer-from Code` | [`Location`](#location) | Code ile eşleşir |
| `Transfer-from Post Code` | [`Post Code`](20-genel.md#post-code) | anahtarla eşleşir; Trsf.-from Country/Region Code = '' iken |
| `Transfer-from City` | [`Post Code`](20-genel.md#post-code) | City ile eşleşir; Trsf.-from Country/Region Code = '' iken |
| `Trsf.-from Country/Region Code` | [`Country/Region`](20-genel.md#countryregion) | Code ile eşleşir |
| `Transfer-to Code` | [`Location`](#location) | Code ile eşleşir |
| `Transfer-to Post Code` | [`Post Code`](20-genel.md#post-code) | anahtarla eşleşir |
| `Transfer-to City` | [`Post Code`](20-genel.md#post-code) | City ile eşleşir; Trsf.-to Country/Region Code = '' iken |
| `Trsf.-to Country/Region Code` | [`Country/Region`](20-genel.md#countryregion) | Code ile eşleşir |
| `Shortcut Dimension 1 Code` | [`Dimension Value`](01-finans.md#dimension-value) | Code ile eşleşir; Global Dimension No. = 1 |
| `Shortcut Dimension 2 Code` | [`Dimension Value`](01-finans.md#dimension-value) | Code ile eşleşir; Global Dimension No. = 2 |
| `In-Transit Code` | [`Location`](#location) | Code ile eşleşir |
| `No. Series` | [`No. Series`](20-genel.md#no-series) | Code ile eşleşir |
| `Last Shipment No.` | [`Transfer Shipment Header`](#transfer-shipment-header) | No. ile eşleşir |
| `Last Receipt No.` | [`Transfer Receipt Header`](#transfer-receipt-header) | No. ile eşleşir |
| `Shipping Agent Code` | [`Shipping Agent`](20-genel.md#shipping-agent) | Code ile eşleşir |
| `Shipping Agent Service Code` | [`Shipping Agent Services`](20-genel.md#shipping-agent-services) | Code ile eşleşir; Shipping Agent Code = Shipping Agent Code |
| `Shipment Method Code` | [`Shipment Method`](20-genel.md#shipment-method) | Code ile eşleşir |
| `Transaction Type` | [`Transaction Type`](20-genel.md#transaction-type) | Code ile eşleşir |
| `Transport Method` | [`Transport Method`](20-genel.md#transport-method) | Code ile eşleşir |
| `Entry/Exit Point` | [`Entry/Exit Point`](20-genel.md#entryexit-point) | Code ile eşleşir |
| `Area` | [`Area`](20-genel.md#area) | Code ile eşleşir |
| `Transaction Specification` | [`Transaction Specification`](20-genel.md#transaction-specification) | Code ile eşleşir |
| `Dimension Set ID` | [`Dimension Set Entry`](01-finans.md#dimension-set-entry) | Dimension Set ID ile eşleşir |
| `Assigned User ID` | [`User Setup`](21-sistem.md#user-setup) | User ID ile eşleşir |
| `Qlty. Inspection No.` | [`Qlty. Inspection Header`](26-kalite.md#qlty-inspection-header) | No. ile eşleşir |
| `Qlty. Re-inspection No.` | [`Qlty. Inspection Header`](26-kalite.md#qlty-inspection-header) | Re-inspection No. ile eşleşir; No. = Qlty. Inspection No. |

## Transfer Line

Açık transfer siparişi satırları

> Tablo numarası 5741. SQL adı: Business Central'da `[ŞİRKET ADI$Transfer Line$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$Transfer Line]`.

> Resmî eklentilerin eklediği alanlar listenin sonundadır; yalnızca eklenti kuruluysa bulunur. SQL'de sütun adının sonuna eklenti numarası gelir: Sustainability `$b3780cd9-f8f8-4a83-a4d5-0c2ad87b28af`; Subcontracting `$1f32a50d-0057-4b95-b5df-cc04d7e89470`.

**Birincil anahtar:** `Document No.`, `Line No.`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Document No.` | Code | 20 | Belge numarası | 1 |
| `Line No.` | Integer |  | Satır numarası | 2 |
| `Item No.` | Code | 20 | Stok numarası | 3 |
| `Quantity` | Decimal |  | Miktar | 4 |
| `Unit of Measure` | Text | 50 | Ölçü birimi | 5 |
| `Qty. to Ship` | Decimal |  | Sevk edilecek miktar | 6 |
| `Qty. to Receive` | Decimal |  | Teslim alınacak miktar | 7 |
| `Quantity Shipped` | Decimal |  | Sevk edilen miktar | 8 |
| `Quantity Received` | Decimal |  | Teslim alınan miktar | 9 |
| `Status` | Option |  | Durum (0 Açık, 1 Serbest bırakıldı) | 10 |
| `Shortcut Dimension 1 Code` | Code | 20 | 1. kısayol boyutu değeri kodu | 11 |
| `Shortcut Dimension 2 Code` | Code | 20 | 2. kısayol boyutu değeri kodu | 12 |
| `Description` | Text | 100 | Açıklama | 13 |
| `Gen. Prod. Posting Group` | Code | 20 | Genel ürün muhasebe grubu | 14 |
| `Inventory Posting Group` | Code | 20 | Stok muhasebe grubu | 15 |
| `Quantity (Base)` | Decimal |  | Miktar (temel birimde) | 16 |
| `Outstanding Qty. (Base)` | Decimal |  | Açık (bekleyen) miktar (temel birimde) | 17 |
| `Qty. to Ship (Base)` | Decimal |  | Sevk edilecek miktar (temel birimde) | 18 |
| `Qty. Shipped (Base)` | Decimal |  | Sevk edilen miktar (temel birimde) | 19 |
| `Qty. to Receive (Base)` | Decimal |  | Teslim alınacak miktar (temel birimde) | 20 |
| `Qty. Received (Base)` | Decimal |  | Teslim alınan miktar (temel birimde) | 21 |
| `Qty. per Unit of Measure` | Decimal |  | Ölçü birimindeki temel miktar | 22 |
| `Unit of Measure Code` | Code | 10 | Ölçü birimi kodu | 23 |
| `Outstanding Quantity` | Decimal |  | Açık (bekleyen) miktar | 24 |
| `Gross Weight` | Decimal |  | Brüt ağırlık | 25 |
| `Net Weight` | Decimal |  | Net ağırlık | 26 |
| `Unit Volume` | Decimal |  | Birim hacim | 27 |
| `Qty. Rounding Precision` | Decimal |  | Miktar yuvarlama hassasiyeti | 28 |
| `Qty. Rounding Precision (Base)` | Decimal |  | Miktar yuvarlama hassasiyeti (temel birimde) | 29 |
| `Variant Code` | Code | 10 | Varyant kodu | 30 |
| `Units per Parcel` | Decimal |  | Koli başına birim | 31 |
| `Description 2` | Text | 50 | Açıklamanın devamı | 32 |
| `In-Transit Code` | Code | 10 | Yoldaki stok lokasyonu kodu | 33 |
| `Qty. in Transit` | Decimal |  | Yoldaki miktar | 34 |
| `Qty. in Transit (Base)` | Decimal |  | Yoldaki miktar (temel birimde) | 35 |
| `Transfer-from Code` | Code | 10 | Çıkış lokasyonu kodu | 36 |
| `Transfer-to Code` | Code | 10 | Varış lokasyonu kodu | 37 |
| `Shipment Date` | Date |  | Sevk tarihi | 38 |
| `Receipt Date` | Date |  | Teslim alma tarihi | 39 |
| `Derived From Line No.` | Integer |  | Türetildiği satır numarası | 40 |
| `Shipping Agent Code` | Code | 10 | Nakliyeci kodu | 41 |
| `Shipping Agent Service Code` | Code | 10 | Nakliyeci hizmet kodu | 42 |
| `Appl.-to Item Entry` | Integer |  | Kapatılacak stok hareketi numarası | 43 |
| `Reserved Quantity Inbnd.` | Decimal |  | Rezerve giriş miktarı; FlowField, SQL'de yok, kaynağı Reservation Entry | 50 |
| `Reserved Quantity Outbnd.` | Decimal |  | Rezerve çıkış miktarı; FlowField, SQL'de yok, kaynağı Reservation Entry | 51 |
| `Reserved Qty. Inbnd. (Base)` | Decimal |  | Rezerve giriş miktarı (temel birimde); FlowField, SQL'de yok, kaynağı Reservation Entry | 52 |
| `Reserved Qty. Outbnd. (Base)` | Decimal |  | Rezerve çıkış miktarı (temel birimde); FlowField, SQL'de yok, kaynağı Reservation Entry | 53 |
| `Shipping Time` | DateFormula |  | Nakliye süresi | 54 |
| `Reserved Quantity Shipped` | Decimal |  | Sevk edilen rezerve miktar; FlowField, SQL'de yok, kaynağı Reservation Entry | 55 |
| `Reserved Qty. Shipped (Base)` | Decimal |  | Sevk edilen rezerve miktar (temel birimde); FlowField, SQL'de yok, kaynağı Reservation Entry | 56 |
| `Direct Transfer` | Boolean |  | Doğrudan transfer | 70 |
| `Dimension Set ID` | Integer |  | Boyut kümesi numarası | 480 |
| `Item Category Code` | Code | 20 | Stok kategorisi kodu | 5704 |
| `Whse. Inbnd. Otsdg. Qty (Base)` | Decimal |  | Depo girişinde bekleyen miktar (temel birimde); FlowField, SQL'de yok, kaynağı Warehouse Receipt Line | 5750 |
| `Whse Outbnd. Otsdg. Qty (Base)` | Decimal |  | Depo çıkışında bekleyen miktar (temel birimde); FlowField, SQL'de yok, kaynağı Warehouse Shipment Line | 5751 |
| `Completely Shipped` | Boolean |  | Tamamı sevk edildi | 5752 |
| `Completely Received` | Boolean |  | Tamamı teslim alındı | 5753 |
| `Outbound Whse. Handling Time` | DateFormula |  | Depo çıkış hazırlık süresi | 5793 |
| `Inbound Whse. Handling Time` | DateFormula |  | Depo giriş hazırlık süresi | 5794 |
| `Transfer-from Bin Code` | Code | 20 | Çıkış lokasyonu: raf (bin) kodu | 7300 |
| `Transfer-To Bin Code` | Code | 20 | Varış rafı (bin) kodu | 7301 |
| `Planning Flexibility` | Enum |  | Planlama esnekliği (0 Sınırsız, 1 Yok) | 99000755 |
| `Sust. Account No.` | Code | 20 | Sürdürülebilirlik hesabı numarası; Sustainability eklentisi | 6210 |
| `Sust. Account Name` | Text | 100 | Sürdürülebilirlik hesabı adı; Sustainability eklentisi | 6211 |
| `Sust. Account Category` | Code | 20 | Sürdürülebilirlik hesabı kategorisi; Sustainability eklentisi | 6212 |
| `Sust. Account Subcategory` | Code | 20 | Sürdürülebilirlik hesabı alt kategorisi; Sustainability eklentisi | 6213 |
| `CO2e per Unit` | Decimal |  | Birim başına CO2 eşdeğeri; Sustainability eklentisi | 6214 |
| `Total CO2e` | Decimal |  | Toplam CO2 eşdeğeri; Sustainability eklentisi | 6215 |
| `Posted Shipped Total CO2e` | Decimal |  | Kaydedilmiş sevkiyatın toplam CO2 eşdeğeri; Sustainability eklentisi | 6216 |
| `Subc. Purch. Order No.` | Code | 20 | Fason satınalma siparişi numarası; Subcontracting eklentisi | 20530 |
| `Subc. Purch. Order Line No.` | Integer |  | Fason satınalma siparişi satır numarası; Subcontracting eklentisi | 20531 |
| `Subc. Prod. Order No.` | Code | 20 | Üretim emri numarası (fason); Subcontracting eklentisi | 20532 |
| `Subc. Prod. Order Line No.` | Integer |  | Üretim emri satır numarası (fason); Subcontracting eklentisi | 20533 |
| `Subc. Prod. Ord. Comp Line No.` | Integer |  | Üretim emri bileşen satır numarası (fason); Subcontracting eklentisi | 20534 |
| `Subc. Routing No.` | Code | 20 | Rota numarası (fason); Subcontracting eklentisi | 20535 |
| `Subc. Routing Reference No.` | Integer |  | Rota referans numarası (fason); Subcontracting eklentisi | 20536 |
| `Subc. Work Center No.` | Code | 20 | Fason iş merkezi numarası; Subcontracting eklentisi | 20537 |
| `Subc. Operation No.` | Code | 10 | Fason operasyon numarası; Subcontracting eklentisi | 20538 |
| `Subc. Return Order` | Boolean |  | Fason iade siparişi mi; Subcontracting eklentisi | 20539 |
| `Transfer WIP Item` | Boolean |  | Yarı mamul transferi; Subcontracting eklentisi | 20560 |
| `Whse. Inbnd. Otsdg. Qty` | Decimal |  | Depo girişinde bekleyen miktar; FlowField, SQL'de yok, kaynağı Warehouse Receipt Line; Subcontracting eklentisi | 20561 |
| `Whse Outbnd. Otsdg. Qty` | Decimal |  | Depo çıkışında bekleyen miktar; FlowField, SQL'de yok, kaynağı Warehouse Shipment Line; Subcontracting eklentisi | 20562 |
| `Prev. Operation No.` | Code | 10 | Önceki operasyon numarası; Subcontracting eklentisi | 20563 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `Item No.` | [`Item`](#item) | No. ile eşleşir |
| `Shortcut Dimension 1 Code` | [`Dimension Value`](01-finans.md#dimension-value) | Code ile eşleşir; Global Dimension No. = 1 |
| `Shortcut Dimension 2 Code` | [`Dimension Value`](01-finans.md#dimension-value) | Code ile eşleşir; Global Dimension No. = 2 |
| `Description` | [`Item`](#item) | No. ile eşleşir |
| `Gen. Prod. Posting Group` | [`Gen. Product Posting Group`](01-finans.md#gen-product-posting-group) | Code ile eşleşir |
| `Inventory Posting Group` | [`Inventory Posting Group`](#inventory-posting-group) | Code ile eşleşir |
| `Unit of Measure Code` | [`Item Unit of Measure`](#item-unit-of-measure) | Code ile eşleşir; Item No. = Item No. |
| `Variant Code` | [`Item Variant`](#item-variant) | Code ile eşleşir; Item No. = Item No. |
| `In-Transit Code` | [`Location`](#location) | Code ile eşleşir |
| `Transfer-from Code` | [`Location`](#location) | Code ile eşleşir |
| `Transfer-to Code` | [`Location`](#location) | Code ile eşleşir |
| `Derived From Line No.` | [`Transfer Line`](#transfer-line) | Line No. ile eşleşir; Document No. = Document No. |
| `Shipping Agent Code` | [`Shipping Agent`](20-genel.md#shipping-agent) | Code ile eşleşir |
| `Shipping Agent Service Code` | [`Shipping Agent Services`](20-genel.md#shipping-agent-services) | Code ile eşleşir; Shipping Agent Code = Shipping Agent Code |
| `Dimension Set ID` | [`Dimension Set Entry`](01-finans.md#dimension-set-entry) | Dimension Set ID ile eşleşir |
| `Item Category Code` | [`Item Category`](#item-category) | Code ile eşleşir |
| `Transfer-from Bin Code` | [`Bin Content`](09-depo.md#bin-content) | Bin Code ile eşleşir; Location Code = Transfer-from Code; Item No. = Item No.; Variant Code = Variant Code |
| `Transfer-To Bin Code` | [`Bin`](09-depo.md#bin) | Code ile eşleşir; Location Code = Transfer-to Code |
| `Sust. Account No.` | [`Sustainability Account`](27-surdurulebilirlik.md#sustainability-account) | No. ile eşleşir |
| `Sust. Account Category` | [`Sustain. Account Category`](27-surdurulebilirlik.md#sustain-account-category) | Code ile eşleşir |
| `Sust. Account Subcategory` | [`Sustain. Account Subcategory`](27-surdurulebilirlik.md#sustain-account-subcategory) | Code ile eşleşir; Category Code = Sust. Account Category |
| `Subc. Prod. Order No.` | [`Production Order`](10-uretim.md#production-order) | No. ile eşleşir |
| `Subc. Prod. Order Line No.` | [`Prod. Order Line`](10-uretim.md#prod-order-line) | Line No. ile eşleşir; Prod. Order No. = Subc. Prod. Order No. |
| `Subc. Prod. Ord. Comp Line No.` | [`Prod. Order Component`](10-uretim.md#prod-order-component) | Line No. ile eşleşir; Prod. Order No. = Subc. Prod. Order No.; Prod. Order Line No. = Subc. Prod. Order Line No. |
| `Subc. Routing No.` | [`Routing Header`](10-uretim.md#routing-header) | No. ile eşleşir |
| `Subc. Work Center No.` | [`Work Center`](10-uretim.md#work-center) | No. ile eşleşir |
| `Subc. Operation No.` | [`Prod. Order Routing Line`](10-uretim.md#prod-order-routing-line) | Operation No. ile eşleşir; Prod. Order No. = Subc. Prod. Order No.; Routing No. = Subc. Routing No. |
| `Prev. Operation No.` | [`Prod. Order Routing Line`](10-uretim.md#prod-order-routing-line) | Operation No. ile eşleşir; Prod. Order No. = Subc. Prod. Order No.; Routing No. = Subc. Routing No. |

## Transfer Shipment Header

Kaydedilmiş transfer sevkiyatı başlıkları

> Tablo numarası 5744. SQL adı: Business Central'da `[ŞİRKET ADI$Transfer Shipment Header$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$Transfer Shipment Header]`.

> Resmî eklentilerin eklediği alanlar listenin sonundadır; yalnızca eklenti kuruluysa bulunur. SQL'de sütun adının sonuna eklenti numarası gelir: Quality Management `$bc7b3891-f61b-4883-bbb3-384cdef88bec`; Sustainability `$b3780cd9-f8f8-4a83-a4d5-0c2ad87b28af`; Subcontracting `$1f32a50d-0057-4b95-b5df-cc04d7e89470`.

**Birincil anahtar:** `No.`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `No.` | Code | 20 | Numara | 1 |
| `Transfer-from Code` | Code | 10 | Çıkış lokasyonu kodu | 2 |
| `Transfer-from Name` | Text | 100 | Çıkış lokasyonu: ad | 3 |
| `Transfer-from Name 2` | Text | 50 | Çıkış lokasyonu: adın devamı | 4 |
| `Transfer-from Address` | Text | 100 | Çıkış lokasyonu: adres | 5 |
| `Transfer-from Address 2` | Text | 50 | Çıkış lokasyonu: adresin devamı | 6 |
| `Transfer-from Post Code` | Code | 20 | Çıkış lokasyonu: posta kodu | 7 |
| `Transfer-from City` | Text | 30 | Çıkış lokasyonu: il/ilçe | 8 |
| `Transfer-from County` | Text | 30 | Çıkış lokasyonu: bölge/eyalet | 9 |
| `Trsf.-from Country/Region Code` | Code | 10 | Çıkış ülke/bölge kodu | 10 |
| `Transfer-to Code` | Code | 10 | Varış lokasyonu kodu | 11 |
| `Transfer-to Name` | Text | 100 | Varış lokasyonu: ad | 12 |
| `Transfer-to Name 2` | Text | 50 | Varış lokasyonu: adın devamı | 13 |
| `Transfer-to Address` | Text | 100 | Varış lokasyonu: adres | 14 |
| `Transfer-to Address 2` | Text | 50 | Varış lokasyonu: adresin devamı | 15 |
| `Transfer-to Post Code` | Code | 20 | Varış lokasyonu: posta kodu | 16 |
| `Transfer-to City` | Text | 30 | Varış lokasyonu: il/ilçe | 17 |
| `Transfer-to County` | Text | 30 | Varış lokasyonu: bölge/eyalet | 18 |
| `Trsf.-to Country/Region Code` | Code | 10 | Varış ülke/bölge kodu | 19 |
| `Transfer Order Date` | Date |  | Transfer siparişi tarihi | 20 |
| `Posting Date` | Date |  | Kayıt (muhasebeleştirme) tarihi | 21 |
| `Comment` | Boolean |  | Yorum var mı; FlowField, SQL'de yok, kaynağı Inventory Comment Line | 22 |
| `Shortcut Dimension 1 Code` | Code | 20 | 1. kısayol boyutu değeri kodu | 23 |
| `Shortcut Dimension 2 Code` | Code | 20 | 2. kısayol boyutu değeri kodu | 24 |
| `Transfer Order No.` | Code | 20 | Transfer siparişi numarası | 25 |
| `No. Series` | Code | 20 | Numara serisi | 26 |
| `Shipment Date` | Date |  | Sevk tarihi | 27 |
| `Receipt Date` | Date |  | Teslim alma tarihi | 28 |
| `In-Transit Code` | Code | 10 | Yoldaki stok lokasyonu kodu | 29 |
| `Transfer-from Contact` | Text | 100 | Çıkış lokasyonu: ilgili kişi | 30 |
| `Transfer-to Contact` | Text | 100 | Varış lokasyonu: ilgili kişi | 31 |
| `External Document No.` | Code | 35 | Dış belge numarası | 32 |
| `Shipping Agent Code` | Code | 10 | Nakliyeci kodu | 33 |
| `Shipping Agent Service Code` | Code | 10 | Nakliyeci hizmet kodu | 34 |
| `Shipment Method Code` | Code | 10 | Teslim şekli kodu | 35 |
| `Transaction Type` | Code | 10 | İşlem türü (Intrastat) | 47 |
| `Transport Method` | Code | 10 | Taşıma yöntemi (Intrastat) | 48 |
| `Partner VAT ID` | Code | 20 | Karşı tarafın vergi numarası | 49 |
| `Entry/Exit Point` | Code | 10 | Giriş/çıkış noktası | 59 |
| `Area` | Code | 10 | Alan (Intrastat) | 63 |
| `Transaction Specification` | Code | 10 | İşlem ayrıntısı (Intrastat) | 64 |
| `Direct Transfer` | Boolean |  | Doğrudan transfer | 70 |
| `Dimension Set ID` | Integer |  | Boyut kümesi numarası | 480 |
| `Qlty. Inspection No.` | Code | 20 | Kalite muayenesi numarası; Quality Management eklentisi | 20400 |
| `Qlty. Re-inspection No.` | Integer |  | Yeniden muayene numarası; Quality Management eklentisi | 20401 |
| `Sustainability Lines Exist` | Boolean |  | Sürdürülebilirlik satırı var; FlowField, SQL'de yok, kaynağı Transfer Shipment Line; Sustainability eklentisi | 6210 |
| `Total CO2e` | Decimal |  | Toplam CO2 eşdeğeri; FlowField, SQL'de yok, kaynağı Sustainability Value Entry; Sustainability eklentisi | 6211 |
| `Subcontr. Purch. Order No.` | Code | 20 | Fason satınalma siparişi numarası; Subcontracting eklentisi | 20530 |
| `Subcontr. PO Line No.` | Integer |  | Fason satınalma siparişi satır numarası; Subcontracting eklentisi | 20531 |
| `Source ID` | Code | 20 | Kaynak belge numarası; Subcontracting eklentisi | 20536 |
| `Source Ref. No.` | Integer |  | Kaynak satır numarası; Subcontracting eklentisi | 20537 |
| `Subc. Return Order` | Boolean |  | Fason iade siparişi mi; Subcontracting eklentisi | 20541 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `Transfer-from Code` | [`Location`](#location) | Code ile eşleşir |
| `Transfer-from Post Code` | [`Post Code`](20-genel.md#post-code) | anahtarla eşleşir |
| `Transfer-from City` | [`Post Code`](20-genel.md#post-code) | City ile eşleşir |
| `Trsf.-from Country/Region Code` | [`Country/Region`](20-genel.md#countryregion) | Code ile eşleşir |
| `Transfer-to Code` | [`Location`](#location) | Code ile eşleşir |
| `Transfer-to Post Code` | [`Post Code`](20-genel.md#post-code) | anahtarla eşleşir |
| `Transfer-to City` | [`Post Code`](20-genel.md#post-code) | City ile eşleşir |
| `Trsf.-to Country/Region Code` | [`Country/Region`](20-genel.md#countryregion) | Code ile eşleşir |
| `Shortcut Dimension 1 Code` | [`Dimension Value`](01-finans.md#dimension-value) | Code ile eşleşir; Global Dimension No. = 1 |
| `Shortcut Dimension 2 Code` | [`Dimension Value`](01-finans.md#dimension-value) | Code ile eşleşir; Global Dimension No. = 2 |
| `Transfer Order No.` | [`Transfer Header`](#transfer-header) | No. ile eşleşir |
| `No. Series` | [`No. Series`](20-genel.md#no-series) | Code ile eşleşir |
| `In-Transit Code` | [`Location`](#location) | Code ile eşleşir |
| `Shipping Agent Code` | [`Shipping Agent`](20-genel.md#shipping-agent) | Code ile eşleşir |
| `Shipping Agent Service Code` | [`Shipping Agent Services`](20-genel.md#shipping-agent-services) | Code ile eşleşir; Shipping Agent Code = Shipping Agent Code |
| `Shipment Method Code` | [`Shipment Method`](20-genel.md#shipment-method) | Code ile eşleşir |
| `Transaction Type` | [`Transaction Type`](20-genel.md#transaction-type) | Code ile eşleşir |
| `Transport Method` | [`Transport Method`](20-genel.md#transport-method) | Code ile eşleşir |
| `Entry/Exit Point` | [`Entry/Exit Point`](20-genel.md#entryexit-point) | Code ile eşleşir |
| `Area` | [`Area`](20-genel.md#area) | Code ile eşleşir |
| `Transaction Specification` | [`Transaction Specification`](20-genel.md#transaction-specification) | Code ile eşleşir |
| `Dimension Set ID` | [`Dimension Set Entry`](01-finans.md#dimension-set-entry) | Dimension Set ID ile eşleşir |
| `Qlty. Inspection No.` | [`Qlty. Inspection Header`](26-kalite.md#qlty-inspection-header) | No. ile eşleşir |
| `Qlty. Re-inspection No.` | [`Qlty. Inspection Header`](26-kalite.md#qlty-inspection-header) | Re-inspection No. ile eşleşir; No. = Qlty. Inspection No. |

## Transfer Shipment Line

Kaydedilmiş transfer sevkiyatı satırları

> Tablo numarası 5745. SQL adı: Business Central'da `[ŞİRKET ADI$Transfer Shipment Line$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$Transfer Shipment Line]`.

> Resmî eklentilerin eklediği alanlar listenin sonundadır; yalnızca eklenti kuruluysa bulunur. SQL'de sütun adının sonuna eklenti numarası gelir: Sustainability `$b3780cd9-f8f8-4a83-a4d5-0c2ad87b28af`; Subcontracting `$1f32a50d-0057-4b95-b5df-cc04d7e89470`.

**Birincil anahtar:** `Document No.`, `Line No.`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Document No.` | Code | 20 | Belge numarası | 1 |
| `Line No.` | Integer |  | Satır numarası | 2 |
| `Item No.` | Code | 20 | Stok numarası | 3 |
| `Quantity` | Decimal |  | Miktar | 4 |
| `Unit of Measure` | Text | 50 | Ölçü birimi | 5 |
| `Description` | Text | 100 | Açıklama | 7 |
| `Shortcut Dimension 1 Code` | Code | 20 | 1. kısayol boyutu değeri kodu | 8 |
| `Shortcut Dimension 2 Code` | Code | 20 | 2. kısayol boyutu değeri kodu | 9 |
| `Gen. Prod. Posting Group` | Code | 20 | Genel ürün muhasebe grubu | 10 |
| `Inventory Posting Group` | Code | 20 | Stok muhasebe grubu | 11 |
| `Quantity (Base)` | Decimal |  | Miktar (temel birimde) | 12 |
| `Qty. per Unit of Measure` | Decimal |  | Ölçü birimindeki temel miktar | 14 |
| `Unit of Measure Code` | Code | 10 | Ölçü birimi kodu | 15 |
| `Gross Weight` | Decimal |  | Brüt ağırlık | 16 |
| `Net Weight` | Decimal |  | Net ağırlık | 17 |
| `Unit Volume` | Decimal |  | Birim hacim | 18 |
| `Variant Code` | Code | 10 | Varyant kodu | 21 |
| `Units per Parcel` | Decimal |  | Koli başına birim | 22 |
| `Description 2` | Text | 50 | Açıklamanın devamı | 23 |
| `Transfer Order No.` | Code | 20 | Transfer siparişi numarası | 24 |
| `Shipment Date` | Date |  | Sevk tarihi | 25 |
| `Shipping Agent Code` | Code | 10 | Nakliyeci kodu | 26 |
| `Shipping Agent Service Code` | Code | 10 | Nakliyeci hizmet kodu | 27 |
| `In-Transit Code` | Code | 10 | Yoldaki stok lokasyonu kodu | 28 |
| `Transfer-from Code` | Code | 10 | Çıkış lokasyonu kodu | 29 |
| `Transfer-to Code` | Code | 10 | Varış lokasyonu kodu | 30 |
| `Item Shpt. Entry No.` | Integer |  | Sevkiyatın stok hareketi numarası | 31 |
| `Shipping Time` | DateFormula |  | Nakliye süresi | 32 |
| `Trans. Order Line No.` | Integer |  | Transfer siparişi satır numarası | 33 |
| `Derived Trans. Order Line No.` | Integer |  | Türetilen transfer siparişi satır numarası | 34 |
| `Dimension Set ID` | Integer |  | Boyut kümesi numarası | 480 |
| `Item Category Code` | Code | 20 | Stok kategorisi kodu | 5704 |
| `Correction Line` | Boolean |  | Düzeltme satırı | 5817 |
| `Transfer-from Bin Code` | Code | 20 | Çıkış lokasyonu: raf (bin) kodu | 7300 |
| `Sust. Account No.` | Code | 20 | Sürdürülebilirlik hesabı numarası; Sustainability eklentisi | 6210 |
| `Sust. Account Name` | Text | 100 | Sürdürülebilirlik hesabı adı; Sustainability eklentisi | 6211 |
| `Sust. Account Category` | Code | 20 | Sürdürülebilirlik hesabı kategorisi; Sustainability eklentisi | 6212 |
| `Sust. Account Subcategory` | Code | 20 | Sürdürülebilirlik hesabı alt kategorisi; Sustainability eklentisi | 6213 |
| `CO2e per Unit` | Decimal |  | Birim başına CO2 eşdeğeri; Sustainability eklentisi | 6214 |
| `Total CO2e` | Decimal |  | Toplam CO2 eşdeğeri; Sustainability eklentisi | 6215 |
| `Subc. Purch. Order No.` | Code | 20 | Fason satınalma siparişi numarası; Subcontracting eklentisi | 20530 |
| `Subc. Purch. Order Line No.` | Integer |  | Fason satınalma siparişi satır numarası; Subcontracting eklentisi | 20531 |
| `Subc. Prod. Order No.` | Code | 20 | Üretim emri numarası (fason); Subcontracting eklentisi | 20532 |
| `Subc. Prod. Order Line No.` | Integer |  | Üretim emri satır numarası (fason); Subcontracting eklentisi | 20533 |
| `Subc. Prod. Ord. Comp Line No.` | Integer |  | Üretim emri bileşen satır numarası (fason); Subcontracting eklentisi | 20534 |
| `Subc. Routing No.` | Code | 20 | Rota numarası (fason); Subcontracting eklentisi | 20535 |
| `Subc. Routing Reference No.` | Integer |  | Rota referans numarası (fason); Subcontracting eklentisi | 20536 |
| `Subc. Work Center No.` | Code | 20 | Fason iş merkezi numarası; Subcontracting eklentisi | 20537 |
| `Subc. Operation No.` | Code | 10 | Fason operasyon numarası; Subcontracting eklentisi | 20538 |
| `Subc. Return Order` | Boolean |  | Fason iade siparişi mi; Subcontracting eklentisi | 20539 |
| `Transfer WIP Item` | Boolean |  | Yarı mamul transferi; Subcontracting eklentisi | 20560 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `Item No.` | [`Item`](#item) | No. ile eşleşir |
| `Shortcut Dimension 1 Code` | [`Dimension Value`](01-finans.md#dimension-value) | Code ile eşleşir; Global Dimension No. = 1 |
| `Shortcut Dimension 2 Code` | [`Dimension Value`](01-finans.md#dimension-value) | Code ile eşleşir; Global Dimension No. = 2 |
| `Gen. Prod. Posting Group` | [`Gen. Product Posting Group`](01-finans.md#gen-product-posting-group) | Code ile eşleşir |
| `Inventory Posting Group` | [`Inventory Posting Group`](#inventory-posting-group) | Code ile eşleşir |
| `Unit of Measure Code` | [`Item Unit of Measure`](#item-unit-of-measure) | Code ile eşleşir; Item No. = Item No. |
| `Variant Code` | [`Item Variant`](#item-variant) | Code ile eşleşir; Item No. = Item No. |
| `Transfer Order No.` | [`Transfer Header`](#transfer-header) | No. ile eşleşir |
| `Shipping Agent Code` | [`Shipping Agent`](20-genel.md#shipping-agent) | Code ile eşleşir |
| `Shipping Agent Service Code` | [`Shipping Agent Services`](20-genel.md#shipping-agent-services) | Code ile eşleşir; Shipping Agent Code = Shipping Agent Code |
| `In-Transit Code` | [`Location`](#location) | Code ile eşleşir |
| `Transfer-from Code` | [`Location`](#location) | Code ile eşleşir |
| `Transfer-to Code` | [`Location`](#location) | Code ile eşleşir |
| `Dimension Set ID` | [`Dimension Set Entry`](01-finans.md#dimension-set-entry) | Dimension Set ID ile eşleşir |
| `Item Category Code` | [`Item Category`](#item-category) | Code ile eşleşir |
| `Transfer-from Bin Code` | [`Bin`](09-depo.md#bin) | Code ile eşleşir; Location Code = Transfer-from Code; Item Filter = Item No.; Variant Filter = Variant Code |
| `Sust. Account No.` | [`Sustainability Account`](27-surdurulebilirlik.md#sustainability-account) | No. ile eşleşir |
| `Sust. Account Category` | [`Sustain. Account Category`](27-surdurulebilirlik.md#sustain-account-category) | Code ile eşleşir |
| `Sust. Account Subcategory` | [`Sustain. Account Subcategory`](27-surdurulebilirlik.md#sustain-account-subcategory) | Code ile eşleşir; Category Code = Sust. Account Category |
| `Subc. Prod. Order No.` | [`Production Order`](10-uretim.md#production-order) | No. ile eşleşir |
| `Subc. Prod. Order Line No.` | [`Prod. Order Line`](10-uretim.md#prod-order-line) | Line No. ile eşleşir; Prod. Order No. = Subc. Prod. Order No. |
| `Subc. Prod. Ord. Comp Line No.` | [`Prod. Order Component`](10-uretim.md#prod-order-component) | Line No. ile eşleşir; Prod. Order No. = Subc. Prod. Order No.; Prod. Order Line No. = Subc. Prod. Order Line No. |
| `Subc. Routing No.` | [`Routing Header`](10-uretim.md#routing-header) | No. ile eşleşir |
| `Subc. Work Center No.` | [`Work Center`](10-uretim.md#work-center) | No. ile eşleşir |
| `Subc. Operation No.` | [`Prod. Order Routing Line`](10-uretim.md#prod-order-routing-line) | Operation No. ile eşleşir; Prod. Order No. = Subc. Prod. Order No.; Routing No. = Subc. Routing No. |

## Transfer Receipt Header

Kaydedilmiş transfer girişi başlıkları

> Tablo numarası 5746. SQL adı: Business Central'da `[ŞİRKET ADI$Transfer Receipt Header$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$Transfer Receipt Header]`.

> Resmî eklentilerin eklediği alanlar listenin sonundadır; yalnızca eklenti kuruluysa bulunur. SQL'de sütun adının sonuna eklenti numarası gelir: Quality Management `$bc7b3891-f61b-4883-bbb3-384cdef88bec`; Subcontracting `$1f32a50d-0057-4b95-b5df-cc04d7e89470`.

**Birincil anahtar:** `No.`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `No.` | Code | 20 | Numara | 1 |
| `Transfer-from Code` | Code | 10 | Çıkış lokasyonu kodu | 2 |
| `Transfer-from Name` | Text | 100 | Çıkış lokasyonu: ad | 3 |
| `Transfer-from Name 2` | Text | 50 | Çıkış lokasyonu: adın devamı | 4 |
| `Transfer-from Address` | Text | 100 | Çıkış lokasyonu: adres | 5 |
| `Transfer-from Address 2` | Text | 50 | Çıkış lokasyonu: adresin devamı | 6 |
| `Transfer-from Post Code` | Code | 20 | Çıkış lokasyonu: posta kodu | 7 |
| `Transfer-from City` | Text | 30 | Çıkış lokasyonu: il/ilçe | 8 |
| `Transfer-from County` | Text | 30 | Çıkış lokasyonu: bölge/eyalet | 9 |
| `Trsf.-from Country/Region Code` | Code | 10 | Çıkış ülke/bölge kodu | 10 |
| `Transfer-to Code` | Code | 10 | Varış lokasyonu kodu | 11 |
| `Transfer-to Name` | Text | 100 | Varış lokasyonu: ad | 12 |
| `Transfer-to Name 2` | Text | 50 | Varış lokasyonu: adın devamı | 13 |
| `Transfer-to Address` | Text | 100 | Varış lokasyonu: adres | 14 |
| `Transfer-to Address 2` | Text | 50 | Varış lokasyonu: adresin devamı | 15 |
| `Transfer-to Post Code` | Code | 20 | Varış lokasyonu: posta kodu | 16 |
| `Transfer-to City` | Text | 30 | Varış lokasyonu: il/ilçe | 17 |
| `Transfer-to County` | Text | 30 | Varış lokasyonu: bölge/eyalet | 18 |
| `Trsf.-to Country/Region Code` | Code | 10 | Varış ülke/bölge kodu | 19 |
| `Transfer Order Date` | Date |  | Transfer siparişi tarihi | 20 |
| `Posting Date` | Date |  | Kayıt (muhasebeleştirme) tarihi | 21 |
| `Comment` | Boolean |  | Yorum var mı; FlowField, SQL'de yok, kaynağı Inventory Comment Line | 22 |
| `Shortcut Dimension 1 Code` | Code | 20 | 1. kısayol boyutu değeri kodu | 23 |
| `Shortcut Dimension 2 Code` | Code | 20 | 2. kısayol boyutu değeri kodu | 24 |
| `Transfer Order No.` | Code | 20 | Transfer siparişi numarası | 25 |
| `No. Series` | Code | 20 | Numara serisi | 26 |
| `Shipment Date` | Date |  | Sevk tarihi | 27 |
| `Receipt Date` | Date |  | Teslim alma tarihi | 28 |
| `In-Transit Code` | Code | 10 | Yoldaki stok lokasyonu kodu | 29 |
| `Transfer-from Contact` | Text | 100 | Çıkış lokasyonu: ilgili kişi | 30 |
| `Transfer-to Contact` | Text | 100 | Varış lokasyonu: ilgili kişi | 31 |
| `External Document No.` | Code | 35 | Dış belge numarası | 32 |
| `Shipping Agent Code` | Code | 10 | Nakliyeci kodu | 33 |
| `Shipping Agent Service Code` | Code | 10 | Nakliyeci hizmet kodu | 34 |
| `Shipment Method Code` | Code | 10 | Teslim şekli kodu | 35 |
| `Transaction Type` | Code | 10 | İşlem türü (Intrastat) | 47 |
| `Transport Method` | Code | 10 | Taşıma yöntemi (Intrastat) | 48 |
| `Partner VAT ID` | Code | 20 | Karşı tarafın vergi numarası | 49 |
| `Entry/Exit Point` | Code | 10 | Giriş/çıkış noktası | 59 |
| `Area` | Code | 10 | Alan (Intrastat) | 63 |
| `Transaction Specification` | Code | 10 | İşlem ayrıntısı (Intrastat) | 64 |
| `Direct Transfer` | Boolean |  | Doğrudan transfer | 70 |
| `Dimension Set ID` | Integer |  | Boyut kümesi numarası | 480 |
| `Qlty. Inspection No.` | Code | 20 | Kalite muayenesi numarası; Quality Management eklentisi | 20400 |
| `Qlty. Re-inspection No.` | Integer |  | Yeniden muayene numarası; Quality Management eklentisi | 20401 |
| `Subcontr. Purch. Order No.` | Code | 20 | Fason satınalma siparişi numarası; Subcontracting eklentisi | 20530 |
| `Subcontr. PO Line No.` | Integer |  | Fason satınalma siparişi satır numarası; Subcontracting eklentisi | 20531 |
| `Source ID` | Code | 20 | Kaynak belge numarası; Subcontracting eklentisi | 20536 |
| `Source Ref. No.` | Integer |  | Kaynak satır numarası; Subcontracting eklentisi | 20537 |
| `Subc. Return Order` | Boolean |  | Fason iade siparişi mi; Subcontracting eklentisi | 20541 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `Transfer-from Code` | [`Location`](#location) | Code ile eşleşir |
| `Transfer-from Post Code` | [`Post Code`](20-genel.md#post-code) | anahtarla eşleşir |
| `Transfer-from City` | [`Post Code`](20-genel.md#post-code) | City ile eşleşir |
| `Trsf.-from Country/Region Code` | [`Country/Region`](20-genel.md#countryregion) | Code ile eşleşir |
| `Transfer-to Code` | [`Location`](#location) | Code ile eşleşir |
| `Transfer-to Post Code` | [`Post Code`](20-genel.md#post-code) | anahtarla eşleşir |
| `Transfer-to City` | [`Post Code`](20-genel.md#post-code) | City ile eşleşir |
| `Trsf.-to Country/Region Code` | [`Country/Region`](20-genel.md#countryregion) | Code ile eşleşir |
| `Shortcut Dimension 1 Code` | [`Dimension Value`](01-finans.md#dimension-value) | Code ile eşleşir; Global Dimension No. = 1 |
| `Shortcut Dimension 2 Code` | [`Dimension Value`](01-finans.md#dimension-value) | Code ile eşleşir; Global Dimension No. = 2 |
| `Transfer Order No.` | [`Transfer Header`](#transfer-header) | No. ile eşleşir |
| `No. Series` | [`No. Series`](20-genel.md#no-series) | Code ile eşleşir |
| `In-Transit Code` | [`Location`](#location) | Code ile eşleşir |
| `Shipping Agent Code` | [`Shipping Agent`](20-genel.md#shipping-agent) | Code ile eşleşir |
| `Shipping Agent Service Code` | [`Shipping Agent Services`](20-genel.md#shipping-agent-services) | Code ile eşleşir; Shipping Agent Code = Shipping Agent Code |
| `Shipment Method Code` | [`Shipment Method`](20-genel.md#shipment-method) | Code ile eşleşir |
| `Transaction Type` | [`Transaction Type`](20-genel.md#transaction-type) | Code ile eşleşir |
| `Transport Method` | [`Transport Method`](20-genel.md#transport-method) | Code ile eşleşir |
| `Entry/Exit Point` | [`Entry/Exit Point`](20-genel.md#entryexit-point) | Code ile eşleşir |
| `Area` | [`Area`](20-genel.md#area) | Code ile eşleşir |
| `Transaction Specification` | [`Transaction Specification`](20-genel.md#transaction-specification) | Code ile eşleşir |
| `Dimension Set ID` | [`Dimension Set Entry`](01-finans.md#dimension-set-entry) | Dimension Set ID ile eşleşir |
| `Qlty. Inspection No.` | [`Qlty. Inspection Header`](26-kalite.md#qlty-inspection-header) | No. ile eşleşir |
| `Qlty. Re-inspection No.` | [`Qlty. Inspection Header`](26-kalite.md#qlty-inspection-header) | Re-inspection No. ile eşleşir; No. = Qlty. Inspection No. |

## Transfer Receipt Line

Kaydedilmiş transfer girişi satırları

> Tablo numarası 5747. SQL adı: Business Central'da `[ŞİRKET ADI$Transfer Receipt Line$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$Transfer Receipt Line]`.

> Resmî eklentilerin eklediği alanlar listenin sonundadır; yalnızca eklenti kuruluysa bulunur. SQL'de sütun adının sonuna eklenti numarası gelir: Subcontracting `$1f32a50d-0057-4b95-b5df-cc04d7e89470`.

**Birincil anahtar:** `Document No.`, `Line No.`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Document No.` | Code | 20 | Belge numarası | 1 |
| `Line No.` | Integer |  | Satır numarası | 2 |
| `Item No.` | Code | 20 | Stok numarası | 3 |
| `Quantity` | Decimal |  | Miktar | 4 |
| `Unit of Measure` | Text | 50 | Ölçü birimi | 5 |
| `Description` | Text | 100 | Açıklama | 7 |
| `Shortcut Dimension 1 Code` | Code | 20 | 1. kısayol boyutu değeri kodu | 8 |
| `Shortcut Dimension 2 Code` | Code | 20 | 2. kısayol boyutu değeri kodu | 9 |
| `Gen. Prod. Posting Group` | Code | 20 | Genel ürün muhasebe grubu | 10 |
| `Inventory Posting Group` | Code | 20 | Stok muhasebe grubu | 11 |
| `Quantity (Base)` | Decimal |  | Miktar (temel birimde) | 12 |
| `Qty. per Unit of Measure` | Decimal |  | Ölçü birimindeki temel miktar | 14 |
| `Unit of Measure Code` | Code | 10 | Ölçü birimi kodu | 15 |
| `Gross Weight` | Decimal |  | Brüt ağırlık | 16 |
| `Net Weight` | Decimal |  | Net ağırlık | 17 |
| `Unit Volume` | Decimal |  | Birim hacim | 18 |
| `Variant Code` | Code | 10 | Varyant kodu | 21 |
| `Units per Parcel` | Decimal |  | Koli başına birim | 22 |
| `Description 2` | Text | 50 | Açıklamanın devamı | 23 |
| `Transfer Order No.` | Code | 20 | Transfer siparişi numarası | 24 |
| `Receipt Date` | Date |  | Teslim alma tarihi | 25 |
| `Shipping Agent Code` | Code | 10 | Nakliyeci kodu | 26 |
| `Shipping Agent Service Code` | Code | 10 | Nakliyeci hizmet kodu | 27 |
| `In-Transit Code` | Code | 10 | Yoldaki stok lokasyonu kodu | 28 |
| `Transfer-from Code` | Code | 10 | Çıkış lokasyonu kodu | 29 |
| `Transfer-to Code` | Code | 10 | Varış lokasyonu kodu | 30 |
| `Item Rcpt. Entry No.` | Integer |  | Girişin stok hareketi numarası | 31 |
| `Shipping Time` | DateFormula |  | Nakliye süresi | 32 |
| `Dimension Set ID` | Integer |  | Boyut kümesi numarası | 480 |
| `Item Category Code` | Code | 20 | Stok kategorisi kodu | 5704 |
| `Transfer-To Bin Code` | Code | 20 | Varış rafı (bin) kodu | 7301 |
| `Subc. Purch. Order No.` | Code | 20 | Fason satınalma siparişi numarası; Subcontracting eklentisi | 20530 |
| `Subc. Purch. Order Line No.` | Integer |  | Fason satınalma siparişi satır numarası; Subcontracting eklentisi | 20531 |
| `Subc. Prod. Order No.` | Code | 20 | Üretim emri numarası (fason); Subcontracting eklentisi | 20532 |
| `Subc. Prod. Order Line No.` | Integer |  | Üretim emri satır numarası (fason); Subcontracting eklentisi | 20533 |
| `Subc. Prod. Ord. Comp Line No.` | Integer |  | Üretim emri bileşen satır numarası (fason); Subcontracting eklentisi | 20534 |
| `Subc. Routing No.` | Code | 20 | Rota numarası (fason); Subcontracting eklentisi | 20535 |
| `Subc. Routing Reference No.` | Integer |  | Rota referans numarası (fason); Subcontracting eklentisi | 20536 |
| `Subc. Work Center No.` | Code | 20 | Fason iş merkezi numarası; Subcontracting eklentisi | 20537 |
| `Subc. Operation No.` | Code | 10 | Fason operasyon numarası; Subcontracting eklentisi | 20538 |
| `Subc. Return Order` | Boolean |  | Fason iade siparişi mi; Subcontracting eklentisi | 20539 |
| `Transfer WIP Item` | Boolean |  | Yarı mamul transferi; Subcontracting eklentisi | 20560 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `Item No.` | [`Item`](#item) | No. ile eşleşir |
| `Shortcut Dimension 1 Code` | [`Dimension Value`](01-finans.md#dimension-value) | Code ile eşleşir; Global Dimension No. = 1 |
| `Shortcut Dimension 2 Code` | [`Dimension Value`](01-finans.md#dimension-value) | Code ile eşleşir; Global Dimension No. = 2 |
| `Gen. Prod. Posting Group` | [`Gen. Product Posting Group`](01-finans.md#gen-product-posting-group) | Code ile eşleşir |
| `Inventory Posting Group` | [`Inventory Posting Group`](#inventory-posting-group) | Code ile eşleşir |
| `Unit of Measure Code` | [`Item Unit of Measure`](#item-unit-of-measure) | Code ile eşleşir; Item No. = Item No. |
| `Variant Code` | [`Item Variant`](#item-variant) | Code ile eşleşir; Item No. = Item No. |
| `Transfer Order No.` | [`Transfer Header`](#transfer-header) | No. ile eşleşir |
| `Shipping Agent Code` | [`Shipping Agent`](20-genel.md#shipping-agent) | Code ile eşleşir |
| `Shipping Agent Service Code` | [`Shipping Agent Services`](20-genel.md#shipping-agent-services) | Code ile eşleşir; Shipping Agent Code = Shipping Agent Code |
| `In-Transit Code` | [`Location`](#location) | Code ile eşleşir |
| `Transfer-from Code` | [`Location`](#location) | Code ile eşleşir |
| `Transfer-to Code` | [`Location`](#location) | Code ile eşleşir |
| `Dimension Set ID` | [`Dimension Set Entry`](01-finans.md#dimension-set-entry) | Dimension Set ID ile eşleşir |
| `Item Category Code` | [`Item Category`](#item-category) | Code ile eşleşir |
| `Transfer-To Bin Code` | [`Bin`](09-depo.md#bin) | Code ile eşleşir; Location Code = Transfer-to Code; Item Filter = Item No.; Variant Filter = Variant Code |
| `Subc. Prod. Order No.` | [`Production Order`](10-uretim.md#production-order) | No. ile eşleşir |
| `Subc. Prod. Order Line No.` | [`Prod. Order Line`](10-uretim.md#prod-order-line) | Line No. ile eşleşir; Prod. Order No. = Subc. Prod. Order No. |
| `Subc. Prod. Ord. Comp Line No.` | [`Prod. Order Component`](10-uretim.md#prod-order-component) | Line No. ile eşleşir; Prod. Order No. = Subc. Prod. Order No.; Prod. Order Line No. = Subc. Prod. Order Line No. |
| `Subc. Routing No.` | [`Routing Header`](10-uretim.md#routing-header) | No. ile eşleşir |
| `Subc. Work Center No.` | [`Work Center`](10-uretim.md#work-center) | No. ile eşleşir |
| `Subc. Operation No.` | [`Prod. Order Routing Line`](10-uretim.md#prod-order-routing-line) | Operation No. ile eşleşir; Prod. Order No. = Subc. Prod. Order No.; Routing No. = Subc. Routing No. |

## Direct Trans. Header

Kaydedilmiş doğrudan transfer başlıkları

> Tablo numarası 5856. SQL adı: Business Central'da `[ŞİRKET ADI$Direct Trans_ Header$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$Direct Trans_ Header]`.

> Resmî eklentilerin eklediği alanlar listenin sonundadır; yalnızca eklenti kuruluysa bulunur. SQL'de sütun adının sonuna eklenti numarası gelir: Quality Management `$bc7b3891-f61b-4883-bbb3-384cdef88bec`; Subcontracting `$1f32a50d-0057-4b95-b5df-cc04d7e89470`.

**Birincil anahtar:** `No.`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `No.` | Code | 20 | Numara | 1 |
| `Transfer-from Code` | Code | 10 | Çıkış lokasyonu kodu | 2 |
| `Transfer-from Name` | Text | 100 | Çıkış lokasyonu: ad | 3 |
| `Transfer-from Name 2` | Text | 50 | Çıkış lokasyonu: adın devamı | 4 |
| `Transfer-from Address` | Text | 100 | Çıkış lokasyonu: adres | 5 |
| `Transfer-from Address 2` | Text | 50 | Çıkış lokasyonu: adresin devamı | 6 |
| `Transfer-from Post Code` | Code | 20 | Çıkış lokasyonu: posta kodu | 7 |
| `Transfer-from City` | Text | 30 | Çıkış lokasyonu: il/ilçe | 8 |
| `Transfer-from County` | Text | 30 | Çıkış lokasyonu: bölge/eyalet | 9 |
| `Trsf.-from Country/Region Code` | Code | 10 | Çıkış ülke/bölge kodu | 10 |
| `Transfer-to Code` | Code | 10 | Varış lokasyonu kodu | 11 |
| `Transfer-to Name` | Text | 100 | Varış lokasyonu: ad | 12 |
| `Transfer-to Name 2` | Text | 50 | Varış lokasyonu: adın devamı | 13 |
| `Transfer-to Address` | Text | 100 | Varış lokasyonu: adres | 14 |
| `Transfer-to Address 2` | Text | 50 | Varış lokasyonu: adresin devamı | 15 |
| `Transfer-to Post Code` | Code | 20 | Varış lokasyonu: posta kodu | 16 |
| `Transfer-to City` | Text | 30 | Varış lokasyonu: il/ilçe | 17 |
| `Transfer-to County` | Text | 30 | Varış lokasyonu: bölge/eyalet | 18 |
| `Trsf.-to Country/Region Code` | Code | 10 | Varış ülke/bölge kodu | 19 |
| `Transfer Order Date` | Date |  | Transfer siparişi tarihi | 20 |
| `Posting Date` | Date |  | Kayıt (muhasebeleştirme) tarihi | 21 |
| `Comment` | Boolean |  | Yorum var mı; FlowField, SQL'de yok, kaynağı Inventory Comment Line | 22 |
| `Shortcut Dimension 1 Code` | Code | 20 | 1. kısayol boyutu değeri kodu | 23 |
| `Shortcut Dimension 2 Code` | Code | 20 | 2. kısayol boyutu değeri kodu | 24 |
| `Transfer Order No.` | Code | 20 | Transfer siparişi numarası | 25 |
| `No. Series` | Code | 20 | Numara serisi | 26 |
| `Transfer-from Contact` | Text | 100 | Çıkış lokasyonu: ilgili kişi | 30 |
| `Transfer-to Contact` | Text | 100 | Varış lokasyonu: ilgili kişi | 31 |
| `External Document No.` | Code | 35 | Dış belge numarası | 32 |
| `Dimension Set ID` | Integer |  | Boyut kümesi numarası | 480 |
| `Qlty. Inspection No.` | Code | 20 | Kalite muayenesi numarası; Quality Management eklentisi | 20400 |
| `Qlty. Re-inspection No.` | Integer |  | Yeniden muayene numarası; Quality Management eklentisi | 20401 |
| `Subcontr. Purch. Order No.` | Code | 20 | Fason satınalma siparişi numarası; Subcontracting eklentisi | 20530 |
| `Subcontr. PO Line No.` | Integer |  | Fason satınalma siparişi satır numarası; Subcontracting eklentisi | 20531 |
| `Source ID` | Code | 20 | Kaynak belge numarası; Subcontracting eklentisi | 20536 |
| `Source Ref. No.` | Integer |  | Kaynak satır numarası; Subcontracting eklentisi | 20537 |
| `Source Type` | Enum |  | Kaynak türü; Subcontracting eklentisi | 20540 |
| `Return Order` | Boolean |  | İade siparişi mi; Subcontracting eklentisi | 20541 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `Transfer-from Code` | [`Location`](#location) | Code ile eşleşir |
| `Transfer-from Post Code` | [`Post Code`](20-genel.md#post-code) | anahtarla eşleşir |
| `Trsf.-from Country/Region Code` | [`Country/Region`](20-genel.md#countryregion) | Code ile eşleşir |
| `Transfer-to Code` | [`Location`](#location) | Code ile eşleşir |
| `Transfer-to Post Code` | [`Post Code`](20-genel.md#post-code) | anahtarla eşleşir |
| `Trsf.-to Country/Region Code` | [`Country/Region`](20-genel.md#countryregion) | Code ile eşleşir |
| `Shortcut Dimension 1 Code` | [`Dimension Value`](01-finans.md#dimension-value) | Code ile eşleşir; Global Dimension No. = 1 |
| `Shortcut Dimension 2 Code` | [`Dimension Value`](01-finans.md#dimension-value) | Code ile eşleşir; Global Dimension No. = 2 |
| `Transfer Order No.` | [`Transfer Header`](#transfer-header) | No. ile eşleşir |
| `No. Series` | [`No. Series`](20-genel.md#no-series) | Code ile eşleşir |
| `Dimension Set ID` | [`Dimension Set Entry`](01-finans.md#dimension-set-entry) | Dimension Set ID ile eşleşir |
| `Qlty. Inspection No.` | [`Qlty. Inspection Header`](26-kalite.md#qlty-inspection-header) | No. ile eşleşir |
| `Qlty. Re-inspection No.` | [`Qlty. Inspection Header`](26-kalite.md#qlty-inspection-header) | Re-inspection No. ile eşleşir; No. = Qlty. Inspection No. |

## Direct Trans. Line

Kaydedilmiş doğrudan transfer satırları

> Tablo numarası 5857. SQL adı: Business Central'da `[ŞİRKET ADI$Direct Trans_ Line$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$Direct Trans_ Line]`.

> Resmî eklentilerin eklediği alanlar listenin sonundadır; yalnızca eklenti kuruluysa bulunur. SQL'de sütun adının sonuna eklenti numarası gelir: Subcontracting `$1f32a50d-0057-4b95-b5df-cc04d7e89470`.

**Birincil anahtar:** `Document No.`, `Line No.`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Document No.` | Code | 20 | Belge numarası | 1 |
| `Line No.` | Integer |  | Satır numarası | 2 |
| `Item No.` | Code | 20 | Stok numarası | 3 |
| `Quantity` | Decimal |  | Miktar | 4 |
| `Unit of Measure` | Text | 50 | Ölçü birimi | 5 |
| `Description` | Text | 100 | Açıklama | 7 |
| `Shortcut Dimension 1 Code` | Code | 20 | 1. kısayol boyutu değeri kodu | 8 |
| `Shortcut Dimension 2 Code` | Code | 20 | 2. kısayol boyutu değeri kodu | 9 |
| `Gen. Prod. Posting Group` | Code | 20 | Genel ürün muhasebe grubu | 10 |
| `Inventory Posting Group` | Code | 20 | Stok muhasebe grubu | 11 |
| `Quantity (Base)` | Decimal |  | Miktar (temel birimde) | 12 |
| `Qty. per Unit of Measure` | Decimal |  | Ölçü birimindeki temel miktar | 14 |
| `Unit of Measure Code` | Code | 10 | Ölçü birimi kodu | 15 |
| `Gross Weight` | Decimal |  | Brüt ağırlık | 16 |
| `Net Weight` | Decimal |  | Net ağırlık | 17 |
| `Unit Volume` | Decimal |  | Birim hacim | 18 |
| `Variant Code` | Code | 10 | Varyant kodu | 21 |
| `Units per Parcel` | Decimal |  | Koli başına birim | 22 |
| `Description 2` | Text | 50 | Açıklamanın devamı | 23 |
| `Transfer Order No.` | Code | 20 | Transfer siparişi numarası | 24 |
| `Posting Date` | Date |  | Kayıt (muhasebeleştirme) tarihi | 25 |
| `Transfer-from Code` | Code | 10 | Çıkış lokasyonu kodu | 29 |
| `Transfer-to Code` | Code | 10 | Varış lokasyonu kodu | 30 |
| `Item Shpt. Entry No.` | Integer |  | Sevkiyatın stok hareketi numarası | 31 |
| `Item Rcpt. Entry No.` | Integer |  | Girişin stok hareketi numarası | 33 |
| `Dimension Set ID` | Integer |  | Boyut kümesi numarası | 480 |
| `Item Category Code` | Code | 20 | Stok kategorisi kodu | 5704 |
| `Transfer-from Bin Code` | Code | 20 | Çıkış lokasyonu: raf (bin) kodu | 7300 |
| `Transfer-To Bin Code` | Code | 20 | Varış rafı (bin) kodu | 7301 |
| `Subcontr. Purch. Order No.` | Code | 20 | Fason satınalma siparişi numarası; Subcontracting eklentisi | 20530 |
| `Subcontr. PO Line No.` | Integer |  | Fason satınalma siparişi satır numarası; Subcontracting eklentisi | 20531 |
| `Prod. Order No.` | Code | 20 | Üretim emri numarası; Subcontracting eklentisi | 20532 |
| `Prod. Order Line No.` | Integer |  | Üretim emri satır numarası; Subcontracting eklentisi | 20533 |
| `Prod. Order Comp. Line No.` | Integer |  | Üretim emri bileşen satırı numarası; Subcontracting eklentisi | 20534 |
| `Routing No.` | Code | 20 | Rota numarası; Subcontracting eklentisi | 20535 |
| `Routing Reference No.` | Integer |  | Rota referans numarası; Subcontracting eklentisi | 20536 |
| `Work Center No.` | Code | 20 | İş merkezi numarası; Subcontracting eklentisi | 20537 |
| `Operation No.` | Code | 10 | Operasyon numarası; Subcontracting eklentisi | 20538 |
| `Return Order` | Boolean |  | İade siparişi mi; Subcontracting eklentisi | 20539 |
| `Transfer WIP Item` | Boolean |  | Yarı mamul transferi; Subcontracting eklentisi | 20560 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `Item No.` | [`Item`](#item) | No. ile eşleşir |
| `Shortcut Dimension 1 Code` | [`Dimension Value`](01-finans.md#dimension-value) | Code ile eşleşir; Global Dimension No. = 1 |
| `Shortcut Dimension 2 Code` | [`Dimension Value`](01-finans.md#dimension-value) | Code ile eşleşir; Global Dimension No. = 2 |
| `Gen. Prod. Posting Group` | [`Gen. Product Posting Group`](01-finans.md#gen-product-posting-group) | Code ile eşleşir |
| `Inventory Posting Group` | [`Inventory Posting Group`](#inventory-posting-group) | Code ile eşleşir |
| `Unit of Measure Code` | [`Item Unit of Measure`](#item-unit-of-measure) | Code ile eşleşir; Item No. = Item No. |
| `Variant Code` | [`Item Variant`](#item-variant) | Code ile eşleşir; Item No. = Item No. |
| `Transfer Order No.` | [`Transfer Header`](#transfer-header) | No. ile eşleşir |
| `Transfer-from Code` | [`Location`](#location) | Code ile eşleşir |
| `Transfer-to Code` | [`Location`](#location) | Code ile eşleşir |
| `Dimension Set ID` | [`Dimension Set Entry`](01-finans.md#dimension-set-entry) | Dimension Set ID ile eşleşir |
| `Item Category Code` | [`Item Category`](#item-category) | Code ile eşleşir |
| `Transfer-from Bin Code` | [`Bin`](09-depo.md#bin) | Code ile eşleşir; Location Code = Transfer-from Code; Item Filter = Item No.; Variant Filter = Variant Code |
| `Transfer-To Bin Code` | [`Bin`](09-depo.md#bin) | Code ile eşleşir; Location Code = Transfer-to Code; Item Filter = Item No.; Variant Filter = Variant Code |
| `Prod. Order No.` | [`Production Order`](10-uretim.md#production-order) | No. ile eşleşir |
| `Prod. Order Line No.` | [`Prod. Order Line`](10-uretim.md#prod-order-line) | Line No. ile eşleşir; Prod. Order No. = Prod. Order No. |
| `Prod. Order Comp. Line No.` | [`Prod. Order Component`](10-uretim.md#prod-order-component) | Line No. ile eşleşir; Prod. Order No. = Prod. Order No.; Prod. Order Line No. = Prod. Order Line No. |
| `Routing No.` | [`Routing Header`](10-uretim.md#routing-header) | No. ile eşleşir |
| `Work Center No.` | [`Work Center`](10-uretim.md#work-center) | No. ile eşleşir |
| `Operation No.` | [`Prod. Order Routing Line`](10-uretim.md#prod-order-routing-line) | Operation No. ile eşleşir; Prod. Order No. = Prod. Order No.; Routing No. = Routing No. |

## Transfer Route

Lokasyonlar arası transfer rotaları

> Tablo numarası 5742. SQL adı: Business Central'da `[ŞİRKET ADI$Transfer Route$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$Transfer Route]`.

**Birincil anahtar:** `Transfer-from Code`, `Transfer-to Code`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Transfer-from Code` | Code | 10 | Çıkış lokasyonu kodu | 1 |
| `Transfer-to Code` | Code | 10 | Varış lokasyonu kodu | 2 |
| `In-Transit Code` | Code | 10 | Yoldaki stok lokasyonu kodu | 4 |
| `Shipping Agent Code` | Code | 10 | Nakliyeci kodu | 5 |
| `Shipping Agent Service Code` | Code | 10 | Nakliyeci hizmet kodu | 6 |
| `Direct Transfer` | Boolean |  | Doğrudan transfer | 7 |
| `Direct Transfer Posting` | Enum |  | Doğrudan transfer kaydı (0 boş, 10 Sevkiyat ve giriş, 20 Doğrudan transfer) | 8 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `Transfer-from Code` | [`Location`](#location) | Code ile eşleşir |
| `Transfer-to Code` | [`Location`](#location) | Code ile eşleşir |
| `In-Transit Code` | [`Location`](#location) | Code ile eşleşir |
| `Shipping Agent Code` | [`Shipping Agent`](20-genel.md#shipping-agent) | Code ile eşleşir |
| `Shipping Agent Service Code` | [`Shipping Agent Services`](20-genel.md#shipping-agent-services) | Code ile eşleşir; Shipping Agent Code = Shipping Agent Code |

## Invt. Document Header

Açık stok giriş ve çıkış belgesi başlıkları

> Tablo numarası 5850. SQL adı: Business Central'da `[ŞİRKET ADI$Invt_ Document Header$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$Invt_ Document Header]`.

**Birincil anahtar:** `Document Type`, `No.`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Document Type` | Enum |  | Belge türü (0 Mal girişi, 1 Sevkiyat) | 1 |
| `No.` | Code | 20 | Numara | 2 |
| `Posting Description` | Text | 100 | Kayıt açıklaması | 3 |
| `Document Date` | Date |  | Belge tarihi | 5 |
| `Posting Date` | Date |  | Kayıt (muhasebeleştirme) tarihi | 6 |
| `Location Code` | Code | 10 | Lokasyon (depo) kodu | 7 |
| `Shortcut Dimension 1 Code` | Code | 20 | 1. kısayol boyutu değeri kodu | 8 |
| `Shortcut Dimension 2 Code` | Code | 20 | 2. kısayol boyutu değeri kodu | 9 |
| `Language Code` | Code | 10 | Dil kodu | 10 |
| `Salesperson/Purchaser Code` | Code | 20 | Satış/satınalma temsilcisi kodu | 11 |
| `Receipt Comment` | Boolean |  | Giriş yorumu var; FlowField, SQL'de yok, kaynağı Inventory Comment Line | 12 |
| `Shipment Comment` | Boolean |  | Çıkış yorumu var; FlowField, SQL'de yok, kaynağı Inventory Comment Line | 13 |
| `No. Series` | Code | 20 | Numara serisi | 14 |
| `Posting No. Series` | Code | 20 | Kayıt numara serisi | 15 |
| `External Document No.` | Code | 35 | Dış belge numarası | 16 |
| `Whse. Adj. Bin Code` | Code | 20 | Depo düzeltme rafı kodu | 17 |
| `Posting No.` | Code | 20 | Oluşacak kayıtlı belge numarası | 20 |
| `Status` | Option |  | Durum (0 Açık, 1 Serbest bırakıldı) | 21 |
| `Gen. Bus. Posting Group` | Code | 20 | Genel iş muhasebe grubu | 23 |
| `No. Printed` | Integer |  | Yazdırılma sayısı | 27 |
| `Correction` | Boolean |  | Düzeltme kaydı (borç/alacak eksi tutarla) | 30 |
| `Format Region` | Text | 80 | Sayı ve tarih biçimi bölgesi | 31 |
| `Dimension Set ID` | Integer |  | Boyut kümesi numarası | 480 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `Location Code` | [`Location`](#location) | Code ile eşleşir |
| `Shortcut Dimension 1 Code` | [`Dimension Value`](01-finans.md#dimension-value) | Code ile eşleşir; Global Dimension No. = 1 |
| `Shortcut Dimension 2 Code` | [`Dimension Value`](01-finans.md#dimension-value) | Code ile eşleşir; Global Dimension No. = 2 |
| `Language Code` | [`Language`](20-genel.md#language) | Code ile eşleşir |
| `Salesperson/Purchaser Code` | [`Salesperson/Purchaser`](16-crm.md#salespersonpurchaser) | Code ile eşleşir |
| `No. Series` | [`No. Series`](20-genel.md#no-series) | Code ile eşleşir |
| `Posting No. Series` | [`No. Series`](20-genel.md#no-series) | Code ile eşleşir |
| `Whse. Adj. Bin Code` | [`Bin`](09-depo.md#bin) | Code ile eşleşir; Location Code = Location Code |
| `Gen. Bus. Posting Group` | [`Gen. Business Posting Group`](01-finans.md#gen-business-posting-group) | Code ile eşleşir |
| `Dimension Set ID` | [`Dimension Set Entry`](01-finans.md#dimension-set-entry) | Dimension Set ID ile eşleşir |

## Invt. Document Line

Açık stok giriş ve çıkış belgesi satırları

> Tablo numarası 5851. SQL adı: Business Central'da `[ŞİRKET ADI$Invt_ Document Line$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$Invt_ Document Line]`.

**Birincil anahtar:** `Document Type`, `Document No.`, `Line No.`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Document Type` | Enum |  | Belge türü (0 Mal girişi, 1 Sevkiyat) | 1 |
| `Line No.` | Integer |  | Satır numarası | 2 |
| `Item No.` | Code | 20 | Stok numarası | 3 |
| `Posting Date` | Date |  | Kayıt (muhasebeleştirme) tarihi | 4 |
| `Document Date` | Date |  | Belge tarihi | 5 |
| `Document No.` | Code | 20 | Belge numarası | 7 |
| `Description` | Text | 100 | Açıklama | 8 |
| `Location Code` | Code | 10 | Lokasyon (depo) kodu | 9 |
| `Inventory Posting Group` | Code | 20 | Stok muhasebe grubu | 10 |
| `Quantity` | Decimal |  | Miktar | 13 |
| `Unit Amount` | Decimal |  | Birim tutar | 16 |
| `Unit Cost` | Decimal |  | Birim maliyet | 17 |
| `Amount` | Decimal |  | Tutar | 18 |
| `Salespers./Purch. Code` | Code | 20 | Satış veya satınalma temsilcisi kodu | 23 |
| `Source Code` | Code | 10 | Kaynak kodu | 26 |
| `Applies-to Entry` | Integer |  | Kapattığı giriş hareketinin numarası | 29 |
| `Item Shpt. Entry No.` | Integer |  | Sevkiyatın stok hareketi numarası | 32 |
| `Shortcut Dimension 1 Code` | Code | 20 | 1. kısayol boyutu değeri kodu | 34 |
| `Shortcut Dimension 2 Code` | Code | 20 | 2. kısayol boyutu değeri kodu | 35 |
| `Indirect Cost %` | Decimal |  | Dolaylı maliyet (%) | 37 |
| `Gross Weight` | Decimal |  | Brüt ağırlık | 38 |
| `Net Weight` | Decimal |  | Net ağırlık | 39 |
| `Units per Parcel` | Decimal |  | Koli başına birim | 40 |
| `Unit Volume` | Decimal |  | Birim hacim | 41 |
| `Reason Code` | Code | 10 | Neden kodu | 42 |
| `Last Item Ledger Entry No.` | Integer |  | Son stok hareketi numarası | 55 |
| `Gen. Bus. Posting Group` | Code | 20 | Genel iş muhasebe grubu | 57 |
| `Gen. Prod. Posting Group` | Code | 20 | Genel ürün muhasebe grubu | 58 |
| `Posting No. Series` | Code | 20 | Kayıt numara serisi | 65 |
| `Unit Cost (ACY)` | Decimal |  | Birim maliyet, ek raporlama para biriminde | 72 |
| `Dimension Set ID` | Integer |  | Boyut kümesi numarası | 480 |
| `Variant Code` | Code | 10 | Varyant kodu | 5402 |
| `Bin Code` | Code | 20 | Raf (bin) kodu | 5403 |
| `Qty. per Unit of Measure` | Decimal |  | Ölçü birimindeki temel miktar | 5404 |
| `Qty. Rounding Precision` | Decimal |  | Miktar yuvarlama hassasiyeti | 5405 |
| `Qty. Rounding Precision (Base)` | Decimal |  | Miktar yuvarlama hassasiyeti (temel birimde) | 5406 |
| `Unit of Measure Code` | Code | 10 | Ölçü birimi kodu | 5407 |
| `Quantity (Base)` | Decimal |  | Miktar (temel birimde) | 5413 |
| `Reserved Quantity Inbnd.` | Decimal |  | Rezerve giriş miktarı; FlowField, SQL'de yok, kaynağı Reservation Entry | 5470 |
| `Reserved Quantity Outbnd.` | Decimal |  | Rezerve çıkış miktarı; FlowField, SQL'de yok, kaynağı Reservation Entry | 5471 |
| `Reserved Qty. Inbnd. (Base)` | Decimal |  | Rezerve giriş miktarı (temel birimde); FlowField, SQL'de yok, kaynağı Reservation Entry | 5472 |
| `Reserved Qty. Outbnd. (Base)` | Decimal |  | Rezerve çıkış miktarı (temel birimde); FlowField, SQL'de yok, kaynağı Reservation Entry | 5473 |
| `Item Category Code` | Code | 20 | Stok kategorisi kodu | 5704 |
| `Purchasing Code` | Code | 10 | Satınalma kodu | 5706 |
| `Item Reference No.` | Code | 50 | Ürün referans numarası | 5725 |
| `Item Reference Unit of Measure` | Code | 10 | Ürün referansının ölçü birimi | 5726 |
| `Item Reference Type` | Enum |  | Ürün referansı türü (0 boş, 1 Müşteri, 2 Satıcı, 3 Barkod) | 5727 |
| `Item Reference Type No.` | Code | 30 | Ürün referansı türünün numarası | 5728 |
| `Item Charge No.` | Code | 20 | Ek maliyet numarası | 5801 |
| `Applies-from Entry` | Integer |  | Kaynak alınan hareket numarası | 5807 |
| `Applied Amount` | Decimal |  | Eşleştirilen tutar | 5811 |
| `Update Standard Cost` | Boolean |  | Standart maliyeti güncelle | 5812 |
| `Amount (ACY)` | Decimal |  | Tutar, ek raporlama para biriminde | 5813 |
| `Applies-to Value Entry` | Integer |  | Uygulanacak değer hareketi | 5819 |
| `FA No.` | Code | 20 | Duran varlık numarası | 12450 |
| `FA Entry No.` | Integer |  | Duran varlık hareket numarası | 12451 |
| `Depreciation Book Code` | Code | 10 | Amortisman defteri kodu | 12452 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `Item No.` | [`Item`](#item) | No. ile eşleşir |
| `Location Code` | [`Location`](#location) | Code ile eşleşir |
| `Inventory Posting Group` | [`Inventory Posting Group`](#inventory-posting-group) | Code ile eşleşir |
| `Salespers./Purch. Code` | [`Salesperson/Purchaser`](16-crm.md#salespersonpurchaser) | Code ile eşleşir |
| `Source Code` | [`Source Code`](20-genel.md#source-code) | Code ile eşleşir |
| `Shortcut Dimension 1 Code` | [`Dimension Value`](01-finans.md#dimension-value) | Code ile eşleşir; Global Dimension No. = 1 |
| `Shortcut Dimension 2 Code` | [`Dimension Value`](01-finans.md#dimension-value) | Code ile eşleşir; Global Dimension No. = 2 |
| `Reason Code` | [`Reason Code`](20-genel.md#reason-code) | Code ile eşleşir |
| `Last Item Ledger Entry No.` | [`Item Ledger Entry`](#item-ledger-entry) | Entry No. ile eşleşir |
| `Gen. Bus. Posting Group` | [`Gen. Business Posting Group`](01-finans.md#gen-business-posting-group) | Code ile eşleşir |
| `Gen. Prod. Posting Group` | [`Gen. Product Posting Group`](01-finans.md#gen-product-posting-group) | Code ile eşleşir |
| `Posting No. Series` | [`No. Series`](20-genel.md#no-series) | Code ile eşleşir |
| `Dimension Set ID` | [`Dimension Set Entry`](01-finans.md#dimension-set-entry) | Dimension Set ID ile eşleşir |
| `Variant Code` | [`Item Variant`](#item-variant) | Code ile eşleşir; Item No. = Item No. |
| `Unit of Measure Code` | [`Item Unit of Measure`](#item-unit-of-measure) | Code ile eşleşir; Item No. = Item No. |
| `Item Category Code` | [`Item Category`](#item-category) | Code ile eşleşir |
| `Purchasing Code` | [`Purchasing`](#purchasing) | Code ile eşleşir |
| `Item Reference Unit of Measure` | [`Item Unit of Measure`](#item-unit-of-measure) | Code ile eşleşir; Item No. = Item No. |
| `Item Charge No.` | [`Item Charge`](#item-charge) | No. ile eşleşir |
| `FA No.` | [`Fixed Asset`](13-duran-varlik.md#fixed-asset) | No. ile eşleşir |
| `FA Entry No.` | [`FA Ledger Entry`](13-duran-varlik.md#fa-ledger-entry) | Entry No. ile eşleşir; Entry No. = FA Entry No. |
| `Depreciation Book Code` | [`FA Depreciation Book`](13-duran-varlik.md#fa-depreciation-book) | Depreciation Book Code ile eşleşir; FA No. = FA No. |

## Invt. Receipt Header

Kaydedilmiş stok girişi başlıkları

> Tablo numarası 5852. SQL adı: Business Central'da `[ŞİRKET ADI$Invt_ Receipt Header$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$Invt_ Receipt Header]`.

**Birincil anahtar:** `No.`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `No.` | Code | 20 | Numara | 2 |
| `Posting Description` | Text | 100 | Kayıt açıklaması | 3 |
| `Document Date` | Date |  | Belge tarihi | 5 |
| `Posting Date` | Date |  | Kayıt (muhasebeleştirme) tarihi | 6 |
| `Location Code` | Code | 10 | Lokasyon (depo) kodu | 7 |
| `Shortcut Dimension 1 Code` | Code | 20 | 1. kısayol boyutu değeri kodu | 8 |
| `Shortcut Dimension 2 Code` | Code | 20 | 2. kısayol boyutu değeri kodu | 9 |
| `Language Code` | Code | 10 | Dil kodu | 10 |
| `Purchaser Code` | Code | 20 | Satınalma temsilcisi kodu | 11 |
| `Comment` | Boolean |  | Yorum var mı; FlowField, SQL'de yok, kaynağı Inventory Comment Line | 12 |
| `No. Series` | Code | 20 | Numara serisi | 14 |
| `Posting No. Series` | Code | 20 | Kayıt numara serisi | 15 |
| `External Document No.` | Code | 35 | Dış belge numarası | 16 |
| `Posting No.` | Code | 10 | Oluşacak kayıtlı belge numarası | 20 |
| `Gen. Bus. Posting Group` | Code | 20 | Genel iş muhasebe grubu | 23 |
| `Receipt No.` | Code | 20 | Mal girişi numarası | 24 |
| `No. Printed` | Integer |  | Yazdırılma sayısı | 27 |
| `Correction` | Boolean |  | Düzeltme kaydı (borç/alacak eksi tutarla) | 30 |
| `Format Region` | Text | 80 | Sayı ve tarih biçimi bölgesi | 31 |
| `Dimension Set ID` | Integer |  | Boyut kümesi numarası | 480 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `Location Code` | [`Location`](#location) | Code ile eşleşir |
| `Shortcut Dimension 1 Code` | [`Dimension Value`](01-finans.md#dimension-value) | Code ile eşleşir; Global Dimension No. = 1 |
| `Shortcut Dimension 2 Code` | [`Dimension Value`](01-finans.md#dimension-value) | Code ile eşleşir; Global Dimension No. = 2 |
| `Language Code` | [`Language`](20-genel.md#language) | Code ile eşleşir |
| `Purchaser Code` | [`Salesperson/Purchaser`](16-crm.md#salespersonpurchaser) | Code ile eşleşir |
| `No. Series` | [`No. Series`](20-genel.md#no-series) | Code ile eşleşir |
| `Posting No. Series` | [`No. Series`](20-genel.md#no-series) | Code ile eşleşir |
| `Gen. Bus. Posting Group` | [`Gen. Business Posting Group`](01-finans.md#gen-business-posting-group) | Code ile eşleşir |
| `Dimension Set ID` | [`Dimension Set Entry`](01-finans.md#dimension-set-entry) | Dimension Set ID ile eşleşir |

## Invt. Receipt Line

Kaydedilmiş stok girişi satırları

> Tablo numarası 5853. SQL adı: Business Central'da `[ŞİRKET ADI$Invt_ Receipt Line$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$Invt_ Receipt Line]`.

**Birincil anahtar:** `Document No.`, `Line No.`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Line No.` | Integer |  | Satır numarası | 2 |
| `Item No.` | Code | 20 | Stok numarası | 3 |
| `Posting Date` | Date |  | Kayıt (muhasebeleştirme) tarihi | 4 |
| `Document Date` | Date |  | Belge tarihi | 5 |
| `Document No.` | Code | 20 | Belge numarası | 7 |
| `Description` | Text | 100 | Açıklama | 8 |
| `Location Code` | Code | 10 | Lokasyon (depo) kodu | 9 |
| `Inventory Posting Group` | Code | 20 | Stok muhasebe grubu | 10 |
| `Quantity` | Decimal |  | Miktar | 13 |
| `Unit Amount` | Decimal |  | Birim tutar | 16 |
| `Unit Cost` | Decimal |  | Birim maliyet | 17 |
| `Amount` | Decimal |  | Tutar | 18 |
| `Salespers./Purch. Code` | Code | 20 | Satış veya satınalma temsilcisi kodu | 23 |
| `Receipt No.` | Code | 20 | Mal girişi numarası | 24 |
| `Source Code` | Code | 10 | Kaynak kodu | 26 |
| `Applies-to Entry` | Integer |  | Kapattığı giriş hareketinin numarası | 29 |
| `Item Rcpt. Entry No.` | Integer |  | Girişin stok hareketi numarası | 31 |
| `Shortcut Dimension 1 Code` | Code | 20 | 1. kısayol boyutu değeri kodu | 34 |
| `Shortcut Dimension 2 Code` | Code | 20 | 2. kısayol boyutu değeri kodu | 35 |
| `Indirect Cost %` | Decimal |  | Dolaylı maliyet (%) | 37 |
| `Gross Weight` | Decimal |  | Brüt ağırlık | 38 |
| `Net Weight` | Decimal |  | Net ağırlık | 39 |
| `Units per Parcel` | Decimal |  | Koli başına birim | 40 |
| `Unit Volume` | Decimal |  | Birim hacim | 41 |
| `Reason Code` | Code | 10 | Neden kodu | 42 |
| `Last Item Ledger Entry No.` | Integer |  | Son stok hareketi numarası | 55 |
| `Gen. Bus. Posting Group` | Code | 20 | Genel iş muhasebe grubu | 57 |
| `Gen. Prod. Posting Group` | Code | 20 | Genel ürün muhasebe grubu | 58 |
| `Posting No. Series` | Code | 20 | Kayıt numara serisi | 65 |
| `Unit Cost (ACY)` | Decimal |  | Birim maliyet, ek raporlama para biriminde | 72 |
| `Dimension Set ID` | Integer |  | Boyut kümesi numarası | 480 |
| `Variant Code` | Code | 10 | Varyant kodu | 5402 |
| `Bin Code` | Code | 20 | Raf (bin) kodu | 5403 |
| `Qty. per Unit of Measure` | Decimal |  | Ölçü birimindeki temel miktar | 5404 |
| `Qty. Rounding Precision` | Decimal |  | Miktar yuvarlama hassasiyeti | 5405 |
| `Qty. Rounding Precision (Base)` | Decimal |  | Miktar yuvarlama hassasiyeti (temel birimde) | 5406 |
| `Unit of Measure Code` | Code | 10 | Ölçü birimi kodu | 5407 |
| `Quantity (Base)` | Decimal |  | Miktar (temel birimde) | 5413 |
| `Item Category Code` | Code | 20 | Stok kategorisi kodu | 5704 |
| `Purchasing Code` | Code | 10 | Satınalma kodu | 5706 |
| `Item Reference No.` | Code | 50 | Ürün referans numarası | 5725 |
| `Item Reference Unit of Measure` | Code | 10 | Ürün referansının ölçü birimi | 5726 |
| `Item Reference Type` | Enum |  | Ürün referansı türü (0 boş, 1 Müşteri, 2 Satıcı, 3 Barkod) | 5727 |
| `Item Reference Type No.` | Code | 30 | Ürün referansı türünün numarası | 5728 |
| `Applies-from Entry` | Integer |  | Kaynak alınan hareket numarası | 5807 |
| `Amount (ACY)` | Decimal |  | Tutar, ek raporlama para biriminde | 5813 |
| `Applies-to Value Entry` | Integer |  | Uygulanacak değer hareketi | 5819 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `Item No.` | [`Item`](#item) | No. ile eşleşir |
| `Location Code` | [`Location`](#location) | Code ile eşleşir |
| `Inventory Posting Group` | [`Inventory Posting Group`](#inventory-posting-group) | Code ile eşleşir |
| `Salespers./Purch. Code` | [`Salesperson/Purchaser`](16-crm.md#salespersonpurchaser) | Code ile eşleşir |
| `Source Code` | [`Source Code`](20-genel.md#source-code) | Code ile eşleşir |
| `Shortcut Dimension 1 Code` | [`Dimension Value`](01-finans.md#dimension-value) | Code ile eşleşir; Global Dimension No. = 1 |
| `Shortcut Dimension 2 Code` | [`Dimension Value`](01-finans.md#dimension-value) | Code ile eşleşir; Global Dimension No. = 2 |
| `Reason Code` | [`Reason Code`](20-genel.md#reason-code) | Code ile eşleşir |
| `Last Item Ledger Entry No.` | [`Item Ledger Entry`](#item-ledger-entry) | Entry No. ile eşleşir |
| `Gen. Bus. Posting Group` | [`Gen. Business Posting Group`](01-finans.md#gen-business-posting-group) | Code ile eşleşir |
| `Gen. Prod. Posting Group` | [`Gen. Product Posting Group`](01-finans.md#gen-product-posting-group) | Code ile eşleşir |
| `Posting No. Series` | [`No. Series`](20-genel.md#no-series) | Code ile eşleşir |
| `Dimension Set ID` | [`Dimension Set Entry`](01-finans.md#dimension-set-entry) | Dimension Set ID ile eşleşir |
| `Variant Code` | [`Item Variant`](#item-variant) | Code ile eşleşir; Item No. = Item No. |
| `Bin Code` | [`Bin`](09-depo.md#bin) | Code ile eşleşir; Location Code = Location Code; Item Filter = Item No.; Variant Filter = Variant Code |
| `Unit of Measure Code` | [`Item Unit of Measure`](#item-unit-of-measure) | Code ile eşleşir; Item No. = Item No. |
| `Item Category Code` | [`Item Category`](#item-category) | Code ile eşleşir |
| `Purchasing Code` | [`Purchasing`](#purchasing) | Code ile eşleşir |
| `Item Reference Unit of Measure` | [`Item Unit of Measure`](#item-unit-of-measure) | Code ile eşleşir; Item No. = Item No. |

## Invt. Shipment Header

Kaydedilmiş stok çıkışı başlıkları

> Tablo numarası 5854. SQL adı: Business Central'da `[ŞİRKET ADI$Invt_ Shipment Header$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$Invt_ Shipment Header]`.

**Birincil anahtar:** `No.`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `No.` | Code | 20 | Numara | 2 |
| `Posting Description` | Text | 100 | Kayıt açıklaması | 3 |
| `Document Date` | Date |  | Belge tarihi | 5 |
| `Posting Date` | Date |  | Kayıt (muhasebeleştirme) tarihi | 6 |
| `Location Code` | Code | 10 | Lokasyon (depo) kodu | 7 |
| `Shortcut Dimension 1 Code` | Code | 20 | 1. kısayol boyutu değeri kodu | 8 |
| `Shortcut Dimension 2 Code` | Code | 20 | 2. kısayol boyutu değeri kodu | 9 |
| `Language Code` | Code | 10 | Dil kodu | 10 |
| `Salesperson Code` | Code | 20 | Satış temsilcisi kodu | 11 |
| `Comment` | Boolean |  | Yorum var mı; FlowField, SQL'de yok, kaynağı Inventory Comment Line | 12 |
| `No. Series` | Code | 20 | Numara serisi | 14 |
| `Posting No. Series` | Code | 20 | Kayıt numara serisi | 15 |
| `External Document No.` | Code | 35 | Dış belge numarası | 16 |
| `Posting No.` | Code | 10 | Oluşacak kayıtlı belge numarası | 20 |
| `Gen. Bus. Posting Group` | Code | 20 | Genel iş muhasebe grubu | 23 |
| `Shipment No.` | Code | 20 | Sevkiyat numarası | 24 |
| `No. Printed` | Integer |  | Yazdırılma sayısı | 27 |
| `Correction` | Boolean |  | Düzeltme kaydı (borç/alacak eksi tutarla) | 30 |
| `Format Region` | Text | 80 | Sayı ve tarih biçimi bölgesi | 31 |
| `Dimension Set ID` | Integer |  | Boyut kümesi numarası | 480 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `Location Code` | [`Location`](#location) | Code ile eşleşir |
| `Shortcut Dimension 1 Code` | [`Dimension Value`](01-finans.md#dimension-value) | Code ile eşleşir; Global Dimension No. = 1 |
| `Shortcut Dimension 2 Code` | [`Dimension Value`](01-finans.md#dimension-value) | Code ile eşleşir; Global Dimension No. = 2 |
| `Language Code` | [`Language`](20-genel.md#language) | Code ile eşleşir |
| `Salesperson Code` | [`Salesperson/Purchaser`](16-crm.md#salespersonpurchaser) | Code ile eşleşir |
| `No. Series` | [`No. Series`](20-genel.md#no-series) | Code ile eşleşir |
| `Posting No. Series` | [`No. Series`](20-genel.md#no-series) | Code ile eşleşir |
| `Gen. Bus. Posting Group` | [`Gen. Business Posting Group`](01-finans.md#gen-business-posting-group) | Code ile eşleşir |
| `Dimension Set ID` | [`Dimension Set Entry`](01-finans.md#dimension-set-entry) | Dimension Set ID ile eşleşir |

## Invt. Shipment Line

Kaydedilmiş stok çıkışı satırları

> Tablo numarası 5855. SQL adı: Business Central'da `[ŞİRKET ADI$Invt_ Shipment Line$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$Invt_ Shipment Line]`.

**Birincil anahtar:** `Document No.`, `Line No.`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Line No.` | Integer |  | Satır numarası | 2 |
| `Item No.` | Code | 20 | Stok numarası | 3 |
| `Posting Date` | Date |  | Kayıt (muhasebeleştirme) tarihi | 4 |
| `Document Date` | Date |  | Belge tarihi | 5 |
| `Document No.` | Code | 20 | Belge numarası | 7 |
| `Description` | Text | 100 | Açıklama | 8 |
| `Location Code` | Code | 10 | Lokasyon (depo) kodu | 9 |
| `Inventory Posting Group` | Code | 20 | Stok muhasebe grubu | 10 |
| `Quantity` | Decimal |  | Miktar | 13 |
| `Unit Amount` | Decimal |  | Birim tutar | 16 |
| `Unit Cost` | Decimal |  | Birim maliyet | 17 |
| `Amount` | Decimal |  | Tutar | 18 |
| `Salespers./Purch. Code` | Code | 20 | Satış veya satınalma temsilcisi kodu | 23 |
| `Shipment No.` | Code | 20 | Sevkiyat numarası | 24 |
| `Source Code` | Code | 10 | Kaynak kodu | 26 |
| `Applies-to Entry` | Integer |  | Kapattığı giriş hareketinin numarası | 29 |
| `Item Shpt. Entry No.` | Integer |  | Sevkiyatın stok hareketi numarası | 32 |
| `Shortcut Dimension 1 Code` | Code | 20 | 1. kısayol boyutu değeri kodu | 34 |
| `Shortcut Dimension 2 Code` | Code | 20 | 2. kısayol boyutu değeri kodu | 35 |
| `Indirect Cost %` | Decimal |  | Dolaylı maliyet (%) | 37 |
| `Gross Weight` | Decimal |  | Brüt ağırlık | 38 |
| `Net Weight` | Decimal |  | Net ağırlık | 39 |
| `Units per Parcel` | Decimal |  | Koli başına birim | 40 |
| `Unit Volume` | Decimal |  | Birim hacim | 41 |
| `Reason Code` | Code | 10 | Neden kodu | 42 |
| `Last Item Ledger Entry No.` | Integer |  | Son stok hareketi numarası | 55 |
| `Gen. Bus. Posting Group` | Code | 20 | Genel iş muhasebe grubu | 57 |
| `Gen. Prod. Posting Group` | Code | 20 | Genel ürün muhasebe grubu | 58 |
| `Posting No. Series` | Code | 20 | Kayıt numara serisi | 65 |
| `Unit Cost (ACY)` | Decimal |  | Birim maliyet, ek raporlama para biriminde | 72 |
| `Dimension Set ID` | Integer |  | Boyut kümesi numarası | 480 |
| `Variant Code` | Code | 10 | Varyant kodu | 5402 |
| `Bin Code` | Code | 20 | Raf (bin) kodu | 5403 |
| `Qty. per Unit of Measure` | Decimal |  | Ölçü birimindeki temel miktar | 5404 |
| `Qty. Rounding Precision` | Decimal |  | Miktar yuvarlama hassasiyeti | 5405 |
| `Qty. Rounding Precision (Base)` | Decimal |  | Miktar yuvarlama hassasiyeti (temel birimde) | 5406 |
| `Unit of Measure Code` | Code | 10 | Ölçü birimi kodu | 5407 |
| `Quantity (Base)` | Decimal |  | Miktar (temel birimde) | 5413 |
| `Item Category Code` | Code | 20 | Stok kategorisi kodu | 5704 |
| `Purchasing Code` | Code | 10 | Satınalma kodu | 5706 |
| `Item Reference No.` | Code | 50 | Ürün referans numarası | 5725 |
| `Item Reference Unit of Measure` | Code | 10 | Ürün referansının ölçü birimi | 5726 |
| `Item Reference Type` | Enum |  | Ürün referansı türü (0 boş, 1 Müşteri, 2 Satıcı, 3 Barkod) | 5727 |
| `Item Reference Type No.` | Code | 30 | Ürün referansı türünün numarası | 5728 |
| `Applies-from Entry` | Integer |  | Kaynak alınan hareket numarası | 5807 |
| `Amount (ACY)` | Decimal |  | Tutar, ek raporlama para biriminde | 5813 |
| `Applies-to Value Entry` | Integer |  | Uygulanacak değer hareketi | 5819 |
| `FA No.` | Code | 20 | Duran varlık numarası | 12450 |
| `FA Entry No.` | Integer |  | Duran varlık hareket numarası | 12451 |
| `Depreciation Book Code` | Code | 10 | Amortisman defteri kodu | 12452 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `Item No.` | [`Item`](#item) | No. ile eşleşir |
| `Location Code` | [`Location`](#location) | Code ile eşleşir |
| `Inventory Posting Group` | [`Inventory Posting Group`](#inventory-posting-group) | Code ile eşleşir |
| `Salespers./Purch. Code` | [`Salesperson/Purchaser`](16-crm.md#salespersonpurchaser) | Code ile eşleşir |
| `Source Code` | [`Source Code`](20-genel.md#source-code) | Code ile eşleşir |
| `Shortcut Dimension 1 Code` | [`Dimension Value`](01-finans.md#dimension-value) | Code ile eşleşir; Global Dimension No. = 1 |
| `Shortcut Dimension 2 Code` | [`Dimension Value`](01-finans.md#dimension-value) | Code ile eşleşir; Global Dimension No. = 2 |
| `Reason Code` | [`Reason Code`](20-genel.md#reason-code) | Code ile eşleşir |
| `Last Item Ledger Entry No.` | [`Item Ledger Entry`](#item-ledger-entry) | Entry No. ile eşleşir |
| `Gen. Bus. Posting Group` | [`Gen. Business Posting Group`](01-finans.md#gen-business-posting-group) | Code ile eşleşir |
| `Gen. Prod. Posting Group` | [`Gen. Product Posting Group`](01-finans.md#gen-product-posting-group) | Code ile eşleşir |
| `Posting No. Series` | [`No. Series`](20-genel.md#no-series) | Code ile eşleşir |
| `Dimension Set ID` | [`Dimension Set Entry`](01-finans.md#dimension-set-entry) | Dimension Set ID ile eşleşir |
| `Variant Code` | [`Item Variant`](#item-variant) | Code ile eşleşir; Item No. = Item No. |
| `Bin Code` | [`Bin`](09-depo.md#bin) | Code ile eşleşir; Location Code = Location Code; Item Filter = Item No.; Variant Filter = Variant Code |
| `Unit of Measure Code` | [`Item Unit of Measure`](#item-unit-of-measure) | Code ile eşleşir; Item No. = Item No. |
| `Item Category Code` | [`Item Category`](#item-category) | Code ile eşleşir |
| `Purchasing Code` | [`Purchasing`](#purchasing) | Code ile eşleşir |
| `Item Reference Unit of Measure` | [`Item Unit of Measure`](#item-unit-of-measure) | Code ile eşleşir; Item No. = Item No. |
| `FA No.` | [`Fixed Asset`](13-duran-varlik.md#fixed-asset) | No. ile eşleşir |
| `FA Entry No.` | [`FA Ledger Entry`](13-duran-varlik.md#fa-ledger-entry) | Entry No. ile eşleşir; Entry No. = FA Entry No. |
| `Depreciation Book Code` | [`FA Depreciation Book`](13-duran-varlik.md#fa-depreciation-book) | Depreciation Book Code ile eşleşir; FA No. = FA No. |

## Phys. Inventory Ledger Entry

Sayım hareketleri

> Tablo numarası 281. SQL adı: Business Central'da `[ŞİRKET ADI$Phys_ Inventory Ledger Entry$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$Phys_ Inventory Ledger Entry]`.

**Birincil anahtar:** `Entry No.`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Entry No.` | Integer |  | Kayıt numarası | 1 |
| `Item No.` | Code | 20 | Stok numarası | 2 |
| `Posting Date` | Date |  | Kayıt (muhasebeleştirme) tarihi | 3 |
| `Entry Type` | Enum |  | Hareket türü (0 Alış, 1 Satış, 2 Artı düzeltme, 3 Eksi düzeltme, 4 Transfer, 5 Sarf, 6 Çıktı, 7 boş, 8 Montaj sarfı, 9 Montaj çıktısı) | 4 |
| `Document No.` | Code | 20 | Belge numarası | 6 |
| `Description` | Text | 100 | Açıklama | 7 |
| `Location Code` | Code | 10 | Lokasyon (depo) kodu | 8 |
| `Inventory Posting Group` | Code | 20 | Stok muhasebe grubu | 9 |
| `Quantity` | Decimal |  | Miktar | 12 |
| `Unit Amount` | Decimal |  | Birim tutar | 15 |
| `Unit Cost` | Decimal |  | Birim maliyet | 16 |
| `Amount` | Decimal |  | Tutar | 17 |
| `Item Register No.` | Integer |  | Stok kayıt defteri numarası | 20 |
| `SIFT Bucket No.` | Integer |  | Toplam (SIFT) kovası numarası | 21 |
| `Salespers./Purch. Code` | Code | 20 | Satış veya satınalma temsilcisi kodu | 22 |
| `User ID` | Code | 50 | Kullanıcı | 24 |
| `Source Code` | Code | 10 | Kaynak kodu | 25 |
| `Global Dimension 1 Code` | Code | 20 | 1. genel boyut değeri kodu | 33 |
| `Global Dimension 2 Code` | Code | 20 | 2. genel boyut değeri kodu | 34 |
| `Journal Batch Name` | Code | 10 | Günlük grubu adı | 45 |
| `Reason Code` | Code | 10 | Neden kodu | 46 |
| `Qty. (Calculated)` | Decimal |  | Hesaplanan miktar | 54 |
| `Qty. (Phys. Inventory)` | Decimal |  | Sayılan miktar | 55 |
| `Last Item Ledger Entry No.` | Integer |  | Son stok hareketi numarası | 56 |
| `Document Date` | Date |  | Belge tarihi | 60 |
| `External Document No.` | Code | 35 | Dış belge numarası | 61 |
| `No. Series` | Code | 20 | Numara serisi | 64 |
| `Dimension Set ID` | Integer |  | Boyut kümesi numarası | 480 |
| `Shortcut Dimension 3 Code` | Code | 20 | 3. kısayol boyutu değeri kodu; FlowField, SQL'de yok, kaynağı Dimension Set Entry | 481 |
| `Shortcut Dimension 4 Code` | Code | 20 | 4. kısayol boyutu değeri kodu; FlowField, SQL'de yok, kaynağı Dimension Set Entry | 482 |
| `Shortcut Dimension 5 Code` | Code | 20 | 5. kısayol boyutu değeri kodu; FlowField, SQL'de yok, kaynağı Dimension Set Entry | 483 |
| `Shortcut Dimension 6 Code` | Code | 20 | 6. kısayol boyutu değeri kodu; FlowField, SQL'de yok, kaynağı Dimension Set Entry | 484 |
| `Shortcut Dimension 7 Code` | Code | 20 | 7. kısayol boyutu değeri kodu; FlowField, SQL'de yok, kaynağı Dimension Set Entry | 485 |
| `Shortcut Dimension 8 Code` | Code | 20 | 8. kısayol boyutu değeri kodu; FlowField, SQL'de yok, kaynağı Dimension Set Entry | 486 |
| `Variant Code` | Code | 10 | Varyant kodu | 5402 |
| `Unit of Measure Code` | Code | 10 | Ölçü birimi kodu | 5407 |
| `Phys Invt Counting Period Code` | Code | 10 | Dönemsel sayım kodu | 7380 |
| `Phys Invt Counting Period Type` | Option |  | Sayım döneminin türü (0 boş, 1 Stok, 2 Stok tutma birimi) | 7381 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `Item No.` | [`Item`](#item) | No. ile eşleşir |
| `Location Code` | [`Location`](#location) | Code ile eşleşir |
| `Inventory Posting Group` | [`Inventory Posting Group`](#inventory-posting-group) | Code ile eşleşir |
| `Item Register No.` | [`Item Register`](#item-register) | No. ile eşleşir |
| `Salespers./Purch. Code` | [`Salesperson/Purchaser`](16-crm.md#salespersonpurchaser) | Code ile eşleşir |
| `User ID` | [`User`](30-platform.md#user) | User Name ile eşleşir |
| `Source Code` | [`Source Code`](20-genel.md#source-code) | Code ile eşleşir |
| `Global Dimension 1 Code` | [`Dimension Value`](01-finans.md#dimension-value) | Code ile eşleşir; Global Dimension No. = 1 |
| `Global Dimension 2 Code` | [`Dimension Value`](01-finans.md#dimension-value) | Code ile eşleşir; Global Dimension No. = 2 |
| `Reason Code` | [`Reason Code`](20-genel.md#reason-code) | Code ile eşleşir |
| `Last Item Ledger Entry No.` | [`Item Ledger Entry`](#item-ledger-entry) | Entry No. ile eşleşir |
| `No. Series` | [`No. Series`](20-genel.md#no-series) | Code ile eşleşir |
| `Dimension Set ID` | [`Dimension Set Entry`](01-finans.md#dimension-set-entry) | Dimension Set ID ile eşleşir |
| `Variant Code` | [`Item Variant`](#item-variant) | Code ile eşleşir; Item No. = Item No. |
| `Unit of Measure Code` | [`Item Unit of Measure`](#item-unit-of-measure) | Code ile eşleşir; Item No. = Item No. |
| `Phys Invt Counting Period Code` | [`Phys. Invt. Counting Period`](#phys-invt-counting-period) | Code ile eşleşir |

## Phys. Invt. Counting Period

Dönemsel sayım kodları

> Tablo numarası 7381. SQL adı: Business Central'da `[ŞİRKET ADI$Phys_ Invt_ Counting Period$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$Phys_ Invt_ Counting Period]`.

**Birincil anahtar:** `Code`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Code` | Code | 10 | Kod | 1 |
| `Description` | Text | 100 | Açıklama | 2 |
| `Count Frequency per Year` | Integer |  | Yıllık sayım sıklığı | 3 |

## Phys. Invt. Order Header

Sayım emri başlıkları

> Tablo numarası 5875. SQL adı: Business Central'da `[ŞİRKET ADI$Phys_ Invt_ Order Header$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$Phys_ Invt_ Order Header]`.

**Birincil anahtar:** `No.`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `No.` | Code | 20 | Numara | 1 |
| `Description` | Text | 100 | Açıklama | 10 |
| `Status` | Enum |  | Durum (0 Açık, 1 Bitti) | 11 |
| `Order Date` | Date |  | Sipariş tarihi | 20 |
| `Posting Date` | Date |  | Kayıt (muhasebeleştirme) tarihi | 21 |
| `Comment` | Boolean |  | Yorum var mı; FlowField, SQL'de yok, kaynağı Phys. Invt. Comment Line | 30 |
| `Person Responsible` | Code | 20 | Sorumlu kişi | 31 |
| `Reason Code` | Code | 10 | Neden kodu | 40 |
| `Gen. Bus. Posting Group` | Code | 20 | Genel iş muhasebe grubu | 41 |
| `Shortcut Dimension 1 Code` | Code | 20 | 1. kısayol boyutu değeri kodu | 50 |
| `Shortcut Dimension 2 Code` | Code | 20 | 2. kısayol boyutu değeri kodu | 51 |
| `Posting No. Series` | Code | 20 | Kayıt numara serisi | 60 |
| `No. Series` | Code | 20 | Numara serisi | 61 |
| `Posting No.` | Code | 20 | Oluşacak kayıtlı belge numarası | 64 |
| `Last Posting No.` | Code | 20 | Son kayıtlı belge numarası | 65 |
| `No. Finished Recordings` | Integer |  | Biten sayım tutanağı sayısı; FlowField, SQL'de yok, kaynağı Phys. Invt. Record Header | 71 |
| `Location Code` | Code | 10 | Lokasyon (depo) kodu | 110 |
| `Bin Code` | Code | 20 | Raf (bin) kodu | 111 |
| `Dimension Set ID` | Integer |  | Boyut kümesi numarası | 480 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `Person Responsible` | [`Employee`](14-insan-kaynaklari.md#employee) | No. ile eşleşir |
| `Reason Code` | [`Reason Code`](20-genel.md#reason-code) | Code ile eşleşir |
| `Gen. Bus. Posting Group` | [`Gen. Business Posting Group`](01-finans.md#gen-business-posting-group) | Code ile eşleşir |
| `Shortcut Dimension 1 Code` | [`Dimension Value`](01-finans.md#dimension-value) | Code ile eşleşir; Global Dimension No. = 1 |
| `Shortcut Dimension 2 Code` | [`Dimension Value`](01-finans.md#dimension-value) | Code ile eşleşir; Global Dimension No. = 2 |
| `Posting No. Series` | [`No. Series`](20-genel.md#no-series) | Code ile eşleşir |
| `No. Series` | [`No. Series`](20-genel.md#no-series) | Code ile eşleşir |
| `Last Posting No.` | [`Sales Invoice Header`](05-satis.md#sales-invoice-header) | No. ile eşleşir |
| `Location Code` | [`Location`](#location) | Code ile eşleşir |
| `Bin Code` | [`Bin`](09-depo.md#bin) | Code ile eşleşir; Location Code = Location Code |
| `Dimension Set ID` | [`Dimension Set Entry`](01-finans.md#dimension-set-entry) | Dimension Set ID ile eşleşir |

## Phys. Invt. Order Line

Sayım emri satırları

> Tablo numarası 5876. SQL adı: Business Central'da `[ŞİRKET ADI$Phys_ Invt_ Order Line$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$Phys_ Invt_ Order Line]`.

**Birincil anahtar:** `Document No.`, `Line No.`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Document No.` | Code | 20 | Belge numarası | 1 |
| `Line No.` | Integer |  | Satır numarası | 2 |
| `On Recording Lines` | Boolean |  | Sayım tutanağında var | 12 |
| `Item No.` | Code | 20 | Stok numarası | 20 |
| `Variant Code` | Code | 10 | Varyant kodu | 21 |
| `Location Code` | Code | 10 | Lokasyon (depo) kodu | 22 |
| `Bin Code` | Code | 20 | Raf (bin) kodu | 23 |
| `Description` | Text | 100 | Açıklama | 30 |
| `Description 2` | Text | 50 | Açıklamanın devamı | 31 |
| `Unit of Measure` | Text | 50 | Ölçü birimi | 32 |
| `Base Unit of Measure Code` | Code | 10 | Temel ölçü birimi kodu | 40 |
| `Qty. Expected (Base)` | Decimal |  | Beklenen miktar (temel birimde) | 50 |
| `Qty. Exp. Calculated` | Boolean |  | Beklenen miktar hesaplandı | 51 |
| `Use Item Tracking` | Boolean |  | Stok izleme kullan | 53 |
| `Qty. Exp. Tracking (Base)` | Decimal |  | İzlemeyle beklenen miktar (temel birimde); FlowField, SQL'de yok, kaynağı Exp. Invt. Order Tracking | 54 |
| `Last Item Ledger Entry No.` | Integer |  | Son stok hareketi numarası | 55 |
| `Unit Amount` | Decimal |  | Birim tutar | 60 |
| `Unit Cost` | Decimal |  | Birim maliyet | 62 |
| `No. Finished Rec.-Lines` | Integer |  | Biten sayım satırı sayısı | 70 |
| `Qty. Recorded (Base)` | Decimal |  | Sayılan miktar (temel birimde) | 71 |
| `Quantity (Base)` | Decimal |  | Miktar (temel birimde) | 72 |
| `Entry Type` | Option |  | Hareket türü (0 boş, 1 Artı düzeltme, 2 Eksi düzeltme) | 73 |
| `Pos. Qty. (Base)` | Decimal |  | Artı fark miktarı (temel birimde) | 74 |
| `Neg. Qty. (Base)` | Decimal |  | Eksi fark miktarı (temel birimde) | 75 |
| `Without Difference` | Boolean |  | Farkı yok | 76 |
| `Recorded Without Order` | Boolean |  | Emirde olmadan sayıldı | 80 |
| `Shortcut Dimension 1 Code` | Code | 20 | 1. kısayol boyutu değeri kodu | 90 |
| `Shortcut Dimension 2 Code` | Code | 20 | 2. kısayol boyutu değeri kodu | 91 |
| `Shelf No.` | Code | 10 | Raf numarası | 100 |
| `Gen. Bus. Posting Group` | Code | 20 | Genel iş muhasebe grubu | 110 |
| `Gen. Prod. Posting Group` | Code | 20 | Genel ürün muhasebe grubu | 111 |
| `Inventory Posting Group` | Code | 20 | Stok muhasebe grubu | 112 |
| `Dimension Set ID` | Integer |  | Boyut kümesi numarası | 480 |
| `Item Category Code` | Code | 20 | Stok kategorisi kodu | 5704 |
| `Item Reference No.` | Code | 50 | Ürün referans numarası | 5725 |
| `Item Reference Unit of Measure` | Code | 10 | Ürün referansının ölçü birimi | 5726 |
| `Item Reference Type` | Enum |  | Ürün referansı türü (0 boş, 1 Müşteri, 2 Satıcı, 3 Barkod) | 5727 |
| `Item Reference Type No.` | Code | 30 | Ürün referansı türünün numarası | 5728 |
| `Phys Invt Counting Period Code` | Code | 10 | Dönemsel sayım kodu | 7380 |
| `Phys Invt Counting Period Type` | Option |  | Sayım döneminin türü (0 boş, 1 Stok, 2 Stok tutma birimi) | 7381 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `Document No.` | [`Phys. Invt. Order Header`](#phys-invt-order-header) | No. ile eşleşir |
| `Item No.` | [`Item`](#item) | No. ile eşleşir |
| `Variant Code` | [`Item Variant`](#item-variant) | Code ile eşleşir; Item No. = Item No. |
| `Location Code` | [`Location`](#location) | Code ile eşleşir |
| `Bin Code` | [`Bin`](09-depo.md#bin) | Code ile eşleşir; Location Code = Location Code |
| `Base Unit of Measure Code` | [`Unit of Measure`](#unit-of-measure) | Code ile eşleşir |
| `Last Item Ledger Entry No.` | [`Item Ledger Entry`](#item-ledger-entry) | Entry No. ile eşleşir |
| `Shortcut Dimension 1 Code` | [`Dimension Value`](01-finans.md#dimension-value) | Code ile eşleşir; Global Dimension No. = 1 |
| `Shortcut Dimension 2 Code` | [`Dimension Value`](01-finans.md#dimension-value) | Code ile eşleşir; Global Dimension No. = 2 |
| `Gen. Bus. Posting Group` | [`Gen. Business Posting Group`](01-finans.md#gen-business-posting-group) | Code ile eşleşir |
| `Gen. Prod. Posting Group` | [`Gen. Product Posting Group`](01-finans.md#gen-product-posting-group) | Code ile eşleşir |
| `Inventory Posting Group` | [`Inventory Posting Group`](#inventory-posting-group) | Code ile eşleşir |
| `Dimension Set ID` | [`Dimension Set Entry`](01-finans.md#dimension-set-entry) | Dimension Set ID ile eşleşir |
| `Item Category Code` | [`Item Category`](#item-category) | Code ile eşleşir |
| `Item Reference Unit of Measure` | [`Item Unit of Measure`](#item-unit-of-measure) | Code ile eşleşir; Item No. = Item No. |
| `Phys Invt Counting Period Code` | [`Phys. Invt. Counting Period`](#phys-invt-counting-period) | Code ile eşleşir |

## Phys. Invt. Record Header

Sayım tutanağı başlıkları

> Tablo numarası 5877. SQL adı: Business Central'da `[ŞİRKET ADI$Phys_ Invt_ Record Header$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$Phys_ Invt_ Record Header]`.

**Birincil anahtar:** `Order No.`, `Recording No.`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Order No.` | Code | 20 | Sipariş numarası | 1 |
| `Recording No.` | Integer |  | Sayım tutanağı numarası | 2 |
| `Description` | Text | 100 | Açıklama | 10 |
| `Status` | Option |  | Durum (0 Açık, 1 Bitti) | 11 |
| `Comment` | Boolean |  | Yorum var mı; FlowField, SQL'de yok, kaynağı Phys. Invt. Comment Line | 30 |
| `Person Responsible` | Code | 20 | Sorumlu kişi | 31 |
| `Allow Recording Without Order` | Boolean |  | Emirde olmayan stokun sayımına izin ver | 40 |
| `Date Recorded` | Date |  | Sayım tarihi | 100 |
| `Time Recorded` | Time |  | Sayım saati | 101 |
| `Person Recorded` | Code | 20 | Sayımı yapan kişi | 102 |
| `Recorded by User ID` | Code | 50 | Sayımı giren kullanıcı | 103 |
| `Location Code` | Code | 10 | Lokasyon (depo) kodu | 110 |
| `Bin Code` | Code | 20 | Raf (bin) kodu | 111 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `Order No.` | [`Phys. Invt. Order Header`](#phys-invt-order-header) | No. ile eşleşir |
| `Person Responsible` | [`Employee`](14-insan-kaynaklari.md#employee) | No. ile eşleşir |
| `Person Recorded` | [`Employee`](14-insan-kaynaklari.md#employee) | No. ile eşleşir |
| `Recorded by User ID` | [`User`](30-platform.md#user) | User Name ile eşleşir |
| `Location Code` | [`Location`](#location) | Code ile eşleşir |
| `Bin Code` | [`Bin`](09-depo.md#bin) | Code ile eşleşir; Location Code = Location Code |

## Phys. Invt. Record Line

Sayım tutanağı satırları

> Tablo numarası 5878. SQL adı: Business Central'da `[ŞİRKET ADI$Phys_ Invt_ Record Line$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$Phys_ Invt_ Record Line]`.

**Birincil anahtar:** `Order No.`, `Recording No.`, `Line No.`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Order No.` | Code | 20 | Sipariş numarası | 1 |
| `Recording No.` | Integer |  | Sayım tutanağı numarası | 2 |
| `Line No.` | Integer |  | Satır numarası | 3 |
| `Order Line No.` | Integer |  | Sipariş satır numarası | 16 |
| `Recorded Without Order` | Boolean |  | Emirde olmadan sayıldı | 17 |
| `Item No.` | Code | 20 | Stok numarası | 20 |
| `Variant Code` | Code | 10 | Varyant kodu | 21 |
| `Location Code` | Code | 10 | Lokasyon (depo) kodu | 22 |
| `Bin Code` | Code | 20 | Raf (bin) kodu | 23 |
| `Description` | Text | 100 | Açıklama | 30 |
| `Description 2` | Text | 50 | Açıklamanın devamı | 31 |
| `Unit of Measure` | Text | 50 | Ölçü birimi | 32 |
| `Qty. Rounding Precision` | Decimal |  | Miktar yuvarlama hassasiyeti | 33 |
| `Qty. Rounding Precision (Base)` | Decimal |  | Miktar yuvarlama hassasiyeti (temel birimde) | 34 |
| `Unit of Measure Code` | Code | 10 | Ölçü birimi kodu | 40 |
| `Quantity` | Decimal |  | Miktar | 41 |
| `Quantity (Base)` | Decimal |  | Miktar (temel birimde) | 42 |
| `Qty. per Unit of Measure` | Decimal |  | Ölçü birimindeki temel miktar | 43 |
| `Recorded` | Boolean |  | Sayıldı | 45 |
| `Use Item Tracking` | Boolean |  | Stok izleme kullan | 53 |
| `Shelf No.` | Code | 10 | Raf numarası | 99 |
| `Date Recorded` | Date |  | Sayım tarihi | 100 |
| `Time Recorded` | Time |  | Sayım saati | 101 |
| `Person Recorded` | Code | 20 | Sayımı yapan kişi | 102 |
| `Recorded by User ID` | Code | 50 | Sayımı giren kullanıcı | 103 |
| `Serial No.` | Code | 50 | Seri numarası | 130 |
| `Lot No.` | Code | 50 | Lot numarası | 131 |
| `Package No.` | Code | 50 | Paket numarası | 132 |
| `Item Reference No.` | Code | 50 | Ürün referans numarası | 5725 |
| `Item Reference Unit of Measure` | Code | 10 | Ürün referansının ölçü birimi | 5726 |
| `Item Reference Type` | Enum |  | Ürün referansı türü (0 boş, 1 Müşteri, 2 Satıcı, 3 Barkod) | 5727 |
| `Item Reference Type No.` | Code | 30 | Ürün referansı türünün numarası | 5728 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `Order No.` | [`Phys. Invt. Record Header`](#phys-invt-record-header) | Order No. ile eşleşir |
| `Recording No.` | [`Phys. Invt. Record Header`](#phys-invt-record-header) | Recording No. ile eşleşir; Order No. = Order No. |
| `Order Line No.` | [`Phys. Invt. Order Line`](#phys-invt-order-line) | Line No. ile eşleşir; Document No. = Order No. |
| `Item No.` | [`Item`](#item) | No. ile eşleşir |
| `Variant Code` | [`Item Variant`](#item-variant) | Code ile eşleşir; Item No. = Item No. |
| `Location Code` | [`Location`](#location) | Code ile eşleşir |
| `Bin Code` | [`Bin`](09-depo.md#bin) | Code ile eşleşir; Location Code = Location Code |
| `Unit of Measure Code` | [`Item Unit of Measure`](#item-unit-of-measure) | Code ile eşleşir; Item No. = Item No. |
| `Person Recorded` | [`Employee`](14-insan-kaynaklari.md#employee) | No. ile eşleşir |
| `Recorded by User ID` | [`User`](30-platform.md#user) | User Name ile eşleşir |
| `Item Reference Unit of Measure` | [`Item Unit of Measure`](#item-unit-of-measure) | Code ile eşleşir; Item No. = Item No. |

## Item Tracking Code

Seri, lot ve paket izleme kuralları

> Tablo numarası 6502. SQL adı: Business Central'da `[ŞİRKET ADI$Item Tracking Code$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$Item Tracking Code]`.

**Birincil anahtar:** `Code`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Code` | Code | 10 | Kod | 1 |
| `Description` | Text | 100 | Açıklama | 2 |
| `Warranty Date Formula` | DateFormula |  | Garanti tarihi formülü | 3 |
| `Man. Warranty Date Entry Reqd.` | Boolean |  | Garanti tarihi elle girilmeli | 5 |
| `Man. Expir. Date Entry Reqd.` | Boolean |  | Son kullanma tarihi elle girilmeli | 6 |
| `Strict Expiration Posting` | Boolean |  | Son kullanma tarihini kayıtta sıkı denetle | 8 |
| `Use Expiration Dates` | Boolean |  | Son kullanma tarihi kullan | 9 |
| `SN Specific Tracking` | Boolean |  | Seri numarasıyla tam izleme | 11 |
| `SN Info. Inbound Must Exist` | Boolean |  | Girişte seri numarası kartı zorunlu | 13 |
| `SN Info. Outbound Must Exist` | Boolean |  | Çıkışta seri numarası kartı zorunlu | 14 |
| `SN Warehouse Tracking` | Boolean |  | Depoda seri numarası izleme | 15 |
| `SN Purchase Inbound Tracking` | Boolean |  | Seri numarası izleme: alış girişi | 21 |
| `SN Purchase Outbound Tracking` | Boolean |  | Seri numarası izleme: alış çıkışı | 22 |
| `SN Sales Inbound Tracking` | Boolean |  | Seri numarası izleme: satış girişi | 23 |
| `SN Sales Outbound Tracking` | Boolean |  | Seri numarası izleme: satış çıkışı | 24 |
| `SN Pos. Adjmt. Inb. Tracking` | Boolean |  | Seri numarası izleme: artı düzeltme girişi | 25 |
| `SN Pos. Adjmt. Outb. Tracking` | Boolean |  | Seri numarası izleme: artı düzeltme çıkışı | 26 |
| `SN Neg. Adjmt. Inb. Tracking` | Boolean |  | Seri numarası izleme: eksi düzeltme girişi | 27 |
| `SN Neg. Adjmt. Outb. Tracking` | Boolean |  | Seri numarası izleme: eksi düzeltme çıkışı | 28 |
| `SN Transfer Tracking` | Boolean |  | Seri numarası izleme: transfer | 29 |
| `Create SN Info on Posting` | Boolean |  | Kayıtta seri numarası kartı oluştur | 34 |
| `Lot Specific Tracking` | Boolean |  | Lot numarasıyla tam izleme | 41 |
| `Lot Info. Inbound Must Exist` | Boolean |  | Girişte lot kartı zorunlu | 43 |
| `Lot Info. Outbound Must Exist` | Boolean |  | Çıkışta lot kartı zorunlu | 44 |
| `Lot Warehouse Tracking` | Boolean |  | Depoda lot izleme | 45 |
| `Lot Purchase Inbound Tracking` | Boolean |  | Lot izleme: alış girişi | 51 |
| `Lot Purchase Outbound Tracking` | Boolean |  | Lot izleme: alış çıkışı | 52 |
| `Lot Sales Inbound Tracking` | Boolean |  | Lot izleme: satış girişi | 53 |
| `Lot Sales Outbound Tracking` | Boolean |  | Lot izleme: satış çıkışı | 54 |
| `Lot Pos. Adjmt. Inb. Tracking` | Boolean |  | Lot izleme: artı düzeltme girişi | 55 |
| `Lot Pos. Adjmt. Outb. Tracking` | Boolean |  | Lot izleme: artı düzeltme çıkışı | 56 |
| `Lot Neg. Adjmt. Inb. Tracking` | Boolean |  | Lot izleme: eksi düzeltme girişi | 57 |
| `Lot Neg. Adjmt. Outb. Tracking` | Boolean |  | Lot izleme: eksi düzeltme çıkışı | 58 |
| `Lot Transfer Tracking` | Boolean |  | Lot izleme: transfer | 59 |
| `Create Lot No. Info on posting` | Boolean |  | Kayıtta lot kartı oluştur | 64 |
| `Package Specific Tracking` | Boolean |  | Paket numarasıyla tam izleme | 70 |
| `Package Warehouse Tracking` | Boolean |  | Depoda paket izleme | 71 |
| `Package Info. Inb. Must Exist` | Boolean |  | Girişte paket kartı zorunlu | 73 |
| `Package Info. Outb. Must Exist` | Boolean |  | Çıkışta paket kartı zorunlu | 74 |
| `Package Purchase Inb. Tracking` | Boolean |  | Paket izleme: alış girişi | 75 |
| `Package Purch. Outb. Tracking` | Boolean |  | Paket izleme: alış çıkışı | 76 |
| `Package Sales Inbound Tracking` | Boolean |  | Paket izleme: satış girişi | 77 |
| `Package Sales Outb. Tracking` | Boolean |  | Paket izleme: satış çıkışı | 78 |
| `Package Pos. Inb. Tracking` | Boolean |  | Paket izleme: artı düzeltme girişi | 79 |
| `Package Pos. Outb. Tracking` | Boolean |  | Paket izleme: artı düzeltme çıkışı | 80 |
| `Package Neg. Inb. Tracking` | Boolean |  | Paket izleme: eksi düzeltme girişi | 81 |
| `Package Neg. Outb. Tracking` | Boolean |  | Paket izleme: eksi düzeltme çıkışı | 82 |
| `Package Transfer Tracking` | Boolean |  | Paket izleme: transfer | 83 |
| `SN Assembly Inbound Tracking` | Boolean |  | Seri numarası izleme: montaj girişi | 32 |
| `SN Assembly Outbound Tracking` | Boolean |  | Seri numarası izleme: montaj çıkışı | 33 |
| `Lot Assembly Inbound Tracking` | Boolean |  | Lot izleme: montaj girişi | 62 |
| `Lot Assembly Outbound Tracking` | Boolean |  | Lot izleme: montaj çıkışı | 63 |
| `Package Assembly Inb. Tracking` | Boolean |  | Paket izleme: montaj girişi | 86 |
| `Package Assembly Out. Tracking` | Boolean |  | Paket izleme: montaj çıkışı | 87 |
| `SN Manuf. Inbound Tracking` | Boolean |  | Seri numarası izleme: üretim girişi | 30 |
| `SN Manuf. Outbound Tracking` | Boolean |  | Seri numarası izleme: üretim çıkışı | 31 |
| `Lot Manuf. Inbound Tracking` | Boolean |  | Lot izleme: üretim girişi | 60 |
| `Lot Manuf. Outbound Tracking` | Boolean |  | Lot izleme: üretim çıkışı | 61 |
| `Package Manuf. Inb. Tracking` | Boolean |  | Paket izleme: üretim girişi | 84 |
| `Package Manuf. Outb. Tracking` | Boolean |  | Paket izleme: üretim çıkışı | 85 |

## Serial No. Information

Seri numarası kartları

> Tablo numarası 6504. SQL adı: Business Central'da `[ŞİRKET ADI$Serial No_ Information$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$Serial No_ Information]`.

> Resmî eklentilerin eklediği alanlar listenin sonundadır; yalnızca eklenti kuruluysa bulunur. SQL'de sütun adının sonuna eklenti numarası gelir: Quality Management `$bc7b3891-f61b-4883-bbb3-384cdef88bec`; Intrastat Core `$70912191-3c4c-49fc-a1de-bc6ea1ac9da6`.

**Birincil anahtar:** `Item No.`, `Variant Code`, `Serial No.`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Item No.` | Code | 20 | Stok numarası | 1 |
| `Variant Code` | Code | 10 | Varyant kodu | 2 |
| `Serial No.` | Code | 50 | Seri numarası | 3 |
| `Description` | Text | 100 | Açıklama | 10 |
| `Blocked` | Boolean |  | Bloke | 13 |
| `Comment` | Boolean |  | Yorum var mı; FlowField, SQL'de yok, kaynağı Item Tracking Comment | 14 |
| `Inventory` | Decimal |  | Eldeki stok; FlowField, SQL'de yok, kaynağı Item Ledger Entry | 20 |
| `Date Filter` | Date |  | Tarih süzgeci; FlowFilter, SQL'de yok | 21 |
| `Location Filter` | Code | 10 | Lokasyon süzgeci; FlowFilter, SQL'de yok | 22 |
| `Bin Filter` | Code | 20 | Raf (bin) süzgeci; FlowFilter, SQL'de yok | 23 |
| `Expired Inventory` | Decimal |  | Süresi dolan stok; FlowField, SQL'de yok, kaynağı Item Ledger Entry | 24 |
| `Qlty. Inspection Count` | Integer |  | Kalite muayenesi sayısı; FlowField, SQL'de yok, kaynağı Qlty. Inspection Header; Quality Management eklentisi | 20400 |
| `Country/Region Code` | Code | 10 | Ülke/bölge kodu; Intrastat Core eklentisi | 4810 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `Item No.` | [`Item`](#item) | No. ile eşleşir |
| `Variant Code` | [`Item Variant`](#item-variant) | Code ile eşleşir; Item No. = Item No. |
| `Country/Region Code` | [`Country/Region`](20-genel.md#countryregion) | Code ile eşleşir |

## Lot No. Information

Lot kartları

> Tablo numarası 6505. SQL adı: Business Central'da `[ŞİRKET ADI$Lot No_ Information$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$Lot No_ Information]`.

> Resmî eklentilerin eklediği alanlar listenin sonundadır; yalnızca eklenti kuruluysa bulunur. SQL'de sütun adının sonuna eklenti numarası gelir: Quality Management `$bc7b3891-f61b-4883-bbb3-384cdef88bec`; Intrastat Core `$70912191-3c4c-49fc-a1de-bc6ea1ac9da6`.

**Birincil anahtar:** `Item No.`, `Variant Code`, `Lot No.`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Item No.` | Code | 20 | Stok numarası | 1 |
| `Variant Code` | Code | 10 | Varyant kodu | 2 |
| `Lot No.` | Code | 50 | Lot numarası | 3 |
| `Description` | Text | 100 | Açıklama | 10 |
| `Test Quality` | Option |  | Kalite notu (0 boş, 1 İyi, 2 Ortalama, 3 Kötü) | 11 |
| `Certificate Number` | Code | 20 | Sertifika numarası | 12 |
| `Blocked` | Boolean |  | Bloke | 13 |
| `Comment` | Boolean |  | Yorum var mı; FlowField, SQL'de yok, kaynağı Item Tracking Comment | 14 |
| `Inventory` | Decimal |  | Eldeki stok; FlowField, SQL'de yok, kaynağı Item Ledger Entry | 20 |
| `Date Filter` | Date |  | Tarih süzgeci; FlowFilter, SQL'de yok | 21 |
| `Location Filter` | Code | 10 | Lokasyon süzgeci; FlowFilter, SQL'de yok | 22 |
| `Bin Filter` | Code | 20 | Raf (bin) süzgeci; FlowFilter, SQL'de yok | 23 |
| `Expired Inventory` | Decimal |  | Süresi dolan stok; FlowField, SQL'de yok, kaynağı Item Ledger Entry | 24 |
| `Qlty. Inspection Count` | Integer |  | Kalite muayenesi sayısı; FlowField, SQL'de yok, kaynağı Qlty. Inspection Header; Quality Management eklentisi | 20400 |
| `Country/Region Code` | Code | 10 | Ülke/bölge kodu; Intrastat Core eklentisi | 4810 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `Item No.` | [`Item`](#item) | No. ile eşleşir |
| `Variant Code` | [`Item Variant`](#item-variant) | Code ile eşleşir; Item No. = Item No. |
| `Country/Region Code` | [`Country/Region`](20-genel.md#countryregion) | Code ile eşleşir |

## Package No. Information

Paket kartları

> Tablo numarası 6515. SQL adı: Business Central'da `[ŞİRKET ADI$Package No_ Information$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$Package No_ Information]`.

> Resmî eklentilerin eklediği alanlar listenin sonundadır; yalnızca eklenti kuruluysa bulunur. SQL'de sütun adının sonuna eklenti numarası gelir: Quality Management `$bc7b3891-f61b-4883-bbb3-384cdef88bec`.

**Birincil anahtar:** `Item No.`, `Variant Code`, `Package No.`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Item No.` | Code | 20 | Stok numarası | 1 |
| `Variant Code` | Code | 10 | Varyant kodu | 2 |
| `Package No.` | Code | 50 | Paket numarası | 3 |
| `Country/Region Code` | Code | 10 | Ülke/bölge kodu | 5 |
| `Description` | Text | 100 | Açıklama | 10 |
| `Certificate Number` | Code | 20 | Sertifika numarası | 12 |
| `Blocked` | Boolean |  | Bloke | 13 |
| `Comment` | Boolean |  | Yorum var mı; FlowField, SQL'de yok, kaynağı Item Tracking Comment | 14 |
| `Inventory` | Decimal |  | Eldeki stok; FlowField, SQL'de yok, kaynağı Item Ledger Entry | 20 |
| `Date Filter` | Date |  | Tarih süzgeci; FlowFilter, SQL'de yok | 21 |
| `Location Filter` | Code | 10 | Lokasyon süzgeci; FlowFilter, SQL'de yok | 22 |
| `Bin Filter` | Code | 20 | Raf (bin) süzgeci; FlowFilter, SQL'de yok | 23 |
| `Expired Inventory` | Decimal |  | Süresi dolan stok; FlowField, SQL'de yok, kaynağı Item Ledger Entry | 24 |
| `Qlty. Inspection Count` | Integer |  | Kalite muayenesi sayısı; FlowField, SQL'de yok, kaynağı Qlty. Inspection Header; Quality Management eklentisi | 20400 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `Item No.` | [`Item`](#item) | No. ile eşleşir |
| `Variant Code` | [`Item Variant`](#item-variant) | Code ile eşleşir; Item No. = Item No. |
| `Country/Region Code` | [`Country/Region`](20-genel.md#countryregion) | Code ile eşleşir |

## Tracking Specification

Belge satırlarına girilen seri, lot ve paket bilgileri

> Tablo numarası 336. SQL adı: Business Central'da `[ŞİRKET ADI$Tracking Specification$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$Tracking Specification]`.

**Birincil anahtar:** `Entry No.`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Entry No.` | Integer |  | Kayıt numarası | 1 |
| `Item No.` | Code | 20 | Stok numarası | 2 |
| `Location Code` | Code | 10 | Lokasyon (depo) kodu | 3 |
| `Quantity (Base)` | Decimal |  | Miktar (temel birimde) | 4 |
| `Description` | Text | 100 | Açıklama | 7 |
| `Creation Date` | Date |  | Oluşturma tarihi | 8 |
| `Source Type` | Integer |  | Kaynak türü | 10 |
| `Source Subtype` | Option |  | Kaynak alt türü (belge türü) | 11 |
| `Source ID` | Code | 20 | Kaynak belge numarası | 12 |
| `Source Batch Name` | Code | 10 | Kaynak grup adı | 13 |
| `Source Prod. Order Line` | Integer |  | Kaynak üretim emri satırı | 14 |
| `Source Ref. No.` | Integer |  | Kaynak satır numarası | 15 |
| `Item Ledger Entry No.` | Integer |  | Stok hareketi numarası | 16 |
| `Transfer Item Entry No.` | Integer |  | Transfer stok hareketi numarası | 17 |
| `Receipt/Shipment No.` | Code | 20 | Giriş/sevkiyat numarası | 18 |
| `Serial No.` | Code | 50 | Seri numarası | 24 |
| `Positive` | Boolean |  | Artı tutarlı mı | 28 |
| `Qty. per Unit of Measure` | Decimal |  | Ölçü birimindeki temel miktar | 29 |
| `Qty. Rounding Precision (Base)` | Decimal |  | Miktar yuvarlama hassasiyeti (temel birimde) | 31 |
| `Appl.-to Item Entry` | Integer |  | Kapatılacak stok hareketi numarası | 38 |
| `Warranty Date` | Date |  | Garanti bitiş tarihi | 40 |
| `Expiration Date` | Date |  | Bitiş veya son kullanma tarihi | 41 |
| `Qty. to Handle (Base)` | Decimal |  | İşlenecek miktar (temel birimde) | 50 |
| `Qty. to Invoice (Base)` | Decimal |  | Faturalanacak miktar (temel birimde) | 51 |
| `Quantity Handled (Base)` | Decimal |  | İşlenen miktar (temel birimde) | 52 |
| `Quantity Invoiced (Base)` | Decimal |  | Faturalanan miktar (temel birimde) | 53 |
| `Qty. to Handle` | Decimal |  | İşlenecek miktar | 60 |
| `Qty. to Invoice` | Decimal |  | Faturalanacak miktar | 61 |
| `Buffer Status` | Option |  | Geçici durum bilgisi (0 boş, 1 Değiştir, 2 Ekle) | 70 |
| `Buffer Status2` | Option |  | İkinci geçici durum bilgisi (0 boş, 1 Son kullanma tarihi kilitli) | 71 |
| `Buffer Value1` | Decimal |  | Geçici değer 1 | 72 |
| `Buffer Value2` | Decimal |  | Geçici değer 2 | 73 |
| `Buffer Value3` | Decimal |  | Geçici değer 3 | 74 |
| `Buffer Value4` | Decimal |  | Geçici değer 4 | 75 |
| `Buffer Value5` | Decimal |  | Geçici değer 5 | 76 |
| `New Serial No.` | Code | 50 | Yeni seri numarası | 80 |
| `New Lot No.` | Code | 50 | Yeni lot numarası | 81 |
| `Prohibit Cancellation` | Boolean |  | İptali yasak | 900 |
| `Lot No.` | Code | 50 | Lot numarası | 5400 |
| `Variant Code` | Code | 10 | Varyant kodu | 5401 |
| `Bin Code` | Code | 20 | Raf (bin) kodu | 5402 |
| `Appl.-from Item Entry` | Integer |  | Kaynak stok hareketi numarası (iadede maliyet için) | 5811 |
| `Correction` | Boolean |  | Düzeltme kaydı (borç/alacak eksi tutarla) | 5817 |
| `New Expiration Date` | Date |  | Yeni son kullanma tarihi | 6505 |
| `Package No.` | Code | 50 | Paket numarası | 6515 |
| `New Package No.` | Code | 50 | Yeni paket numarası | 6516 |
| `Quantity actual Handled (Base)` | Decimal |  | Gerçekte işlenen miktar (temel birimde) | 7300 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `Item No.` | [`Item`](#item) | No. ile eşleşir |
| `Location Code` | [`Location`](#location) | Code ile eşleşir |
| `Item Ledger Entry No.` | [`Item Ledger Entry`](#item-ledger-entry) | Entry No. ile eşleşir |
| `Transfer Item Entry No.` | [`Item Ledger Entry`](#item-ledger-entry) | Entry No. ile eşleşir |
| `Variant Code` | [`Item Variant`](#item-variant) | Code ile eşleşir; Item No. = Item No. |
| `Bin Code` | [`Bin`](09-depo.md#bin) | Code ile eşleşir; Location Code = Location Code |

## Item Entry Relation

Stok hareketinin kaydedilmiş belge satırıyla bağı (izlemeli stoklar)

> Tablo numarası 6507. SQL adı: Business Central'da `[ŞİRKET ADI$Item Entry Relation$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$Item Entry Relation]`.

**Birincil anahtar:** `Item Entry No.`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Item Entry No.` | Integer |  | Stok hareketi numarası | 1 |
| `Source Type` | Integer |  | Kaynak türü | 10 |
| `Source Subtype` | Option |  | Kaynak alt türü (belge türü) | 11 |
| `Source ID` | Code | 20 | Kaynak belge numarası | 12 |
| `Source Batch Name` | Code | 10 | Kaynak grup adı | 13 |
| `Source Prod. Order Line` | Integer |  | Kaynak üretim emri satırı | 14 |
| `Source Ref. No.` | Integer |  | Kaynak satır numarası | 15 |
| `Serial No.` | Code | 50 | Seri numarası | 20 |
| `Lot No.` | Code | 50 | Lot numarası | 21 |
| `Order No.` | Code | 20 | Sipariş numarası | 30 |
| `Order Line No.` | Integer |  | Sipariş satır numarası | 31 |
| `Package No.` | Code | 50 | Paket numarası | 6515 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `Item Entry No.` | [`Item Ledger Entry`](#item-ledger-entry) | Entry No. ile eşleşir |

## Value Entry Relation

Değer hareketinin kaydedilmiş fatura satırıyla bağı (izlemeli stoklar)

> Tablo numarası 6508. SQL adı: Business Central'da `[ŞİRKET ADI$Value Entry Relation$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$Value Entry Relation]`.

**Birincil anahtar:** `Value Entry No.`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Value Entry No.` | Integer |  | Değer hareketi numarası | 1 |
| `Source RowId` | Text | 250 | Kaynak satırın metin kimliği | 11 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `Value Entry No.` | [`Value Entry`](#value-entry) | Entry No. ile eşleşir |

## G/L - Item Ledger Relation

Muhasebe kaydı ile değer hareketinin bağı

> Tablo numarası 5823. SQL adı: Business Central'da `[ŞİRKET ADI$G_L - Item Ledger Relation$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$G_L - Item Ledger Relation]`.

**Birincil anahtar:** `G/L Entry No.`, `Value Entry No.`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `G/L Entry No.` | Integer |  | Muhasebe kaydı numarası | 1 |
| `Value Entry No.` | Integer |  | Değer hareketi numarası | 2 |
| `G/L Register No.` | Integer |  | Genel muhasebe kayıt defteri numarası | 3 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `G/L Entry No.` | [`G/L Entry`](01-finans.md#gl-entry) | Entry No. ile eşleşir |
| `Value Entry No.` | [`Value Entry`](#value-entry) | Entry No. ile eşleşir |
| `G/L Register No.` | [`G/L Register`](01-finans.md#gl-register) | No. ile eşleşir |

## Post Value Entry to G/L

Muhasebeleşmeyi bekleyen değer hareketleri

> Tablo numarası 5811. SQL adı: Business Central'da `[ŞİRKET ADI$Post Value Entry to G_L$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$Post Value Entry to G_L]`.

**Birincil anahtar:** `Value Entry No.`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Value Entry No.` | Integer |  | Değer hareketi numarası | 1 |
| `Item No.` | Code | 20 | Stok numarası | 2 |
| `Posting Date` | Date |  | Kayıt (muhasebeleştirme) tarihi | 3 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `Value Entry No.` | [`Value Entry`](#value-entry) | Entry No. ile eşleşir |
| `Item No.` | [`Item`](#item) | No. ile eşleşir |

## Avg. Cost Adjmt. Entry Point

Ortalama maliyeti düzeltilecek stok ve tarihler

> Tablo numarası 5804. SQL adı: Business Central'da `[ŞİRKET ADI$Avg_ Cost Adjmt_ Entry Point$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$Avg_ Cost Adjmt_ Entry Point]`.

**Birincil anahtar:** `Item No.`, `Variant Code`, `Location Code`, `Valuation Date`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Item No.` | Code | 20 | Stok numarası | 1 |
| `Variant Code` | Code | 10 | Varyant kodu | 2 |
| `Location Code` | Code | 10 | Lokasyon (depo) kodu | 3 |
| `Valuation Date` | Date |  | Değerleme tarihi | 4 |
| `Cost Is Adjusted` | Boolean |  | Maliyeti düzeltildi | 5 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `Item No.` | [`Item`](#item) | No. ile eşleşir |
| `Variant Code` | [`Item Variant`](#item-variant) | Code ile eşleşir; Item No. = Item No. |
| `Location Code` | [`Location`](#location) | Code ile eşleşir |

## Inventory Adjmt. Entry (Order)

Üretim ve montaj emirlerinin maliyet düzeltme durumu

> Tablo numarası 5896. SQL adı: Business Central'da `[ŞİRKET ADI$Inventory Adjmt_ Entry (Order)$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$Inventory Adjmt_ Entry (Order)]`.

**Birincil anahtar:** `Order Type`, `Order No.`, `Order Line No.`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Order Type` | Enum |  | Emir türü (0 boş, 1 Üretim, 2 Transfer, 3 Servis, 4 Montaj) | 1 |
| `Order No.` | Code | 20 | Sipariş numarası | 2 |
| `Order Line No.` | Integer |  | Sipariş satır numarası | 3 |
| `Item No.` | Code | 20 | Stok numarası | 4 |
| `Indirect Cost %` | Decimal |  | Dolaylı maliyet (%) | 21 |
| `Overhead Rate` | Decimal |  | Genel gider oranı | 22 |
| `Cost is Adjusted` | Boolean |  | Maliyeti düzeltildi | 29 |
| `Allow Online Adjustment` | Boolean |  | Çevrimiçi maliyet düzeltmeye izin ver | 30 |
| `Unit Cost` | Decimal |  | Birim maliyet | 41 |
| `Direct Cost` | Decimal |  | Doğrudan maliyet | 42 |
| `Indirect Cost` | Decimal |  | Dolaylı maliyet | 43 |
| `Single-Level Material Cost` | Decimal |  | Tek düzey malzeme maliyeti | 44 |
| `Single-Level Capacity Cost` | Decimal |  | Tek düzey kapasite maliyeti | 45 |
| `Single-Level Subcontrd. Cost` | Decimal |  | Tek düzey fason maliyeti | 46 |
| `Single-Level Cap. Ovhd Cost` | Decimal |  | Tek düzey kapasite genel gideri | 47 |
| `Single-Level Mfg. Ovhd Cost` | Decimal |  | Tek düzey üretim genel gideri | 48 |
| `Direct Cost (ACY)` | Decimal |  | Doğrudan maliyet, ek raporlama para biriminde | 52 |
| `Indirect Cost (ACY)` | Decimal |  | Dolaylı maliyet, ek raporlama para biriminde | 53 |
| `Single-Lvl Material Cost (ACY)` | Decimal |  | Tek düzey malzeme maliyeti, ek raporlama para biriminde | 54 |
| `Single-Lvl Capacity Cost (ACY)` | Decimal |  | Tek düzey kapasite maliyeti, ek raporlama para biriminde | 55 |
| `Single-Lvl Subcontrd Cost(ACY)` | Decimal |  | Tek düzey fason maliyeti, ek raporlama para biriminde | 56 |
| `Single-Lvl Cap. Ovhd Cost(ACY)` | Decimal |  | Tek düzey kapasite genel gideri, ek raporlama para biriminde | 57 |
| `Single-Lvl Mfg. Ovhd Cost(ACY)` | Decimal |  | Tek düzey üretim genel gideri, ek raporlama para biriminde | 58 |
| `Completely Invoiced` | Boolean |  | Tamamı faturalandı | 61 |
| `Is Finished` | Boolean |  | Bitti | 62 |
| `Direct Cost Non-Inventory` | Decimal |  | Stok dışı doğrudan maliyet | 70 |
| `Direct Cost Non-Inv. (ACY)` | Decimal |  | Stok dışı doğrudan maliyet, ek raporlama para biriminde | 71 |
| `Single-Lvl Mat. Non-Invt. Cost` | Decimal |  | Tek düzey stok dışı malzeme maliyeti | 72 |
| `Single-Lvl Mat.NonInvCost(ACY)` | Decimal |  | Tek düzey stok dışı malzeme maliyeti, ek raporlama para biriminde | 73 |
| `Routing No.` | Code | 20 | Rota numarası | 7 |
| `Routing Reference No.` | Integer |  | Rota referans numarası | 8 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `Item No.` | [`Item`](#item) | No. ile eşleşir |
| `Routing No.` | [`Routing Header`](10-uretim.md#routing-header) | No. ile eşleşir |

## Item Budget Name

Satış ve satınalma bütçesi başlıkları

> Tablo numarası 7132. SQL adı: Business Central'da `[ŞİRKET ADI$Item Budget Name$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$Item Budget Name]`.

**Birincil anahtar:** `Analysis Area`, `Name`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Analysis Area` | Enum |  | Analiz alanı (0 Satış, 1 Alış, 2 Stok) | 1 |
| `Name` | Code | 10 | Ad | 2 |
| `Description` | Text | 80 | Açıklama | 3 |
| `Blocked` | Boolean |  | Bloke | 4 |
| `Budget Dimension 1 Code` | Code | 20 | 1. bütçe boyutu kodu | 5 |
| `Budget Dimension 2 Code` | Code | 20 | 2. bütçe boyutu kodu | 6 |
| `Budget Dimension 3 Code` | Code | 20 | 3. bütçe boyutu kodu | 7 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `Budget Dimension 1 Code` | [`Dimension`](01-finans.md#dimension) | Code ile eşleşir |
| `Budget Dimension 2 Code` | [`Dimension`](01-finans.md#dimension) | Code ile eşleşir |
| `Budget Dimension 3 Code` | [`Dimension`](01-finans.md#dimension) | Code ile eşleşir |

## Item Budget Entry

Satış ve satınalma bütçesi kayıtları

> Tablo numarası 7134. SQL adı: Business Central'da `[ŞİRKET ADI$Item Budget Entry$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$Item Budget Entry]`.

**Birincil anahtar:** `Entry No.`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Entry No.` | Integer |  | Kayıt numarası | 1 |
| `Analysis Area` | Enum |  | Analiz alanı (0 Satış, 1 Alış, 2 Stok) | 2 |
| `Budget Name` | Code | 10 | Bütçe adı | 3 |
| `Date` | Date |  | Tarih | 4 |
| `Item No.` | Code | 20 | Stok numarası | 5 |
| `Source Type` | Enum |  | Kaynak türü (0 boş, 1 Müşteri, 2 Satıcı, 3 Stok) | 6 |
| `Source No.` | Code | 20 | Kaynak numarası | 7 |
| `Description` | Text | 100 | Açıklama | 8 |
| `Quantity` | Decimal |  | Miktar | 9 |
| `Cost Amount` | Decimal |  | Maliyet tutarı | 10 |
| `Sales Amount` | Decimal |  | Satış tutarı | 11 |
| `User ID` | Code | 50 | Kullanıcı | 13 |
| `Location Code` | Code | 10 | Lokasyon (depo) kodu | 14 |
| `Global Dimension 1 Code` | Code | 20 | 1. genel boyut değeri kodu | 15 |
| `Global Dimension 2 Code` | Code | 20 | 2. genel boyut değeri kodu | 16 |
| `Budget Dimension 1 Code` | Code | 20 | 1. bütçe boyutu kodu | 17 |
| `Budget Dimension 2 Code` | Code | 20 | 2. bütçe boyutu kodu | 18 |
| `Budget Dimension 3 Code` | Code | 20 | 3. bütçe boyutu kodu | 19 |
| `Dimension Set ID` | Integer |  | Boyut kümesi numarası | 480 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `Budget Name` | [`Item Budget Name`](#item-budget-name) | Name ile eşleşir; Analysis Area = Analysis Area |
| `Item No.` | [`Item`](#item) | No. ile eşleşir |
| `Source No.` | [`Customer`](02-musteri.md#customer) | No. ile eşleşir; Source Type = Customer iken |
| `Source No.` | [`Vendor`](03-satici.md#vendor) | No. ile eşleşir; Source Type = Vendor iken |
| `Source No.` | [`Item`](#item) | No. ile eşleşir; Source Type = Item iken |
| `User ID` | [`User`](30-platform.md#user) | User Name ile eşleşir |
| `Location Code` | [`Location`](#location) | Code ile eşleşir |
| `Global Dimension 1 Code` | [`Dimension Value`](01-finans.md#dimension-value) | Code ile eşleşir; Global Dimension No. = 1 |
| `Global Dimension 2 Code` | [`Dimension Value`](01-finans.md#dimension-value) | Code ile eşleşir; Global Dimension No. = 2 |
| `Dimension Set ID` | [`Dimension Set Entry`](01-finans.md#dimension-set-entry) | Dimension Set ID ile eşleşir |

## Item Analysis View

Stok analizi görünümleri

> Tablo numarası 7152. SQL adı: Business Central'da `[ŞİRKET ADI$Item Analysis View$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$Item Analysis View]`.

**Birincil anahtar:** `Analysis Area`, `Code`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Analysis Area` | Enum |  | Analiz alanı (0 Satış, 1 Alış, 2 Stok) | 1 |
| `Code` | Code | 10 | Kod | 2 |
| `Name` | Text | 50 | Ad | 3 |
| `Last Entry No.` | Integer |  | Son işlenen kayıt numarası | 4 |
| `Last Budget Entry No.` | Integer |  | Son işlenen bütçe kaydı numarası | 5 |
| `Last Date Updated` | Date |  | Son güncelleme tarihi | 6 |
| `Update on Posting` | Boolean |  | Kayıt sırasında güncelle | 7 |
| `Blocked` | Boolean |  | Bloke | 8 |
| `Item Filter` | Code | 250 | Stok süzgeci | 9 |
| `Location Filter` | Code | 250 | Lokasyon süzgeci | 10 |
| `Starting Date` | Date |  | Başlangıç tarihi | 11 |
| `Date Compression` | Option |  | Tarih sıkıştırma dönemi (0 Yok, 1 Gün, 2 Hafta, 3 Ay, 4 Çeyrek, 5 Yıl, 6 Dönem) | 12 |
| `Dimension 1 Code` | Code | 20 | 1. boyut kodu | 13 |
| `Dimension 2 Code` | Code | 20 | 2. boyut kodu | 14 |
| `Dimension 3 Code` | Code | 20 | 3. boyut kodu | 15 |
| `Include Budgets` | Boolean |  | Bütçeleri içer | 17 |
| `Refresh When Unblocked` | Boolean |  | Bloke kalkınca yenile | 18 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `Item Filter` | [`Item`](#item) | No. ile eşleşir |
| `Location Filter` | [`Location`](#location) | Code ile eşleşir |
| `Dimension 1 Code` | [`Dimension`](01-finans.md#dimension) | Code ile eşleşir |
| `Dimension 2 Code` | [`Dimension`](01-finans.md#dimension) | Code ile eşleşir |
| `Dimension 3 Code` | [`Dimension`](01-finans.md#dimension) | Code ile eşleşir |

## Item Analysis View Entry

Stok analizi için özetlenen kayıtlar

> Tablo numarası 7154. SQL adı: Business Central'da `[ŞİRKET ADI$Item Analysis View Entry$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$Item Analysis View Entry]`.

**Birincil anahtar:** `Analysis Area`, `Analysis View Code`, `Item No.`, `Item Ledger Entry Type`, `Entry Type`, `Source Type`, `Source No.`, `Dimension 1 Value Code`, `Dimension 2 Value Code`, `Dimension 3 Value Code`, `Location Code`, `Posting Date`, `Entry No.`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Analysis Area` | Enum |  | Analiz alanı (0 Satış, 1 Alış, 2 Stok) | 1 |
| `Analysis View Code` | Code | 10 | Analiz görünümü kodu | 2 |
| `Item No.` | Code | 20 | Stok numarası | 3 |
| `Source Type` | Enum |  | Kaynak türü (0 boş, 1 Müşteri, 2 Satıcı, 3 Stok) | 4 |
| `Source No.` | Code | 20 | Kaynak numarası | 5 |
| `Location Code` | Code | 10 | Lokasyon (depo) kodu | 8 |
| `Dimension 1 Value Code` | Code | 20 | 1. boyut değeri kodu | 9 |
| `Dimension 2 Value Code` | Code | 20 | 2. boyut değeri kodu | 10 |
| `Dimension 3 Value Code` | Code | 20 | 3. boyut değeri kodu | 11 |
| `Posting Date` | Date |  | Kayıt (muhasebeleştirme) tarihi | 12 |
| `Entry No.` | Integer |  | Kayıt numarası | 13 |
| `Item Ledger Entry Type` | Enum |  | Stok hareketi türü (0 Alış, 1 Satış, 2 Artı düzeltme, 3 Eksi düzeltme, 4 Transfer, 5 Sarf, 6 Çıktı, 7 boş, 8 Montaj sarfı, 9 Montaj çıktısı) | 14 |
| `Entry Type` | Enum |  | Hareket türü (0 Doğrudan maliyet, 1 Yeniden değerleme, 2 Yuvarlama, 3 Dolaylı maliyet, 4 Sapma, 5 Toplam, 10 Stok dışı doğrudan maliyet) | 15 |
| `Invoiced Quantity` | Decimal |  | Faturalanan miktar | 21 |
| `Sales Amount (Actual)` | Decimal |  | Satış tutarı (gerçekleşen) | 22 |
| `Cost Amount (Actual)` | Decimal |  | Maliyet tutarı (gerçekleşen) | 23 |
| `Cost Amount (Non-Invtbl.)` | Decimal |  | Stoklanmayan maliyet tutarı | 24 |
| `Quantity` | Decimal |  | Miktar | 31 |
| `Sales Amount (Expected)` | Decimal |  | Satış tutarı (beklenen) | 32 |
| `Cost Amount (Expected)` | Decimal |  | Maliyet tutarı (beklenen) | 33 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `Analysis View Code` | [`Item Analysis View`](#item-analysis-view) | Code ile eşleşir; Analysis Area = Analysis Area; Code = Analysis View Code |
| `Item No.` | [`Item`](#item) | No. ile eşleşir |
| `Source No.` | [`Customer`](02-musteri.md#customer) | No. ile eşleşir; Source Type = Customer iken |
| `Source No.` | [`Vendor`](03-satici.md#vendor) | No. ile eşleşir; Source Type = Vendor iken |
| `Source No.` | [`Item`](#item) | No. ile eşleşir; Source Type = Item iken |
| `Location Code` | [`Location`](#location) | Code ile eşleşir |

## Tariff Number

Gümrük tarife numaraları (GTİP)

> Tablo numarası 260. SQL adı: Business Central'da `[ŞİRKET ADI$Tariff Number$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$Tariff Number]`.

> Resmî eklentilerin eklediği alanlar listenin sonundadır; yalnızca eklenti kuruluysa bulunur. SQL'de sütun adının sonuna eklenti numarası gelir: Intrastat Core `$70912191-3c4c-49fc-a1de-bc6ea1ac9da6`.

**Birincil anahtar:** `No.`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `No.` | Code | 20 | Numara | 1 |
| `Description` | Text | 100 | Açıklama | 2 |
| `Supplementary Units` | Boolean |  | Ek ölçü birimi istenir | 3 |
| `Suppl. Conversion Factor` | Decimal |  | Ek ölçü birimi çevrim katsayısı; Intrastat Core eklentisi | 4810 |
| `Suppl. Unit of Measure` | Text | 10 | Ek ölçü birimi; Intrastat Core eklentisi | 4811 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `Suppl. Unit of Measure` | [`Unit of Measure`](#unit-of-measure) | Code ile eşleşir |

## Unit of Measure

Ölçü birimleri

> Tablo numarası 204. SQL adı: Business Central'da `[ŞİRKET ADI$Unit of Measure$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$Unit of Measure]`.

**Birincil anahtar:** `Code`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Code` | Code | 10 | Kod | 1 |
| `Description` | Text | 50 | Açıklama | 2 |
| `International Standard Code` | Code | 10 | Uluslararası standart kodu | 3 |
| `Symbol` | Text | 10 | Simge | 4 |
| `Last Modified Date Time` | DateTime |  | Son değişiklik tarihi ve saati | 5 |
| `Coupled to Dataverse` | Boolean |  | Dataverse ile eşlendi; FlowField, SQL'de yok, kaynağı CRM Integration Record | 721 |

## Unit of Measure Translation

Ölçü birimi açıklamalarının çevirileri

> Tablo numarası 5402. SQL adı: Business Central'da `[ŞİRKET ADI$Unit of Measure Translation$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$Unit of Measure Translation]`.

**Birincil anahtar:** `Code`, `Language Code`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Code` | Code | 10 | Kod | 1 |
| `Language Code` | Code | 10 | Dil kodu | 2 |
| `Description` | Text | 50 | Açıklama | 3 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `Code` | [`Unit of Measure`](#unit-of-measure) | Code ile eşleşir |
| `Language Code` | [`Language`](20-genel.md#language) | Code ile eşleşir |

## Item Attribute Translation

Stok özelliği adlarının çevirileri

> Tablo numarası 7502. SQL adı: Business Central'da `[ŞİRKET ADI$Item Attribute Translation$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$Item Attribute Translation]`.

**Birincil anahtar:** `Attribute ID`, `Language Code`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Attribute ID` | Integer |  | Özellik numarası | 1 |
| `Language Code` | Code | 10 | Dil kodu | 2 |
| `Name` | Text | 250 | Ad | 3 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `Attribute ID` | [`Item Attribute`](#item-attribute) | ID ile eşleşir |
| `Language Code` | [`Language`](20-genel.md#language) | Code ile eşleşir |

## Item Attr. Value Translation

Stok özelliği değerlerinin çevirileri

> Tablo numarası 7503. SQL adı: Business Central'da `[ŞİRKET ADI$Item Attr_ Value Translation$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$Item Attr_ Value Translation]`.

**Birincil anahtar:** `Attribute ID`, `ID`, `Language Code`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Attribute ID` | Integer |  | Özellik numarası | 1 |
| `ID` | Integer |  | Kimlik numarası | 2 |
| `Language Code` | Code | 10 | Dil kodu | 4 |
| `Name` | Text | 250 | Ad | 5 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `Language Code` | [`Language`](20-genel.md#language) | Code ile eşleşir |

## Item Var. Attr. Value Mapping

Stok varyantına bağlanan özellik değerleri

> Tablo numarası 7507. SQL adı: Business Central'da `[ŞİRKET ADI$Item Var_ Attr_ Value Mapping$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$Item Var_ Attr_ Value Mapping]`.

**Birincil anahtar:** `Item No.`, `Variant Code`, `Item Attribute ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Item No.` | Code | 20 | Stok numarası | 1 |
| `Variant Code` | Code | 10 | Varyant kodu | 2 |
| `Item Attribute ID` | Integer |  | Stok özelliği numarası | 3 |
| `Item Attribute Value ID` | Integer |  | Stok özelliği değeri numarası | 4 |
| `Inherited-From Table ID` | Integer |  | Değerin devralındığı tablo numarası | 8 |
| `Inherited-From Key Value` | Code | 20 | Değerin devralındığı kaydın anahtarı | 9 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `Item No.` | [`Item`](#item) | No. ile eşleşir |
| `Variant Code` | [`Item Variant`](#item-variant) | Code ile eşleşir; Item No. = Item No. |
| `Item Attribute ID` | [`Item Attribute`](#item-attribute) | ID ile eşleşir |
| `Item Attribute Value ID` | [`Item Attribute Value`](#item-attribute-value) | ID ile eşleşir |

## Substitution Condition

İkame ürün kullanım koşulları

> Tablo numarası 5716. SQL adı: Business Central'da `[ŞİRKET ADI$Substitution Condition$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$Substitution Condition]`.

**Birincil anahtar:** `Type`, `No.`, `Variant Code`, `Substitute Type`, `Substitute No.`, `Substitute Variant Code`, `Line No.`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `No.` | Code | 20 | Numara | 1 |
| `Variant Code` | Code | 10 | Varyant kodu | 2 |
| `Substitute No.` | Code | 20 | İkame numarası | 3 |
| `Substitute Variant Code` | Code | 10 | İkamenin varyant kodu | 4 |
| `Line No.` | Integer |  | Satır numarası | 5 |
| `Condition` | Text | 80 | Koşul | 6 |
| `Type` | Enum |  | Tür (0 Stok, 1 Katalog ürünü) | 100 |
| `Substitute Type` | Enum |  | İkame türü (0 Stok, 1 Katalog ürünü) | 101 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `No.` | [`Item Substitution`](#item-substitution) | No. ile eşleşir; No. = No. |
| `Variant Code` | [`Item Substitution`](#item-substitution) | Variant Code ile eşleşir; No. = No.; Variant Code = Variant Code |
| `Substitute No.` | [`Item Substitution`](#item-substitution) | Substitute No. ile eşleşir; No. = No.; Variant Code = Variant Code; Substitute No. = Substitute No. |
| `Substitute Variant Code` | [`Item Substitution`](#item-substitution) | Substitute Variant Code ile eşleşir; No. = No.; Variant Code = Variant Code; Substitute No. = Substitute No.; Substitute Variant Code = Substitute Variant Code |

## Nonstock Item Setup

Katalog ürününden stok numarası oluşturma ayarı (tek satır)

> Tablo numarası 5719. SQL adı: Business Central'da `[ŞİRKET ADI$Nonstock Item Setup$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$Nonstock Item Setup]`.

**Birincil anahtar:** `Primary Key`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Primary Key` | Code | 10 | Birincil anahtar (tabloda tek satır vardır, değeri boştur) | 1 |
| `No. Format` | Enum |  | Stok numarasının oluşturulma biçimi (0 Satıcının ürün numarası, 1 Üretici + satıcı stok no, 2 Satıcı stok no + üretici, 3 Kayıt numarası, 4 Stok numara serisi) | 2 |
| `No. Format Separator` | Code | 1 | Numara parçaları arasındaki ayırıcı | 3 |

## Unit Group

Dataverse'e eşlenen ölçü birimi grupları

> Tablo numarası 5400. SQL adı: Business Central'da `[ŞİRKET ADI$Unit Group$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$Unit Group]`.

**Birincil anahtar:** `Source Type`, `Source Id`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Source Type` | Enum |  | Kaynak türü (0 Stok, 1 Kaynak) | 1 |
| `Source Id` | Guid |  | Kaynak kaydının SystemId değeri | 2 |
| `Source No.` | Code | 20 | Kaynak numarası | 3 |
| `Coupled to Dataverse` | Boolean |  | Dataverse ile eşlendi; FlowField, SQL'de yok, kaynağı CRM Integration Record | 721 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `Source Id` | [`Item`](#item) | SystemId ile eşleşir; Source Type = Item iken |
| `Source Id` | [`Resource`](12-proje-kaynak.md#resource) | SystemId ile eşleşir |
| `Source No.` | [`Item`](#item) | No. ile eşleşir; Source Type = Item iken |
| `Source No.` | [`Resource`](12-proje-kaynak.md#resource) | No. ile eşleşir |

## Item Application Entry History

Silinen veya değişen stok kapamalarının geçmişi

> Tablo numarası 343. SQL adı: Business Central'da `[ŞİRKET ADI$Item Application Entry History$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$Item Application Entry History]`.

**Birincil anahtar:** `Primary Entry No.`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Entry No.` | Integer |  | Kayıt numarası | 1 |
| `Item Ledger Entry No.` | Integer |  | Stok hareketi numarası | 2 |
| `Inbound Item Entry No.` | Integer |  | Giriş hareketi numarası | 3 |
| `Outbound Item Entry No.` | Integer |  | Çıkış hareketi numarası | 4 |
| `Primary Entry No.` | Integer |  | Özgün kapama kaydının numarası | 9 |
| `Quantity` | Decimal |  | Miktar | 11 |
| `Posting Date` | Date |  | Kayıt (muhasebeleştirme) tarihi | 21 |
| `Transferred-from Entry No.` | Integer |  | Transferin çıktığı hareket numarası | 23 |
| `Creation Date` | DateTime |  | Oluşturma tarihi | 25 |
| `Created By User` | Code | 50 | Oluşturan kullanıcı | 26 |
| `Last Modified Date` | DateTime |  | Son değişiklik tarihi | 27 |
| `Last Modified By User` | Code | 50 | Son değiştiren kullanıcı | 28 |
| `Deleted Date` | DateTime |  | Silinme tarihi | 29 |
| `Deleted By User` | Code | 50 | Silen kullanıcı | 30 |
| `Cost Application` | Boolean |  | Maliyet kapaması | 5800 |
| `Output Completely Invd. Date` | Date |  | Üretim çıktısının tam faturalandığı tarih | 5804 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `Item Ledger Entry No.` | [`Item Ledger Entry`](#item-ledger-entry) | Entry No. ile eşleşir |
| `Inbound Item Entry No.` | [`Item Ledger Entry`](#item-ledger-entry) | Entry No. ile eşleşir |
| `Outbound Item Entry No.` | [`Item Ledger Entry`](#item-ledger-entry) | Entry No. ile eşleşir |
| `Transferred-from Entry No.` | [`Item Ledger Entry`](#item-ledger-entry) | Entry No. ile eşleşir |
| `Created By User` | [`User`](30-platform.md#user) | User Name ile eşleşir |
| `Last Modified By User` | [`User`](30-platform.md#user) | User Name ile eşleşir |
| `Deleted By User` | [`User`](30-platform.md#user) | User Name ile eşleşir |

## Stockkeeping Unit Comment Line

Stok tutma birimi yorumları

> Tablo numarası 5701. SQL adı: Business Central'da `[ŞİRKET ADI$Stockkeeping Unit Comment Line$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$Stockkeeping Unit Comment Line]`.

**Birincil anahtar:** `Item No.`, `Variant Code`, `Location Code`, `Line No.`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Item No.` | Code | 20 | Stok numarası | 1 |
| `Variant Code` | Code | 10 | Varyant kodu | 2 |
| `Location Code` | Code | 10 | Lokasyon (depo) kodu | 3 |
| `Line No.` | Integer |  | Satır numarası | 4 |
| `Date` | Date |  | Tarih | 5 |
| `Code` | Code | 10 | Kod | 6 |
| `Comment` | Text | 80 | Yorum | 7 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `Item No.` | [`Item`](#item) | No. ile eşleşir |
| `Variant Code` | [`Item Variant`](#item-variant) | Code ile eşleşir; Item No. = Item No. |
| `Location Code` | [`Location`](#location) | Code ile eşleşir |

## Item Tracking Comment

Seri, lot ve paket kartlarının yorumları

> Tablo numarası 6506. SQL adı: Business Central'da `[ŞİRKET ADI$Item Tracking Comment$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$Item Tracking Comment]`.

**Birincil anahtar:** `Type`, `Item No.`, `Variant Code`, `Serial/Lot No.`, `Line No.`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Type` | Enum |  | Tür (0 boş, 1 Seri numarası, 2 Lot numarası, 3 Paket numarası) | 1 |
| `Item No.` | Code | 20 | Stok numarası | 2 |
| `Variant Code` | Code | 10 | Varyant kodu | 3 |
| `Serial/Lot No.` | Code | 50 | Seri, lot veya paket numarası | 4 |
| `Line No.` | Integer |  | Satır numarası | 5 |
| `Date` | Date |  | Tarih | 11 |
| `Comment` | Text | 80 | Yorum | 13 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `Item No.` | [`Item`](#item) | No. ile eşleşir |
| `Variant Code` | [`Item Variant`](#item-variant) | Code ile eşleşir; Item No. = Item No. |

## Phys. Invt. Comment Line

Sayım emirlerinin yorumları

> Tablo numarası 5883. SQL adı: Business Central'da `[ŞİRKET ADI$Phys_ Invt_ Comment Line$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$Phys_ Invt_ Comment Line]`.

**Birincil anahtar:** `Document Type`, `Order No.`, `Recording No.`, `Line No.`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Document Type` | Option |  | Belge türü (0 Sipariş, 1 Sayım kaydı, 2 Kaydedilmiş emir, 3 Kaydedilmiş sayım kaydı) | 1 |
| `Order No.` | Code | 20 | Sayım emri numarası | 2 |
| `Recording No.` | Integer |  | Sayım tutanağı numarası | 3 |
| `Line No.` | Integer |  | Satır numarası | 4 |
| `Date` | Date |  | Tarih | 10 |
| `Code` | Code | 10 | Kod | 11 |
| `Comment` | Text | 80 | Yorum | 12 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `Order No.` | [`Phys. Invt. Order Header`](#phys-invt-order-header) | No. ile eşleşir; Document Type = Order iken |
| `Order No.` | [`Phys. Invt. Record Header`](#phys-invt-record-header) | Order No. ile eşleşir; Document Type = Recording iken |
| `Order No.` | [`Pstd. Phys. Invt. Order Hdr`](#pstd-phys-invt-order-hdr) | No. ile eşleşir; Document Type = Posted Order iken |
| `Order No.` | [`Pstd. Phys. Invt. Record Hdr`](#pstd-phys-invt-record-hdr) | Order No. ile eşleşir; Document Type = Posted Recording iken |
| `Recording No.` | [`Phys. Invt. Record Header`](#phys-invt-record-header) | Recording No. ile eşleşir; Order No. = Order No.; Document Type = Recording iken |
| `Recording No.` | [`Pstd. Phys. Invt. Record Hdr`](#pstd-phys-invt-record-hdr) | Recording No. ile eşleşir; Order No. = Order No.; Document Type = Posted Recording iken |

## Pstd. Phys. Invt. Order Hdr

Kaydedilmiş sayım emri başlıkları

> Tablo numarası 5879. SQL adı: Business Central'da `[ŞİRKET ADI$Pstd_ Phys_ Invt_ Order Hdr$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$Pstd_ Phys_ Invt_ Order Hdr]`.

**Birincil anahtar:** `No.`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `No.` | Code | 20 | Numara | 1 |
| `Description` | Text | 100 | Açıklama | 10 |
| `Status` | Option |  | Durum (0 Açık, 1 Bitti) | 11 |
| `Order Date` | Date |  | Sayım emri tarihi | 20 |
| `Posting Date` | Date |  | Kayıt (muhasebeleştirme) tarihi | 21 |
| `Comment` | Boolean |  | Yorum var mı; FlowField, SQL'de yok, kaynağı Phys. Invt. Comment Line | 30 |
| `Person Responsible` | Code | 20 | Sorumlu kişi | 31 |
| `Reason Code` | Code | 10 | Neden kodu | 40 |
| `Gen. Bus. Posting Group` | Code | 20 | Genel iş muhasebe grubu | 41 |
| `Shortcut Dimension 1 Code` | Code | 20 | 1. kısayol boyutu değeri kodu | 50 |
| `Shortcut Dimension 2 Code` | Code | 20 | 2. kısayol boyutu değeri kodu | 51 |
| `Pre-Assigned No. Series` | Code | 20 | Taslak belgenin numara serisi | 60 |
| `No. Series` | Code | 20 | Numara serisi | 61 |
| `Pre-Assigned No.` | Code | 20 | Taslak belge numarası | 62 |
| `User ID` | Code | 50 | Kullanıcı | 63 |
| `Source Code` | Code | 10 | Kaynak kodu | 66 |
| `No. Finished Recordings` | Integer |  | Biten sayım tutanağı sayısı; FlowField, SQL'de yok, kaynağı Pstd. Phys. Invt. Record Hdr | 71 |
| `Location Code` | Code | 10 | Lokasyon (depo) kodu | 110 |
| `Bin Code` | Code | 20 | Raf (bin) kodu | 111 |
| `Dimension Set ID` | Integer |  | Boyut kümesi numarası | 480 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `Person Responsible` | [`Employee`](14-insan-kaynaklari.md#employee) | No. ile eşleşir |
| `Reason Code` | [`Reason Code`](20-genel.md#reason-code) | Code ile eşleşir |
| `Gen. Bus. Posting Group` | [`Gen. Business Posting Group`](01-finans.md#gen-business-posting-group) | Code ile eşleşir |
| `Shortcut Dimension 1 Code` | [`Dimension Value`](01-finans.md#dimension-value) | Code ile eşleşir; Global Dimension No. = 1 |
| `Shortcut Dimension 2 Code` | [`Dimension Value`](01-finans.md#dimension-value) | Code ile eşleşir; Global Dimension No. = 2 |
| `Pre-Assigned No. Series` | [`No. Series`](20-genel.md#no-series) | Code ile eşleşir |
| `No. Series` | [`No. Series`](20-genel.md#no-series) | Code ile eşleşir |
| `Source Code` | [`Source Code`](20-genel.md#source-code) | Code ile eşleşir |
| `Location Code` | [`Location`](#location) | Code ile eşleşir |
| `Bin Code` | [`Bin`](09-depo.md#bin) | Code ile eşleşir; Location Code = Location Code |
| `Dimension Set ID` | [`Dimension Set Entry`](01-finans.md#dimension-set-entry) | Dimension Set ID ile eşleşir |

## Pstd. Phys. Invt. Order Line

Kaydedilmiş sayım emri satırları

> Tablo numarası 5880. SQL adı: Business Central'da `[ŞİRKET ADI$Pstd_ Phys_ Invt_ Order Line$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$Pstd_ Phys_ Invt_ Order Line]`.

**Birincil anahtar:** `Document No.`, `Line No.`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Document No.` | Code | 20 | Belge numarası | 1 |
| `Line No.` | Integer |  | Satır numarası | 2 |
| `On Recording Lines` | Boolean |  | Sayım tutanağında var | 12 |
| `Item No.` | Code | 20 | Stok numarası | 20 |
| `Variant Code` | Code | 10 | Varyant kodu | 21 |
| `Location Code` | Code | 10 | Lokasyon (depo) kodu | 22 |
| `Bin Code` | Code | 20 | Raf (bin) kodu | 23 |
| `Description` | Text | 100 | Açıklama | 30 |
| `Description 2` | Text | 50 | Açıklamanın devamı | 31 |
| `Unit of Measure` | Text | 50 | Ölçü birimi | 32 |
| `Base Unit of Measure Code` | Code | 10 | Temel ölçü birimi kodu | 40 |
| `Qty. Expected (Base)` | Decimal |  | Beklenen miktar (temel birimde) | 50 |
| `Qty. Exp. Calculated` | Boolean |  | Beklenen miktar hesaplandı | 51 |
| `Use Item Tracking` | Boolean |  | Stok izleme kullan | 53 |
| `Qty. Exp. Tracking (Base)` | Decimal |  | İzlemeyle beklenen miktar (temel birimde); FlowField, SQL'de yok, kaynağı Pstd.Exp.Invt.Order.Tracking | 54 |
| `Last Item Ledger Entry No.` | Integer |  | Son stok hareketi numarası | 55 |
| `Unit Amount` | Decimal |  | Birim tutar | 60 |
| `Unit Cost` | Decimal |  | Birim maliyet | 62 |
| `No. Finished Rec.-Lines` | Integer |  | Biten sayım satırı sayısı | 70 |
| `Qty. Recorded (Base)` | Decimal |  | Sayılan miktar (temel birimde) | 71 |
| `Quantity (Base)` | Decimal |  | Miktar (temel birimde) | 72 |
| `Entry Type` | Option |  | Hareket türü (0 boş, 1 Artı düzeltme, 2 Eksi düzeltme) | 73 |
| `Pos. Qty. (Base)` | Decimal |  | Artı fark miktarı (temel birimde) | 74 |
| `Neg. Qty. (Base)` | Decimal |  | Eksi fark miktarı (temel birimde) | 75 |
| `Without Difference` | Boolean |  | Farkı yok | 76 |
| `Recorded Without Order` | Boolean |  | Emirde olmadan sayıldı | 80 |
| `Shortcut Dimension 1 Code` | Code | 20 | 1. kısayol boyutu değeri kodu | 90 |
| `Shortcut Dimension 2 Code` | Code | 20 | 2. kısayol boyutu değeri kodu | 91 |
| `Shelf No.` | Code | 10 | Raf numarası | 100 |
| `Gen. Bus. Posting Group` | Code | 20 | Genel iş muhasebe grubu | 110 |
| `Gen. Prod. Posting Group` | Code | 20 | Genel ürün muhasebe grubu | 111 |
| `Inventory Posting Group` | Code | 20 | Stok muhasebe grubu | 112 |
| `Intern Item Track. Pos. Qut.` | Integer |  | İzleme artı fark miktarı (iç kullanım) | 130 |
| `Intern Item Track. Neg. Qut.` | Integer |  | İzleme eksi fark miktarı (iç kullanım) | 131 |
| `Dimension Set ID` | Integer |  | Boyut kümesi numarası | 480 |
| `Item Category Code` | Code | 20 | Stok kategorisi kodu | 5704 |
| `Phys Invt Counting Period Code` | Code | 10 | Dönemsel sayım kodu | 7380 |
| `Phys Invt Counting Period Type` | Option |  | Sayım döneminin türü (0 boş, 1 Stok, 2 Stok tutma birimi) | 7381 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `Document No.` | [`Pstd. Phys. Invt. Order Hdr`](#pstd-phys-invt-order-hdr) | No. ile eşleşir |
| `Item No.` | [`Item`](#item) | No. ile eşleşir |
| `Variant Code` | [`Item Variant`](#item-variant) | Code ile eşleşir; Item No. = Item No. |
| `Location Code` | [`Location`](#location) | Code ile eşleşir |
| `Bin Code` | [`Bin`](09-depo.md#bin) | Code ile eşleşir; Location Code = Location Code |
| `Base Unit of Measure Code` | [`Unit of Measure`](#unit-of-measure) | Code ile eşleşir |
| `Last Item Ledger Entry No.` | [`Item Ledger Entry`](#item-ledger-entry) | Entry No. ile eşleşir |
| `Gen. Bus. Posting Group` | [`Gen. Business Posting Group`](01-finans.md#gen-business-posting-group) | Code ile eşleşir |
| `Gen. Prod. Posting Group` | [`Gen. Product Posting Group`](01-finans.md#gen-product-posting-group) | Code ile eşleşir |
| `Inventory Posting Group` | [`Inventory Posting Group`](#inventory-posting-group) | Code ile eşleşir |
| `Dimension Set ID` | [`Dimension Set Entry`](01-finans.md#dimension-set-entry) | Dimension Set ID ile eşleşir |
| `Item Category Code` | [`Item Category`](#item-category) | Code ile eşleşir |
| `Phys Invt Counting Period Code` | [`Phys. Invt. Counting Period`](#phys-invt-counting-period) | Code ile eşleşir |

## Pstd. Phys. Invt. Record Hdr

Kaydedilmiş sayım tutanağı başlıkları

> Tablo numarası 5881. SQL adı: Business Central'da `[ŞİRKET ADI$Pstd_ Phys_ Invt_ Record Hdr$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$Pstd_ Phys_ Invt_ Record Hdr]`.

**Birincil anahtar:** `Order No.`, `Recording No.`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Order No.` | Code | 20 | Sayım emri numarası | 1 |
| `Recording No.` | Integer |  | Sayım tutanağı numarası | 2 |
| `Description` | Text | 100 | Açıklama | 10 |
| `Status` | Option |  | Durum (0 Açık, 1 Bitti) | 11 |
| `Comment` | Boolean |  | Yorum var mı; FlowField, SQL'de yok, kaynağı Phys. Invt. Comment Line | 30 |
| `Person Responsible` | Code | 20 | Sorumlu kişi | 31 |
| `Allow Recording Without Order` | Boolean |  | Emirde olmayan stokun sayımına izin ver | 40 |
| `Date Recorded` | Date |  | Sayım tarihi | 100 |
| `Time Recorded` | Time |  | Sayım saati | 101 |
| `Person Recorded` | Code | 20 | Sayımı yapan kişi | 102 |
| `Location Code` | Code | 10 | Lokasyon (depo) kodu | 110 |
| `Bin Code` | Code | 20 | Raf (bin) kodu | 111 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `Order No.` | [`Phys. Invt. Order Header`](#phys-invt-order-header) | No. ile eşleşir |
| `Person Responsible` | [`Employee`](14-insan-kaynaklari.md#employee) | No. ile eşleşir |
| `Person Recorded` | [`Employee`](14-insan-kaynaklari.md#employee) | No. ile eşleşir |
| `Location Code` | [`Location`](#location) | Code ile eşleşir |
| `Bin Code` | [`Bin`](09-depo.md#bin) | Code ile eşleşir; Location Code = Location Code |

## Pstd. Phys. Invt. Record Line

Kaydedilmiş sayım tutanağı satırları

> Tablo numarası 5882. SQL adı: Business Central'da `[ŞİRKET ADI$Pstd_ Phys_ Invt_ Record Line$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$Pstd_ Phys_ Invt_ Record Line]`.

**Birincil anahtar:** `Order No.`, `Recording No.`, `Line No.`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Order No.` | Code | 20 | Sayım emri numarası | 1 |
| `Recording No.` | Integer |  | Sayım tutanağı numarası | 2 |
| `Line No.` | Integer |  | Satır numarası | 3 |
| `Order Line No.` | Integer |  | Sipariş satır numarası | 16 |
| `Recorded without Order` | Boolean |  | Emirde olmadan sayıldı | 17 |
| `Item No.` | Code | 20 | Stok numarası | 20 |
| `Variant Code` | Code | 10 | Varyant kodu | 21 |
| `Location Code` | Code | 10 | Lokasyon (depo) kodu | 22 |
| `Bin Code` | Code | 20 | Raf (bin) kodu | 23 |
| `Description` | Text | 100 | Açıklama | 30 |
| `Description 2` | Text | 50 | Açıklamanın devamı | 31 |
| `Unit of Measure` | Text | 50 | Ölçü birimi | 32 |
| `Unit of Measure Code` | Code | 10 | Ölçü birimi kodu | 40 |
| `Quantity` | Decimal |  | Miktar | 41 |
| `Quantity (Base)` | Decimal |  | Miktar (temel birimde) | 42 |
| `Qty. per Unit of Measure` | Decimal |  | Ölçü birimindeki temel miktar | 43 |
| `Recorded` | Boolean |  | Sayıldı | 45 |
| `Use Item Tracking` | Boolean |  | Stok izleme kullan | 53 |
| `Shelf No.` | Code | 10 | Raf numarası | 99 |
| `Date Recorded` | Date |  | Sayım tarihi | 100 |
| `Time Recorded` | Time |  | Sayım saati | 101 |
| `Person Recorded` | Code | 20 | Sayımı yapan kişi | 102 |
| `Serial No.` | Code | 50 | Seri numarası | 130 |
| `Lot No.` | Code | 50 | Lot numarası | 131 |
| `Package No.` | Code | 50 | Paket numarası | 132 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `Order No.` | [`Pstd. Phys. Invt. Order Hdr`](#pstd-phys-invt-order-hdr) | No. ile eşleşir |
| `Recording No.` | [`Pstd. Phys. Invt. Record Hdr`](#pstd-phys-invt-record-hdr) | Recording No. ile eşleşir; Order No. = Order No. |
| `Order Line No.` | [`Phys. Invt. Order Line`](#phys-invt-order-line) | Line No. ile eşleşir; Document No. = Order No. |
| `Item No.` | [`Item`](#item) | No. ile eşleşir |
| `Variant Code` | [`Item Variant`](#item-variant) | Code ile eşleşir; Item No. = Item No. |
| `Location Code` | [`Location`](#location) | Code ile eşleşir |
| `Bin Code` | [`Bin`](09-depo.md#bin) | Code ile eşleşir; Location Code = Location Code |
| `Unit of Measure Code` | [`Item Unit of Measure`](#item-unit-of-measure) | Code ile eşleşir; Item No. = Item No. |
| `Person Recorded` | [`Employee`](14-insan-kaynaklari.md#employee) | No. ile eşleşir |

## Pstd. Phys. Invt. Tracking

Kaydedilmiş sayımda seri ve lot bazında farklar

> Tablo numarası 5884. SQL adı: Business Central'da `[ŞİRKET ADI$Pstd_ Phys_ Invt_ Tracking$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$Pstd_ Phys_ Invt_ Tracking]`.

**Birincil anahtar:** `Document No.`, `Item Tracking No.`, `Line No.`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Item Tracking No.` | Integer |  | İzleme numarası | 1 |
| `Line No.` | Integer |  | Satır numarası | 2 |
| `Document No.` | Code | 20 | Belge numarası | 3 |
| `Item No.` | Code | 20 | Stok numarası | 11 |
| `Description` | Text | 100 | Açıklama | 12 |
| `Location Code` | Code | 10 | Lokasyon (depo) kodu | 13 |
| `Quantity` | Decimal |  | Miktar | 14 |
| `Serial No.` | Code | 50 | Seri numarası | 15 |
| `Positive` | Boolean |  | Artı tutarlı mı | 18 |
| `Warranty Date` | Date |  | Garanti bitiş tarihi | 19 |
| `Expiration Date` | Date |  | Bitiş veya son kullanma tarihi | 20 |
| `Lot No.` | Code | 50 | Lot numarası | 5400 |
| `Variant Code` | Code | 10 | Varyant kodu | 5401 |
| `Bin Code` | Code | 20 | Raf (bin) kodu | 5402 |
| `Entry Type` | Option |  | Hareket türü (0 boş, 1 Artı düzeltme, 2 Eksi düzeltme) | 5403 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `Item No.` | [`Item`](#item) | No. ile eşleşir |
| `Location Code` | [`Location`](#location) | Code ile eşleşir |
| `Serial No.` | [`Serial No. Information`](#serial-no-information) | Serial No. ile eşleşir; Item No. = Item No.; Variant Code = Variant Code |
| `Lot No.` | [`Lot No. Information`](#lot-no-information) | Lot No. ile eşleşir; Item No. = Item No.; Variant Code = Variant Code |
| `Bin Code` | [`Bin`](09-depo.md#bin) | Code ile eşleşir; Location Code = Location Code |

## Exp. Invt. Order Tracking

Sayım emrinde beklenen seri, lot ve paketler

> Tablo numarası 6026. SQL adı: Business Central'da `[ŞİRKET ADI$Exp_ Invt_ Order Tracking$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$Exp_ Invt_ Order Tracking]`.

**Birincil anahtar:** `Order No`, `Order Line No.`, `Serial No.`, `Lot No.`, `Package No.`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Order No` | Code | 20 | Sayım emri numarası | 1 |
| `Order Line No.` | Integer |  | Sipariş satır numarası | 2 |
| `Serial No.` | Code | 50 | Seri numarası | 3 |
| `Lot No.` | Code | 50 | Lot numarası | 4 |
| `Package No.` | Code | 50 | Paket numarası | 5 |
| `Expiration Date` | Date |  | Bitiş veya son kullanma tarihi | 6 |
| `Quantity (Base)` | Decimal |  | Miktar (temel birimde) | 30 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `Order No` | [`Phys. Invt. Order Header`](#phys-invt-order-header) | No. ile eşleşir |
| `Order Line No.` | [`Phys. Invt. Order Line`](#phys-invt-order-line) | Line No. ile eşleşir; Document No. = Order No |

## Pstd.Exp.Invt.Order.Tracking

Kaydedilmiş sayım emrinde beklenen seri, lot ve paketler

> Tablo numarası 6027. SQL adı: Business Central'da `[ŞİRKET ADI$Pstd_Exp_Invt_Order_Tracking$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$Pstd_Exp_Invt_Order_Tracking]`.

**Birincil anahtar:** `Order No`, `Order Line No.`, `Serial No.`, `Lot No.`, `Package No.`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Order No` | Code | 20 | Sayım emri numarası | 1 |
| `Order Line No.` | Integer |  | Sipariş satır numarası | 2 |
| `Serial No.` | Code | 50 | Seri numarası | 3 |
| `Lot No.` | Code | 50 | Lot numarası | 4 |
| `Package No.` | Code | 50 | Paket numarası | 5 |
| `Expiration Date` | Date |  | Bitiş veya son kullanma tarihi | 6 |
| `Quantity (Base)` | Decimal |  | Miktar (temel birimde) | 30 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `Order No` | [`Pstd. Phys. Invt. Order Hdr`](#pstd-phys-invt-order-hdr) | No. ile eşleşir |
| `Order Line No.` | [`Pstd. Phys. Invt. Order Line`](#pstd-phys-invt-order-line) | Line No. ile eşleşir; Document No. = Order No |

## Invt. Order Tracking

Sayım emrinde seri, lot ve paket bazında sayılan ve beklenen miktar

> Tablo numarası 6025. SQL adı: Business Central'da `[ŞİRKET ADI$Invt_ Order Tracking$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$Invt_ Order Tracking]`.

**Birincil anahtar:** `Serial No.`, `Lot No.`, `Package No.`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Serial No.` | Code | 50 | Seri numarası | 1 |
| `Lot No.` | Code | 50 | Lot numarası | 2 |
| `Package No.` | Code | 50 | Paket numarası | 3 |
| `Expiration Date` | Date |  | Bitiş veya son kullanma tarihi | 4 |
| `Qty. Recorded (Base)` | Decimal |  | Sayılan miktar (temel birimde) | 10 |
| `Qty. Expected (Base)` | Decimal |  | Beklenen miktar (temel birimde) | 11 |
| `Qty. To Transfer` | Decimal |  | Aktarılacak miktar | 20 |
| `Outstanding Quantity` | Decimal |  | Açık (bekleyen) miktar | 21 |
| `Open` | Boolean |  | Açık mı | 22 |
| `Line No.` | Integer |  | Satır numarası | 23 |

## Inventory Period Entry

Stok dönemini kapatma ve yeniden açma geçmişi

> Tablo numarası 5815. SQL adı: Business Central'da `[ŞİRKET ADI$Inventory Period Entry$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$Inventory Period Entry]`.

**Birincil anahtar:** `Ending Date`, `Entry No.`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Entry No.` | Integer |  | Kayıt numarası | 1 |
| `Ending Date` | Date |  | Bitiş tarihi | 2 |
| `User ID` | Code | 50 | Kullanıcı | 3 |
| `Creation Date` | Date |  | Oluşturma tarihi | 4 |
| `Creation Time` | Time |  | Oluşturma saati | 5 |
| `Closing Item Register No.` | Integer |  | Kapanıştaki son stok kayıt defteri | 6 |
| `Entry Type` | Option |  | Hareket türü | 7 |
| `Description` | Text | 100 | Açıklama | 8 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `Ending Date` | [`Inventory Period`](#inventory-period) | Ending Date ile eşleşir |
| `User ID` | [`User`](30-platform.md#user) | User Name ile eşleşir |
| `Closing Item Register No.` | [`Item Register`](#item-register) | No. ile eşleşir |

## Standard Cost Worksheet Name

Standart maliyet çalışma sayfası adları

> Tablo numarası 5840. SQL adı: Business Central'da `[ŞİRKET ADI$Standard Cost Worksheet Name$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$Standard Cost Worksheet Name]`.

**Birincil anahtar:** `Name`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Name` | Code | 10 | Ad | 2 |
| `Description` | Text | 100 | Açıklama | 3 |

## Standard Cost Worksheet

Standart maliyeti toplu değiştirme sayfası satırları

> Tablo numarası 5841. SQL adı: Business Central'da `[ŞİRKET ADI$Standard Cost Worksheet$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$Standard Cost Worksheet]`.

**Birincil anahtar:** `Standard Cost Worksheet Name`, `Type`, `No.`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Standard Cost Worksheet Name` | Code | 10 | Standart maliyet çalışma sayfası adı | 2 |
| `Type` | Enum |  | Tür (0 Stok, 1 İş merkezi, 2 Makine, 3 Kaynak) | 3 |
| `No.` | Code | 20 | Numara | 4 |
| `Description` | Text | 100 | Açıklama | 5 |
| `Implemented` | Boolean |  | Karta uygulandı | 6 |
| `Replenishment System` | Enum |  | Tedarik sistemi (0 Alış, 1 Üretim emri, 2 Transfer, 3 Montaj, 4 boş) | 7 |
| `Standard Cost` | Decimal |  | Standart maliyet | 11 |
| `New Standard Cost` | Decimal |  | Yeni standart maliyet | 12 |
| `Indirect Cost %` | Decimal |  | Dolaylı maliyet (%) | 13 |
| `New Indirect Cost %` | Decimal |  | Yeni dolaylı maliyet (%) | 14 |
| `Overhead Rate` | Decimal |  | Genel gider oranı | 15 |
| `New Overhead Rate` | Decimal |  | Yeni genel gider oranı | 16 |
| `Single-Lvl Material Cost` | Decimal |  | Tek düzey malzeme maliyeti | 21 |
| `New Single-Lvl Material Cost` | Decimal |  | Yeni tek düzey malzeme maliyeti | 22 |
| `Single-Lvl Cap. Cost` | Decimal |  | Tek düzey kapasite maliyeti | 23 |
| `New Single-Lvl Cap. Cost` | Decimal |  | Yeni tek düzey kapasite maliyeti | 24 |
| `Single-Lvl Subcontrd Cost` | Decimal |  | Tek düzey fason maliyeti | 25 |
| `New Single-Lvl Subcontrd Cost` | Decimal |  | Yeni tek düzey fason maliyeti | 26 |
| `Single-Lvl Cap. Ovhd Cost` | Decimal |  | Tek düzey kapasite genel gideri | 27 |
| `New Single-Lvl Cap. Ovhd Cost` | Decimal |  | Yeni tek düzey kapasite genel gideri | 28 |
| `Single-Lvl Mfg. Ovhd Cost` | Decimal |  | Tek düzey üretim genel gideri | 29 |
| `New Single-Lvl Mfg. Ovhd Cost` | Decimal |  | Yeni tek düzey üretim genel gideri | 30 |
| `Rolled-up Material Cost` | Decimal |  | Alt düzeylerle malzeme maliyeti | 41 |
| `New Rolled-up Material Cost` | Decimal |  | Yeni alt düzeylerle malzeme maliyeti | 42 |
| `Rolled-up Cap. Cost` | Decimal |  | Alt düzeylerle kapasite maliyeti | 43 |
| `New Rolled-up Cap. Cost` | Decimal |  | Yeni alt düzeylerle kapasite maliyeti | 44 |
| `Rolled-up Subcontrd Cost` | Decimal |  | Alt düzeylerle fason maliyeti | 45 |
| `New Rolled-up Subcontrd Cost` | Decimal |  | Yeni alt düzeylerle fason maliyeti | 46 |
| `Rolled-up Cap. Ovhd Cost` | Decimal |  | Alt düzeylerle kapasite genel gideri | 47 |
| `New Rolled-up Cap. Ovhd Cost` | Decimal |  | Yeni alt düzeylerle kapasite genel gideri | 48 |
| `Rolled-up Mfg. Ovhd Cost` | Decimal |  | Alt düzeylerle üretim genel gideri | 49 |
| `New Rolled-up Mfg. Ovhd Cost` | Decimal |  | Yeni alt düzeylerle üretim genel gideri | 50 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `Standard Cost Worksheet Name` | [`Standard Cost Worksheet Name`](#standard-cost-worksheet-name) | Name ile eşleşir |
| `No.` | [`Item`](#item) | No. ile eşleşir; Type = Item iken |
| `No.` | [`Resource`](12-proje-kaynak.md#resource) | No. ile eşleşir; Type = Resource iken |
| `No.` | [`Machine Center`](10-uretim.md#machine-center) | No. ile eşleşir; Type = Machine Center iken |
| `No.` | [`Work Center`](10-uretim.md#work-center) | No. ile eşleşir; Type = Work Center iken |

## Cost Adjustment Log

Maliyet düzeltme çalıştırmalarının günlüğü

> Tablo numarası 5806. SQL adı: Business Central'da `[ŞİRKET ADI$Cost Adjustment Log$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$Cost Adjustment Log]`.

**Birincil anahtar:** `Entry No.`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Entry No.` | Integer |  | Kayıt numarası | 1 |
| `Cost Adjustment Run Guid` | Guid |  | Maliyet düzeltme çalıştırmasının GUID değeri | 2 |
| `Status` | Enum |  | Durum (0 Başlamadı, 1 Çalışıyor, 2 Başarılı, 3 Başarısız, 4 Zaman aşımı, 5 İptal edildi) | 3 |
| `Starting Date-Time` | DateTime |  | Başlangıç zamanı | 4 |
| `Ending Date-Time` | DateTime |  | Bitiş zamanı | 5 |
| `Item Register No.` | Integer |  | Stok kayıt defteri numarası | 6 |
| `Item Filter` | Text | 2048 | Stok süzgeci | 7 |
| `Last Error` | Text | 2048 | Son hata iletisi | 11 |
| `Last Error Call Stack` | Text | 2048 | Son hatanın çağrı yığını | 12 |
| `Failed Item No.` | Code | 20 | Hataya neden olan stok | 13 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `Item Register No.` | [`Item Register`](#item-register) | No. ile eşleşir |

## Cost Adjmt. Action Message

Maliyet düzeltmesiyle ilgili uyarılar ve öneriler

> Tablo numarası 5842. SQL adı: Business Central'da `[ŞİRKET ADI$Cost Adjmt_ Action Message$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$Cost Adjmt_ Action Message]`.

**Birincil anahtar:** `Entry No.`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Entry No.` | Integer |  | Kayıt numarası | 1 |
| `Type` | Enum |  | Tür (0 boş, 10 Maliyet düzeltmesi çalışmıyor, 20 Maliyet düzeltmesi uzun sürüyor, 30 Ortalama maliyet ayarı uygun değil, 40 Stok dönemleri kullanılmıyor, 50 Düzeltilmemiş çok kayıt var, 60 Düzeltilmemiş çok emir var, 70 Stok maliyet düzeltmesi dışında, 100 Veri tutarsızlığı) | 2 |
| `Message` | Text | 250 | İleti | 3 |
| `Next Check Date/Time` | DateTime |  | Sonraki denetim zamanı | 4 |
| `Importance` | Integer |  | Önem derecesi | 5 |
| `Table Id` | Integer |  | Tablo numarası | 9 |
| `System ID` | Guid |  | İlgili kaydın SystemId değeri | 10 |
| `Active` | Boolean |  | Etkin | 20 |
| `Custom Dimensions` | Text | 2048 | Ek bilgi (JSON) | 100 |

## Inventory Report Header

Stok-muhasebe mutabakat raporunun başlığı

> Tablo numarası 5845. SQL adı: Business Central'da `[ŞİRKET ADI$Inventory Report Header$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$Inventory Report Header]`.

**Birincil anahtar:** `Code`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Code` | Code | 10 | Kod | 1 |
| `Item Filter` | Code | 20 | Stok süzgeci; FlowFilter, SQL'de yok | 3 |
| `Location Filter` | Code | 10 | Lokasyon süzgeci; FlowFilter, SQL'de yok | 5 |
| `Posting Date Filter` | Date |  | Kayıt (muhasebeleştirme) tarihi süzgeci; FlowFilter, SQL'de yok | 6 |
| `Calculated` | Boolean |  | Hesaplandı | 7 |
| `Line Option` | Option |  | Satır seçeneği (0 Bilanço, 1 Gelir tablosu) | 9 |
| `Column Option` | Option |  | Sütun seçeneği (0 Bilanço, 1 Gelir tablosu) | 10 |
| `Show Warning` | Boolean |  | Uyarıları göster | 11 |

## Inventory Report Entry

Stok-muhasebe mutabakat raporunun satırları

> Tablo numarası 5846. SQL adı: Business Central'da `[ŞİRKET ADI$Inventory Report Entry$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$Inventory Report Entry]`.

**Birincil anahtar:** `Type`, `Entry No.`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Entry No.` | Integer |  | Kayıt numarası | 1 |
| `No.` | Code | 20 | Numara | 3 |
| `Location Filter` | Code | 10 | Lokasyon süzgeci; FlowFilter, SQL'de yok | 5 |
| `Posting Date Filter` | Date |  | Kayıt (muhasebeleştirme) tarihi süzgeci; FlowFilter, SQL'de yok | 6 |
| `Inventory` | Decimal |  | Eldeki stok | 8 |
| `Inventory (Interim)` | Decimal |  | Stok ara hesabı tutarı | 9 |
| `WIP Inventory` | Decimal |  | Yarı mamul stoku | 10 |
| `Direct Cost Applied Actual` | Decimal |  | Yüklenen doğrudan maliyet (gerçekleşen) | 11 |
| `Overhead Applied Actual` | Decimal |  | Yüklenen genel gider (gerçekleşen) | 12 |
| `Purchase Variance` | Decimal |  | Alış fiyat farkı | 13 |
| `Inventory Adjmt.` | Decimal |  | Stok düzeltmesi | 14 |
| `Invt. Accrual (Interim)` | Decimal |  | Stok tahakkuku ara hesabı tutarı | 16 |
| `COGS` | Decimal |  | Satılan malın maliyeti | 17 |
| `COGS (Interim)` | Decimal |  | Satılan malın maliyeti ara hesabı tutarı | 18 |
| `Material Variance` | Decimal |  | Malzeme sapması | 19 |
| `Capacity Variance` | Decimal |  | Kapasite sapması | 20 |
| `Subcontracted Variance` | Decimal |  | Fason sapması | 21 |
| `Capacity Overhead Variance` | Decimal |  | Kapasite genel gideri sapması | 22 |
| `Mfg. Overhead Variance` | Decimal |  | Üretim genel gideri sapması | 23 |
| `Total` | Decimal |  | Toplam | 28 |
| `G/L Total` | Decimal |  | Muhasebedeki toplam | 29 |
| `Difference` | Decimal |  | Fark | 30 |
| `Type` | Option |  | Tür (0 boş, 1 Ana hesap, 2 Stok) | 31 |
| `Direct Cost Applied WIP` | Decimal |  | Yarı mamule yüklenen doğrudan maliyet | 32 |
| `Overhead Applied WIP` | Decimal |  | Yarı mamule yüklenen genel gider | 33 |
| `Inventory To WIP` | Decimal |  | Stoktan yarı mamule geçen tutar | 35 |
| `WIP To Interim` | Decimal |  | Yarı mamulden ara hesaba geçen tutar | 36 |
| `Direct Cost Applied` | Decimal |  | Yüklenen doğrudan maliyet | 37 |
| `Overhead Applied` | Decimal |  | Yüklenen genel gider | 38 |
| `Description` | Text | 100 | Açıklama | 39 |
| `Warning` | Text | 50 | Uyarı | 40 |
| `Cost is Posted to G/L Warning` | Boolean |  | Uyarı: maliyet muhasebeleşmemiş | 61 |
| `Expected Cost Posting Warning` | Boolean |  | Uyarı: beklenen maliyet kaydı ayarı değişmiş | 62 |
| `Compression Warning` | Boolean |  | Uyarı: kayıtlar sıkıştırılmış | 63 |
| `Posting Group Warning` | Boolean |  | Uyarı: muhasebe grubu değişmiş | 64 |
| `Direct Postings Warning` | Boolean |  | Uyarı: hesaba doğrudan kayıt var | 65 |
| `Posting Date Warning` | Boolean |  | Uyarı: kayıt tarihleri farklı | 66 |
| `Closing Period Overlap Warning` | Boolean |  | Uyarı: kapanan dönemle çakışma | 67 |
| `Similar Accounts Warning` | Boolean |  | Uyarı: aynı hesap birden çok amaçla kullanılıyor | 68 |
| `Deleted G/L Accounts Warning` | Boolean |  | Uyarı: silinmiş ana hesap var | 69 |
| `Mat. Non-Inventory Variance` | Decimal |  | Stok dışı malzeme sapması | 70 |

## Item Analysis View Filter

Stok analizi görünümünün boyut süzgeçleri

> Tablo numarası 7153. SQL adı: Business Central'da `[ŞİRKET ADI$Item Analysis View Filter$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$Item Analysis View Filter]`.

**Birincil anahtar:** `Analysis Area`, `Analysis View Code`, `Dimension Code`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Analysis Area` | Enum |  | Analiz alanı (0 Satış, 1 Alış, 2 Stok) | 1 |
| `Analysis View Code` | Code | 10 | Analiz görünümü kodu | 2 |
| `Dimension Code` | Code | 20 | Boyut kodu | 3 |
| `Dimension Value Filter` | Code | 250 | Boyut değeri süzgeci (alan, saklanır) | 4 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `Analysis View Code` | [`Item Analysis View`](#item-analysis-view) | Code ile eşleşir; Analysis Area = Analysis Area; Code = Analysis View Code |
| `Dimension Code` | [`Dimension`](01-finans.md#dimension) | Code ile eşleşir |
| `Dimension Value Filter` | [`Dimension Value`](01-finans.md#dimension-value) | Code ile eşleşir; Dimension Code = Dimension Code |

## Item Analysis View Budg. Entry

Stok analizi için özetlenen bütçe kayıtları

> Tablo numarası 7156. SQL adı: Business Central'da `[ŞİRKET ADI$Item Analysis View Budg_ Entry$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$Item Analysis View Budg_ Entry]`.

**Birincil anahtar:** `Analysis Area`, `Analysis View Code`, `Budget Name`, `Item No.`, `Source Type`, `Source No.`, `Dimension 1 Value Code`, `Dimension 2 Value Code`, `Dimension 3 Value Code`, `Location Code`, `Posting Date`, `Entry No.`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Analysis Area` | Enum |  | Analiz alanı (0 Satış, 1 Alış, 2 Stok) | 1 |
| `Analysis View Code` | Code | 10 | Analiz görünümü kodu | 2 |
| `Budget Name` | Code | 10 | Bütçe adı | 3 |
| `Item No.` | Code | 20 | Stok numarası | 4 |
| `Source Type` | Enum |  | Kaynak türü (0 boş, 1 Müşteri, 2 Satıcı, 3 Stok) | 5 |
| `Source No.` | Code | 20 | Kaynak numarası | 6 |
| `Location Code` | Code | 10 | Lokasyon (depo) kodu | 8 |
| `Dimension 1 Value Code` | Code | 20 | 1. boyut değeri kodu | 9 |
| `Dimension 2 Value Code` | Code | 20 | 2. boyut değeri kodu | 10 |
| `Dimension 3 Value Code` | Code | 20 | 3. boyut değeri kodu | 11 |
| `Posting Date` | Date |  | Kayıt (muhasebeleştirme) tarihi | 12 |
| `Entry No.` | Integer |  | Kayıt numarası | 13 |
| `Quantity` | Decimal |  | Miktar | 21 |
| `Sales Amount` | Decimal |  | Satış tutarı | 22 |
| `Cost Amount` | Decimal |  | Maliyet tutarı | 23 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `Analysis View Code` | [`Item Analysis View`](#item-analysis-view) | Code ile eşleşir; Analysis Area = Analysis Area; Code = Analysis View Code |
| `Budget Name` | [`Item Budget Name`](#item-budget-name) | Name ile eşleşir; Analysis Area = Analysis Area |
| `Item No.` | [`Item`](#item) | No. ile eşleşir |
| `Source No.` | [`Customer`](02-musteri.md#customer) | No. ile eşleşir; Source Type = Customer iken |
| `Source No.` | [`Vendor`](03-satici.md#vendor) | No. ile eşleşir; Source Type = Vendor iken |
| `Source No.` | [`Item`](#item) | No. ile eşleşir; Source Type = Item iken |
| `Location Code` | [`Location`](#location) | Code ile eşleşir |

## Analysis Report Name

Satış, alış ve stok analiz raporları

> Tablo numarası 7111. SQL adı: Business Central'da `[ŞİRKET ADI$Analysis Report Name$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$Analysis Report Name]`.

**Birincil anahtar:** `Analysis Area`, `Name`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Analysis Area` | Enum |  | Analiz alanı (0 Satış, 1 Alış, 2 Stok) | 1 |
| `Name` | Code | 10 | Ad | 2 |
| `Description` | Text | 100 | Açıklama | 3 |
| `Analysis Line Template Name` | Code | 10 | Analiz satır şablonu adı | 4 |
| `Analysis Column Template Name` | Code | 10 | Analiz sütun şablonu adı | 5 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `Analysis Line Template Name` | [`Analysis Line Template`](#analysis-line-template) | Name ile eşleşir; Analysis Area = Analysis Area |
| `Analysis Column Template Name` | [`Analysis Column Template`](#analysis-column-template) | Name ile eşleşir; Analysis Area = Analysis Area |

## Analysis Line Template

Analiz raporu satır şablonları

> Tablo numarası 7112. SQL adı: Business Central'da `[ŞİRKET ADI$Analysis Line Template$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$Analysis Line Template]`.

**Birincil anahtar:** `Analysis Area`, `Name`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Analysis Area` | Enum |  | Analiz alanı (0 Satış, 1 Alış, 2 Stok) | 1 |
| `Name` | Code | 10 | Ad | 2 |
| `Description` | Text | 80 | Açıklama | 3 |
| `Default Column Template Name` | Code | 10 | Varsayılan sütun şablonu adı | 4 |
| `Item Analysis View Code` | Code | 10 | Stok analizi görünümü kodu | 5 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `Default Column Template Name` | [`Analysis Column Template`](#analysis-column-template) | Name ile eşleşir; Analysis Area = Analysis Area |
| `Item Analysis View Code` | [`Item Analysis View`](#item-analysis-view) | Code ile eşleşir; Analysis Area = Analysis Area |

## Analysis Line

Analiz raporu satır tanımları

> Tablo numarası 7114. SQL adı: Business Central'da `[ŞİRKET ADI$Analysis Line$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$Analysis Line]`.

**Birincil anahtar:** `Analysis Area`, `Analysis Line Template Name`, `Line No.`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Analysis Area` | Enum |  | Analiz alanı (0 Satış, 1 Alış, 2 Stok) | 1 |
| `Analysis Line Template Name` | Code | 10 | Analiz satır şablonu adı | 2 |
| `Line No.` | Integer |  | Satır numarası | 3 |
| `Row Ref. No.` | Code | 20 | Satır referans numarası | 4 |
| `Description` | Text | 100 | Açıklama | 5 |
| `Type` | Enum |  | Tür (0 Stok, 1 Stok grubu, 2 Müşteri, 3 Müşteri grubu, 4 Satıcı, 5 Satış temsilcisi/satınalmacı, 6 Formül) | 6 |
| `Range` | Text | 250 | Kapsanan aralık | 7 |
| `New Page` | Boolean |  | Raporda yeni sayfadan başla | 8 |
| `Show` | Option |  | Gösterim koşulu (0 Evet, 1 Hayır, 2 Sıfırdan farklı sütun varsa) | 9 |
| `Bold` | Boolean |  | Kalın | 10 |
| `Italic` | Boolean |  | İtalik | 11 |
| `Underline` | Boolean |  | Altı çizili | 12 |
| `Show Opposite Sign` | Boolean |  | Ters işaretle göster | 13 |
| `Source Type Filter` | Enum |  | Kaynak türü süzgeci (0 boş, 1 Müşteri, 2 Satıcı, 3 Stok); FlowFilter, SQL'de yok | 14 |
| `Date Filter` | Date |  | Tarih süzgeci; FlowFilter, SQL'de yok | 15 |
| `Item Budget Filter` | Code | 10 | Stok bütçesi süzgeci; FlowFilter, SQL'de yok | 16 |
| `Location Filter` | Code | 10 | Lokasyon süzgeci; FlowFilter, SQL'de yok | 17 |
| `Dimension 1 Filter` | Code | 20 | 1. boyut süzgeci; FlowFilter, SQL'de yok | 18 |
| `Dimension 2 Filter` | Code | 20 | 2. boyut süzgeci; FlowFilter, SQL'de yok | 19 |
| `Dimension 3 Filter` | Code | 20 | 3. boyut süzgeci; FlowFilter, SQL'de yok | 20 |
| `Dimension 1 Totaling` | Text | 80 | 1. boyut toplamı | 21 |
| `Dimension 2 Totaling` | Text | 80 | 2. boyut toplamı | 22 |
| `Dimension 3 Totaling` | Text | 80 | 3. boyut toplamı | 23 |
| `Source No. Filter` | Code | 20 | Kaynak numarası süzgeci; FlowFilter, SQL'de yok | 24 |
| `Group Dimension Code` | Code | 20 | Grup boyutu kodu | 25 |
| `Indentation` | Integer |  | Girinti düzeyi | 26 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `Analysis Line Template Name` | [`Analysis Line Template`](#analysis-line-template) | Name ile eşleşir; Analysis Area = Analysis Area |
| `Range` | [`Item`](#item) | No. ile eşleşir; Type = Item iken |
| `Range` | [`Customer`](02-musteri.md#customer) | No. ile eşleşir; Type = Customer iken |
| `Range` | [`Vendor`](03-satici.md#vendor) | No. ile eşleşir; Type = Vendor iken |
| `Range` | [`Dimension Value`](01-finans.md#dimension-value) | Code ile eşleşir; Dimension Code = Group Dimension Code; Type = Item Group iken |
| `Group Dimension Code` | [`Dimension`](01-finans.md#dimension) | Code ile eşleşir |

## Analysis Column Template

Analiz raporu sütun şablonları

> Tablo numarası 7116. SQL adı: Business Central'da `[ŞİRKET ADI$Analysis Column Template$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$Analysis Column Template]`.

**Birincil anahtar:** `Analysis Area`, `Name`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Analysis Area` | Enum |  | Analiz alanı (0 Satış, 1 Alış, 2 Stok) | 1 |
| `Name` | Code | 10 | Ad | 2 |
| `Description` | Text | 80 | Açıklama | 3 |

## Analysis Column

Analiz raporu sütun tanımları

> Tablo numarası 7118. SQL adı: Business Central'da `[ŞİRKET ADI$Analysis Column$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$Analysis Column]`.

**Birincil anahtar:** `Analysis Area`, `Analysis Column Template`, `Line No.`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Analysis Area` | Enum |  | Analiz alanı (0 Satış, 1 Alış, 2 Stok) | 1 |
| `Analysis Column Template` | Code | 10 | Analiz sütun şablonu | 2 |
| `Line No.` | Integer |  | Satır numarası | 3 |
| `Column No.` | Code | 10 | Sütun numarası | 4 |
| `Column Header` | Text | 50 | Sütun başlığı | 5 |
| `Column Type` | Enum |  | Sütun türü (0 Formül, 1 Net değişim, 2 Tarih itibarıyla bakiye, 3 Açılış bakiyesi, 4 Yıl başından bugüne, 5 Mali yılın kalanı, 6 Bütün mali yıl) | 6 |
| `Ledger Entry Type` | Option |  | Hareket kaynağı (0 Stok hareketleri, 1 Stok bütçe kayıtları) | 7 |
| `Formula` | Code | 80 | Formül | 8 |
| `Comparison Date Formula` | DateFormula |  | Karşılaştırma tarihi formülü | 9 |
| `Show Opposite Sign` | Boolean |  | Ters işaretle göster | 10 |
| `Show` | Option |  | Gösterim koşulu (0 Her zaman, 1 Hiçbir zaman, 2 Artıysa, 3 Eksiyse) | 11 |
| `Rounding Factor` | Enum |  | Yuvarlama katsayısı | 12 |
| `Comparison Period Formula` | Code | 20 | Karşılaştırma dönemi formülü | 13 |
| `Analysis Type Code` | Code | 10 | Analiz türü kodu | 14 |
| `Item Ledger Entry Type Filter` | Text | 250 | Stok hareketi türü süzgeci | 15 |
| `Value Entry Type Filter` | Text | 250 | Değer hareketinin türü süzgeci | 16 |
| `Value Type` | Enum |  | Değer türü (0 boş, 1 Miktar, 2 Satış tutarı, 3 Maliyet tutarı, 4 Stoka yüklenmeyen tutar, 5 Birim fiyat, 6 Standart maliyet, 7 Dolaylı maliyet, 8 Birim maliyet) | 17 |
| `Invoiced` | Boolean |  | Yalnızca faturalananlar | 18 |
| `Comparison Period Formula LCID` | Integer |  | Dönem formülünün yazıldığı dil (LCID) | 30 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `Analysis Column Template` | [`Analysis Column Template`](#analysis-column-template) | Name ile eşleşir; Analysis Area = Analysis Area |
| `Analysis Type Code` | [`Analysis Type`](#analysis-type) | Code ile eşleşir |

## Analysis Type

Analiz sütunlarında kullanılan ölçüler

> Tablo numarası 7113. SQL adı: Business Central'da `[ŞİRKET ADI$Analysis Type$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$Analysis Type]`.

**Birincil anahtar:** `Code`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Code` | Code | 10 | Kod | 1 |
| `Name` | Text | 50 | Ad | 2 |
| `Value Type` | Enum |  | Değer türü (0 boş, 1 Miktar, 2 Satış tutarı, 3 Maliyet tutarı, 4 Stoka yüklenmeyen tutar, 5 Birim fiyat, 6 Standart maliyet, 7 Dolaylı maliyet, 8 Birim maliyet) | 3 |
| `Item Ledger Entry Type Filter` | Text | 250 | Stok hareketi türü süzgeci | 4 |
| `Value Entry Type Filter` | Text | 250 | Değer hareketinin türü süzgeci | 5 |

## ABC Analysis Setup

ABC analizi sınıf payları (tek satır)

> Tablo numarası 7160. SQL adı: Business Central'da `[ŞİRKET ADI$ABC Analysis Setup$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$ABC Analysis Setup]`.

**Birincil anahtar:** `Primary Key`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Primary Key` | Code | 10 | Birincil anahtar (tabloda tek satır vardır, değeri boştur) | 1 |
| `Category A` | Decimal |  | A sınıfı payı (%) | 2 |
| `Category B` | Decimal |  | B sınıfı payı (%) | 3 |
| `Category C` | Decimal |  | C sınıfı payı (%) | 4 |

## Matched Order Line

Fatura satırı ile eşleşen sipariş satırlarının bağı

> Tablo numarası 5817. SQL adı: Business Central'da `[ŞİRKET ADI$Matched Order Line$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$Matched Order Line]`.

**Birincil anahtar:** `Document Line SystemId`, `Matched Order Line SystemId`, `Matched Rcpt./Shpt. Line SysId`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Document Line SystemId` | Guid |  | Fatura satırının SystemId değeri | 1 |
| `Matched Order Line SystemId` | Guid |  | Eşleşen sipariş satırının SystemId değeri | 2 |
| `Matched Rcpt./Shpt. Line SysId` | Guid |  | Eşleşen giriş/sevkiyat satırının SystemId değeri | 3 |
| `Qty. to Invoice` | Decimal |  | Faturalanacak miktar | 4 |
| `Qty. to Invoice (Base)` | Decimal |  | Faturalanacak miktar (temel birimde) | 5 |
| `Receipt on Invoice` | Boolean |  | Faturayla mal girişi yap | 6 |

## Posted Matched Order Line

Kaydedilmiş fatura satırı ile sipariş satırlarının bağı

> Tablo numarası 5819. SQL adı: Business Central'da `[ŞİRKET ADI$Posted Matched Order Line$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$Posted Matched Order Line]`.

**Birincil anahtar:** `Document Line SystemId`, `Matched Order Line SystemId`, `Matched Rcpt./Shpt. Line SysId`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Document Line SystemId` | Guid |  | Fatura satırının SystemId değeri | 1 |
| `Matched Order Line SystemId` | Guid |  | Eşleşen sipariş satırının SystemId değeri | 2 |
| `Matched Rcpt./Shpt. Line SysId` | Guid |  | Eşleşen giriş/sevkiyat satırının SystemId değeri | 3 |
| `Qty. Invoiced` | Decimal |  | Faturalanan miktar | 4 |
| `Qty. Invoiced (Base)` | Decimal |  | Faturalanan miktar (temel birimde) | 5 |
| `Receipt on Invoice` | Boolean |  | Faturayla mal girişi yap | 6 |
