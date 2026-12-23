# Abonelik ve Sözleşme Faturalama Modülü

[← Ana sayfa](../README.md) · 40 tablo

| Tablo | Açıklama | Alan |
|---|---|---|
| [`Field Translation`](#field-translation) | Sözleşme alanlarının çevirileri | 5 |
| [`Subscription Contract Setup`](#subscription-contract-setup) | Abonelik kurulumu (tek satır) | 22 |
| [`Subscription Contract Type`](#subscription-contract-type) | Abonelik sözleşmesi türleri | 7 |
| [`Billing Line`](#billing-line) | Faturalanacak dönemler (faturalama önerisi satırları) | 35 |
| [`Billing Line Archive`](#billing-line-archive) | Faturalanmış dönemler | 30 |
| [`Billing Template`](#billing-template) | Faturalama önerisi şablonları | 15 |
| [`Contract Billing Err. Log`](#contract-billing-err-log) | Otomatik faturalamanın hataları | 10 |
| [`Price Update Template`](#price-update-template) | Fiyat güncelleme şablonları | 12 |
| [`Sub. Contr. Price Update Line`](#sub-contr-price-update-line) | Toplu fiyat güncelleme önerisi satırları | 27 |
| [`Planned Subscription Line`](#planned-subscription-line) | İleri tarihli abonelik satırı değişiklikleri | 48 |
| [`Sub. Contract Renewal Line`](#sub-contract-renewal-line) | Yenilenecek sözleşme satırları | 20 |
| [`Sub. Contr. Analysis Entry`](#sub-contr-analysis-entry) | Sözleşme analizi kayıtları (MRR ve maliyet) | 48 |
| [`Cust. Sub. Contract Line`](#cust-sub-contract-line) | Müşteri abonelik sözleşmesi satırları | 11 |
| [`Customer Subscription Contract`](#customer-subscription-contract) | Müşteri abonelik sözleşmeleri | 62 |
| [`Cust. Sub. Contract Deferral`](#cust-sub-contract-deferral) | Müşteri sözleşmesi gelir ertelemeleri | 28 |
| [`Vend. Sub. Contract Deferral`](#vend-sub-contract-deferral) | Satıcı sözleşmesi gider ertelemeleri | 28 |
| [`Imported Cust. Sub. Contract`](#imported-cust-sub-contract) | İçe alınan müşteri sözleşmeleri | 25 |
| [`Imported Subscription Header`](#imported-subscription-header) | İçe alınan abonelikler | 21 |
| [`Imported Subscription Line`](#imported-subscription-line) | İçe alınan abonelik satırları | 44 |
| [`Sales Sub. Line Archive`](#sales-sub-line-archive) | Arşivlenen satış belgesinin abonelik satırları | 37 |
| [`Sales Subscription Line`](#sales-subscription-line) | Satış satırına bağlı abonelik satırları | 41 |
| [`Item Subscription Package`](#item-subscription-package) | Stoka bağlı abonelik paketleri | 5 |
| [`Item Templ. Sub. Package`](#item-templ-sub-package) | Stok şablonuna bağlı abonelik paketleri | 5 |
| [`Sub. Package Line Template`](#sub-package-line-template) | Abonelik paketi satır şablonları | 12 |
| [`Subscription Line`](#subscription-line) | Abonelik satırları (fiyat, dönem, sözleşme) | 62 |
| [`Subscription Line Archive`](#subscription-line-archive) | Abonelik satırlarının eski sürümleri | 52 |
| [`Subscription Package`](#subscription-package) | Abonelik paketleri | 4 |
| [`Subscription Package Line`](#subscription-package-line) | Abonelik paketinin satırları | 22 |
| [`Subscription Header`](#subscription-header) | Abonelikler (müşteriye verilen ürün veya hizmet) | 64 |
| [`Generic Import Settings`](#generic-import-settings) | Kullanım verisi içe alma ayarları | 6 |
| [`Usage Data Billing`](#usage-data-billing) | Faturalanacak kullanım verileri | 36 |
| [`Usage Data Blob`](#usage-data-blob) | İçe alınan kullanım dosyaları | 10 |
| [`Usage Data Generic Import`](#usage-data-generic-import) | Dosyadan okunan kullanım satırları | 35 |
| [`Usage Data Import`](#usage-data-import) | Kullanım verisi içe alma işlemleri | 14 |
| [`Usage Data Supp. Customer`](#usage-data-supp-customer) | Tedarikçideki müşteriler ve eşleşmeleri | 14 |
| [`Usage Data Supp. Subscription`](#usage-data-supp-subscription) | Tedarikçideki abonelikler ve eşleşmeleri | 25 |
| [`Usage Data Supplier`](#usage-data-supplier) | Kullanım verisi veren tedarikçiler | 7 |
| [`Usage Data Supplier Reference`](#usage-data-supplier-reference) | Tedarikçinin müşteri, abonelik ve ürün referansları | 5 |
| [`Vend. Sub. Contract Line`](#vend-sub-contract-line) | Satıcı abonelik sözleşmesi satırları | 11 |
| [`Vendor Subscription Contract`](#vendor-subscription-contract) | Satıcı abonelik sözleşmeleri | 41 |

## Field Translation

Sözleşme alanlarının çevirileri

> Tablo numarası 8000. SQL adı: `[ŞİRKET ADI$Field Translation$3099ffc7-4cf7-4df6-9b96-7e4bc2bb587c]` (Subscription Billing uygulaması).

**Birincil anahtar:** `Table ID`, `Field No.`, `Language Code`, `Source SystemId`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Table ID` | Integer |  | Tablo numarası | 1 |
| `Field No.` | Integer |  | Alan numarası | 2 |
| `Language Code` | Code | 10 | Dil kodu | 3 |
| `Source SystemId` | Guid |  | Kaynak kaydın SystemId değeri | 4 |
| `Translation` | Text | 250 | Çeviri | 10 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `Language Code` | [`Language`](20-genel.md#language) | Code ile eşleşir |

## Subscription Contract Setup

Abonelik kurulumu (tek satır)

> Tablo numarası 8051. SQL adı: `[ŞİRKET ADI$Subscription Contract Setup$3099ffc7-4cf7-4df6-9b96-7e4bc2bb587c]` (Subscription Billing uygulaması).

**Birincil anahtar:** `Primary Key`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Primary Key` | Code | 10 | Birincil anahtar (tabloda tek satır vardır, değeri boştur) | 1 |
| `Cust. Sub. Contract Nos.` | Code | 20 | Müşteri abonelik sözleşmesi numara serisi | 2 |
| `Vend. Sub. Contract Nos.` | Code | 20 | Satıcı abonelik sözleşmesi numara serisi | 3 |
| `Subscription Header No.` | Code | 20 | Abonelik numara serisi | 4 |
| `Aut. Insert C. Contr. DimValue` | Boolean |  | Müşteri sözleşmesi için boyut değeri oluştur | 5 |
| `Sub. Line Start Date Inv. Pick` | Enum |  | Depo toplamasında abonelik satırı başlangıç tarihi (0 Sevk tarihi, 1 Kayıt tarihi) | 6 |
| `Overdue Date Formula` | DateFormula |  | Geciken satırlar için tarih formülü | 7 |
| `Contract Invoice Description` | Enum |  | Sözleşme faturasında satır açıklaması (0 boş, 1 Abonelik, 2 Abonelik satırı, 3 Müşteri referansı, 4 Seri numarası, 5 Faturalama dönemi, 6 Birincil özellik) | 10 |
| `Contract Invoice Add. Line 1` | Enum |  | Sözleşme faturasında 1. ek satır (0 boş, 1 Abonelik, 2 Abonelik satırı, 3 Müşteri referansı, 4 Seri numarası, 5 Faturalama dönemi, 6 Birincil özellik) | 11 |
| `Contract Invoice Add. Line 2` | Enum |  | Sözleşme faturasında 2. ek satır (0 boş, 1 Abonelik, 2 Abonelik satırı, 3 Müşteri referansı, 4 Seri numarası, 5 Faturalama dönemi, 6 Birincil özellik) | 12 |
| `Contract Invoice Add. Line 3` | Enum |  | Sözleşme faturasında 3. ek satır (0 boş, 1 Abonelik, 2 Abonelik satırı, 3 Müşteri referansı, 4 Seri numarası, 5 Faturalama dönemi, 6 Birincil özellik) | 13 |
| `Contract Invoice Add. Line 4` | Enum |  | Sözleşme faturasında 4. ek satır (0 boş, 1 Abonelik, 2 Abonelik satırı, 3 Müşteri referansı, 4 Seri numarası, 5 Faturalama dönemi, 6 Birincil özellik) | 14 |
| `Contract Invoice Add. Line 5` | Enum |  | Sözleşme faturasında 5. ek satır (0 boş, 1 Abonelik, 2 Abonelik satırı, 3 Müşteri referansı, 4 Seri numarası, 5 Faturalama dönemi, 6 Birincil özellik) | 15 |
| `Origin Name collective Invoice` | Enum |  | Toplu faturada kullanılacak adın kaynağı (0 Yok, 1 Sipariş müşterisi, 2 Sevk adresi, 3 İkisi) | 20 |
| `Dimension Code Cust. Contr.` | Code | 20 | Müşteri sözleşmesi boyutunun kodu | 21 |
| `Invoice Desc. (Surcharge)` | Enum |  | Ek ücret satırının fatura açıklaması (0 Ürün adı (varsayılan), 1 Abonelik satırı) | 30 |
| `Default Period Calculation` | Enum |  | Varsayılan dönem hesaplama yöntemi (0 Ay başına göre, 1 Ay sonuna göre) | 59 |
| `Default Billing Base Period` | DateFormula |  | Varsayılan fatura matrahı dönemi | 60 |
| `Default Billing Rhythm` | DateFormula |  | Varsayılan faturalama sıklığı | 61 |
| `Def. Rel. Jnl. Template Name` | Code | 10 | Erteleme çözme günlüğünün şablonu | 180 |
| `Def. Rel. Jnl. Batch Name` | Code | 10 | Erteleme çözme günlüğünün grubu | 181 |
| `Create Contract Deferrals` | Enum |  | Sözleşme ertelemesi oluştur (0 Sözleşmeye göre, 1 Evet, 2 Hayır) | 182 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `Cust. Sub. Contract Nos.` | [`No. Series`](20-genel.md#no-series) | Code ile eşleşir |
| `Vend. Sub. Contract Nos.` | [`No. Series`](20-genel.md#no-series) | Code ile eşleşir |
| `Subscription Header No.` | [`No. Series`](20-genel.md#no-series) | Code ile eşleşir |
| `Dimension Code Cust. Contr.` | [`Dimension`](01-finans.md#dimension) | Code ile eşleşir |
| `Def. Rel. Jnl. Template Name` | [`Gen. Journal Template`](01-finans.md#gen-journal-template) | Name ile eşleşir |
| `Def. Rel. Jnl. Batch Name` | [`Gen. Journal Batch`](01-finans.md#gen-journal-batch) | Name ile eşleşir; Journal Template Name = Def. Rel. Jnl. Template Name; Def. Rel. Jnl. Template Name ≠ '' iken |

## Subscription Contract Type

Abonelik sözleşmesi türleri

> Tablo numarası 8053. SQL adı: `[ŞİRKET ADI$Subscription Contract Type$3099ffc7-4cf7-4df6-9b96-7e4bc2bb587c]` (Subscription Billing uygulaması).

**Birincil anahtar:** `Code`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Code` | Code | 10 | Kod | 1 |
| `Description` | Text | 50 | Açıklama | 2 |
| `HarmonizedBillingCustContracts` | Boolean |  | Müşteri sözleşmelerinde ortak fatura dönemi | 3 |
| `Def. Without Contr. Deferrals` | Boolean |  | Varsayılan olarak erteleme oluşturma; kaldırılacak | 4 |
| `Create Contract Deferrals` | Boolean |  | Sözleşme ertelemesi oluştur | 5 |
| `Allow Diff. Curr. in Vend. UD` | Boolean |  | Satıcı kullanım verisinde farklı para birimine izin ver | 6 |
| `Allow Diff. Curr. in Cust. UD` | Boolean |  | Müşteri kullanım verisinde farklı para birimine izin ver | 7 |

## Billing Line

Faturalanacak dönemler (faturalama önerisi satırları)

> Tablo numarası 8061. SQL adı: `[ŞİRKET ADI$Billing Line$3099ffc7-4cf7-4df6-9b96-7e4bc2bb587c]` (Subscription Billing uygulaması).

**Birincil anahtar:** `Entry No.`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Entry No.` | Integer |  | Kayıt numarası | 1 |
| `User ID` | Code | 50 | Kullanıcı | 2 |
| `Partner No.` | Code | 20 | Müşteri veya satıcı numarası | 10 |
| `Subscription Contract No.` | Code | 20 | Abonelik sözleşmesi numarası | 20 |
| `Subscription Contract Line No.` | Integer |  | Abonelik sözleşmesi satır numarası | 21 |
| `Subscription Header No.` | Code | 20 | Abonelik numarası | 30 |
| `Subscription Line Entry No.` | Integer |  | Abonelik satırı kayıt numarası | 31 |
| `Subscription Description` | Text | 100 | Abonelik açıklaması; FlowField, SQL'de yok, kaynağı Subscription Header | 32 |
| `Subscription Line Description` | Text | 100 | Abonelik satırı açıklaması | 33 |
| `Subscription Line Start Date` | Date |  | Abonelik satırı başlangıcı | 34 |
| `Subscription Line End Date` | Date |  | Abonelik satırı bitişi | 35 |
| `Partner` | Enum |  | Taraf (0 Müşteri, 1 Satıcı) | 36 |
| `Discount` | Boolean |  | İskonto satırı | 38 |
| `Service Object Quantity` | Decimal |  | Abonelik miktarı | 39 |
| `Billing from` | Date |  | Faturalanan dönemin başı | 50 |
| `Billing to` | Date |  | Faturalanan dönemin sonu | 51 |
| `Amount` | Decimal |  | Tutar | 52 |
| `Billing Rhythm` | DateFormula |  | Faturalama sıklığı | 53 |
| `Update Required` | Boolean |  | Güncelleme gerekli | 54 |
| `Document Type` | Enum |  | Belge türü (0 Yok, 1 Fatura, 2 Alacak dekontu) | 55 |
| `Document No.` | Code | 20 | Belge numarası | 56 |
| `Unit Price` | Decimal |  | Birim satış fiyatı | 57 |
| `Discount %` | Decimal |  | İskonto (%) | 58 |
| `Correction Document Type` | Enum |  | Düzeltilen belgenin türü (0 Yok, 1 Fatura, 2 Alacak dekontu) | 60 |
| `Correction Document No.` | Code | 20 | Düzeltilen belgenin numarası | 61 |
| `Document Line No.` | Integer |  | Belge satır numarası | 62 |
| `Billing Reference Date Changed` | Boolean |  | Faturalama referans tarihi değişti | 63 |
| `Billing Error Log Entry No.` | Integer |  | Faturalama hata kaydı numarası | 70 |
| `Billing Template Code` | Code | 20 | Faturalama şablonu kodu | 100 |
| `Currency Code` | Code | 20 | Para birimi kodu (boş: yerel para birimi) | 101 |
| `Unit Cost` | Decimal |  | Birim maliyet | 102 |
| `Unit Cost (LCY)` | Decimal |  | Birim maliyet, yerel para biriminde | 103 |
| `Indent` | Integer |  | Girinti | 200 |
| `Detail Overview` | Enum |  | Ayrıntı dökümü (0 Yok, 1 Fiyatsız, 2 Tam) | 201 |
| `Rebilling` | Boolean |  | Yeniden faturalama | 202 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `User ID` | [`User Setup`](21-sistem.md#user-setup) | User ID ile eşleşir |
| `Partner No.` | [`Customer`](02-musteri.md#customer) | No. ile eşleşir; Partner = Customer iken |
| `Partner No.` | [`Vendor`](03-satici.md#vendor) | No. ile eşleşir; Partner = Vendor iken |
| `Subscription Contract No.` | [`Customer Subscription Contract`](#customer-subscription-contract) | No. ile eşleşir; Partner = Customer iken |
| `Subscription Contract No.` | [`Vendor Subscription Contract`](#vendor-subscription-contract) | No. ile eşleşir; Partner = Vendor iken |
| `Subscription Contract Line No.` | [`Cust. Sub. Contract Line`](#cust-sub-contract-line) | Line No. ile eşleşir; Subscription Contract No. = Subscription Contract No.; Partner = Customer iken |
| `Subscription Contract Line No.` | [`Vend. Sub. Contract Line`](#vend-sub-contract-line) | Line No. ile eşleşir; Subscription Contract No. = Subscription Contract No.; Partner = Vendor iken |
| `Subscription Header No.` | [`Subscription Header`](#subscription-header) | No. ile eşleşir |
| `Subscription Line Entry No.` | [`Subscription Line`](#subscription-line) | Entry No. ile eşleşir |
| `Document No.` | [`Sales Header`](05-satis.md#sales-header) | No. ile eşleşir; Document Type = Invoice iken; Partner = Customer iken |
| `Document No.` | [`Purchase Header`](06-satinalma.md#purchase-header) | No. ile eşleşir; Document Type = Credit Memo iken; Partner = Vendor iken |
| `Correction Document No.` | [`Sales Invoice Header`](05-satis.md#sales-invoice-header) | No. ile eşleşir; Correction Document Type = Invoice iken; Partner = Customer iken |
| `Correction Document No.` | [`Sales Cr.Memo Header`](05-satis.md#sales-crmemo-header) | No. ile eşleşir; Correction Document Type = Credit Memo iken; Partner = Customer iken |
| `Correction Document No.` | [`Purch. Inv. Header`](06-satinalma.md#purch-inv-header) | No. ile eşleşir; Correction Document Type = Invoice iken; Partner = Vendor iken |
| `Correction Document No.` | [`Purch. Cr. Memo Hdr.`](06-satinalma.md#purch-cr-memo-hdr) | No. ile eşleşir; Correction Document Type = Credit Memo iken; Partner = Vendor iken |
| `Document Line No.` | [`Sales Line`](05-satis.md#sales-line) | Line No. ile eşleşir; Document No. = Document No.; Partner = Customer iken; Document Type = Invoice iken |
| `Document Line No.` | [`Purchase Line`](06-satinalma.md#purchase-line) | Line No. ile eşleşir; Document No. = Document No.; Partner = Vendor iken; Document Type = Invoice iken |
| `Billing Template Code` | [`Billing Template`](#billing-template) | Code ile eşleşir |
| `Currency Code` | [`Currency`](01-finans.md#currency) | Code ile eşleşir |

## Billing Line Archive

Faturalanmış dönemler

> Tablo numarası 8064. SQL adı: `[ŞİRKET ADI$Billing Line Archive$3099ffc7-4cf7-4df6-9b96-7e4bc2bb587c]` (Subscription Billing uygulaması).

**Birincil anahtar:** `Entry No.`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Entry No.` | Integer |  | Kayıt numarası | 1 |
| `User ID` | Code | 50 | Kullanıcı | 2 |
| `Partner No.` | Code | 20 | Müşteri veya satıcı numarası | 10 |
| `Subscription Contract No.` | Code | 20 | Abonelik sözleşmesi numarası | 20 |
| `Subscription Contract Line No.` | Integer |  | Abonelik sözleşmesi satır numarası | 21 |
| `Subscription Header No.` | Code | 20 | Abonelik numarası | 30 |
| `Subscription Line Entry No.` | Integer |  | Abonelik satırı kayıt numarası | 31 |
| `Subscription Description` | Text | 100 | Abonelik açıklaması; FlowField, SQL'de yok, kaynağı Subscription Header | 32 |
| `Subscription Line Description` | Text | 100 | Abonelik satırı açıklaması | 33 |
| `Subscription Line Start Date` | Date |  | Abonelik satırı başlangıcı | 34 |
| `Subscription Line End Date` | Date |  | Abonelik satırı bitişi | 35 |
| `Partner` | Enum |  | Taraf (0 Müşteri, 1 Satıcı) | 36 |
| `Discount` | Boolean |  | İskonto satırı | 38 |
| `Service Object Quantity` | Decimal |  | Abonelik miktarı | 39 |
| `Billing from` | Date |  | Faturalanan dönemin başı | 50 |
| `Billing to` | Date |  | Faturalanan dönemin sonu | 51 |
| `Amount` | Decimal |  | Tutar | 52 |
| `Billing Rhythm` | DateFormula |  | Faturalama sıklığı | 53 |
| `Document Type` | Enum |  | Belge türü (0 Yok, 1 Fatura, 2 Alacak dekontu) | 55 |
| `Document No.` | Code | 20 | Belge numarası | 56 |
| `Unit Price` | Decimal |  | Birim satış fiyatı | 57 |
| `Discount %` | Decimal |  | İskonto (%) | 58 |
| `Correction Document Type` | Enum |  | Düzeltilen belgenin türü (0 Yok, 1 Fatura, 2 Alacak dekontu) | 60 |
| `Correction Document No.` | Code | 20 | Düzeltilen belgenin numarası | 61 |
| `Document Line No.` | Integer |  | Belge satır numarası | 62 |
| `Billing Reference Date Changed` | Boolean |  | Faturalama referans tarihi değişti | 63 |
| `Billing Template Code` | Code | 20 | Faturalama şablonu kodu | 100 |
| `Currency Code` | Code | 20 | Para birimi kodu (boş: yerel para birimi) | 101 |
| `Unit Cost` | Decimal |  | Birim maliyet | 102 |
| `Unit Cost (LCY)` | Decimal |  | Birim maliyet, yerel para biriminde | 103 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `User ID` | [`User Setup`](21-sistem.md#user-setup) | User ID ile eşleşir |
| `Partner No.` | [`Customer`](02-musteri.md#customer) | No. ile eşleşir; Partner = Customer iken |
| `Partner No.` | [`Vendor`](03-satici.md#vendor) | No. ile eşleşir; Partner = Vendor iken |
| `Subscription Contract No.` | [`Customer Subscription Contract`](#customer-subscription-contract) | No. ile eşleşir; Partner = Customer iken |
| `Subscription Contract Line No.` | [`Cust. Sub. Contract Line`](#cust-sub-contract-line) | Line No. ile eşleşir; Subscription Contract No. = Subscription Contract No.; Partner = Customer iken |
| `Subscription Contract Line No.` | [`Vend. Sub. Contract Line`](#vend-sub-contract-line) | Line No. ile eşleşir; Subscription Contract No. = Subscription Contract No.; Partner = Vendor iken |
| `Subscription Header No.` | [`Subscription Header`](#subscription-header) | No. ile eşleşir |
| `Document No.` | [`Sales Invoice Header`](05-satis.md#sales-invoice-header) | No. ile eşleşir; Document Type = Invoice iken; Partner = Customer iken |
| `Document No.` | [`Sales Cr.Memo Header`](05-satis.md#sales-crmemo-header) | No. ile eşleşir; Document Type = Credit Memo iken; Partner = Customer iken |
| `Document No.` | [`Purch. Inv. Header`](06-satinalma.md#purch-inv-header) | No. ile eşleşir; Document Type = Invoice iken; Partner = Vendor iken |
| `Document No.` | [`Purch. Cr. Memo Hdr.`](06-satinalma.md#purch-cr-memo-hdr) | No. ile eşleşir; Document Type = Credit Memo iken; Partner = Vendor iken |
| `Correction Document No.` | [`Sales Invoice Header`](05-satis.md#sales-invoice-header) | No. ile eşleşir; Correction Document Type = Invoice iken; Partner = Customer iken |
| `Correction Document No.` | [`Sales Cr.Memo Header`](05-satis.md#sales-crmemo-header) | No. ile eşleşir; Correction Document Type = Credit Memo iken; Partner = Customer iken |
| `Correction Document No.` | [`Purch. Inv. Header`](06-satinalma.md#purch-inv-header) | No. ile eşleşir; Correction Document Type = Invoice iken; Partner = Vendor iken |
| `Correction Document No.` | [`Purch. Cr. Memo Hdr.`](06-satinalma.md#purch-cr-memo-hdr) | No. ile eşleşir; Correction Document Type = Credit Memo iken; Partner = Vendor iken |
| `Document Line No.` | [`Sales Line`](05-satis.md#sales-line) | Line No. ile eşleşir; Document No. = Document No.; Partner = Customer iken; Document Type = Invoice iken |
| `Document Line No.` | [`Purchase Line`](06-satinalma.md#purchase-line) | Line No. ile eşleşir; Document No. = Document No.; Partner = Vendor iken; Document Type = Invoice iken |
| `Billing Template Code` | [`Billing Template`](#billing-template) | Code ile eşleşir |
| `Currency Code` | [`Currency`](01-finans.md#currency) | Code ile eşleşir |

## Billing Template

Faturalama önerisi şablonları

> Tablo numarası 8060. SQL adı: `[ŞİRKET ADI$Billing Template$3099ffc7-4cf7-4df6-9b96-7e4bc2bb587c]` (Subscription Billing uygulaması).

**Birincil anahtar:** `Code`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Code` | Code | 20 | Kod | 1 |
| `Description` | Text | 80 | Açıklama | 2 |
| `Partner` | Enum |  | Taraf (0 Müşteri, 1 Satıcı) | 3 |
| `Billing Date Formula` | DateFormula |  | Faturalama tarihi formülü | 5 |
| `Billing to Date Formula` | DateFormula |  | Faturalama sonu formülü | 6 |
| `My Suggestions Only` | Boolean |  | Yalnızca benim önerilerim | 7 |
| `Group by` | Enum |  | Gruplama (0 Yok, 1 Sözleşme, 2 Sözleşme tarafı) | 9 |
| `Filter` | Blob |  | Süzgeç | 10 |
| `Posting Date Formula` | DateFormula |  | Kayıt tarihi formülü | 11 |
| `Document Date Formula` | DateFormula |  | Belge tarihi formülü | 12 |
| `Customer Document per` | Enum |  | Müşteri belgesinin birleştirilme ölçütü (0 Sözleşme, 1 Sözleşme tarafı (sipariş müşterisi), 2 Fatura müşterisi) | 13 |
| `Automation` | Enum |  | Otomatik faturalama (0 Yok, 1 Faturalama önerisi ve belge oluştur) | 15 |
| `Minutes between runs` | Integer |  | Çalışmalar arası dakika | 17 |
| `Batch Recurrent Job Id` | Guid |  | Toplu gönderim işinin kimliği | 18 |
| `Batch Rec. Job Description` | Text | 250 | Yinelenen işin açıklaması; FlowField, SQL'de yok, kaynağı Job Queue Entry | 19 |

## Contract Billing Err. Log

Otomatik faturalamanın hataları

> Tablo numarası 8022. SQL adı: `[ŞİRKET ADI$Contract Billing Err_ Log$3099ffc7-4cf7-4df6-9b96-7e4bc2bb587c]` (Subscription Billing uygulaması).

**Birincil anahtar:** `Entry No.`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Entry No.` | Integer |  | Kayıt numarası | 1 |
| `Billing Template Code` | Code | 20 | Faturalama şablonu kodu | 3 |
| `Error Text` | Text | 250 | Hata metni | 4 |
| `Subscription` | Code | 20 | Abonelik | 5 |
| `Subscription Entry No.` | Integer |  | Abonelik satırı kayıt numarası | 6 |
| `Subscription Contract No.` | Code | 20 | Abonelik sözleşmesi numarası | 7 |
| `Contract Line No.` | Integer |  | Sözleşme satır numarası | 8 |
| `Contract Type` | Code | 20 | Sözleşme türü (teklif veya sözleşme) | 9 |
| `Assigned User ID` | Code | 50 | Atanan kullanıcı | 10 |
| `Salesperson Code` | Code | 20 | Satış temsilcisi kodu | 11 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `Billing Template Code` | [`Billing Template`](#billing-template) | Code ile eşleşir |
| `Subscription` | [`Subscription Header`](#subscription-header) | No. ile eşleşir |
| `Subscription Entry No.` | [`Subscription Line`](#subscription-line) | Entry No. ile eşleşir |
| `Subscription Contract No.` | [`Customer Subscription Contract`](#customer-subscription-contract) | No. ile eşleşir |
| `Contract Line No.` | [`Cust. Sub. Contract Line`](#cust-sub-contract-line) | Line No. ile eşleşir; Subscription Contract No. = Subscription Contract No. |
| `Contract Type` | [`Subscription Contract Type`](#subscription-contract-type) | Code ile eşleşir |
| `Assigned User ID` | [`User Setup`](21-sistem.md#user-setup) | User ID ile eşleşir |
| `Salesperson Code` | [`Salesperson/Purchaser`](16-crm.md#salespersonpurchaser) | Code ile eşleşir |

## Price Update Template

Fiyat güncelleme şablonları

> Tablo numarası 8003. SQL adı: `[ŞİRKET ADI$Price Update Template$3099ffc7-4cf7-4df6-9b96-7e4bc2bb587c]` (Subscription Billing uygulaması).

**Birincil anahtar:** `Code`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Code` | Code | 20 | Kod | 1 |
| `Description` | Text | 80 | Açıklama | 2 |
| `Partner` | Enum |  | Taraf (0 Müşteri, 1 Satıcı) | 3 |
| `Subscription Contract Filter` | Blob |  | Abonelik sözleşmesi süzgeci | 4 |
| `Subscription Line Filter` | Blob |  | Abonelik satırı süzgeci | 5 |
| `Subscription Filter` | Blob |  | Abonelik süzgeci | 6 |
| `Price Update Method` | Enum |  | Fiyat güncelleme yöntemi (0 Hesap tabanını yüzdeyle, 1 Fiyatı yüzdeyle, 2 Güncel stok fiyatları) | 7 |
| `Update Value %` | Decimal |  | Güncelleme oranı (%) | 8 |
| `Perform Update on Formula` | DateFormula |  | Uygulama tarihi formülü | 9 |
| `InclContrLinesUpToDateFormula` | DateFormula |  | Kapsanacak satırların son tarihi formülü | 10 |
| `Price Binding Period` | DateFormula |  | Fiyatın sabit kalacağı süre | 11 |
| `Group by` | Enum |  | Gruplama (0 Yok, 1 Sözleşme, 2 Sözleşme tarafı) | 12 |

## Sub. Contr. Price Update Line

Toplu fiyat güncelleme önerisi satırları

> Tablo numarası 8004. SQL adı: `[ŞİRKET ADI$Sub_ Contr_ Price Update Line$3099ffc7-4cf7-4df6-9b96-7e4bc2bb587c]` (Subscription Billing uygulaması).

**Birincil anahtar:** `Entry No.`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Entry No.` | Integer |  | Kayıt numarası | 1 |
| `Subscription Header No.` | Code | 20 | Abonelik numarası | 2 |
| `Subscription Line Entry No.` | Integer |  | Abonelik satırı kayıt numarası | 3 |
| `Partner` | Enum |  | Taraf (0 Müşteri, 1 Satıcı) | 4 |
| `Partner No.` | Code | 20 | Müşteri veya satıcı numarası | 5 |
| `Partner Name` | Text | 100 | Müşteri veya satıcı adı | 6 |
| `Subscription Contract No.` | Code | 20 | Abonelik sözleşmesi numarası | 7 |
| `Sub. Contract Description` | Text | 100 | Sözleşme açıklaması | 8 |
| `Subscription Description` | Text | 100 | Abonelik açıklaması | 9 |
| `Subscription Line Description` | Text | 100 | Abonelik satırı açıklaması | 10 |
| `Old Price` | Decimal |  | Eski fiyat | 11 |
| `New Price` | Decimal |  | Yeni fiyat | 12 |
| `Additional Amount` | Decimal |  | Ek tutar | 13 |
| `Old Amount` | Decimal |  | Eski tutar | 14 |
| `New Amount` | Decimal |  | Yeni tutar | 15 |
| `Old Calculation Base` | Decimal |  | Eski hesaplama matrahı | 16 |
| `New Calculation Base` | Decimal |  | Yeni hesaplama matrahı | 17 |
| `Old Calculation Base %` | Decimal |  | Eski matrah oranı (%) | 18 |
| `New Calculation Base %` | Decimal |  | Yeni matrah oranı (%) | 19 |
| `Discount %` | Decimal |  | İskonto (%) | 20 |
| `Discount Amount` | Decimal |  | İskonto tutarı | 21 |
| `Quantity` | Decimal |  | Miktar | 22 |
| `Next Price Update` | Date |  | Sonraki fiyat güncelleme tarihi | 23 |
| `Perform Update On` | Date |  | Uygulanacağı tarih | 24 |
| `Currency Code` | Code | 10 | Para birimi kodu (boş: yerel para birimi) | 25 |
| `Indent` | Integer |  | Girinti | 100 |
| `Price Update Template Code` | Code | 20 | Fiyat güncelleme şablonu kodu | 101 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `Subscription Header No.` | [`Subscription Header`](#subscription-header) | No. ile eşleşir |
| `Price Update Template Code` | [`Price Update Template`](#price-update-template) | Code ile eşleşir |

## Planned Subscription Line

İleri tarihli abonelik satırı değişiklikleri

> Tablo numarası 8002. SQL adı: `[ŞİRKET ADI$Planned Subscription Line$3099ffc7-4cf7-4df6-9b96-7e4bc2bb587c]` (Subscription Billing uygulaması).

**Birincil anahtar:** `Entry No.`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Subscription Header No.` | Code | 20 | Abonelik numarası | 1 |
| `Entry No.` | Integer |  | Kayıt numarası | 2 |
| `Subscription Package Code` | Code | 20 | Abonelik paketi kodu | 3 |
| `Template` | Code | 20 | Şablon | 4 |
| `Description` | Text | 100 | Açıklama | 5 |
| `Subscription Line Start Date` | Date |  | Abonelik satırı başlangıcı | 6 |
| `Subscription Line End Date` | Date |  | Abonelik satırı bitişi | 7 |
| `Next Billing Date` | Date |  | Sonraki faturalama tarihi | 8 |
| `Calculation Base Amount` | Decimal |  | Hesaplama matrahı tutarı | 9 |
| `Calculation Base %` | Decimal |  | Matrahtan alınan oran (%) | 10 |
| `Price` | Decimal |  | Fiyat | 11 |
| `Discount %` | Decimal |  | İskonto (%) | 12 |
| `Discount Amount` | Decimal |  | İskonto tutarı | 13 |
| `Amount` | Decimal |  | Tutar | 14 |
| `Billing Base Period` | DateFormula |  | Tutarın ait olduğu dönem | 15 |
| `Invoicing via` | Enum |  | Faturalama yolu (0 Satış, 1 Abonelik sözleşmesi) | 16 |
| `Invoicing Item No.` | Code | 20 | Faturada kullanılacak stok numarası | 17 |
| `Partner` | Enum |  | Taraf (0 Müşteri, 1 Satıcı) | 18 |
| `Subscription Contract No.` | Code | 20 | Abonelik sözleşmesi numarası | 19 |
| `Notice Period` | DateFormula |  | İhbar süresi | 20 |
| `Initial Term` | DateFormula |  | İlk süre | 21 |
| `Extension Term` | DateFormula |  | Uzatma süresi | 22 |
| `Billing Rhythm` | DateFormula |  | Faturalama sıklığı | 23 |
| `Cancellation Possible Until` | Date |  | Son iptal tarihi | 24 |
| `Term Until` | Date |  | Sürenin bitişi | 25 |
| `Subscription Customer No.` | Code | 20 | Aboneliğin müşterisi; FlowField, SQL'de yok, kaynağı Subscription Header | 26 |
| `Subscription Contract Line No.` | Integer |  | Abonelik sözleşmesi satır numarası | 27 |
| `Customer Price Group` | Code | 10 | Müşteri fiyat grubu | 42 |
| `Shortcut Dimension 1 Code` | Code | 20 | 1. kısayol boyutu değeri kodu | 29 |
| `Shortcut Dimension 2 Code` | Code | 20 | 2. kısayol boyutu değeri kodu | 30 |
| `Price (LCY)` | Decimal |  | Fiyat, yerel para biriminde | 31 |
| `Discount Amount (LCY)` | Decimal |  | İskonto tutarı, yerel para biriminde | 32 |
| `Service Amount (LCY)` | Decimal |  | Abonelik tutarı, yerel para biriminde | 33 |
| `Currency Code` | Code | 10 | Para birimi kodu (boş: yerel para birimi) | 34 |
| `Currency Factor` | Decimal |  | Kur çarpanı (döviz tutarı / yerel tutar) | 35 |
| `Currency Factor Date` | Date |  | Kurun alındığı tarih | 36 |
| `Calculation Base Amount (LCY)` | Decimal |  | Hesaplama matrahı tutarı, yerel para biriminde | 37 |
| `Next Price Update` | Date |  | Sonraki fiyat güncelleme tarihi | 50 |
| `Type Of Update` | Enum |  | Güncelleme türü (0 Yok, 1 Sözleşme yenileme, 2 Fiyat güncelleme) | 53 |
| `Perform Update On` | Date |  | Uygulanacağı tarih | 54 |
| `Price Binding Period` | DateFormula |  | Fiyatın sabit kalacağı süre | 55 |
| `Unit Cost` | Decimal |  | Birim maliyet | 100 |
| `Unit Cost (LCY)` | Decimal |  | Birim maliyet, yerel para biriminde | 101 |
| `Dimension Set ID` | Integer |  | Boyut kümesi numarası | 480 |
| `Sales Quote No.` | Code | 20 | Satış teklifi numarası | 1000 |
| `Sales Quote Line No.` | Integer |  | Satış teklifi satır numarası | 1001 |
| `Sales Order No.` | Code | 20 | Satış siparişi numarası | 1002 |
| `Sales Order Line No.` | Integer |  | Satış siparişi satır numarası | 1003 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `Subscription Header No.` | [`Subscription Header`](#subscription-header) | No. ile eşleşir |
| `Subscription Package Code` | [`Subscription Package`](#subscription-package) | Code ile eşleşir |
| `Template` | [`Sub. Package Line Template`](#sub-package-line-template) | Code ile eşleşir |
| `Invoicing Item No.` | [`Item`](08-stok.md#item) | No. ile eşleşir |
| `Subscription Contract No.` | [`Customer Subscription Contract`](#customer-subscription-contract) | No. ile eşleşir; Sell-to Customer No. = Subscription Customer No.; Partner = Customer iken |
| `Subscription Contract No.` | [`Vendor Subscription Contract`](#vendor-subscription-contract) | No. ile eşleşir; Partner = Vendor iken |
| `Subscription Contract Line No.` | [`Cust. Sub. Contract Line`](#cust-sub-contract-line) | Line No. ile eşleşir; Subscription Contract No. = Subscription Contract No.; Partner = Customer iken |
| `Subscription Contract Line No.` | [`Vend. Sub. Contract Line`](#vend-sub-contract-line) | Line No. ile eşleşir; Subscription Contract No. = Subscription Contract No.; Partner = Vendor iken |
| `Customer Price Group` | [`Customer Price Group`](07-fiyat.md#customer-price-group) | Code ile eşleşir |
| `Shortcut Dimension 1 Code` | [`Dimension Value`](01-finans.md#dimension-value) | Code ile eşleşir; Global Dimension No. = 1 |
| `Shortcut Dimension 2 Code` | [`Dimension Value`](01-finans.md#dimension-value) | Code ile eşleşir; Global Dimension No. = 2 |
| `Currency Code` | [`Currency`](01-finans.md#currency) | Code ile eşleşir |
| `Dimension Set ID` | [`Dimension Set Entry`](01-finans.md#dimension-set-entry) | Dimension Set ID ile eşleşir |
| `Sales Quote No.` | [`Sales Header`](05-satis.md#sales-header) | No. ile eşleşir; No. = Sales Quote No. |
| `Sales Order No.` | [`Sales Header`](05-satis.md#sales-header) | No. ile eşleşir; No. = Sales Order No. |

## Sub. Contract Renewal Line

Yenilenecek sözleşme satırları

> Tablo numarası 8001. SQL adı: `[ŞİRKET ADI$Sub_ Contract Renewal Line$3099ffc7-4cf7-4df6-9b96-7e4bc2bb587c]` (Subscription Billing uygulaması).

**Birincil anahtar:** `Subscription Line Entry No.`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Subscription Header No.` | Code | 20 | Abonelik numarası | 1 |
| `Subscription Line Entry No.` | Integer |  | Abonelik satırı kayıt numarası | 2 |
| `Linked to Sub. Line Entry No.` | Integer |  | Bağlı abonelik satırı | 10 |
| `Linked to Sub. Contract No.` | Code | 20 | Bağlı sözleşme numarası | 11 |
| `Linked to Sub. Contr. Line No.` | Integer |  | Bağlı sözleşme satır numarası | 12 |
| `Subscription Contract No.` | Code | 20 | Abonelik sözleşmesi numarası | 13 |
| `Subscription Contract Line No.` | Integer |  | Abonelik sözleşmesi satır numarası | 14 |
| `Error Message` | Text | 500 | Hata iletisi | 15 |
| `Partner` | Enum |  | Taraf (0 Müşteri, 1 Satıcı); FlowField, SQL'de yok, kaynağı Subscription Line | 100 |
| `Subscription t Description` | Text | 100 | Abonelik açıklaması; FlowField, SQL'de yok, kaynağı Subscription Header | 101 |
| `Subscription Line Description` | Text | 100 | Abonelik satırı açıklaması; FlowField, SQL'de yok, kaynağı Subscription Line | 102 |
| `Subscription Line Start Date` | Date |  | Abonelik satırı başlangıcı; FlowField, SQL'de yok, kaynağı Subscription Line | 103 |
| `Subscription Line End Date` | Date |  | Abonelik satırı bitişi; FlowField, SQL'de yok, kaynağı Subscription Line | 104 |
| `Price` | Decimal |  | Fiyat; FlowField, SQL'de yok, kaynağı Subscription Line | 105 |
| `Amount` | Decimal |  | Tutar; FlowField, SQL'de yok, kaynağı Subscription Line | 106 |
| `Billing Rhythm` | DateFormula |  | Faturalama sıklığı; FlowField, SQL'de yok, kaynağı Subscription Line | 107 |
| `Planned Sub. Line exists` | Boolean |  | Planlanan satırı var; FlowField, SQL'de yok, kaynağı Planned Subscription Line | 108 |
| `Currency Code` | Code | 10 | Para birimi kodu (boş: yerel para birimi); FlowField, SQL'de yok, kaynağı Subscription Line | 109 |
| `Agreed Sub. Line Start Date` | Date |  | Kararlaştırılan başlangıç tarihi | 201 |
| `Renewal Term` | DateFormula |  | Yenileme süresi | 202 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `Subscription Header No.` | [`Subscription Header`](#subscription-header) | No. ile eşleşir |
| `Subscription Line Entry No.` | [`Subscription Line`](#subscription-line) | Entry No. ile eşleşir |
| `Linked to Sub. Contract No.` | [`Customer Subscription Contract`](#customer-subscription-contract) | No. ile eşleşir |
| `Linked to Sub. Contr. Line No.` | [`Cust. Sub. Contract Line`](#cust-sub-contract-line) | Line No. ile eşleşir; Subscription Contract No. = Linked to Sub. Contract No. |
| `Subscription Contract No.` | [`Customer Subscription Contract`](#customer-subscription-contract) | No. ile eşleşir; Partner = Customer iken |
| `Subscription Contract No.` | [`Vendor Subscription Contract`](#vendor-subscription-contract) | No. ile eşleşir; Partner = Vendor iken |
| `Subscription Contract Line No.` | [`Cust. Sub. Contract Line`](#cust-sub-contract-line) | Line No. ile eşleşir; Subscription Contract No. = Subscription Contract No.; Partner = Customer iken |
| `Subscription Contract Line No.` | [`Vend. Sub. Contract Line`](#vend-sub-contract-line) | Line No. ile eşleşir; Subscription Contract No. = Subscription Contract No.; Partner = Vendor iken |

## Sub. Contr. Analysis Entry

Sözleşme analizi kayıtları (MRR ve maliyet)

> Tablo numarası 8019. SQL adı: `[ŞİRKET ADI$Sub_ Contr_ Analysis Entry$3099ffc7-4cf7-4df6-9b96-7e4bc2bb587c]` (Subscription Billing uygulaması).

**Birincil anahtar:** `Entry No.`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Entry No.` | Integer |  | Kayıt numarası | 1 |
| `Subscription Header No.` | Code | 20 | Abonelik numarası | 2 |
| `Subscription Package Code` | Code | 20 | Abonelik paketi kodu | 3 |
| `Template` | Code | 20 | Şablon | 4 |
| `Description` | Text | 100 | Açıklama | 5 |
| `Subscription Line Start Date` | Date |  | Abonelik satırı başlangıcı | 6 |
| `Subscription Line End Date` | Date |  | Abonelik satırı bitişi | 7 |
| `Next Billing Date` | Date |  | Sonraki faturalama tarihi | 8 |
| `Calculation Base Amount` | Decimal |  | Hesaplama matrahı tutarı | 9 |
| `Calculation Base %` | Decimal |  | Matrahtan alınan oran (%) | 10 |
| `Price` | Decimal |  | Fiyat | 11 |
| `Discount %` | Decimal |  | İskonto (%) | 12 |
| `Discount Amount` | Decimal |  | İskonto tutarı | 13 |
| `Amount` | Decimal |  | Tutar | 14 |
| `Billing Base Period` | DateFormula |  | Tutarın ait olduğu dönem | 15 |
| `Invoicing Item No.` | Code | 20 | Faturada kullanılacak stok numarası | 17 |
| `Partner` | Enum |  | Taraf (0 Müşteri, 1 Satıcı) | 18 |
| `Subscription Contract No.` | Code | 20 | Abonelik sözleşmesi numarası | 19 |
| `Notice Period` | DateFormula |  | İhbar süresi | 20 |
| `Initial Term` | DateFormula |  | İlk süre | 21 |
| `Extension Term` | DateFormula |  | Uzatma süresi | 22 |
| `Billing Rhythm` | DateFormula |  | Faturalama sıklığı | 23 |
| `Cancellation Possible Until` | Date |  | Son iptal tarihi | 24 |
| `Term Until` | Date |  | Sürenin bitişi | 25 |
| `Subscription Contract Line No.` | Integer |  | Abonelik sözleşmesi satır numarası | 27 |
| `Price (LCY)` | Decimal |  | Fiyat, yerel para biriminde | 31 |
| `Discount Amount (LCY)` | Decimal |  | İskonto tutarı, yerel para biriminde | 32 |
| `Amount (LCY)` | Decimal |  | Tutar, yerel para biriminde | 33 |
| `Currency Code` | Code | 10 | Para birimi kodu (boş: yerel para birimi) | 34 |
| `Currency Factor` | Decimal |  | Kur çarpanı (döviz tutarı / yerel tutar) | 35 |
| `Currency Factor Date` | Date |  | Kurun alındığı tarih | 36 |
| `Calculation Base Amount (LCY)` | Decimal |  | Hesaplama matrahı tutarı, yerel para biriminde | 37 |
| `Discount` | Boolean |  | İskonto satırı | 38 |
| `Quantity` | Decimal |  | Miktar | 39 |
| `Unit Cost` | Decimal |  | Birim maliyet | 100 |
| `Unit Cost (LCY)` | Decimal |  | Birim maliyet, yerel para biriminde | 101 |
| `Renewal Term` | DateFormula |  | Yenileme süresi | 202 |
| `Dimension Set ID` | Integer |  | Boyut kümesi numarası | 480 |
| `Analysis Date` | Date |  | Analiz tarihi | 1000 |
| `Monthly Recurr. Revenue (LCY)` | Decimal |  | Aylık yinelenen gelir (MRR), yerel para biriminde | 1001 |
| `Monthly Recurring Cost (LCY)` | Decimal |  | Aylık yinelenen maliyet, yerel para biriminde | 1002 |
| `Subscription Line Entry No.` | Integer |  | Abonelik satırı kayıt numarası | 1005 |
| `Partner No.` | Code | 20 | Müşteri veya satıcı numarası | 1006 |
| `Usage Based Billing` | Boolean |  | Kullanıma göre faturalama | 8000 |
| `Sub. Header Source Type` | Enum |  | Aboneliğin kaynak türü (0 Stok, 1 Ana hesap) | 8007 |
| `Sub. Header Source No.` | Code | 20 | Aboneliğin kaynak numarası | 8008 |
| `Service Object Item No.` | Code | 20 | Aboneliğin stok numarası; kaldırılacak | 8009 |
| `Subscription Description` | Text | 100 | Abonelik açıklaması | 8010 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `Subscription Header No.` | [`Subscription Header`](#subscription-header) | No. ile eşleşir |
| `Subscription Package Code` | [`Subscription Package`](#subscription-package) | Code ile eşleşir |
| `Template` | [`Sub. Package Line Template`](#sub-package-line-template) | Code ile eşleşir |
| `Invoicing Item No.` | [`Item`](08-stok.md#item) | No. ile eşleşir |
| `Subscription Contract No.` | [`Customer Subscription Contract`](#customer-subscription-contract) | No. ile eşleşir; Sell-to Customer No. = Partner No.; Partner = Customer iken |
| `Subscription Contract No.` | [`Vendor Subscription Contract`](#vendor-subscription-contract) | No. ile eşleşir; Partner = Vendor iken |
| `Subscription Contract Line No.` | [`Cust. Sub. Contract Line`](#cust-sub-contract-line) | Line No. ile eşleşir; Subscription Contract No. = Subscription Contract No.; Partner = Customer iken |
| `Subscription Contract Line No.` | [`Vend. Sub. Contract Line`](#vend-sub-contract-line) | Line No. ile eşleşir; Subscription Contract No. = Subscription Contract No.; Partner = Vendor iken |
| `Currency Code` | [`Currency`](01-finans.md#currency) | Code ile eşleşir |
| `Dimension Set ID` | [`Dimension Set Entry`](01-finans.md#dimension-set-entry) | Dimension Set ID ile eşleşir |
| `Partner No.` | [`Customer`](02-musteri.md#customer) | No. ile eşleşir; Partner = Customer iken |
| `Partner No.` | [`Vendor`](03-satici.md#vendor) | No. ile eşleşir; Partner = Vendor iken |

## Cust. Sub. Contract Line

Müşteri abonelik sözleşmesi satırları

> Tablo numarası 8062. SQL adı: `[ŞİRKET ADI$Cust_ Sub_ Contract Line$3099ffc7-4cf7-4df6-9b96-7e4bc2bb587c]` (Subscription Billing uygulaması).

**Birincil anahtar:** `Subscription Contract No.`, `Line No.`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Subscription Contract No.` | Code | 20 | Abonelik sözleşmesi numarası | 1 |
| `Line No.` | Integer |  | Satır numarası | 2 |
| `Contract Line Type` | Enum |  | Sözleşme satırı türü (0 Yorum, 1 Abonelik satırı, 10 Stok, 20 Ana hesap) | 3 |
| `No.` | Code | 20 | Numara | 4 |
| `Subscription Header No.` | Code | 20 | Abonelik numarası | 100 |
| `Subscription Line Entry No.` | Integer |  | Abonelik satırı kayıt numarası | 101 |
| `Subscription Description` | Text | 100 | Abonelik açıklaması | 102 |
| `Subscription Line Description` | Text | 100 | Abonelik satırı açıklaması | 106 |
| `Closed` | Boolean |  | Kapandı | 107 |
| `Service Object Quantity` | Decimal |  | Abonelik miktarı; FlowField, SQL'de yok, kaynağı Subscription Header | 109 |
| `Planned Sub. Line exists` | Boolean |  | Planlanan satırı var; FlowField, SQL'de yok, kaynağı Planned Subscription Line | 200 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `Subscription Contract No.` | [`Customer Subscription Contract`](#customer-subscription-contract) | No. ile eşleşir |
| `No.` | [`Item`](08-stok.md#item) | No. ile eşleşir; Contract Line Type = Item iken |
| `No.` | [`G/L Account`](01-finans.md#gl-account) | No. ile eşleşir; Contract Line Type = G/L Account iken |
| `Subscription Header No.` | [`Subscription Header`](#subscription-header) | No. ile eşleşir |
| `Subscription Line Entry No.` | [`Subscription Line`](#subscription-line) | Entry No. ile eşleşir |

## Customer Subscription Contract

Müşteri abonelik sözleşmeleri

> Tablo numarası 8052. SQL adı: `[ŞİRKET ADI$Customer Subscription Contract$3099ffc7-4cf7-4df6-9b96-7e4bc2bb587c]` (Subscription Billing uygulaması).

**Birincil anahtar:** `No.`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Sell-to Customer No.` | Code | 20 | Siparişi veren müşteri numarası | 2 |
| `No.` | Code | 20 | Numara | 3 |
| `Bill-to Customer No.` | Code | 20 | Fatura kesilen müşteri numarası | 4 |
| `Bill-to Name` | Text | 100 | Fatura müşterisi: ad | 5 |
| `Bill-to Name 2` | Text | 50 | Fatura müşterisi: adın devamı | 6 |
| `Bill-to Address` | Text | 100 | Fatura müşterisi: adres | 7 |
| `Bill-to Address 2` | Text | 50 | Fatura müşterisi: adresin devamı | 8 |
| `Bill-to City` | Text | 30 | Fatura müşterisi: il/ilçe | 9 |
| `Bill-to Contact` | Text | 100 | Fatura müşterisi: ilgili kişi | 10 |
| `Your Reference` | Text | 35 | Karşı tarafın referansı | 11 |
| `Ship-to Code` | Code | 10 | Sevk adresi kodu | 12 |
| `Ship-to Name` | Text | 100 | Sevk adresi: ad | 13 |
| `Ship-to Name 2` | Text | 50 | Sevk adresi: adın devamı | 14 |
| `Ship-to Address` | Text | 100 | Sevk adresi: adres | 15 |
| `Ship-to Address 2` | Text | 50 | Sevk adresi: adresin devamı | 16 |
| `Ship-to City` | Text | 30 | Sevk adresi: il/ilçe | 17 |
| `Ship-to Contact` | Text | 100 | Sevk adresi: ilgili kişi | 18 |
| `Payment Terms Code` | Code | 10 | Ödeme koşulu kodu | 23 |
| `Shortcut Dimension 1 Code` | Code | 20 | 1. kısayol boyutu değeri kodu | 29 |
| `Shortcut Dimension 2 Code` | Code | 20 | 2. kısayol boyutu değeri kodu | 30 |
| `Currency Code` | Code | 10 | Para birimi kodu (boş: yerel para birimi) | 32 |
| `DefaultExcludeFromPriceUpdate` | Boolean |  | Yeni satırlar fiyat güncellemesi dışında kalsın | 33 |
| `Customer Price Group` | Code | 10 | Müşteri fiyat grubu | 34 |
| `Salesperson Code` | Code | 20 | Satış temsilcisi kodu | 43 |
| `Sell-to Customer Name` | Text | 100 | Sipariş müşterisi: müşteri adı | 79 |
| `Sell-to Customer Name 2` | Text | 50 | Sipariş müşterisi: müşteri adının devamı | 80 |
| `Sell-to Address` | Text | 100 | Sipariş müşterisi: adres | 81 |
| `Sell-to Address 2` | Text | 50 | Sipariş müşterisi: adresin devamı | 82 |
| `Sell-to City` | Text | 30 | Sipariş müşterisi: il/ilçe | 83 |
| `Sell-to Contact` | Text | 100 | Sipariş müşterisi: ilgili kişi | 84 |
| `Bill-to Post Code` | Code | 20 | Fatura müşterisi: posta kodu | 85 |
| `Bill-to County` | Text | 30 | Fatura müşterisi: bölge/eyalet | 86 |
| `Bill-to Country/Region Code` | Code | 10 | Fatura müşterisi: ülke/bölge kodu | 87 |
| `Sell-to Post Code` | Code | 20 | Sipariş müşterisi: posta kodu | 88 |
| `Sell-to County` | Text | 30 | Sipariş müşterisi: bölge/eyalet | 89 |
| `Sell-to Country/Region Code` | Code | 10 | Sipariş müşterisi: ülke/bölge kodu | 90 |
| `Ship-to Post Code` | Code | 20 | Sevk adresi: posta kodu | 91 |
| `Ship-to County` | Text | 30 | Sevk adresi: bölge/eyalet | 92 |
| `Ship-to Country/Region Code` | Code | 10 | Sevk adresi: ülke/bölge kodu | 93 |
| `Payment Method Code` | Code | 10 | Ödeme yöntemi kodu | 104 |
| `No. Series` | Code | 20 | Numara serisi | 107 |
| `Sell-to Phone No.` | Text | 30 | Sipariş müşterisi: telefon | 171 |
| `Sell-to E-Mail` | Text | 80 | Sipariş müşterisi: e-posta | 172 |
| `Description` | Blob |  | Açıklama | 200 |
| `Dimension Set ID` | Integer |  | Boyut kümesi numarası | 480 |
| `Sell-to Contact No.` | Code | 20 | Siparişi veren ilgili kişi numarası | 5052 |
| `Bill-to Contact No.` | Code | 20 | Fatura kesilen ilgili kişi numarası | 5053 |
| `Create Contract Deferrals` | Boolean |  | Sözleşme ertelemesi oluştur | 8050 |
| `Without Contract Deferrals` | Boolean |  | Erteleme oluşturma; kaldırılacak | 8051 |
| `Detail Overview` | Enum |  | Ayrıntı dökümü (0 Yok, 1 Fiyatsız, 2 Tam) | 8052 |
| `Billing Rhythm Filter` | DateFormula |  | Faturalama sıklığı süzgeci; FlowFilter, SQL'de yok | 8053 |
| `Dimension from Job No.` | Code | 20 | Boyutların alınacağı proje | 8054 |
| `Billing Base Date` | Date |  | Faturalama başlangıç tarihi | 8055 |
| `Default Billing Rhythm` | DateFormula |  | Varsayılan faturalama sıklığı | 8056 |
| `Next Billing From` | Date |  | Sonraki faturalama başlangıcı | 8057 |
| `Next Billing To` | Date |  | Sonraki faturalama bitişi | 8058 |
| `Contractor Name in coll. Inv.` | Boolean |  | Toplu faturada sözleşme sahibi adını yaz | 8059 |
| `Recipient Name in coll. Inv.` | Boolean |  | Toplu faturada alıcı adını yaz | 8060 |
| `Assigned User ID` | Code | 50 | Atanan kullanıcı | 9000 |
| `Active` | Boolean |  | Etkin | 9500 |
| `Contract Type` | Code | 10 | Sözleşme türü kodu | 9501 |
| `Description Preview` | Text | 100 | Açıklamanın önizlemesi | 9502 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `Sell-to Customer No.` | [`Customer`](02-musteri.md#customer) | No. ile eşleşir |
| `Bill-to Customer No.` | [`Customer`](02-musteri.md#customer) | No. ile eşleşir |
| `Bill-to Name` | [`Customer`](02-musteri.md#customer) | Name ile eşleşir |
| `Bill-to City` | [`Post Code`](20-genel.md#post-code) | City ile eşleşir; Bill-to Country/Region Code = '' iken |
| `Ship-to Code` | [`Ship-to Address`](02-musteri.md#ship-to-address) | Code ile eşleşir; Customer No. = Sell-to Customer No. |
| `Ship-to City` | [`Post Code`](20-genel.md#post-code) | City ile eşleşir; Ship-to Country/Region Code = '' iken |
| `Payment Terms Code` | [`Payment Terms`](02-musteri.md#payment-terms) | Code ile eşleşir |
| `Shortcut Dimension 1 Code` | [`Dimension Value`](01-finans.md#dimension-value) | Code ile eşleşir; Global Dimension No. = 1 |
| `Shortcut Dimension 2 Code` | [`Dimension Value`](01-finans.md#dimension-value) | Code ile eşleşir; Global Dimension No. = 2 |
| `Currency Code` | [`Currency`](01-finans.md#currency) | Code ile eşleşir |
| `Customer Price Group` | [`Customer Price Group`](07-fiyat.md#customer-price-group) | Code ile eşleşir |
| `Salesperson Code` | [`Salesperson/Purchaser`](16-crm.md#salespersonpurchaser) | Code ile eşleşir |
| `Sell-to Customer Name` | [`Customer`](02-musteri.md#customer) | Name ile eşleşir |
| `Sell-to City` | [`Post Code`](20-genel.md#post-code) | City ile eşleşir; Sell-to Country/Region Code = '' iken |
| `Bill-to Post Code` | [`Post Code`](20-genel.md#post-code) | anahtarla eşleşir |
| `Bill-to Country/Region Code` | [`Country/Region`](20-genel.md#countryregion) | Code ile eşleşir |
| `Sell-to Post Code` | [`Post Code`](20-genel.md#post-code) | anahtarla eşleşir; Sell-to Country/Region Code = '' iken |
| `Sell-to Country/Region Code` | [`Country/Region`](20-genel.md#countryregion) | Code ile eşleşir |
| `Ship-to Post Code` | [`Post Code`](20-genel.md#post-code) | anahtarla eşleşir; Ship-to Country/Region Code = '' iken |
| `Ship-to Country/Region Code` | [`Country/Region`](20-genel.md#countryregion) | Code ile eşleşir |
| `Payment Method Code` | [`Payment Method`](04-banka-odeme.md#payment-method) | Code ile eşleşir |
| `No. Series` | [`No. Series`](20-genel.md#no-series) | Code ile eşleşir |
| `Dimension Set ID` | [`Dimension Set Entry`](01-finans.md#dimension-set-entry) | Dimension Set ID ile eşleşir |
| `Sell-to Contact No.` | [`Contact`](16-crm.md#contact) | No. ile eşleşir |
| `Bill-to Contact No.` | [`Contact`](16-crm.md#contact) | No. ile eşleşir |
| `Dimension from Job No.` | [`Job`](12-proje-kaynak.md#job) | No. ile eşleşir; Bill-to Customer No. = Bill-to Customer No. |
| `Assigned User ID` | [`User Setup`](21-sistem.md#user-setup) | User ID ile eşleşir |
| `Contract Type` | [`Subscription Contract Type`](#subscription-contract-type) | Code ile eşleşir |

## Cust. Sub. Contract Deferral

Müşteri sözleşmesi gelir ertelemeleri

> Tablo numarası 8066. SQL adı: `[ŞİRKET ADI$Cust_ Sub_ Contract Deferral$3099ffc7-4cf7-4df6-9b96-7e4bc2bb587c]` (Subscription Billing uygulaması).

**Birincil anahtar:** `Entry No.`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Entry No.` | Integer |  | Kayıt numarası | 1 |
| `Subscription Contract No.` | Code | 20 | Abonelik sözleşmesi numarası | 2 |
| `Document Type` | Enum |  | Belge türü (0 Yok, 1 Fatura, 2 Alacak dekontu) | 3 |
| `Document No.` | Code | 20 | Belge numarası | 4 |
| `Subscription Contract Type` | Code | 10 | Abonelik sözleşmesi türü | 5 |
| `Released` | Boolean |  | Serbest bırakıldı | 6 |
| `Posting Date` | Date |  | Kayıt (muhasebeleştirme) tarihi | 7 |
| `Amount` | Decimal |  | Tutar | 8 |
| `Customer No.` | Code | 20 | Müşteri numarası | 9 |
| `User ID` | Code | 50 | Kullanıcı | 10 |
| `Discount Amount` | Decimal |  | İskonto tutarı | 13 |
| `Deferral Base Amount` | Decimal |  | Ertelenen matrah tutarı | 14 |
| `Discount %` | Decimal |  | İskonto (%) | 15 |
| `Bill-to Customer No.` | Code | 20 | Fatura kesilen müşteri numarası | 16 |
| `Document Line No.` | Integer |  | Belge satır numarası | 17 |
| `Document Posting Date` | Date |  | Belgenin kayıt tarihi | 18 |
| `Release Posting Date` | Date |  | Ertelemenin çözüldüğü kayıt tarihi | 19 |
| `G/L Entry No.` | Integer |  | Muhasebe kaydı numarası | 20 |
| `Number of Days` | Integer |  | Gün sayısı | 21 |
| `Subscription Contract Line No.` | Integer |  | Abonelik sözleşmesi satır numarası | 22 |
| `Subscription Description` | Text | 100 | Abonelik açıklaması | 23 |
| `Subscription Line Description` | Text | 100 | Abonelik satırı açıklaması | 24 |
| `Discount` | Boolean |  | İskonto satırı | 25 |
| `Currency Code` | Code | 10 | Para birimi kodu (boş: yerel para birimi) | 26 |
| `G/L Account No.` | Code | 20 | Ana hesap numarası | 27 |
| `Gen. Bus. Posting Group` | Code | 20 | Genel iş muhasebe grubu | 74 |
| `Gen. Prod. Posting Group` | Code | 20 | Genel ürün muhasebe grubu | 75 |
| `Dimension Set ID` | Integer |  | Boyut kümesi numarası | 480 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `Subscription Contract No.` | [`Customer Subscription Contract`](#customer-subscription-contract) | No. ile eşleşir |
| `Subscription Contract Type` | [`Subscription Contract Type`](#subscription-contract-type) | Code ile eşleşir |
| `Customer No.` | [`Customer`](02-musteri.md#customer) | No. ile eşleşir |
| `User ID` | [`User Setup`](21-sistem.md#user-setup) | User ID ile eşleşir |
| `Bill-to Customer No.` | [`Customer`](02-musteri.md#customer) | No. ile eşleşir |
| `G/L Entry No.` | [`G/L Entry`](01-finans.md#gl-entry) | Entry No. ile eşleşir |
| `Subscription Contract Line No.` | [`Cust. Sub. Contract Line`](#cust-sub-contract-line) | Line No. ile eşleşir; Subscription Contract No. = Subscription Contract No. |
| `G/L Account No.` | [`G/L Account`](01-finans.md#gl-account) | No. ile eşleşir |
| `Gen. Bus. Posting Group` | [`Gen. Business Posting Group`](01-finans.md#gen-business-posting-group) | Code ile eşleşir |
| `Gen. Prod. Posting Group` | [`Gen. Product Posting Group`](01-finans.md#gen-product-posting-group) | Code ile eşleşir |
| `Dimension Set ID` | [`Dimension Set Entry`](01-finans.md#dimension-set-entry) | Dimension Set ID ile eşleşir |

## Vend. Sub. Contract Deferral

Satıcı sözleşmesi gider ertelemeleri

> Tablo numarası 8072. SQL adı: `[ŞİRKET ADI$Vend_ Sub_ Contract Deferral$3099ffc7-4cf7-4df6-9b96-7e4bc2bb587c]` (Subscription Billing uygulaması).

**Birincil anahtar:** `Entry No.`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Entry No.` | Integer |  | Kayıt numarası | 1 |
| `Subscription Contract No.` | Code | 20 | Abonelik sözleşmesi numarası | 2 |
| `Document Type` | Enum |  | Belge türü (0 Yok, 1 Fatura, 2 Alacak dekontu) | 3 |
| `Document No.` | Code | 20 | Belge numarası | 4 |
| `Subscription Contract Type` | Code | 10 | Abonelik sözleşmesi türü | 5 |
| `Released` | Boolean |  | Serbest bırakıldı | 6 |
| `Posting Date` | Date |  | Kayıt (muhasebeleştirme) tarihi | 7 |
| `Amount` | Decimal |  | Tutar | 8 |
| `Vendor No.` | Code | 20 | Satıcı numarası | 9 |
| `User ID` | Code | 50 | Kullanıcı | 10 |
| `Discount Amount` | Decimal |  | İskonto tutarı | 13 |
| `Deferral Base Amount` | Decimal |  | Ertelenen matrah tutarı | 14 |
| `Discount %` | Decimal |  | İskonto (%) | 15 |
| `Pay-to Vendor No.` | Code | 20 | Ödeme yapılacak satıcı numarası | 16 |
| `Document Line No.` | Integer |  | Belge satır numarası | 17 |
| `Document Posting Date` | Date |  | Belgenin kayıt tarihi | 18 |
| `Release Posting Date` | Date |  | Ertelemenin çözüldüğü kayıt tarihi | 19 |
| `G/L Entry No.` | Integer |  | Muhasebe kaydı numarası | 20 |
| `Number of Days` | Integer |  | Gün sayısı | 21 |
| `Subscription Contract Line No.` | Integer |  | Abonelik sözleşmesi satır numarası | 22 |
| `Subscription Description` | Text | 100 | Abonelik açıklaması | 23 |
| `Subscription Line Description` | Text | 100 | Abonelik satırı açıklaması | 24 |
| `Discount` | Boolean |  | İskonto satırı | 25 |
| `Currency Code` | Code | 10 | Para birimi kodu (boş: yerel para birimi) | 26 |
| `G/L Account No.` | Code | 20 | Ana hesap numarası | 27 |
| `Gen. Bus. Posting Group` | Code | 20 | Genel iş muhasebe grubu | 74 |
| `Gen. Prod. Posting Group` | Code | 20 | Genel ürün muhasebe grubu | 75 |
| `Dimension Set ID` | Integer |  | Boyut kümesi numarası | 480 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `Subscription Contract No.` | [`Vendor Subscription Contract`](#vendor-subscription-contract) | No. ile eşleşir |
| `Subscription Contract Type` | [`Subscription Contract Type`](#subscription-contract-type) | Code ile eşleşir |
| `Vendor No.` | [`Vendor`](03-satici.md#vendor) | No. ile eşleşir |
| `User ID` | [`User Setup`](21-sistem.md#user-setup) | User ID ile eşleşir |
| `Pay-to Vendor No.` | [`Vendor`](03-satici.md#vendor) | No. ile eşleşir |
| `G/L Entry No.` | [`G/L Entry`](01-finans.md#gl-entry) | Entry No. ile eşleşir |
| `Subscription Contract Line No.` | [`Vend. Sub. Contract Line`](#vend-sub-contract-line) | Line No. ile eşleşir |
| `G/L Account No.` | [`G/L Account`](01-finans.md#gl-account) | No. ile eşleşir |
| `Gen. Bus. Posting Group` | [`Gen. Business Posting Group`](01-finans.md#gen-business-posting-group) | Code ile eşleşir |
| `Gen. Prod. Posting Group` | [`Gen. Product Posting Group`](01-finans.md#gen-product-posting-group) | Code ile eşleşir |
| `Dimension Set ID` | [`Dimension Set Entry`](01-finans.md#dimension-set-entry) | Dimension Set ID ile eşleşir |

## Imported Cust. Sub. Contract

İçe alınan müşteri sözleşmeleri

> Tablo numarası 8010. SQL adı: `[ŞİRKET ADI$Imported Cust_ Sub_ Contract$3099ffc7-4cf7-4df6-9b96-7e4bc2bb587c]` (Subscription Billing uygulaması).

**Birincil anahtar:** `Entry No.`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Entry No.` | Integer |  | Kayıt numarası | 1 |
| `Subscription Contract No.` | Code | 20 | Abonelik sözleşmesi numarası | 2 |
| `Sell-to Customer No.` | Code | 20 | Siparişi veren müşteri numarası | 3 |
| `Sell-to Contact No.` | Code | 20 | Siparişi veren ilgili kişi numarası | 4 |
| `Bill-to Customer No.` | Code | 20 | Fatura kesilen müşteri numarası | 5 |
| `Bill-to Contact No.` | Code | 20 | Fatura kesilen ilgili kişi numarası | 6 |
| `Subscription Contract Type` | Code | 10 | Abonelik sözleşmesi türü | 7 |
| `Description` | Text | 200 | Açıklama | 8 |
| `Your Reference` | Text | 35 | Karşı tarafın referansı | 11 |
| `Salesperson Code` | Code | 20 | Satış temsilcisi kodu | 12 |
| `Assigned User ID` | Code | 50 | Atanan kullanıcı | 13 |
| `Without Contract Deferrals` | Boolean |  | Erteleme oluşturma; kaldırılacak | 14 |
| `Detail Overview` | Enum |  | Ayrıntı dökümü (0 Yok, 1 Fiyatsız, 2 Tam) | 15 |
| `Dimension from Job No.` | Code | 20 | Boyutların alınacağı proje | 16 |
| `Ship-to Code` | Code | 10 | Sevk adresi kodu | 17 |
| `Payment Terms Code` | Code | 10 | Ödeme koşulu kodu | 18 |
| `Payment Method Code` | Code | 10 | Ödeme yöntemi kodu | 19 |
| `Shortcut Dimension 1 Code` | Code | 20 | 1. kısayol boyutu değeri kodu | 20 |
| `Shortcut Dimension 2 Code` | Code | 20 | 2. kısayol boyutu değeri kodu | 21 |
| `Currency Code` | Code | 10 | Para birimi kodu (boş: yerel para birimi) | 22 |
| `Contract created` | Boolean |  | Sözleşme oluşturuldu | 100 |
| `Error Text` | Text | 250 | Hata metni | 101 |
| `Processed by` | Code | 50 | İşleyen kullanıcı | 102 |
| `Processed at` | DateTime |  | İşlenme zamanı | 103 |
| `Create Contract Deferrals` | Boolean |  | Sözleşme ertelemesi oluştur | 8050 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `Sell-to Customer No.` | [`Customer`](02-musteri.md#customer) | No. ile eşleşir |
| `Sell-to Contact No.` | [`Contact`](16-crm.md#contact) | No. ile eşleşir |
| `Bill-to Customer No.` | [`Customer`](02-musteri.md#customer) | No. ile eşleşir |
| `Bill-to Contact No.` | [`Contact`](16-crm.md#contact) | No. ile eşleşir |
| `Subscription Contract Type` | [`Subscription Contract Type`](#subscription-contract-type) | Code ile eşleşir |
| `Salesperson Code` | [`Salesperson/Purchaser`](16-crm.md#salespersonpurchaser) | Code ile eşleşir |
| `Assigned User ID` | [`User Setup`](21-sistem.md#user-setup) | User ID ile eşleşir |
| `Dimension from Job No.` | [`Job`](12-proje-kaynak.md#job) | No. ile eşleşir; Bill-to Customer No. = Bill-to Customer No. |
| `Ship-to Code` | [`Ship-to Address`](02-musteri.md#ship-to-address) | Code ile eşleşir; Customer No. = Sell-to Customer No. |
| `Payment Terms Code` | [`Payment Terms`](02-musteri.md#payment-terms) | Code ile eşleşir |
| `Payment Method Code` | [`Payment Method`](04-banka-odeme.md#payment-method) | Code ile eşleşir |
| `Shortcut Dimension 1 Code` | [`Dimension Value`](01-finans.md#dimension-value) | Code ile eşleşir; Global Dimension No. = 1 |
| `Shortcut Dimension 2 Code` | [`Dimension Value`](01-finans.md#dimension-value) | Code ile eşleşir; Global Dimension No. = 2 |
| `Currency Code` | [`Currency`](01-finans.md#currency) | Code ile eşleşir |
| `Processed by` | [`User Setup`](21-sistem.md#user-setup) | User ID ile eşleşir |

## Imported Subscription Header

İçe alınan abonelikler

> Tablo numarası 8008. SQL adı: `[ŞİRKET ADI$Imported Subscription Header$3099ffc7-4cf7-4df6-9b96-7e4bc2bb587c]` (Subscription Billing uygulaması).

**Birincil anahtar:** `Entry No.`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Entry No.` | Integer |  | Kayıt numarası | 1 |
| `Subscription Header No.` | Code | 20 | Abonelik numarası | 2 |
| `End-User Customer No.` | Code | 20 | Son kullanıcı müşteri numarası | 3 |
| `Bill-to Customer No.` | Code | 20 | Fatura kesilen müşteri numarası | 4 |
| `Bill-to Contact No.` | Code | 20 | Fatura kesilen ilgili kişi numarası | 5 |
| `Ship-to Code` | Code | 10 | Sevk adresi kodu | 6 |
| `Item No.` | Code | 20 | Stok numarası | 7 |
| `Description` | Text | 100 | Açıklama | 8 |
| `Customer Reference` | Text | 35 | Müşteri referansı | 10 |
| `Serial No.` | Code | 50 | Seri numarası | 11 |
| `Version` | Text | 100 | Ürün sürümü | 12 |
| `Key` | Text | 100 | Kullanılacak anahtar | 13 |
| `Provision Start Date` | Date |  | Kullanımın başlangıç tarihi | 14 |
| `Provision End Date` | Date |  | Kullanımın bitiş tarihi | 15 |
| `End-User Contact No.` | Code | 20 | Son kullanıcının ilgili kişi numarası | 16 |
| `Unit of Measure` | Code | 10 | Ölçü birimi | 17 |
| `Quantity (Decimal)` | Decimal |  | Miktar (ondalıklı) | 19 |
| `Subscription Header created` | Boolean |  | Abonelik oluşturuldu | 100 |
| `Error Text` | Text | 250 | Hata metni | 101 |
| `Processed by` | Code | 50 | İşleyen kullanıcı | 102 |
| `Processed at` | DateTime |  | İşlenme zamanı | 103 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `Subscription Header No.` | [`Subscription Header`](#subscription-header) | No. ile eşleşir |
| `End-User Customer No.` | [`Customer`](02-musteri.md#customer) | No. ile eşleşir |
| `Bill-to Customer No.` | [`Customer`](02-musteri.md#customer) | No. ile eşleşir |
| `Bill-to Contact No.` | [`Contact`](16-crm.md#contact) | No. ile eşleşir |
| `Ship-to Code` | [`Ship-to Address`](02-musteri.md#ship-to-address) | Code ile eşleşir; Customer No. = End-User Customer No. |
| `Item No.` | [`Item`](08-stok.md#item) | No. ile eşleşir |
| `End-User Contact No.` | [`Contact`](16-crm.md#contact) | No. ile eşleşir |
| `Unit of Measure` | [`Item Unit of Measure`](08-stok.md#item-unit-of-measure) | Code ile eşleşir; Item No. = Item No. |
| `Processed by` | [`User Setup`](21-sistem.md#user-setup) | User ID ile eşleşir |

## Imported Subscription Line

İçe alınan abonelik satırları

> Tablo numarası 8009. SQL adı: `[ŞİRKET ADI$Imported Subscription Line$3099ffc7-4cf7-4df6-9b96-7e4bc2bb587c]` (Subscription Billing uygulaması).

**Birincil anahtar:** `Entry No.`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Entry No.` | Integer |  | Kayıt numarası | 1 |
| `Subscription Header No.` | Code | 20 | Abonelik numarası | 2 |
| `Subscription Line Entry No.` | Integer |  | Abonelik satırı kayıt numarası | 3 |
| `Partner` | Enum |  | Taraf (0 Müşteri, 1 Satıcı) | 4 |
| `Subscription Contract No.` | Code | 20 | Abonelik sözleşmesi numarası | 5 |
| `Subscription Contract Line No.` | Integer |  | Abonelik sözleşmesi satır numarası | 6 |
| `Sub. Contract Line Type` | Enum |  | Sözleşme satırı türü (0 Yorum, 1 Abonelik satırı, 10 Stok, 20 Ana hesap) | 7 |
| `Subscription Package Code` | Code | 20 | Abonelik paketi kodu | 8 |
| `Template Code` | Code | 20 | Şablon kodu | 9 |
| `Description` | Text | 100 | Açıklama | 10 |
| `Subscription Line Start Date` | Date |  | Abonelik satırı başlangıcı | 11 |
| `Subscription Line End Date` | Date |  | Abonelik satırı bitişi | 12 |
| `Next Billing Date` | Date |  | Sonraki faturalama tarihi | 13 |
| `Calculation Base Amount` | Decimal |  | Hesaplama matrahı tutarı | 15 |
| `Calculation Base %` | Decimal |  | Matrahtan alınan oran (%) | 16 |
| `Discount %` | Decimal |  | İskonto (%) | 17 |
| `Discount Amount` | Decimal |  | İskonto tutarı | 18 |
| `Amount` | Decimal |  | Tutar | 19 |
| `Billing Base Period` | DateFormula |  | Tutarın ait olduğu dönem | 20 |
| `Invoicing via` | Enum |  | Faturalama yolu (0 Satış, 1 Abonelik sözleşmesi) | 21 |
| `Invoicing Item No.` | Code | 20 | Faturada kullanılacak stok numarası | 22 |
| `Notice Period` | DateFormula |  | İhbar süresi | 23 |
| `Initial Term` | DateFormula |  | İlk süre | 24 |
| `Extension Term` | DateFormula |  | Uzatma süresi | 25 |
| `Billing Rhythm` | DateFormula |  | Faturalama sıklığı | 26 |
| `Discount Amount (LCY)` | Decimal |  | İskonto tutarı, yerel para biriminde | 27 |
| `Amount (LCY)` | Decimal |  | Tutar, yerel para biriminde | 28 |
| `Currency Code` | Code | 10 | Para birimi kodu (boş: yerel para birimi) | 29 |
| `Currency Factor` | Decimal |  | Kur çarpanı (döviz tutarı / yerel tutar) | 30 |
| `Currency Factor Date` | Date |  | Kurun alındığı tarih | 31 |
| `Calculation Base Amount (LCY)` | Decimal |  | Hesaplama matrahı tutarı, yerel para biriminde | 32 |
| `Quantity` | Decimal |  | Miktar; FlowField, SQL'de yok, kaynağı Subscription Header | 37 |
| `Next Price Update` | Date |  | Sonraki fiyat güncelleme tarihi | 39 |
| `Exclude from Price Update` | Boolean |  | Fiyat güncellemesi dışında | 40 |
| `Create Contract Deferrals` | Enum |  | Sözleşme ertelemesi oluştur (0 Sözleşmeye göre, 1 Evet, 2 Hayır) | 41 |
| `Subscription Line created` | Boolean |  | Abonelik satırı oluşturuldu | 100 |
| `Error Text` | Text | 250 | Hata metni | 101 |
| `Processed by` | Code | 50 | İşleyen kullanıcı | 102 |
| `Processed at` | DateTime |  | İşlenme zamanı | 103 |
| `Sub. Contract Line created` | Boolean |  | Sözleşme satırı oluşturuldu | 104 |
| `Usage Based Billing` | Boolean |  | Kullanıma göre faturalama | 8000 |
| `Usage Based Pricing` | Enum |  | Kullanıma göre fiyatlandırma yöntemi (0 Yok, 1 Kullanım miktarı, 2 Sabit miktar, 3 Birim maliyete ek) | 8001 |
| `Pricing Unit Cost Surcharge %` | Decimal |  | Birim maliyete eklenecek oran (%) | 8002 |
| `Supplier Reference Entry No.` | Integer |  | Tedarikçi referansı kayıt numarası | 8003 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `Subscription Header No.` | [`Subscription Header`](#subscription-header) | No. ile eşleşir |
| `Subscription Contract No.` | [`Customer Subscription Contract`](#customer-subscription-contract) | No. ile eşleşir; Partner = Customer iken |
| `Subscription Contract No.` | [`Vendor Subscription Contract`](#vendor-subscription-contract) | No. ile eşleşir; Partner = Vendor iken |
| `Subscription Contract Line No.` | [`Cust. Sub. Contract Line`](#cust-sub-contract-line) | Line No. ile eşleşir; Subscription Contract No. = Subscription Contract No.; Partner = Customer iken |
| `Subscription Contract Line No.` | [`Vend. Sub. Contract Line`](#vend-sub-contract-line) | Line No. ile eşleşir; Subscription Contract No. = Subscription Contract No.; Partner = Vendor iken |
| `Subscription Package Code` | [`Subscription Package`](#subscription-package) | Code ile eşleşir |
| `Template Code` | [`Sub. Package Line Template`](#sub-package-line-template) | Code ile eşleşir |
| `Invoicing Item No.` | [`Item`](08-stok.md#item) | No. ile eşleşir |
| `Currency Code` | [`Currency`](01-finans.md#currency) | Code ile eşleşir |
| `Processed by` | [`User Setup`](21-sistem.md#user-setup) | User ID ile eşleşir |
| `Supplier Reference Entry No.` | [`Usage Data Supplier Reference`](#usage-data-supplier-reference) | Entry No. ile eşleşir |

## Sales Sub. Line Archive

Arşivlenen satış belgesinin abonelik satırları

> Tablo numarası 8069. SQL adı: `[ŞİRKET ADI$Sales Sub_ Line Archive$3099ffc7-4cf7-4df6-9b96-7e4bc2bb587c]` (Subscription Billing uygulaması).

**Birincil anahtar:** `Line No.`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Document Type` | Enum |  | Belge türü (0 Teklif, 1 Sipariş, 2 Fatura, 3 Alacak dekontu, 4 Çerçeve sipariş, 5 İade siparişi) | 1 |
| `Document No.` | Code | 20 | Belge numarası | 2 |
| `Document Line No.` | Integer |  | Belge satır numarası | 3 |
| `Line No.` | Integer |  | Satır numarası | 4 |
| `Version No.` | Integer |  | Sürüm numarası | 5 |
| `Doc. No. Occurrence` | Integer |  | Belge numarasının kaçıncı kullanımı | 6 |
| `Item No.` | Code | 20 | Stok numarası | 10 |
| `Item Description` | Text | 100 | Stok açıklaması; FlowField, SQL'de yok, kaynağı Item | 11 |
| `Partner` | Enum |  | Taraf (0 Müşteri, 1 Satıcı) | 12 |
| `Description` | Text | 100 | Açıklama | 13 |
| `Calculation Base Type` | Enum |  | Hesaplama matrahı türü (0 Stok fiyatı, 1 Belge fiyatı, 2 Belge fiyatı ve iskontosu) | 14 |
| `Calculation Base Amount` | Decimal |  | Hesaplama matrahı tutarı | 15 |
| `Calculation Base %` | Decimal |  | Matrahtan alınan oran (%) | 16 |
| `Price` | Decimal |  | Fiyat | 17 |
| `Discount %` | Decimal |  | İskonto (%) | 18 |
| `Discount Amount` | Decimal |  | İskonto tutarı | 19 |
| `Amount` | Decimal |  | Tutar | 20 |
| `Sub. Line Start Formula` | DateFormula |  | Abonelik satırı başlangıç formülü | 21 |
| `Agreed Sub. Line Start Date` | Date |  | Kararlaştırılan başlangıç tarihi | 22 |
| `Initial Term` | DateFormula |  | İlk süre | 23 |
| `Notice Period` | DateFormula |  | İhbar süresi | 24 |
| `Extension Term` | DateFormula |  | Uzatma süresi | 25 |
| `Billing Base Period` | DateFormula |  | Tutarın ait olduğu dönem | 26 |
| `Billing Rhythm` | DateFormula |  | Faturalama sıklığı | 27 |
| `Invoicing via` | Enum |  | Faturalama yolu (0 Satış, 1 Abonelik sözleşmesi) | 28 |
| `Template` | Code | 20 | Şablon | 30 |
| `Package Code` | Code | 20 | Paket kodu | 31 |
| `Customer Price Group` | Code | 10 | Müşteri fiyat grubu | 32 |
| `Currency Code` | Code | 10 | Para birimi kodu (boş: yerel para birimi) | 34 |
| `Linked to No.` | Code | 20 | Bağlı belge numarası | 60 |
| `Linked to Line No.` | Integer |  | Bağlı belge satır numarası | 61 |
| `Process` | Enum |  | İşlem (0 Sözleşmeye bağlı değil, 1 Sözleşmeye bağlı, 2 Sözleşme yenileme) | 62 |
| `Unit Cost` | Decimal |  | Birim maliyet | 100 |
| `Unit Cost (LCY)` | Decimal |  | Birim maliyet, yerel para biriminde | 101 |
| `Usage Based Billing` | Boolean |  | Kullanıma göre faturalama | 8000 |
| `Usage Based Pricing` | Enum |  | Kullanıma göre fiyatlandırma yöntemi (0 Yok, 1 Kullanım miktarı, 2 Sabit miktar, 3 Birim maliyete ek) | 8001 |
| `Pricing Unit Cost Surcharge %` | Decimal |  | Birim maliyete eklenecek oran (%) | 8002 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `Document No.` | [`Sales Header Archive`](05-satis.md#sales-header-archive) | No. ile eşleşir; Document Type = Document Type |
| `Item No.` | [`Item`](08-stok.md#item) | No. ile eşleşir |
| `Template` | [`Sub. Package Line Template`](#sub-package-line-template) | Code ile eşleşir |
| `Package Code` | [`Subscription Package`](#subscription-package) | Code ile eşleşir |
| `Customer Price Group` | [`Customer Price Group`](07-fiyat.md#customer-price-group) | Code ile eşleşir |

## Sales Subscription Line

Satış satırına bağlı abonelik satırları

> Tablo numarası 8068. SQL adı: `[ŞİRKET ADI$Sales Subscription Line$3099ffc7-4cf7-4df6-9b96-7e4bc2bb587c]` (Subscription Billing uygulaması).

**Birincil anahtar:** `Line No.`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Document Type` | Enum |  | Belge türü (0 Teklif, 1 Sipariş, 2 Fatura, 3 Alacak dekontu, 4 Çerçeve sipariş, 5 İade siparişi) | 1 |
| `Document No.` | Code | 20 | Belge numarası | 2 |
| `Document Line No.` | Integer |  | Belge satır numarası | 3 |
| `Line No.` | Integer |  | Satır numarası | 4 |
| `Item No.` | Code | 20 | Stok numarası | 10 |
| `Item Description` | Text | 100 | Stok açıklaması; FlowField, SQL'de yok, kaynağı Sales Line | 11 |
| `Partner` | Enum |  | Taraf (0 Müşteri, 1 Satıcı) | 12 |
| `Description` | Text | 100 | Açıklama | 13 |
| `Calculation Base Type` | Enum |  | Hesaplama matrahı türü (0 Stok fiyatı, 1 Belge fiyatı, 2 Belge fiyatı ve iskontosu) | 14 |
| `Calculation Base Amount` | Decimal |  | Hesaplama matrahı tutarı | 15 |
| `Calculation Base %` | Decimal |  | Matrahtan alınan oran (%) | 16 |
| `Price` | Decimal |  | Fiyat | 17 |
| `Discount %` | Decimal |  | İskonto (%) | 18 |
| `Discount Amount` | Decimal |  | İskonto tutarı | 19 |
| `Amount` | Decimal |  | Tutar | 20 |
| `Sub. Line Start Formula` | DateFormula |  | Abonelik satırı başlangıç formülü | 21 |
| `Agreed Sub. Line Start Date` | Date |  | Kararlaştırılan başlangıç tarihi | 22 |
| `Initial Term` | DateFormula |  | İlk süre | 23 |
| `Notice Period` | DateFormula |  | İhbar süresi | 24 |
| `Extension Term` | DateFormula |  | Uzatma süresi | 25 |
| `Billing Base Period` | DateFormula |  | Tutarın ait olduğu dönem | 26 |
| `Billing Rhythm` | DateFormula |  | Faturalama sıklığı | 27 |
| `Invoicing via` | Enum |  | Faturalama yolu (0 Satış, 1 Abonelik sözleşmesi) | 28 |
| `Template` | Code | 20 | Şablon | 30 |
| `Subscription Package Code` | Code | 20 | Abonelik paketi kodu | 31 |
| `Customer Price Group` | Code | 10 | Müşteri fiyat grubu | 32 |
| `Discount` | Boolean |  | İskonto satırı | 33 |
| `Create Contract Deferrals` | Enum |  | Sözleşme ertelemesi oluştur (0 Sözleşmeye göre, 1 Evet, 2 Hayır) | 40 |
| `Subscription Header No.` | Code | 20 | Abonelik numarası | 50 |
| `Subscription Line Entry No.` | Integer |  | Abonelik satırı kayıt numarası | 51 |
| `Price Binding Period` | DateFormula |  | Fiyatın sabit kalacağı süre | 54 |
| `Period Calculation` | Enum |  | Dönem hesaplama yöntemi (0 Ay başına göre, 1 Ay sonuna göre) | 59 |
| `Linked to No.` | Code | 20 | Bağlı belge numarası | 60 |
| `Linked to Line No.` | Integer |  | Bağlı belge satır numarası | 61 |
| `Process` | Enum |  | İşlem (0 Sözleşmeye bağlı değil, 1 Sözleşmeye bağlı, 2 Sözleşme yenileme) | 62 |
| `Unit Cost` | Decimal |  | Birim maliyet | 100 |
| `Unit Cost (LCY)` | Decimal |  | Birim maliyet, yerel para biriminde | 101 |
| `Currency Code` | Code | 10 | Para birimi kodu (boş: yerel para birimi); FlowField, SQL'de yok, kaynağı Sales Header | 102 |
| `Usage Based Billing` | Boolean |  | Kullanıma göre faturalama | 8000 |
| `Usage Based Pricing` | Enum |  | Kullanıma göre fiyatlandırma yöntemi (0 Yok, 1 Kullanım miktarı, 2 Sabit miktar, 3 Birim maliyete ek) | 8001 |
| `Pricing Unit Cost Surcharge %` | Decimal |  | Birim maliyete eklenecek oran (%) | 8002 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `Document No.` | [`Sales Header`](05-satis.md#sales-header) | No. ile eşleşir; Document Type = Document Type |
| `Item No.` | [`Item`](08-stok.md#item) | No. ile eşleşir |
| `Template` | [`Sub. Package Line Template`](#sub-package-line-template) | Code ile eşleşir |
| `Subscription Package Code` | [`Subscription Package`](#subscription-package) | Code ile eşleşir |
| `Customer Price Group` | [`Customer Price Group`](07-fiyat.md#customer-price-group) | Code ile eşleşir |
| `Subscription Header No.` | [`Subscription Header`](#subscription-header) | No. ile eşleşir |
| `Subscription Line Entry No.` | [`Subscription Line`](#subscription-line) | Entry No. ile eşleşir |

## Item Subscription Package

Stoka bağlı abonelik paketleri

> Tablo numarası 8058. SQL adı: `[ŞİRKET ADI$Item Subscription Package$3099ffc7-4cf7-4df6-9b96-7e4bc2bb587c]` (Subscription Billing uygulaması).

**Birincil anahtar:** `Item No.`, `Code`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Item No.` | Code | 20 | Stok numarası | 1 |
| `Code` | Code | 20 | Kod | 2 |
| `Description` | Text | 100 | Açıklama; FlowField, SQL'de yok, kaynağı Subscription Package | 3 |
| `Standard` | Boolean |  | Standart paket | 4 |
| `Price Group` | Code | 10 | Fiyat grubu | 5 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `Item No.` | [`Item`](08-stok.md#item) | No. ile eşleşir |
| `Code` | [`Subscription Package`](#subscription-package) | Code ile eşleşir |
| `Price Group` | [`Customer Price Group`](07-fiyat.md#customer-price-group) | Code ile eşleşir |

## Item Templ. Sub. Package

Stok şablonuna bağlı abonelik paketleri

> Tablo numarası 8005. SQL adı: `[ŞİRKET ADI$Item Templ_ Sub_ Package$3099ffc7-4cf7-4df6-9b96-7e4bc2bb587c]` (Subscription Billing uygulaması).

**Birincil anahtar:** `Item Template Code`, `Code`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Item Template Code` | Code | 20 | Stok şablonu kodu | 8000 |
| `Code` | Code | 20 | Kod | 8001 |
| `Description` | Text | 100 | Açıklama; FlowField, SQL'de yok, kaynağı Subscription Package | 8002 |
| `Standard` | Boolean |  | Standart paket | 8003 |
| `Price Group` | Code | 10 | Fiyat grubu; FlowField, SQL'de yok, kaynağı Subscription Package | 8004 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `Code` | [`Subscription Package`](#subscription-package) | Code ile eşleşir |

## Sub. Package Line Template

Abonelik paketi satır şablonları

> Tablo numarası 8054. SQL adı: `[ŞİRKET ADI$Sub_ Package Line Template$3099ffc7-4cf7-4df6-9b96-7e4bc2bb587c]` (Subscription Billing uygulaması).

**Birincil anahtar:** `Code`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Code` | Code | 20 | Kod | 1 |
| `Description` | Text | 100 | Açıklama | 2 |
| `Invoicing via` | Enum |  | Faturalama yolu (0 Satış, 1 Abonelik sözleşmesi) | 3 |
| `Invoicing Item No.` | Code | 20 | Faturada kullanılacak stok numarası | 4 |
| `Calculation Base Type` | Enum |  | Hesaplama matrahı türü (0 Stok fiyatı, 1 Belge fiyatı, 2 Belge fiyatı ve iskontosu) | 5 |
| `Calculation Base %` | Decimal |  | Matrahtan alınan oran (%) | 6 |
| `Billing Base Period` | DateFormula |  | Tutarın ait olduğu dönem | 7 |
| `Discount` | Boolean |  | İskonto satırı | 8 |
| `Create Contract Deferrals` | Enum |  | Sözleşme ertelemesi oluştur (0 Sözleşmeye göre, 1 Evet, 2 Hayır) | 40 |
| `Usage Based Billing` | Boolean |  | Kullanıma göre faturalama | 8000 |
| `Usage Based Pricing` | Enum |  | Kullanıma göre fiyatlandırma yöntemi (0 Yok, 1 Kullanım miktarı, 2 Sabit miktar, 3 Birim maliyete ek) | 8001 |
| `Pricing Unit Cost Surcharge %` | Decimal |  | Birim maliyete eklenecek oran (%) | 8002 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `Invoicing Item No.` | [`Item`](08-stok.md#item) | No. ile eşleşir |

## Subscription Line

Abonelik satırları (fiyat, dönem, sözleşme)

> Tablo numarası 8059. SQL adı: `[ŞİRKET ADI$Subscription Line$3099ffc7-4cf7-4df6-9b96-7e4bc2bb587c]` (Subscription Billing uygulaması).

**Birincil anahtar:** `Entry No.`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Subscription Header No.` | Code | 20 | Abonelik numarası | 1 |
| `Entry No.` | Integer |  | Kayıt numarası | 2 |
| `Subscription Package Code` | Code | 20 | Abonelik paketi kodu | 3 |
| `Template` | Code | 20 | Şablon | 4 |
| `Description` | Text | 100 | Açıklama | 5 |
| `Subscription Line Start Date` | Date |  | Abonelik satırı başlangıcı | 6 |
| `Subscription Line End Date` | Date |  | Abonelik satırı bitişi | 7 |
| `Next Billing Date` | Date |  | Sonraki faturalama tarihi | 8 |
| `Calculation Base Amount` | Decimal |  | Hesaplama matrahı tutarı | 9 |
| `Calculation Base %` | Decimal |  | Matrahtan alınan oran (%) | 10 |
| `Price` | Decimal |  | Fiyat | 11 |
| `Discount %` | Decimal |  | İskonto (%) | 12 |
| `Discount Amount` | Decimal |  | İskonto tutarı | 13 |
| `Amount` | Decimal |  | Tutar | 14 |
| `Billing Base Period` | DateFormula |  | Tutarın ait olduğu dönem | 15 |
| `Invoicing via` | Enum |  | Faturalama yolu (0 Satış, 1 Abonelik sözleşmesi) | 16 |
| `Invoicing Item No.` | Code | 20 | Faturada kullanılacak stok numarası | 17 |
| `Partner` | Enum |  | Taraf (0 Müşteri, 1 Satıcı) | 18 |
| `Subscription Contract No.` | Code | 20 | Abonelik sözleşmesi numarası | 19 |
| `Notice Period` | DateFormula |  | İhbar süresi | 20 |
| `Initial Term` | DateFormula |  | İlk süre | 21 |
| `Extension Term` | DateFormula |  | Uzatma süresi | 22 |
| `Billing Rhythm` | DateFormula |  | Faturalama sıklığı | 23 |
| `Cancellation Possible Until` | Date |  | Son iptal tarihi | 24 |
| `Term Until` | Date |  | Sürenin bitişi | 25 |
| `Sub. Header Customer No.` | Code | 20 | Aboneliğin müşteri numarası; FlowField, SQL'de yok, kaynağı Subscription Header | 26 |
| `Subscription Contract Line No.` | Integer |  | Abonelik sözleşmesi satır numarası | 27 |
| `Shortcut Dimension 1 Code` | Code | 20 | 1. kısayol boyutu değeri kodu | 29 |
| `Shortcut Dimension 2 Code` | Code | 20 | 2. kısayol boyutu değeri kodu | 30 |
| `Price (LCY)` | Decimal |  | Fiyat, yerel para biriminde | 31 |
| `Discount Amount (LCY)` | Decimal |  | İskonto tutarı, yerel para biriminde | 32 |
| `Amount (LCY)` | Decimal |  | Tutar, yerel para biriminde | 33 |
| `Currency Code` | Code | 10 | Para birimi kodu (boş: yerel para birimi) | 34 |
| `Currency Factor` | Decimal |  | Kur çarpanı (döviz tutarı / yerel tutar) | 35 |
| `Currency Factor Date` | Date |  | Kurun alındığı tarih | 36 |
| `Calculation Base Amount (LCY)` | Decimal |  | Hesaplama matrahı tutarı, yerel para biriminde | 37 |
| `Discount` | Boolean |  | İskonto satırı | 38 |
| `Quantity` | Decimal |  | Miktar; FlowField, SQL'de yok, kaynağı Subscription Header | 39 |
| `Create Contract Deferrals` | Enum |  | Sözleşme ertelemesi oluştur (0 Sözleşmeye göre, 1 Evet, 2 Hayır) | 40 |
| `Customer Price Group` | Code | 10 | Müşteri fiyat grubu | 42 |
| `Next Price Update` | Date |  | Sonraki fiyat güncelleme tarihi | 50 |
| `Exclude from Price Update` | Boolean |  | Fiyat güncellemesi dışında | 51 |
| `Price Binding Period` | DateFormula |  | Fiyatın sabit kalacağı süre | 52 |
| `Period Calculation` | Enum |  | Dönem hesaplama yöntemi (0 Ay başına göre, 1 Ay sonuna göre) | 59 |
| `Variant Code` | Code | 10 | Varyant kodu; FlowField, SQL'de yok, kaynağı Subscription Header | 60 |
| `Closed` | Boolean |  | Kapandı | 107 |
| `Unit Cost` | Decimal |  | Birim maliyet | 100 |
| `Unit Cost (LCY)` | Decimal |  | Birim maliyet, yerel para biriminde | 101 |
| `Planned Sub. Line exists` | Boolean |  | Planlanan satırı var; FlowField, SQL'de yok, kaynağı Planned Subscription Line | 200 |
| `Renewal Term` | DateFormula |  | Yenileme süresi | 202 |
| `Selected` | Boolean |  | Seçildi | 210 |
| `Indent` | Integer |  | Girinti | 211 |
| `Dimension Set ID` | Integer |  | Boyut kümesi numarası | 480 |
| `Usage Based Billing` | Boolean |  | Kullanıma göre faturalama | 8000 |
| `Usage Based Pricing` | Enum |  | Kullanıma göre fiyatlandırma yöntemi (0 Yok, 1 Kullanım miktarı, 2 Sabit miktar, 3 Birim maliyete ek) | 8001 |
| `Pricing Unit Cost Surcharge %` | Decimal |  | Birim maliyete eklenecek oran (%) | 8002 |
| `Supplier Reference Entry No.` | Integer |  | Tedarikçi referansı kayıt numarası | 8003 |
| `Created in Contract line` | Boolean |  | Sözleşme satırında oluşturuldu | 8006 |
| `Source Type` | Enum |  | Kaynak türü (0 Stok, 1 Ana hesap); FlowField, SQL'de yok, kaynağı Subscription Header | 8007 |
| `Source No.` | Code | 20 | Kaynak numarası; FlowField, SQL'de yok, kaynağı Subscription Header | 8008 |
| `Item No.` | Code | 20 | Stok numarası; FlowField, SQL'de yok, kaynağı Subscription Header; kaldırılacak | 8009 |
| `Subscription Description` | Text | 100 | Abonelik açıklaması; FlowField, SQL'de yok, kaynağı Subscription Header | 8010 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `Subscription Header No.` | [`Subscription Header`](#subscription-header) | No. ile eşleşir |
| `Subscription Package Code` | [`Subscription Package`](#subscription-package) | Code ile eşleşir |
| `Template` | [`Sub. Package Line Template`](#sub-package-line-template) | Code ile eşleşir |
| `Invoicing Item No.` | [`Item`](08-stok.md#item) | No. ile eşleşir |
| `Subscription Contract No.` | [`Customer Subscription Contract`](#customer-subscription-contract) | No. ile eşleşir; Sell-to Customer No. = Sub. Header Customer No.; Partner = Customer iken |
| `Subscription Contract No.` | [`Vendor Subscription Contract`](#vendor-subscription-contract) | No. ile eşleşir; Partner = Vendor iken |
| `Subscription Contract Line No.` | [`Cust. Sub. Contract Line`](#cust-sub-contract-line) | Line No. ile eşleşir; Subscription Contract No. = Subscription Contract No.; Partner = Customer iken |
| `Subscription Contract Line No.` | [`Vend. Sub. Contract Line`](#vend-sub-contract-line) | Line No. ile eşleşir; Subscription Contract No. = Subscription Contract No.; Partner = Vendor iken |
| `Shortcut Dimension 1 Code` | [`Dimension Value`](01-finans.md#dimension-value) | Code ile eşleşir; Global Dimension No. = 1 |
| `Shortcut Dimension 2 Code` | [`Dimension Value`](01-finans.md#dimension-value) | Code ile eşleşir; Global Dimension No. = 2 |
| `Currency Code` | [`Currency`](01-finans.md#currency) | Code ile eşleşir |
| `Customer Price Group` | [`Customer Price Group`](07-fiyat.md#customer-price-group) | Code ile eşleşir |
| `Dimension Set ID` | [`Dimension Set Entry`](01-finans.md#dimension-set-entry) | Dimension Set ID ile eşleşir |
| `Supplier Reference Entry No.` | [`Usage Data Supplier Reference`](#usage-data-supplier-reference) | Entry No. ile eşleşir |

## Subscription Line Archive

Abonelik satırlarının eski sürümleri

> Tablo numarası 8073. SQL adı: `[ŞİRKET ADI$Subscription Line Archive$3099ffc7-4cf7-4df6-9b96-7e4bc2bb587c]` (Subscription Billing uygulaması).

**Birincil anahtar:** `Entry No.`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Entry No.` | Integer |  | Kayıt numarası | 1 |
| `Subscription Header No.` | Code | 20 | Abonelik numarası | 2 |
| `Original Entry No.` | Integer |  | Özgün kayıt numarası | 4 |
| `Subscription Package Code` | Code | 20 | Abonelik paketi kodu | 5 |
| `Template` | Code | 20 | Şablon | 6 |
| `Description` | Text | 100 | Açıklama | 7 |
| `Subscription Line Start Date` | Date |  | Abonelik satırı başlangıcı | 8 |
| `Subscription Line End Date` | Date |  | Abonelik satırı bitişi | 9 |
| `Next Billing Date` | Date |  | Sonraki faturalama tarihi | 10 |
| `Calculation Base Amount` | Decimal |  | Hesaplama matrahı tutarı | 11 |
| `Calculation Base %` | Decimal |  | Matrahtan alınan oran (%) | 12 |
| `Price` | Decimal |  | Fiyat | 13 |
| `Discount %` | Decimal |  | İskonto (%) | 14 |
| `Discount Amount` | Decimal |  | İskonto tutarı | 15 |
| `Amount` | Decimal |  | Tutar | 16 |
| `Billing Base Period` | DateFormula |  | Tutarın ait olduğu dönem | 17 |
| `Invoicing via` | Enum |  | Faturalama yolu (0 Satış, 1 Abonelik sözleşmesi) | 18 |
| `Invoicing Item No.` | Code | 20 | Faturada kullanılacak stok numarası | 19 |
| `Partner` | Enum |  | Taraf (0 Müşteri, 1 Satıcı) | 20 |
| `Subscription Contract No.` | Code | 20 | Abonelik sözleşmesi numarası | 21 |
| `Notice Period` | DateFormula |  | İhbar süresi | 22 |
| `Initial Term` | DateFormula |  | İlk süre | 23 |
| `Extension Term` | DateFormula |  | Uzatma süresi | 24 |
| `Billing Rhythm` | DateFormula |  | Faturalama sıklığı | 25 |
| `Cancellation Possible Until` | Date |  | Son iptal tarihi | 26 |
| `Term Until` | Date |  | Sürenin bitişi | 27 |
| `Sub. Header Customer No.` | Code | 20 | Aboneliğin müşteri numarası; FlowField, SQL'de yok, kaynağı Subscription Header | 28 |
| `Subscription Contract Line No.` | Integer |  | Abonelik sözleşmesi satır numarası | 29 |
| `Customer Price Group` | Code | 10 | Müşteri fiyat grubu | 30 |
| `Shortcut Dimension 1 Code` | Code | 20 | 1. kısayol boyutu değeri kodu | 31 |
| `Shortcut Dimension 2 Code` | Code | 20 | 2. kısayol boyutu değeri kodu | 32 |
| `Price (LCY)` | Decimal |  | Fiyat, yerel para biriminde | 33 |
| `Discount Amount (LCY)` | Decimal |  | İskonto tutarı, yerel para biriminde | 34 |
| `Amount (LCY)` | Decimal |  | Tutar, yerel para biriminde | 35 |
| `Currency Code` | Code | 10 | Para birimi kodu (boş: yerel para birimi) | 36 |
| `Currency Factor` | Decimal |  | Kur çarpanı (döviz tutarı / yerel tutar) | 37 |
| `Currency Factor Date` | Date |  | Kurun alındığı tarih | 38 |
| `Calculation Base Amount (LCY)` | Decimal |  | Hesaplama matrahı tutarı, yerel para biriminde | 39 |
| `Discount` | Boolean |  | İskonto satırı | 40 |
| `Serial No. (Sub. Header)` | Code | 50 | Aboneliğin seri numarası | 41 |
| `Quantity (Sub. Header)` | Decimal |  | Aboneliğin miktarı | 42 |
| `Next Price Update` | Date |  | Sonraki fiyat güncelleme tarihi | 50 |
| `Type Of Update` | Enum |  | Güncelleme türü (0 Yok, 1 Sözleşme yenileme, 2 Fiyat güncelleme) | 53 |
| `Perform Update On` | Date |  | Uygulanacağı tarih | 54 |
| `Variant Code (Sub. Header)` | Code | 10 | Aboneliğin varyant kodu | 96 |
| `Unit Cost` | Decimal |  | Birim maliyet | 100 |
| `Unit Cost (LCY)` | Decimal |  | Birim maliyet, yerel para biriminde | 101 |
| `Closed` | Boolean |  | Kapandı | 107 |
| `Dimension Set ID` | Integer |  | Boyut kümesi numarası | 480 |
| `Usage Based Billing` | Boolean |  | Kullanıma göre faturalama | 8000 |
| `Usage Based Pricing` | Enum |  | Kullanıma göre fiyatlandırma yöntemi (0 Yok, 1 Kullanım miktarı, 2 Sabit miktar, 3 Birim maliyete ek) | 8001 |
| `Pricing Unit Cost Surcharge %` | Decimal |  | Birim maliyete eklenecek oran (%) | 8002 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `Subscription Header No.` | [`Subscription Header`](#subscription-header) | No. ile eşleşir |
| `Subscription Package Code` | [`Subscription Package`](#subscription-package) | Code ile eşleşir |
| `Template` | [`Sub. Package Line Template`](#sub-package-line-template) | Code ile eşleşir |
| `Invoicing Item No.` | [`Item`](08-stok.md#item) | No. ile eşleşir |
| `Subscription Contract No.` | [`Customer Subscription Contract`](#customer-subscription-contract) | No. ile eşleşir; Sell-to Customer No. = Sub. Header Customer No.; Partner = Customer iken |
| `Subscription Contract No.` | [`Vendor Subscription Contract`](#vendor-subscription-contract) | No. ile eşleşir; Partner = Vendor iken |
| `Subscription Contract Line No.` | [`Cust. Sub. Contract Line`](#cust-sub-contract-line) | Line No. ile eşleşir; Subscription Contract No. = Subscription Contract No.; Partner = Customer iken |
| `Subscription Contract Line No.` | [`Vend. Sub. Contract Line`](#vend-sub-contract-line) | Line No. ile eşleşir; Subscription Contract No. = Subscription Contract No.; Partner = Vendor iken |
| `Customer Price Group` | [`Customer Price Group`](07-fiyat.md#customer-price-group) | Code ile eşleşir |
| `Shortcut Dimension 1 Code` | [`Dimension Value`](01-finans.md#dimension-value) | Code ile eşleşir; Global Dimension No. = 1 |
| `Shortcut Dimension 2 Code` | [`Dimension Value`](01-finans.md#dimension-value) | Code ile eşleşir; Global Dimension No. = 2 |
| `Currency Code` | [`Currency`](01-finans.md#currency) | Code ile eşleşir |
| `Dimension Set ID` | [`Dimension Set Entry`](01-finans.md#dimension-set-entry) | Dimension Set ID ile eşleşir |

## Subscription Package

Abonelik paketleri

> Tablo numarası 8055. SQL adı: `[ŞİRKET ADI$Subscription Package$3099ffc7-4cf7-4df6-9b96-7e4bc2bb587c]` (Subscription Billing uygulaması).

**Birincil anahtar:** `Code`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Code` | Code | 20 | Kod | 1 |
| `Description` | Text | 100 | Açıklama | 2 |
| `Price Group` | Code | 10 | Fiyat grubu | 3 |
| `Selected` | Boolean |  | Seçildi | 4 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `Price Group` | [`Customer Price Group`](07-fiyat.md#customer-price-group) | Code ile eşleşir |

## Subscription Package Line

Abonelik paketinin satırları

> Tablo numarası 8056. SQL adı: `[ŞİRKET ADI$Subscription Package Line$3099ffc7-4cf7-4df6-9b96-7e4bc2bb587c]` (Subscription Billing uygulaması).

**Birincil anahtar:** `Subscription Package Code`, `Line No.`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Subscription Package Code` | Code | 20 | Abonelik paketi kodu | 1 |
| `Line No.` | Integer |  | Satır numarası | 2 |
| `Partner` | Enum |  | Taraf (0 Müşteri, 1 Satıcı) | 3 |
| `Template` | Code | 20 | Şablon | 4 |
| `Description` | Text | 100 | Açıklama | 5 |
| `Invoicing via` | Enum |  | Faturalama yolu (0 Satış, 1 Abonelik sözleşmesi) | 6 |
| `Invoicing Item No.` | Code | 20 | Faturada kullanılacak stok numarası | 7 |
| `Calculation Base Type` | Enum |  | Hesaplama matrahı türü (0 Stok fiyatı, 1 Belge fiyatı, 2 Belge fiyatı ve iskontosu) | 8 |
| `Calculation Base %` | Decimal |  | Matrahtan alınan oran (%) | 9 |
| `Billing Base Period` | DateFormula |  | Tutarın ait olduğu dönem | 10 |
| `Billing Rhythm` | DateFormula |  | Faturalama sıklığı | 11 |
| `Sub. Line Start Formula` | DateFormula |  | Abonelik satırı başlangıç formülü | 12 |
| `Initial Term` | DateFormula |  | İlk süre | 13 |
| `Notice Period` | DateFormula |  | İhbar süresi | 14 |
| `Extension Term` | DateFormula |  | Uzatma süresi | 15 |
| `Discount` | Boolean |  | İskonto satırı | 16 |
| `Price Binding Period` | DateFormula |  | Fiyatın sabit kalacağı süre | 18 |
| `Create Contract Deferrals` | Enum |  | Sözleşme ertelemesi oluştur (0 Sözleşmeye göre, 1 Evet, 2 Hayır) | 40 |
| `Period Calculation` | Enum |  | Dönem hesaplama yöntemi (0 Ay başına göre, 1 Ay sonuna göre) | 59 |
| `Usage Based Billing` | Boolean |  | Kullanıma göre faturalama | 8000 |
| `Usage Based Pricing` | Enum |  | Kullanıma göre fiyatlandırma yöntemi (0 Yok, 1 Kullanım miktarı, 2 Sabit miktar, 3 Birim maliyete ek) | 8001 |
| `Pricing Unit Cost Surcharge %` | Decimal |  | Birim maliyete eklenecek oran (%) | 8002 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `Subscription Package Code` | [`Subscription Package`](#subscription-package) | Code ile eşleşir |
| `Template` | [`Sub. Package Line Template`](#sub-package-line-template) | Code ile eşleşir |
| `Invoicing Item No.` | [`Item`](08-stok.md#item) | No. ile eşleşir |

## Subscription Header

Abonelikler (müşteriye verilen ürün veya hizmet)

> Tablo numarası 8057. SQL adı: `[ŞİRKET ADI$Subscription Header$3099ffc7-4cf7-4df6-9b96-7e4bc2bb587c]` (Subscription Billing uygulaması).

**Birincil anahtar:** `No.`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `End-User Customer No.` | Code | 20 | Son kullanıcı müşteri numarası | 2 |
| `No.` | Code | 20 | Numara | 3 |
| `Bill-to Customer No.` | Code | 20 | Fatura kesilen müşteri numarası | 4 |
| `Bill-to Name` | Text | 100 | Fatura müşterisi: ad | 5 |
| `Bill-to Name 2` | Text | 50 | Fatura müşterisi: adın devamı | 6 |
| `Bill-to Address` | Text | 100 | Fatura müşterisi: adres | 7 |
| `Bill-to Address 2` | Text | 50 | Fatura müşterisi: adresin devamı | 8 |
| `Bill-to City` | Text | 30 | Fatura müşterisi: il/ilçe | 9 |
| `Bill-to Contact` | Text | 100 | Fatura müşterisi: ilgili kişi | 10 |
| `Ship-to Code` | Code | 10 | Sevk adresi kodu | 12 |
| `Ship-to Name` | Text | 100 | Sevk adresi: ad | 13 |
| `Ship-to Name 2` | Text | 50 | Sevk adresi: adın devamı | 14 |
| `Ship-to Address` | Text | 100 | Sevk adresi: adres | 15 |
| `Ship-to Address 2` | Text | 50 | Sevk adresi: adresin devamı | 16 |
| `Ship-to City` | Text | 30 | Sevk adresi: il/ilçe | 17 |
| `Ship-to Contact` | Text | 100 | Sevk adresi: ilgili kişi | 18 |
| `Item No.` | Code | 20 | Stok numarası; kaldırılacak | 20 |
| `Description` | Text | 100 | Açıklama | 21 |
| `Serial No.` | Code | 50 | Seri numarası | 23 |
| `Version` | Text | 100 | Ürün sürümü | 24 |
| `Key` | Text | 100 | Lisans veya ürün anahtarı | 25 |
| `Provision Start Date` | Date |  | Kullanımın başlangıç tarihi | 26 |
| `Provision End Date` | Date |  | Kullanımın bitiş tarihi | 27 |
| `Quantity` | Decimal |  | Miktar | 28 |
| `Customer Price Group` | Code | 10 | Müşteri fiyat grubu | 34 |
| `Type` | Enum |  | Tür (0 Stok, 1 Ana hesap) | 50 |
| `Source No.` | Code | 20 | Kaynak numarası | 51 |
| `Created in Contract line` | Boolean |  | Sözleşme satırında oluşturuldu | 52 |
| `End-User Customer Name` | Text | 100 | Son kullanıcı müşteri adı | 79 |
| `End-User Customer Name 2` | Text | 50 | Son kullanıcı müşteri adının devamı | 80 |
| `End-User Address` | Text | 100 | Son kullanıcının adresi | 81 |
| `End-User Address 2` | Text | 50 | Son kullanıcı adresinin devamı | 82 |
| `End-User City` | Text | 30 | Son kullanıcının ili/ilçesi | 83 |
| `End-User Contact` | Text | 100 | Son kullanıcının ilgili kişisi | 84 |
| `Bill-to Post Code` | Code | 20 | Fatura müşterisi: posta kodu | 85 |
| `Bill-to County` | Text | 30 | Fatura müşterisi: bölge/eyalet | 86 |
| `Bill-to Country/Region Code` | Code | 10 | Fatura müşterisi: ülke/bölge kodu | 87 |
| `End-User Post Code` | Code | 20 | Son kullanıcının posta kodu | 88 |
| `End-User County` | Text | 30 | Son kullanıcının bölgesi/eyaleti | 89 |
| `End-User Country/Region Code` | Code | 10 | Son kullanıcının ülke/bölge kodu | 90 |
| `Ship-to Post Code` | Code | 20 | Sevk adresi: posta kodu | 91 |
| `Ship-to County` | Text | 30 | Sevk adresi: bölge/eyalet | 92 |
| `Ship-to Country/Region Code` | Code | 10 | Sevk adresi: ülke/bölge kodu | 93 |
| `Customer Reference` | Text | 35 | Müşteri referansı | 94 |
| `Archived Sub. Lines exist` | Boolean |  | Arşivlenmiş satırı var; FlowField, SQL'de yok, kaynağı Subscription Line Archive | 95 |
| `Variant Code` | Code | 10 | Varyant kodu | 96 |
| `No. Series` | Code | 20 | Numara serisi | 107 |
| `End-User Phone No.` | Text | 30 | Son kullanıcının telefonu | 171 |
| `End-User E-Mail` | Text | 80 | Son kullanıcının e-postası | 172 |
| `End-User Fax No.` | Text | 30 | Son kullanıcının faksı | 173 |
| `Planned Sub. Lines exist` | Boolean |  | Planlanan satırı var; FlowField, SQL'de yok, kaynağı Planned Subscription Line | 200 |
| `End-User Contact No.` | Code | 20 | Son kullanıcının ilgili kişi numarası | 5052 |
| `Bill-to Contact No.` | Code | 20 | Fatura kesilen ilgili kişi numarası | 5053 |
| `Unit of Measure` | Code | 10 | Ölçü birimi | 5425 |
| `Vendor No.` | Code | 20 | Satıcı numarası | 8000 |
| `Vendor Name` | Text | 100 | Satıcı adı | 8001 |
| `Vendor Name 2` | Text | 50 | Satıcı adının devamı | 8002 |
| `Vendor Item No.` | Text | 50 | Satıcının ürün numarası | 8003 |
| `Manufacturer Code` | Code | 10 | Üretici firma kodu | 8010 |
| `Manufacturer Name` | Text | 50 | Üretici firma adı | 8011 |
| `Salesperson Code` | Code | 20 | Satış temsilcisi kodu | 8020 |
| `Sales Order No.` | Code | 20 | Satış siparişi numarası | 8021 |
| `Item Ledger Entry No.` | Integer |  | Stok hareketi numarası | 8022 |
| `Last Sales Invoice No.` | Code | 20 | Son satış faturası numarası | 8023 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `End-User Customer No.` | [`Customer`](02-musteri.md#customer) | No. ile eşleşir |
| `Bill-to Customer No.` | [`Customer`](02-musteri.md#customer) | No. ile eşleşir |
| `Bill-to Name` | [`Customer`](02-musteri.md#customer) | Name ile eşleşir |
| `Bill-to City` | [`Post Code`](20-genel.md#post-code) | City ile eşleşir; Bill-to Country/Region Code = '' iken |
| `Ship-to Code` | [`Ship-to Address`](02-musteri.md#ship-to-address) | Code ile eşleşir; Customer No. = End-User Customer No. |
| `Ship-to City` | [`Post Code`](20-genel.md#post-code) | City ile eşleşir; Ship-to Country/Region Code = '' iken |
| `Item No.` | [`Item`](08-stok.md#item) | No. ile eşleşir |
| `Customer Price Group` | [`Customer Price Group`](07-fiyat.md#customer-price-group) | Code ile eşleşir |
| `Source No.` | [`Item`](08-stok.md#item) | No. ile eşleşir; Type = Item iken |
| `Source No.` | [`G/L Account`](01-finans.md#gl-account) | No. ile eşleşir; Type = G/L Account iken |
| `End-User Customer Name` | [`Customer`](02-musteri.md#customer) | Name ile eşleşir |
| `End-User City` | [`Post Code`](20-genel.md#post-code) | City ile eşleşir; End-User Country/Region Code = '' iken |
| `Bill-to Post Code` | [`Post Code`](20-genel.md#post-code) | anahtarla eşleşir |
| `Bill-to Country/Region Code` | [`Country/Region`](20-genel.md#countryregion) | Code ile eşleşir |
| `End-User Post Code` | [`Post Code`](20-genel.md#post-code) | anahtarla eşleşir; End-User Country/Region Code = '' iken |
| `End-User Country/Region Code` | [`Country/Region`](20-genel.md#countryregion) | Code ile eşleşir |
| `Ship-to Post Code` | [`Post Code`](20-genel.md#post-code) | anahtarla eşleşir; Ship-to Country/Region Code = '' iken |
| `Ship-to Country/Region Code` | [`Country/Region`](20-genel.md#countryregion) | Code ile eşleşir |
| `Variant Code` | [`Item Variant`](08-stok.md#item-variant) | Code ile eşleşir; Item No. = Source No. |
| `No. Series` | [`No. Series`](20-genel.md#no-series) | Code ile eşleşir |
| `End-User Contact No.` | [`Contact`](16-crm.md#contact) | No. ile eşleşir |
| `Bill-to Contact No.` | [`Contact`](16-crm.md#contact) | No. ile eşleşir |
| `Unit of Measure` | [`Item Unit of Measure`](08-stok.md#item-unit-of-measure) | Code ile eşleşir; Item No. = Source No.; Type = Item iken |
| `Unit of Measure` | [`Unit of Measure`](08-stok.md#unit-of-measure) | Code ile eşleşir; Type = G/L Account iken |
| `Vendor No.` | [`Vendor`](03-satici.md#vendor) | No. ile eşleşir |
| `Vendor Name` | [`Vendor`](03-satici.md#vendor) | Name ile eşleşir |
| `Manufacturer Code` | [`Manufacturer`](08-stok.md#manufacturer) | Code ile eşleşir |
| `Manufacturer Name` | [`Manufacturer`](08-stok.md#manufacturer) | Name ile eşleşir |
| `Salesperson Code` | [`Salesperson/Purchaser`](16-crm.md#salespersonpurchaser) | Code ile eşleşir |
| `Item Ledger Entry No.` | [`Item Ledger Entry`](08-stok.md#item-ledger-entry) | Entry No. ile eşleşir |

## Generic Import Settings

Kullanım verisi içe alma ayarları

> Tablo numarası 8017. SQL adı: `[ŞİRKET ADI$Generic Import Settings$3099ffc7-4cf7-4df6-9b96-7e4bc2bb587c]` (Subscription Billing uygulaması).

**Birincil anahtar:** `Usage Data Supplier No.`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Usage Data Supplier No.` | Code | 20 | Kullanım verisi tedarikçisi numarası | 1 |
| `Data Exchange Definition` | Code | 20 | Veri alışverişi tanımı | 2 |
| `Create Customers` | Boolean |  | Müşterileri kendiliğinden oluştur | 3 |
| `Create Supplier Subscriptions` | Boolean |  | Tedarikçi aboneliklerini oluştur | 4 |
| `Additional Processing` | Enum |  | Ek işleme uygulaması | 5 |
| `Process without UsageDataBlobs` | Boolean |  | Dosya olmadan işle | 6 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `Usage Data Supplier No.` | [`Usage Data Supplier`](#usage-data-supplier) | No. ile eşleşir |
| `Data Exchange Definition` | [`Data Exch. Def`](23-veri-entegrasyon.md#data-exch-def) | Code ile eşleşir |

## Usage Data Billing

Faturalanacak kullanım verileri

> Tablo numarası 8006. SQL adı: `[ŞİRKET ADI$Usage Data Billing$3099ffc7-4cf7-4df6-9b96-7e4bc2bb587c]` (Subscription Billing uygulaması).

**Birincil anahtar:** `Entry No.`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Entry No.` | Integer |  | Kayıt numarası | 1 |
| `Usage Data Import Entry No.` | Integer |  | Kullanım verisi içe alma numarası | 2 |
| `Supplier No.` | Code | 20 | Tedarikçi numarası | 3 |
| `Partner` | Enum |  | Taraf (0 Müşteri, 1 Satıcı) | 4 |
| `Subscription Contract No.` | Code | 20 | Abonelik sözleşmesi numarası | 5 |
| `Subscription Contract Line No.` | Integer |  | Abonelik sözleşmesi satır numarası | 6 |
| `Subscription Header No.` | Code | 20 | Abonelik numarası | 7 |
| `Subscription Description` | Text | 100 | Abonelik açıklaması; FlowField, SQL'de yok, kaynağı Subscription Header | 8 |
| `Subscription Line Entry No.` | Integer |  | Abonelik satırı kayıt numarası | 9 |
| `Subscription Line Description` | Text | 100 | Abonelik satırı açıklaması | 10 |
| `Processing Status` | Enum |  | İşleme aşaması (0 Yok, 1 Tamam, 2 Hata, 3 Kapandı) | 11 |
| `Processing Date` | Date |  | İşleme tarihi | 12 |
| `Processing Time` | Time |  | İşlenme saati | 13 |
| `Reason (Preview)` | Text | 80 | Hata nedeninin önizlemesi | 14 |
| `Reason` | Blob |  | Neden | 15 |
| `Charge Start Date` | Date |  | Ücretlenen dönemin başlangıç tarihi | 16 |
| `Charge Start Time` | Time |  | Ücretlenen dönemin başlangıç saati; kaldırılacak | 17 |
| `Charge End Date` | Date |  | Ücretlenen dönemin bitiş tarihi | 18 |
| `Charge End Time` | Time |  | Ücretlenen dönemin bitiş saati; kaldırılacak | 19 |
| `Charged Period (Days)` | Decimal |  | Ücretlenen süre (gün) | 20 |
| `Charged Period (Hours)` | Decimal |  | Ücretlenen süre (saat); kaldırılacak | 21 |
| `Quantity` | Decimal |  | Miktar | 22 |
| `Unit Cost` | Decimal |  | Birim maliyet | 23 |
| `Cost Amount` | Decimal |  | Maliyet tutarı | 24 |
| `Unit Price` | Decimal |  | Birim satış fiyatı | 25 |
| `Amount` | Decimal |  | Tutar | 26 |
| `Currency Code` | Code | 10 | Para birimi kodu (boş: yerel para birimi) | 27 |
| `Usage Base Pricing` | Enum |  | Kullanıma göre fiyatlandırma yöntemi (0 Yok, 1 Kullanım miktarı, 2 Sabit miktar, 3 Birim maliyete ek) | 28 |
| `Pricing Unit Cost Surcharge %` | Decimal |  | Birim maliyete eklenecek oran (%) | 29 |
| `Billing Line Entry No.` | Integer |  | Faturalama satırı kayıt numarası | 30 |
| `Document Type` | Enum |  | Belge türü (0 Yok, 1 Fatura, 2 Alacak dekontu, 3 Kaydedilmiş fatura, 4 Kaydedilmiş alacak dekontu) | 31 |
| `Document No.` | Code | 20 | Belge numarası | 32 |
| `Document Line No.` | Integer |  | Belge satır numarası | 33 |
| `Rebilling` | Boolean |  | Yeniden faturalama | 34 |
| `Product ID` | Text | 80 | Ürün kimliği | 35 |
| `Product Name` | Text | 100 | Ürün adı | 36 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `Subscription Contract No.` | [`Customer Subscription Contract`](#customer-subscription-contract) | No. ile eşleşir; Partner = Customer iken |
| `Subscription Contract No.` | [`Vendor Subscription Contract`](#vendor-subscription-contract) | No. ile eşleşir; Partner = Vendor iken |
| `Subscription Contract Line No.` | [`Cust. Sub. Contract Line`](#cust-sub-contract-line) | Line No. ile eşleşir; Subscription Contract No. = Subscription Contract No.; Partner = Customer iken |
| `Subscription Contract Line No.` | [`Vend. Sub. Contract Line`](#vend-sub-contract-line) | Line No. ile eşleşir; Subscription Contract No. = Subscription Contract No.; Partner = Vendor iken |
| `Subscription Header No.` | [`Subscription Header`](#subscription-header) | No. ile eşleşir |
| `Billing Line Entry No.` | [`Billing Line`](#billing-line) | Entry No. ile eşleşir; Partner = Customer iken; Document Type = None iken |
| `Billing Line Entry No.` | [`Billing Line Archive`](#billing-line-archive) | Entry No. ile eşleşir; Document No. = Document No.; Partner = Customer iken; Document Type = Posted Invoice iken |
| `Document No.` | [`Sales Header`](05-satis.md#sales-header) | No. ile eşleşir; Partner = Customer iken; Document Type = Invoice iken |
| `Document No.` | [`Sales Invoice Header`](05-satis.md#sales-invoice-header) | No. ile eşleşir; Partner = Customer iken; Document Type = Posted Invoice iken |
| `Document No.` | [`Sales Cr.Memo Header`](05-satis.md#sales-crmemo-header) | No. ile eşleşir; Partner = Customer iken; Document Type = Posted Credit Memo iken |
| `Document No.` | [`Purchase Header`](06-satinalma.md#purchase-header) | No. ile eşleşir; Partner = Vendor iken; Document Type = Invoice iken |
| `Document No.` | [`Purch. Inv. Header`](06-satinalma.md#purch-inv-header) | No. ile eşleşir; Partner = Vendor iken; Document Type = Posted Invoice iken |
| `Document No.` | [`Purch. Cr. Memo Hdr.`](06-satinalma.md#purch-cr-memo-hdr) | No. ile eşleşir; Partner = Vendor iken; Document Type = Posted Credit Memo iken |
| `Document Line No.` | [`Sales Line`](05-satis.md#sales-line) | Line No. ile eşleşir; Document No. = Document No.; Partner = Customer iken; Document Type = Invoice iken |
| `Document Line No.` | [`Sales Invoice Line`](05-satis.md#sales-invoice-line) | Line No. ile eşleşir; Document No. = Document No.; Partner = Customer iken; Document Type = Posted Invoice iken |
| `Document Line No.` | [`Sales Cr.Memo Line`](05-satis.md#sales-crmemo-line) | Line No. ile eşleşir; Document No. = Document No.; Partner = Customer iken; Document Type = Posted Credit Memo iken |
| `Document Line No.` | [`Purchase Line`](06-satinalma.md#purchase-line) | Line No. ile eşleşir; Document No. = Document No.; Partner = Vendor iken; Document Type = Invoice iken |
| `Document Line No.` | [`Purch. Inv. Line`](06-satinalma.md#purch-inv-line) | Line No. ile eşleşir; Document No. = Document No.; Partner = Vendor iken; Document Type = Posted Invoice iken |
| `Document Line No.` | [`Purch. Cr. Memo Line`](06-satinalma.md#purch-cr-memo-line) | Line No. ile eşleşir; Document No. = Document No.; Partner = Vendor iken; Document Type = Posted Credit Memo iken |

## Usage Data Blob

İçe alınan kullanım dosyaları

> Tablo numarası 8011. SQL adı: `[ŞİRKET ADI$Usage Data Blob$3099ffc7-4cf7-4df6-9b96-7e4bc2bb587c]` (Subscription Billing uygulaması).

**Birincil anahtar:** `Entry No.`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Entry No.` | Integer |  | Kayıt numarası | 1 |
| `Usage Data Import Entry No.` | Integer |  | Kullanım verisi içe alma numarası | 2 |
| `Description` | Text | 250 | Açıklama | 3 |
| `Import Date` | Date |  | İçe alma tarihi | 4 |
| `Import Status` | Enum |  | İçe aktarma durumu (0 Yok, 1 Tamam, 2 Hata, 3 Kapandı) | 5 |
| `Reason (Preview)` | Text | 80 | Hata nedeninin önizlemesi | 6 |
| `Reason` | Blob |  | Neden | 7 |
| `Source` | Text | 250 | Kaynak | 8 |
| `Data Hash Value` | Text | 50 | Dosyanın özet değeri | 9 |
| `Data` | Blob |  | Dosya içeriği | 10 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `Usage Data Import Entry No.` | [`Usage Data Import`](#usage-data-import) | Entry No. ile eşleşir |

## Usage Data Generic Import

Dosyadan okunan kullanım satırları

> Tablo numarası 8018. SQL adı: `[ŞİRKET ADI$Usage Data Generic Import$3099ffc7-4cf7-4df6-9b96-7e4bc2bb587c]` (Subscription Billing uygulaması).

**Birincil anahtar:** `Entry No.`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Entry No.` | Integer |  | Kayıt numarası | 1 |
| `Usage Data Import Entry No.` | Integer |  | Kullanım verisi içe alma numarası | 2 |
| `Processing Status` | Enum |  | İşleme aşaması (0 Yok, 1 Tamam, 2 Hata, 3 Kapandı) | 3 |
| `Reason Preview` | Text | 80 | Hata nedeninin önizlemesi | 4 |
| `Reason` | Blob |  | Neden | 5 |
| `Subscription Header No.` | Code | 20 | Abonelik numarası | 6 |
| `Customer ID` | Text | 80 | Müşteri kimliği | 7 |
| `Customer Name` | Text | 250 | Müşteri adı | 8 |
| `Invoice ID` | Text | 36 | Fatura kimliği | 9 |
| `Supp. Subscription ID` | Text | 80 | Tedarikçideki abonelik kimliği | 10 |
| `Supp. Subscription Name` | Text | 250 | Tedarikçideki abonelik adı | 11 |
| `Supp. Subscription Description` | Text | 250 | Tedarikçideki abonelik açıklaması | 12 |
| `Supp. Subscription Start Date` | Date |  | Tedarikçideki abonelik başlangıcı | 13 |
| `Supp. Subscription End Date` | Date |  | Tedarikçideki abonelik bitişi | 14 |
| `Billing Period Start Date` | Date |  | Fatura döneminin başı | 15 |
| `Billing Period End Date` | Date |  | Fatura döneminin sonu | 16 |
| `Product ID` | Text | 80 | Ürün kimliği | 17 |
| `Product Name` | Text | 100 | Ürün adı | 18 |
| `Cost` | Decimal |  | Maliyet | 19 |
| `Price` | Decimal |  | Fiyat | 20 |
| `Quantity` | Decimal |  | Miktar | 21 |
| `Discount` | Decimal |  | İskonto | 22 |
| `Tax` | Decimal |  | Vergi | 23 |
| `Amount` | Decimal |  | Tutar | 24 |
| `Currency` | Text | 10 | Para birimi | 25 |
| `Unit` | Text | 30 | Birim | 26 |
| `Cost Amount` | Decimal |  | Maliyet tutarı | 27 |
| `Service Object Availability` | Enum |  | Aboneliğin bağlanma durumu (0 Yok, 1 Bağlı, 2 Var, 3 Yok) | 30 |
| `Text1` | Text | 80 | Serbest metin 1 | 50 |
| `Text2` | Text | 80 | Serbest metin 2 | 51 |
| `Text3` | Text | 80 | Serbest metin 3 | 52 |
| `Decimal1` | Decimal |  | Serbest sayı 1 | 53 |
| `Decimal2` | Decimal |  | Serbest sayı 2 | 54 |
| `Decimal3` | Decimal |  | Serbest sayı 3 | 55 |
| `Data Exch. Entry No.` | Integer |  | Veri alışverişi kayıt numarası | 1220 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `Usage Data Import Entry No.` | [`Usage Data Import`](#usage-data-import) | Entry No. ile eşleşir |
| `Subscription Header No.` | [`Subscription Header`](#subscription-header) | No. ile eşleşir |
| `Customer ID` | [`Usage Data Supplier Reference`](#usage-data-supplier-reference) | Supplier Reference ile eşleşir |
| `Data Exch. Entry No.` | [`Data Exch.`](23-veri-entegrasyon.md#data-exch) | Entry No. ile eşleşir |

## Usage Data Import

Kullanım verisi içe alma işlemleri

> Tablo numarası 8013. SQL adı: `[ŞİRKET ADI$Usage Data Import$3099ffc7-4cf7-4df6-9b96-7e4bc2bb587c]` (Subscription Billing uygulaması).

**Birincil anahtar:** `Entry No.`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Entry No.` | Integer |  | Kayıt numarası | 1 |
| `Supplier No.` | Code | 20 | Tedarikçi numarası | 2 |
| `Supplier Description` | Text | 80 | Tedarikçi açıklaması; FlowField, SQL'de yok, kaynağı Usage Data Supplier | 3 |
| `Description` | Text | 80 | Açıklama | 4 |
| `Processing Date` | Date |  | İşleme tarihi | 5 |
| `Processing Step` | Enum |  | İşleme adımı (0 Yok, 1 Aktarılan satırları oluştur, 2 Aktarılan satırları işle, 3 Kullanım faturalama kaydı oluştur, 4 Kullanım faturalama kaydını işle) | 6 |
| `Processing Status` | Enum |  | İşleme aşaması (0 Yok, 1 Tamam, 2 Hata, 3 Kapandı) | 7 |
| `Reason (Preview)` | Text | 80 | Hata nedeninin önizlemesi | 8 |
| `Reason` | Blob |  | Neden | 9 |
| `No. of Usage Data Blobs` | Integer |  | Dosya sayısı; FlowField, SQL'de yok, kaynağı Usage Data Blob | 10 |
| `No. of Imported Lines` | Integer |  | İçe alınan satır sayısı; FlowField, SQL'de yok, kaynağı Usage Data Generic Import; kaldırılacak | 11 |
| `No. of Imported Line Errors` | Integer |  | İçe alınan hatalı satır sayısı; FlowField, SQL'de yok, kaynağı Usage Data Generic Import; kaldırılacak | 12 |
| `No. of Usage Data Billing` | Integer |  | Faturalama satırı sayısı; FlowField, SQL'de yok, kaynağı Usage Data Billing | 13 |
| `No. of UD Billing Errors` | Integer |  | Hatalı faturalama satırı sayısı; FlowField, SQL'de yok, kaynağı Usage Data Billing | 14 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `Supplier No.` | [`Usage Data Supplier`](#usage-data-supplier) | No. ile eşleşir |

## Usage Data Supp. Customer

Tedarikçideki müşteriler ve eşleşmeleri

> Tablo numarası 8012. SQL adı: `[ŞİRKET ADI$Usage Data Supp_ Customer$3099ffc7-4cf7-4df6-9b96-7e4bc2bb587c]` (Subscription Billing uygulaması).

**Birincil anahtar:** `Entry No.`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Entry No.` | Integer |  | Kayıt numarası | 1 |
| `Supplier No.` | Code | 20 | Tedarikçi numarası | 2 |
| `Supplier Description` | Text | 80 | Tedarikçi açıklaması; FlowField, SQL'de yok, kaynağı Usage Data Supplier | 3 |
| `Customer No.` | Code | 20 | Müşteri numarası | 4 |
| `Customer Name` | Text | 100 | Müşteri adı; FlowField, SQL'de yok, kaynağı Customer | 5 |
| `E-mail` | Text | 80 | E-posta | 6 |
| `Domain` | Text | 80 | Etki alanı | 7 |
| `Culture` | Text | 20 | Kültür (dil) kodu | 8 |
| `Supplier Reference Entry No.` | Integer |  | Tedarikçi referansı kayıt numarası | 9 |
| `Supplier Reference` | Text | 80 | Tedarikçi referansı | 10 |
| `Tenant ID` | Text | 36 | Kiracı kimliği | 11 |
| `Customer ID` | Text | 80 | Müşteri kimliği | 12 |
| `Customer Description` | Text | 100 | Müşteri açıklaması | 13 |
| `Processing Status` | Enum |  | İşleme aşaması (0 Yok, 1 Tamam, 2 Hata, 3 Kapandı) | 14 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `Supplier No.` | [`Usage Data Supplier`](#usage-data-supplier) | No. ile eşleşir |
| `Customer No.` | [`Customer`](02-musteri.md#customer) | No. ile eşleşir |
| `Supplier Reference Entry No.` | [`Usage Data Supplier Reference`](#usage-data-supplier-reference) | Entry No. ile eşleşir |

## Usage Data Supp. Subscription

Tedarikçideki abonelikler ve eşleşmeleri

> Tablo numarası 8016. SQL adı: `[ŞİRKET ADI$Usage Data Supp_ Subscription$3099ffc7-4cf7-4df6-9b96-7e4bc2bb587c]` (Subscription Billing uygulaması).

**Birincil anahtar:** `Entry No.`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Entry No.` | Integer |  | Kayıt numarası | 1 |
| `Supplier No.` | Code | 20 | Tedarikçi numarası | 2 |
| `Supplier Description` | Text | 80 | Tedarikçi açıklaması; FlowField, SQL'de yok, kaynağı Usage Data Supplier | 3 |
| `Customer No.` | Code | 20 | Müşteri numarası | 4 |
| `Customer Name` | Text | 100 | Müşteri adı; FlowField, SQL'de yok, kaynağı Customer | 5 |
| `Subscription Header No.` | Code | 20 | Abonelik numarası | 6 |
| `Subscription Line Entry No.` | Integer |  | Abonelik satırı kayıt numarası | 7 |
| `Product Name` | Text | 100 | Ürün adı | 8 |
| `Status` | Enum |  | Durum (0 Yok, 1 Etkin, 2 Askıda, 3 Silindi, 4 Etkin değil, 5 İptal bekliyor) | 9 |
| `Billing Cycle` | Enum |  | Faturalama dönemi (0 Yok, 1 Ay, 2 Yıl) | 10 |
| `Quantity` | Decimal |  | Miktar | 11 |
| `Start Date` | Date |  | Başlangıç tarihi | 12 |
| `End Date` | Date |  | Bitiş tarihi | 13 |
| `Supplier Reference Entry No.` | Integer |  | Tedarikçi referansı kayıt numarası | 14 |
| `Supplier Reference` | Text | 80 | Tedarikçi referansı | 15 |
| `Customer ID` | Text | 80 | Müşteri kimliği | 16 |
| `Customer Description` | Text | 100 | Müşteri açıklaması | 17 |
| `Product ID` | Text | 80 | Ürün kimliği | 18 |
| `Processing Status` | Enum |  | İşleme aşaması (0 Yok, 1 Tamam, 2 Hata, 3 Kapandı) | 19 |
| `Unit Type` | Text | 80 | Birim türü | 20 |
| `Connect to Sub. Header No.` | Code | 20 | Bağlanacak abonelik | 21 |
| `Connect to Sub. Header Method` | Enum |  | Aboneliğe bağlama yöntemi (0 Yok, 1 Var olan abonelik satırları, 2 Yeni abonelik satırları) | 22 |
| `Connect to Sub. Header at Date` | Date |  | Aboneliğe bağlama tarihi | 23 |
| `Reason (Preview)` | Text | 80 | Hata nedeninin önizlemesi | 24 |
| `Reason` | Blob |  | Neden | 25 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `Supplier No.` | [`Usage Data Supplier`](#usage-data-supplier) | No. ile eşleşir |
| `Customer No.` | [`Customer`](02-musteri.md#customer) | No. ile eşleşir |
| `Subscription Line Entry No.` | [`Subscription Line`](#subscription-line) | Entry No. ile eşleşir |
| `Supplier Reference Entry No.` | [`Usage Data Supplier Reference`](#usage-data-supplier-reference) | Entry No. ile eşleşir |
| `Connect to Sub. Header No.` | [`Subscription Header`](#subscription-header) | No. ile eşleşir; End-User Customer No. = Customer No. |

## Usage Data Supplier

Kullanım verisi veren tedarikçiler

> Tablo numarası 8014. SQL adı: `[ŞİRKET ADI$Usage Data Supplier$3099ffc7-4cf7-4df6-9b96-7e4bc2bb587c]` (Subscription Billing uygulaması).

**Birincil anahtar:** `No.`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `No.` | Code | 20 | Numara | 1 |
| `Description` | Text | 80 | Açıklama | 2 |
| `Type` | Enum |  | Tür | 3 |
| `Unit Price from Import` | Boolean |  | Birim fiyat dosyadan alınsın | 4 |
| `Vendor Invoice per` | Enum |  | Satıcı faturasının birleştirilme ölçütü (0 İçe aktarma, 1 Son müşteri) | 5 |
| `Vendor No.` | Code | 20 | Satıcı numarası | 6 |
| `Vendor Name` | Text | 100 | Satıcı adı | 7 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `Vendor No.` | [`Vendor`](03-satici.md#vendor) | No. ile eşleşir |
| `Vendor Name` | [`Vendor`](03-satici.md#vendor) | Name ile eşleşir |

## Usage Data Supplier Reference

Tedarikçinin müşteri, abonelik ve ürün referansları

> Tablo numarası 8015. SQL adı: `[ŞİRKET ADI$Usage Data Supplier Reference$3099ffc7-4cf7-4df6-9b96-7e4bc2bb587c]` (Subscription Billing uygulaması).

**Birincil anahtar:** `Entry No.`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Entry No.` | Integer |  | Kayıt numarası | 1 |
| `Supplier No.` | Code | 20 | Tedarikçi numarası | 2 |
| `Supplier Description` | Text | 80 | Tedarikçi açıklaması; FlowField, SQL'de yok, kaynağı Usage Data Supplier | 3 |
| `Type` | Enum |  | Tür (0 Ürün, 1 Abonelik, 2 Müşteri) | 4 |
| `Supplier Reference` | Text | 80 | Tedarikçi referansı | 5 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `Supplier No.` | [`Usage Data Supplier`](#usage-data-supplier) | No. ile eşleşir |

## Vend. Sub. Contract Line

Satıcı abonelik sözleşmesi satırları

> Tablo numarası 8065. SQL adı: `[ŞİRKET ADI$Vend_ Sub_ Contract Line$3099ffc7-4cf7-4df6-9b96-7e4bc2bb587c]` (Subscription Billing uygulaması).

**Birincil anahtar:** `Subscription Contract No.`, `Line No.`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Subscription Contract No.` | Code | 20 | Abonelik sözleşmesi numarası | 1 |
| `Line No.` | Integer |  | Satır numarası | 2 |
| `Contract Line Type` | Enum |  | Sözleşme satırı türü (0 Yorum, 1 Abonelik satırı, 10 Stok, 20 Ana hesap) | 3 |
| `No.` | Code | 20 | Numara | 4 |
| `Subscription Header No.` | Code | 20 | Abonelik numarası | 100 |
| `Subscription Line Entry No.` | Integer |  | Abonelik satırı kayıt numarası | 101 |
| `Subscription Description` | Text | 100 | Abonelik açıklaması | 102 |
| `Subscription Line Description` | Text | 100 | Abonelik satırı açıklaması | 106 |
| `Closed` | Boolean |  | Kapandı | 107 |
| `Service Object Quantity` | Decimal |  | Abonelik miktarı; FlowField, SQL'de yok, kaynağı Subscription Header | 109 |
| `Planned Sub. Line exists` | Boolean |  | Planlanan satırı var; FlowField, SQL'de yok, kaynağı Planned Subscription Line | 200 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `Subscription Contract No.` | [`Vendor Subscription Contract`](#vendor-subscription-contract) | No. ile eşleşir |
| `No.` | [`Item`](08-stok.md#item) | No. ile eşleşir; Contract Line Type = Item iken |
| `No.` | [`G/L Account`](01-finans.md#gl-account) | No. ile eşleşir; Contract Line Type = G/L Account iken |
| `Subscription Header No.` | [`Subscription Header`](#subscription-header) | No. ile eşleşir |
| `Subscription Line Entry No.` | [`Subscription Line`](#subscription-line) | Entry No. ile eşleşir |

## Vendor Subscription Contract

Satıcı abonelik sözleşmeleri

> Tablo numarası 8063. SQL adı: `[ŞİRKET ADI$Vendor Subscription Contract$3099ffc7-4cf7-4df6-9b96-7e4bc2bb587c]` (Subscription Billing uygulaması).

**Birincil anahtar:** `No.`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Buy-from Vendor No.` | Code | 20 | Siparişin verildiği satıcı numarası | 2 |
| `No.` | Code | 20 | Numara | 3 |
| `Pay-to Vendor No.` | Code | 20 | Ödeme yapılacak satıcı numarası | 4 |
| `Pay-to Name` | Text | 100 | Ödeme yapılacak satıcı: ad | 5 |
| `Pay-to Name 2` | Text | 50 | Ödeme yapılacak satıcı: adın devamı | 6 |
| `Pay-to Address` | Text | 100 | Ödeme yapılacak satıcı: adres | 7 |
| `Pay-to Address 2` | Text | 50 | Ödeme yapılacak satıcı: adresin devamı | 8 |
| `Pay-to City` | Text | 30 | Ödeme yapılacak satıcı: il/ilçe | 9 |
| `Pay-to Contact` | Text | 100 | Ödeme yapılacak satıcı: ilgili kişi | 10 |
| `Your Reference` | Text | 35 | Karşı tarafın referansı | 11 |
| `Payment Terms Code` | Code | 10 | Ödeme koşulu kodu | 23 |
| `Shortcut Dimension 1 Code` | Code | 20 | 1. kısayol boyutu değeri kodu | 29 |
| `Shortcut Dimension 2 Code` | Code | 20 | 2. kısayol boyutu değeri kodu | 30 |
| `Currency Code` | Code | 10 | Para birimi kodu (boş: yerel para birimi) | 32 |
| `DefaultExcludeFromPriceUpdate` | Boolean |  | Yeni satırlar fiyat güncellemesi dışında kalsın | 33 |
| `Purchaser Code` | Code | 20 | Satınalma temsilcisi kodu | 43 |
| `Buy-from Vendor Name` | Text | 100 | Sipariş verilen satıcı: satıcı adı | 79 |
| `Buy-from Vendor Name 2` | Text | 50 | Sipariş verilen satıcı: satıcı adının devamı | 80 |
| `Buy-from Address` | Text | 100 | Sipariş verilen satıcı: adres | 81 |
| `Buy-from Address 2` | Text | 50 | Sipariş verilen satıcı: adresin devamı | 82 |
| `Buy-from City` | Text | 30 | Sipariş verilen satıcı: il/ilçe | 83 |
| `Buy-from Contact` | Text | 100 | Sipariş verilen satıcı: ilgili kişi | 84 |
| `Pay-to Post Code` | Code | 20 | Ödeme yapılacak satıcı: posta kodu | 85 |
| `Pay-to County` | Text | 30 | Ödeme yapılacak satıcı: bölge/eyalet | 86 |
| `Pay-to Country/Region Code` | Code | 10 | Ödeme yapılacak satıcı: ülke/bölge kodu | 87 |
| `Buy-from Post Code` | Code | 20 | Sipariş verilen satıcı: posta kodu | 88 |
| `Buy-from County` | Text | 30 | Sipariş verilen satıcı: bölge/eyalet | 89 |
| `Buy-from Country/Region Code` | Code | 10 | Sipariş verilen satıcı: ülke/bölge kodu | 90 |
| `Payment Method Code` | Code | 10 | Ödeme yöntemi kodu | 104 |
| `No. Series` | Code | 20 | Numara serisi | 107 |
| `Description` | Blob |  | Açıklama | 200 |
| `Description Preview` | Text | 100 | Açıklamanın önizlemesi | 201 |
| `Dimension Set ID` | Integer |  | Boyut kümesi numarası | 480 |
| `Buy-from Contact No.` | Code | 20 | Sipariş verilen satıcı: ilgili kişi numarası | 5052 |
| `Pay-to Contact No.` | Code | 20 | Ödeme yapılacak satıcı: ilgili kişi numarası | 5053 |
| `Create Contract Deferrals` | Boolean |  | Sözleşme ertelemesi oluştur | 8050 |
| `Without Contract Deferrals` | Boolean |  | Erteleme oluşturma; kaldırılacak | 8051 |
| `Billing Rhythm Filter` | DateFormula |  | Faturalama sıklığı süzgeci; FlowFilter, SQL'de yok | 8053 |
| `Assigned User ID` | Code | 50 | Atanan kullanıcı | 9000 |
| `Active` | Boolean |  | Etkin | 9500 |
| `Contract Type` | Code | 10 | Sözleşme türü kodu | 9501 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `Buy-from Vendor No.` | [`Vendor`](03-satici.md#vendor) | No. ile eşleşir |
| `Pay-to Vendor No.` | [`Vendor`](03-satici.md#vendor) | No. ile eşleşir |
| `Pay-to Name` | [`Vendor`](03-satici.md#vendor) | Name ile eşleşir |
| `Pay-to City` | [`Post Code`](20-genel.md#post-code) | City ile eşleşir; Pay-to Country/Region Code = '' iken |
| `Payment Terms Code` | [`Payment Terms`](02-musteri.md#payment-terms) | Code ile eşleşir |
| `Shortcut Dimension 1 Code` | [`Dimension Value`](01-finans.md#dimension-value) | Code ile eşleşir; Global Dimension No. = 1 |
| `Shortcut Dimension 2 Code` | [`Dimension Value`](01-finans.md#dimension-value) | Code ile eşleşir; Global Dimension No. = 2 |
| `Currency Code` | [`Currency`](01-finans.md#currency) | Code ile eşleşir |
| `Purchaser Code` | [`Salesperson/Purchaser`](16-crm.md#salespersonpurchaser) | Code ile eşleşir |
| `Buy-from Vendor Name` | [`Vendor`](03-satici.md#vendor) | Name ile eşleşir |
| `Buy-from City` | [`Post Code`](20-genel.md#post-code) | City ile eşleşir; Buy-from Country/Region Code = '' iken |
| `Pay-to Post Code` | [`Post Code`](20-genel.md#post-code) | anahtarla eşleşir; Pay-to Country/Region Code = '' iken |
| `Pay-to Country/Region Code` | [`Country/Region`](20-genel.md#countryregion) | Code ile eşleşir |
| `Buy-from Post Code` | [`Post Code`](20-genel.md#post-code) | anahtarla eşleşir; Buy-from Country/Region Code = '' iken |
| `Buy-from Country/Region Code` | [`Country/Region`](20-genel.md#countryregion) | Code ile eşleşir |
| `Payment Method Code` | [`Payment Method`](04-banka-odeme.md#payment-method) | Code ile eşleşir |
| `No. Series` | [`No. Series`](20-genel.md#no-series) | Code ile eşleşir |
| `Dimension Set ID` | [`Dimension Set Entry`](01-finans.md#dimension-set-entry) | Dimension Set ID ile eşleşir |
| `Buy-from Contact No.` | [`Contact`](16-crm.md#contact) | No. ile eşleşir |
| `Pay-to Contact No.` | [`Contact`](16-crm.md#contact) | No. ile eşleşir |
| `Assigned User ID` | [`User Setup`](21-sistem.md#user-setup) | User ID ile eşleşir |
| `Contract Type` | [`Subscription Contract Type`](#subscription-contract-type) | Code ile eşleşir |
