# Fiyat ve İskonto Modülü

[← Ana sayfa](../README.md) · 13 tablo

| Tablo | Açıklama | Alan |
|---|---|---|
| [`Price List Header`](#price-list-header) | Fiyat listesi başlıkları | 22 |
| [`Price List Line`](#price-list-line) | Fiyat listesi satırları: satış ve alış fiyatları, iskontolar | 37 |
| [`Price Worksheet Line`](#price-worksheet-line) | Toplu fiyat değişikliği çalışma sayfası satırları | 41 |
| [`Price Calculation Setup`](#price-calculation-setup) | Fiyat hesaplama yöntemi ayarları | 9 |
| [`Dtld. Price Calculation Setup`](#dtld-price-calculation-setup) | Fiyat hesaplama yönteminin müşteri veya ürün bazında ayrıntısı | 14 |
| [`Sales Price`](#sales-price) | Eski fiyat yapısındaki satış fiyatları | 15 |
| [`Sales Line Discount`](#sales-line-discount) | Eski fiyat yapısındaki satış satır iskontoları | 11 |
| [`Purchase Price`](#purchase-price) | Eski fiyat yapısındaki alış fiyatları | 9 |
| [`Purchase Line Discount`](#purchase-line-discount) | Eski fiyat yapısındaki alış satır iskontoları | 9 |
| [`Customer Price Group`](#customer-price-group) | Müşteri fiyat grupları | 8 |
| [`Customer Discount Group`](#customer-discount-group) | Müşteri iskonto grupları | 2 |
| [`Item Discount Group`](#item-discount-group) | Stok iskonto grupları | 2 |
| [`Sales Price Worksheet`](#sales-price-worksheet) | Eski fiyat yapısında toplu satış fiyatı değişikliği sayfası | 17 |

## Price List Header

Fiyat listesi başlıkları

> Tablo numarası 7000. SQL adı: Business Central'da `[ŞİRKET ADI$Price List Header$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$Price List Header]`.

**Birincil anahtar:** `Code`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Code` | Code | 20 | Kod | 1 |
| `Description` | Text | 250 | Açıklama | 2 |
| `Source Group` | Enum |  | Kaynak grubu (0 Hepsi, 11 Müşteri, 21 Satıcı, 31 Proje) | 3 |
| `Source Type` | Enum |  | Kaynak türü (0 Hepsi, 10 Bütün müşteriler, 11 Müşteri, 12 Müşteri fiyat grubu, 13 Müşteri iskonto grubu, 20 Bütün satıcılar, 21 Satıcı, 30 Bütün projeler, 31 Proje, 32 Proje görevi, 50 Kampanya, 51 İlgili kişi) | 4 |
| `Source No.` | Code | 20 | Kaynak numarası | 5 |
| `Parent Source No.` | Code | 20 | Üst kaynak numarası | 6 |
| `Source ID` | Guid |  | Kaynak kaydın SystemId değeri | 7 |
| `Price Type` | Enum |  | Fiyat türü (0 Herhangi biri, 1 Satış, 2 Alış) | 8 |
| `Amount Type` | Enum |  | Tutar türü (0 Fiyat ve iskonto, 17 Fiyat, 20 İskonto) | 9 |
| `Currency Code` | Code | 10 | Para birimi kodu (boş: yerel para birimi) | 10 |
| `Starting Date` | Date |  | Başlangıç tarihi | 11 |
| `Ending Date` | Date |  | Bitiş tarihi | 12 |
| `Price Includes VAT` | Boolean |  | Fiyat KDV dahil | 13 |
| `VAT Bus. Posting Gr. (Price)` | Code | 20 | Fiyatta kullanılacak KDV iş muhasebe grubu | 14 |
| `Allow Line Disc.` | Boolean |  | Satır iskontosuna izin ver | 15 |
| `Allow Invoice Disc.` | Boolean |  | Fatura iskontosuna izin ver | 16 |
| `No. Series` | Code | 20 | Numara serisi | 17 |
| `Status` | Enum |  | Durum (0 Taslak, 1 Etkin, 2 Etkin değil) | 18 |
| `Filter Source No.` | Code | 20 | Kaynak süzgeci numarası | 19 |
| `Allow Updating Defaults` | Boolean |  | Varsayılanların satırda değişmesine izin ver | 20 |
| `Assign-to No.` | Code | 20 | Atanan taraf numarası | 21 |
| `Assign-to Parent No.` | Code | 20 | Atanan üst taraf numarası | 22 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `Currency Code` | [`Currency`](01-finans.md#currency) | Code ile eşleşir |
| `VAT Bus. Posting Gr. (Price)` | [`VAT Business Posting Group`](17-kdv-vergi.md#vat-business-posting-group) | Code ile eşleşir |
| `No. Series` | [`No. Series`](20-genel.md#no-series) | Code ile eşleşir |
| `Assign-to No.` | [`Campaign`](16-crm.md#campaign) | No. ile eşleşir; Source Type = Campaign iken |
| `Assign-to No.` | [`Contact`](16-crm.md#contact) | No. ile eşleşir; Source Type = Contact iken |
| `Assign-to No.` | [`Customer`](02-musteri.md#customer) | No. ile eşleşir; Source Type = Customer iken |
| `Assign-to No.` | [`Customer Discount Group`](#customer-discount-group) | Code ile eşleşir; Source Type = Customer Disc. Group iken |
| `Assign-to No.` | [`Customer Price Group`](#customer-price-group) | Code ile eşleşir; Source Type = Customer Price Group iken |
| `Assign-to No.` | [`Job`](12-proje-kaynak.md#job) | No. ile eşleşir; Source Type = Job iken |
| `Assign-to No.` | [`Job Task`](12-proje-kaynak.md#job-task) | Job Task No. ile eşleşir; Job No. = Parent Source No.; Source Type = Job Task iken |
| `Assign-to No.` | [`Vendor`](03-satici.md#vendor) | No. ile eşleşir; Source Type = Vendor iken |
| `Assign-to Parent No.` | [`Job`](12-proje-kaynak.md#job) | No. ile eşleşir; Source Type = Job Task iken |

## Price List Line

Fiyat listesi satırları: satış ve alış fiyatları, iskontolar

> Tablo numarası 7001. SQL adı: Business Central'da `[ŞİRKET ADI$Price List Line$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$Price List Line]`.

> Yeni fiyat yapısıdır. Eski `Sales Price`, `Sales Line Discount`, `Purchase Price` ve `Purchase Line Discount` tablolarının yerini alır.

**Birincil anahtar:** `Price List Code`, `Line No.`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Price List Code` | Code | 20 | Fiyat listesi kodu | 1 |
| `Line No.` | Integer |  | Satır numarası | 2 |
| `Source Type` | Enum |  | Kaynak türü (0 Hepsi, 10 Bütün müşteriler, 11 Müşteri, 12 Müşteri fiyat grubu, 13 Müşteri iskonto grubu, 20 Bütün satıcılar, 21 Satıcı, 30 Bütün projeler, 31 Proje, 32 Proje görevi, 50 Kampanya, 51 İlgili kişi) | 3 |
| `Source No.` | Code | 20 | Kaynak numarası | 4 |
| `Parent Source No.` | Code | 20 | Üst kaynak numarası | 5 |
| `Source ID` | Guid |  | Kaynak kaydın SystemId değeri | 6 |
| `Asset Type` | Enum |  | Ürün türü (0 Hepsi, 10 Stok, 20 Stok iskonto grubu, 30 Kaynak, 40 Kaynak grubu, 50 Servis maliyeti, 60 Ana hesap) | 7 |
| `Asset No.` | Code | 20 | Ürün numarası | 8 |
| `Variant Code` | Code | 10 | Varyant kodu | 9 |
| `Currency Code` | Code | 10 | Para birimi kodu (boş: yerel para birimi) | 10 |
| `Work Type Code` | Code | 10 | İş türü kodu | 11 |
| `Starting Date` | Date |  | Başlangıç tarihi | 12 |
| `Ending Date` | Date |  | Bitiş tarihi | 13 |
| `Minimum Quantity` | Decimal |  | En az miktar | 14 |
| `Unit of Measure Code` | Code | 10 | Ölçü birimi kodu | 15 |
| `Amount Type` | Enum |  | Tutar türü (0 Fiyat ve iskonto, 17 Fiyat, 20 İskonto) | 16 |
| `Unit Price` | Decimal |  | Birim satış fiyatı | 17 |
| `Cost Factor` | Decimal |  | Maliyet çarpanı | 18 |
| `Unit Cost` | Decimal |  | Birim maliyet | 19 |
| `Line Discount %` | Decimal |  | Satır iskontosu (%) | 20 |
| `Allow Line Disc.` | Boolean |  | Satır iskontosuna izin ver | 21 |
| `Allow Invoice Disc.` | Boolean |  | Fatura iskontosuna izin ver | 22 |
| `Price Includes VAT` | Boolean |  | Fiyat KDV dahil | 23 |
| `VAT Bus. Posting Gr. (Price)` | Code | 20 | Fiyatta kullanılacak KDV iş muhasebe grubu | 24 |
| `VAT Prod. Posting Group` | Code | 20 | KDV ürün muhasebe grubu | 25 |
| `Asset ID` | Guid |  | Ürün kaydının SystemId değeri | 26 |
| `Line Amount` | Decimal |  | Satır tutarı | 27 |
| `Price Type` | Enum |  | Fiyat türü (0 Herhangi biri, 1 Satış, 2 Alış) | 28 |
| `Description` | Text | 100 | Açıklama | 29 |
| `Status` | Enum |  | Durum (0 Taslak, 1 Etkin, 2 Etkin değil) | 30 |
| `Direct Unit Cost` | Decimal |  | Doğrudan birim maliyet (alış fiyatı) | 31 |
| `Source Group` | Enum |  | Kaynak grubu (0 Hepsi, 11 Müşteri, 21 Satıcı, 31 Proje) | 32 |
| `Product No.` | Code | 20 | Ürün numarası (seçim alanı) | 33 |
| `Assign-to No.` | Code | 20 | Atanan taraf numarası | 34 |
| `Assign-to Parent No.` | Code | 20 | Atanan üst taraf numarası | 35 |
| `Variant Code Lookup` | Code | 10 | Varyant kodu (seçim alanı) | 36 |
| `Unit of Measure Code Lookup` | Code | 10 | Ölçü birimi kodu (seçim alanı) | 37 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `Price List Code` | [`Price List Header`](#price-list-header) | Code ile eşleşir |
| `Currency Code` | [`Currency`](01-finans.md#currency) | Code ile eşleşir |
| `Work Type Code` | [`Work Type`](12-proje-kaynak.md#work-type) | Code ile eşleşir |
| `VAT Bus. Posting Gr. (Price)` | [`VAT Business Posting Group`](17-kdv-vergi.md#vat-business-posting-group) | Code ile eşleşir |
| `VAT Prod. Posting Group` | [`VAT Product Posting Group`](17-kdv-vergi.md#vat-product-posting-group) | Code ile eşleşir |
| `Product No.` | [`Item`](08-stok.md#item) | No. ile eşleşir; No. = Product No.; Asset Type = Item iken |
| `Product No.` | [`G/L Account`](01-finans.md#gl-account) | No. ile eşleşir; Asset Type = G/L Account iken |
| `Product No.` | [`Resource`](12-proje-kaynak.md#resource) | No. ile eşleşir; Asset Type = Resource iken |
| `Product No.` | [`Resource Group`](12-proje-kaynak.md#resource-group) | No. ile eşleşir; Asset Type = Resource Group iken |
| `Product No.` | [`Item Discount Group`](#item-discount-group) | Code ile eşleşir; Asset Type = Item Discount Group iken |
| `Product No.` | [`Service Cost`](15-servis.md#service-cost) | Code ile eşleşir; Asset Type = Service Cost iken |
| `Assign-to No.` | [`Campaign`](16-crm.md#campaign) | No. ile eşleşir; Source Type = Campaign iken |
| `Assign-to No.` | [`Contact`](16-crm.md#contact) | No. ile eşleşir; Source Type = Contact iken |
| `Assign-to No.` | [`Customer`](02-musteri.md#customer) | No. ile eşleşir; Source Type = Customer iken |
| `Assign-to No.` | [`Customer Discount Group`](#customer-discount-group) | Code ile eşleşir; Source Type = Customer Disc. Group iken |
| `Assign-to No.` | [`Customer Price Group`](#customer-price-group) | Code ile eşleşir; Source Type = Customer Price Group iken |
| `Assign-to No.` | [`Job`](12-proje-kaynak.md#job) | No. ile eşleşir; Source Type = Job iken |
| `Assign-to No.` | [`Job Task`](12-proje-kaynak.md#job-task) | Job Task No. ile eşleşir; Job No. = Parent Source No.; Source Type = Job Task iken |
| `Assign-to No.` | [`Vendor`](03-satici.md#vendor) | No. ile eşleşir; Source Type = Vendor iken |
| `Assign-to Parent No.` | [`Job`](12-proje-kaynak.md#job) | No. ile eşleşir; Source Type = Job Task iken |
| `Variant Code Lookup` | [`Item Variant`](08-stok.md#item-variant) | Code ile eşleşir; Item No. = Asset No.; Asset Type = Item iken |
| `Unit of Measure Code Lookup` | [`Item Unit of Measure`](08-stok.md#item-unit-of-measure) | Code ile eşleşir; Item No. = Asset No.; Asset Type = Item iken |
| `Unit of Measure Code Lookup` | [`Resource Unit of Measure`](12-proje-kaynak.md#resource-unit-of-measure) | Code ile eşleşir; Resource No. = Asset No.; Asset Type = Resource iken |
| `Unit of Measure Code Lookup` | [`Unit of Measure`](08-stok.md#unit-of-measure) | Code ile eşleşir; Asset Type = Resource Group iken |

## Price Worksheet Line

Toplu fiyat değişikliği çalışma sayfası satırları

> Tablo numarası 7022. SQL adı: Business Central'da `[ŞİRKET ADI$Price Worksheet Line$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$Price Worksheet Line]`.

**Birincil anahtar:** `Price List Code`, `Existing Line`, `Line No.`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Price List Code` | Code | 20 | Fiyat listesi kodu | 1 |
| `Line No.` | Integer |  | Satır numarası | 2 |
| `Source Type` | Enum |  | Kaynak türü (0 Hepsi, 10 Bütün müşteriler, 11 Müşteri, 12 Müşteri fiyat grubu, 13 Müşteri iskonto grubu, 20 Bütün satıcılar, 21 Satıcı, 30 Bütün projeler, 31 Proje, 32 Proje görevi, 50 Kampanya, 51 İlgili kişi) | 3 |
| `Source No.` | Code | 20 | Kaynak numarası | 4 |
| `Parent Source No.` | Code | 20 | Üst kaynak numarası | 5 |
| `Source ID` | Guid |  | Kaynak kaydın SystemId değeri | 6 |
| `Asset Type` | Enum |  | Ürün türü (0 Hepsi, 10 Stok, 20 Stok iskonto grubu, 30 Kaynak, 40 Kaynak grubu, 50 Servis maliyeti, 60 Ana hesap) | 7 |
| `Asset No.` | Code | 20 | Ürün numarası | 8 |
| `Variant Code` | Code | 10 | Varyant kodu | 9 |
| `Currency Code` | Code | 10 | Para birimi kodu (boş: yerel para birimi) | 10 |
| `Work Type Code` | Code | 10 | İş türü kodu | 11 |
| `Starting Date` | Date |  | Başlangıç tarihi | 12 |
| `Ending Date` | Date |  | Bitiş tarihi | 13 |
| `Minimum Quantity` | Decimal |  | En az miktar | 14 |
| `Unit of Measure Code` | Code | 10 | Ölçü birimi kodu | 15 |
| `Amount Type` | Enum |  | Tutar türü (0 Fiyat ve iskonto, 17 Fiyat, 20 İskonto) | 16 |
| `Unit Price` | Decimal |  | Birim satış fiyatı | 17 |
| `Cost Factor` | Decimal |  | Maliyet çarpanı | 18 |
| `Unit Cost` | Decimal |  | Birim maliyet | 19 |
| `Line Discount %` | Decimal |  | Satır iskontosu (%) | 20 |
| `Allow Line Disc.` | Boolean |  | Satır iskontosuna izin ver | 21 |
| `Allow Invoice Disc.` | Boolean |  | Fatura iskontosuna izin ver | 22 |
| `Price Includes VAT` | Boolean |  | Fiyat KDV dahil | 23 |
| `VAT Bus. Posting Gr. (Price)` | Code | 20 | Fiyatta kullanılacak KDV iş muhasebe grubu | 24 |
| `VAT Prod. Posting Group` | Code | 20 | KDV ürün muhasebe grubu | 25 |
| `Asset ID` | Guid |  | Ürün kaydının SystemId değeri | 26 |
| `Line Amount` | Decimal |  | Satır tutarı | 27 |
| `Price Type` | Enum |  | Fiyat türü (0 Herhangi biri, 1 Satış, 2 Alış) | 28 |
| `Description` | Text | 100 | Açıklama | 29 |
| `Status` | Enum |  | Durum (0 Taslak, 1 Etkin, 2 Etkin değil) | 30 |
| `Direct Unit Cost` | Decimal |  | Doğrudan birim maliyet (alış fiyatı) | 31 |
| `Source Group` | Enum |  | Kaynak grubu (0 Hepsi, 11 Müşteri, 21 Satıcı, 31 Proje) | 32 |
| `Product No.` | Code | 20 | Ürün numarası (seçim alanı) | 33 |
| `Assign-to No.` | Code | 20 | Atanan taraf numarası | 34 |
| `Assign-to Parent No.` | Code | 20 | Atanan üst taraf numarası | 35 |
| `Variant Code Lookup` | Code | 10 | Varyant kodu (seçim alanı) | 36 |
| `Unit of Measure Code Lookup` | Code | 10 | Ölçü birimi kodu (seçim alanı) | 37 |
| `Existing Line` | Boolean |  | Var olan satır | 100 |
| `Existing Unit Price` | Decimal |  | Var olan birim fiyat | 101 |
| `Existing Direct Unit Cost` | Decimal |  | Var olan doğrudan birim maliyet | 102 |
| `Existing Unit Cost` | Decimal |  | Var olan birim maliyet | 103 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `Price List Code` | [`Price List Header`](#price-list-header) | Code ile eşleşir |
| `Currency Code` | [`Currency`](01-finans.md#currency) | Code ile eşleşir |
| `Work Type Code` | [`Work Type`](12-proje-kaynak.md#work-type) | Code ile eşleşir |
| `VAT Bus. Posting Gr. (Price)` | [`VAT Business Posting Group`](17-kdv-vergi.md#vat-business-posting-group) | Code ile eşleşir |
| `VAT Prod. Posting Group` | [`VAT Product Posting Group`](17-kdv-vergi.md#vat-product-posting-group) | Code ile eşleşir |
| `Product No.` | [`Item`](08-stok.md#item) | No. ile eşleşir; No. = Product No.; Asset Type = Item iken |
| `Product No.` | [`G/L Account`](01-finans.md#gl-account) | No. ile eşleşir; Asset Type = G/L Account iken |
| `Product No.` | [`Resource`](12-proje-kaynak.md#resource) | No. ile eşleşir; Asset Type = Resource iken |
| `Product No.` | [`Resource Group`](12-proje-kaynak.md#resource-group) | No. ile eşleşir; Asset Type = Resource Group iken |
| `Product No.` | [`Item Discount Group`](#item-discount-group) | Code ile eşleşir; Asset Type = Item Discount Group iken |
| `Product No.` | [`Service Cost`](15-servis.md#service-cost) | Code ile eşleşir; Asset Type = Service Cost iken |
| `Assign-to No.` | [`Campaign`](16-crm.md#campaign) | No. ile eşleşir; Source Type = Campaign iken |
| `Assign-to No.` | [`Contact`](16-crm.md#contact) | No. ile eşleşir; Source Type = Contact iken |
| `Assign-to No.` | [`Customer`](02-musteri.md#customer) | No. ile eşleşir; Source Type = Customer iken |
| `Assign-to No.` | [`Customer Discount Group`](#customer-discount-group) | Code ile eşleşir; Source Type = Customer Disc. Group iken |
| `Assign-to No.` | [`Customer Price Group`](#customer-price-group) | Code ile eşleşir; Source Type = Customer Price Group iken |
| `Assign-to No.` | [`Job`](12-proje-kaynak.md#job) | No. ile eşleşir; Source Type = Job iken |
| `Assign-to No.` | [`Job Task`](12-proje-kaynak.md#job-task) | Job Task No. ile eşleşir; Job No. = Parent Source No.; Source Type = Job Task iken |
| `Assign-to No.` | [`Vendor`](03-satici.md#vendor) | No. ile eşleşir; Source Type = Vendor iken |
| `Assign-to Parent No.` | [`Job`](12-proje-kaynak.md#job) | No. ile eşleşir; Source Type = Job Task iken |
| `Variant Code Lookup` | [`Item Variant`](08-stok.md#item-variant) | Code ile eşleşir; Item No. = Asset No.; Asset Type = Item iken |
| `Unit of Measure Code Lookup` | [`Item Unit of Measure`](08-stok.md#item-unit-of-measure) | Code ile eşleşir; Item No. = Asset No.; Asset Type = Item iken |
| `Unit of Measure Code Lookup` | [`Resource Unit of Measure`](12-proje-kaynak.md#resource-unit-of-measure) | Code ile eşleşir; Resource No. = Asset No.; Asset Type = Resource iken |
| `Unit of Measure Code Lookup` | [`Unit of Measure`](08-stok.md#unit-of-measure) | Code ile eşleşir; Asset Type = Resource Group iken |

## Price Calculation Setup

Fiyat hesaplama yöntemi ayarları

> Tablo numarası 7006. SQL adı: Business Central'da `[ŞİRKET ADI$Price Calculation Setup$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$Price Calculation Setup]`.

**Birincil anahtar:** `Code`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Code` | Code | 100 | Kod | 1 |
| `Method` | Enum |  | Yöntem (0 boş, 1 En düşük fiyat) | 2 |
| `Type` | Enum |  | Tür (0 Herhangi biri, 1 Satış, 2 Alış) | 3 |
| `Asset Type` | Enum |  | Ürün türü (0 Hepsi, 10 Stok, 20 Stok iskonto grubu, 30 Kaynak, 40 Kaynak grubu, 50 Servis maliyeti, 60 Ana hesap) | 4 |
| `Details` | Integer |  | Ayrıntı satırı sayısı; FlowField, SQL'de yok, kaynağı Dtld. Price Calculation Setup | 5 |
| `Group Id` | Code | 100 | Grup tanımlayıcısı | 9 |
| `Implementation` | Enum |  | Kullanılan uygulama (0 Tanımsız, 7002 Business Central 16.0 yöntemi, 7003 Business Central 15.0 yöntemi) | 10 |
| `Enabled` | Boolean |  | Etkin | 12 |
| `Default` | Boolean |  | Varsayılan | 13 |

## Dtld. Price Calculation Setup

Fiyat hesaplama yönteminin müşteri veya ürün bazında ayrıntısı

> Tablo numarası 7008. SQL adı: Business Central'da `[ŞİRKET ADI$Dtld_ Price Calculation Setup$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$Dtld_ Price Calculation Setup]`.

**Birincil anahtar:** `Line No.`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Line No.` | Integer |  | Satır numarası | 1 |
| `Setup Code` | Code | 100 | Kurulum kodu | 2 |
| `Method` | Enum |  | Yöntem (0 boş, 1 En düşük fiyat) | 3 |
| `Type` | Enum |  | Tür (0 Herhangi biri, 1 Satış, 2 Alış) | 4 |
| `Asset Type` | Enum |  | Ürün türü (0 Hepsi, 10 Stok, 20 Stok iskonto grubu, 30 Kaynak, 40 Kaynak grubu, 50 Servis maliyeti, 60 Ana hesap) | 5 |
| `Asset No.` | Code | 20 | Ürün numarası | 6 |
| `Source Group` | Enum |  | Kaynak grubu (0 Hepsi, 11 Müşteri, 21 Satıcı, 31 Proje) | 7 |
| `Source Type` | Enum |  | Kaynak türü (0 Hepsi, 10 Bütün müşteriler, 11 Müşteri, 12 Müşteri fiyat grubu, 13 Müşteri iskonto grubu, 20 Bütün satıcılar, 21 Satıcı, 30 Bütün projeler, 31 Proje, 32 Proje görevi, 50 Kampanya, 51 İlgili kişi) | 8 |
| `Source No.` | Code | 20 | Kaynak numarası | 9 |
| `Implementation` | Enum |  | Kullanılan uygulama (0 Tanımsız, 7002 Business Central 16.0 yöntemi, 7003 Business Central 15.0 yöntemi) | 10 |
| `Group Id` | Code | 100 | Grup tanımlayıcısı | 11 |
| `Enabled` | Boolean |  | Etkin | 12 |
| `Product No.` | Code | 20 | Ürün numarası (seçim alanı) | 13 |
| `Assign-to No.` | Code | 20 | Atanan taraf numarası | 14 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `Setup Code` | [`Price Calculation Setup`](#price-calculation-setup) | Code ile eşleşir |
| `Product No.` | [`Item`](08-stok.md#item) | No. ile eşleşir; No. = Product No.; Asset Type = Item iken |
| `Product No.` | [`G/L Account`](01-finans.md#gl-account) | No. ile eşleşir; Asset Type = G/L Account iken |
| `Product No.` | [`Resource`](12-proje-kaynak.md#resource) | No. ile eşleşir; Asset Type = Resource iken |
| `Product No.` | [`Resource Group`](12-proje-kaynak.md#resource-group) | No. ile eşleşir; Asset Type = Resource Group iken |
| `Product No.` | [`Item Discount Group`](#item-discount-group) | Code ile eşleşir; Asset Type = Item Discount Group iken |
| `Product No.` | [`Service Cost`](15-servis.md#service-cost) | Code ile eşleşir; Asset Type = Service Cost iken |
| `Assign-to No.` | [`Customer`](02-musteri.md#customer) | No. ile eşleşir; Source Type = Customer iken |
| `Assign-to No.` | [`Job`](12-proje-kaynak.md#job) | No. ile eşleşir; Source Type = Job iken |
| `Assign-to No.` | [`Vendor`](03-satici.md#vendor) | No. ile eşleşir; Source Type = Vendor iken |

## Sales Price

Eski fiyat yapısındaki satış fiyatları

> Tablo numarası 7002. SQL adı: Business Central'da `[ŞİRKET ADI$Sales Price$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$Sales Price]`.

> Yeni fiyat yapısı açıldığında kullanılmaz; fiyatlar `Price List Line` tablosundadır.

**Birincil anahtar:** `Item No.`, `Sales Type`, `Sales Code`, `Starting Date`, `Currency Code`, `Variant Code`, `Unit of Measure Code`, `Minimum Quantity`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Item No.` | Code | 20 | Stok numarası | 1 |
| `Sales Code` | Code | 20 | Satış kodu | 2 |
| `Currency Code` | Code | 10 | Para birimi kodu (boş: yerel para birimi) | 3 |
| `Starting Date` | Date |  | Başlangıç tarihi | 4 |
| `Unit Price` | Decimal |  | Birim satış fiyatı | 5 |
| `Price Includes VAT` | Boolean |  | Fiyat KDV dahil | 7 |
| `Allow Invoice Disc.` | Boolean |  | Fatura iskontosuna izin ver | 10 |
| `VAT Bus. Posting Gr. (Price)` | Code | 20 | Fiyatta kullanılacak KDV iş muhasebe grubu | 11 |
| `Sales Type` | Enum |  | Satış türü (0 Müşteri, 1 Müşteri fiyat grubu, 2 Bütün müşteriler, 3 Kampanya) | 13 |
| `Minimum Quantity` | Decimal |  | En az miktar | 14 |
| `Ending Date` | Date |  | Bitiş tarihi | 15 |
| `Coupled to Dataverse` | Boolean |  | Dataverse ile eşlendi; FlowField, SQL'de yok, kaynağı CRM Integration Record | 721 |
| `Unit of Measure Code` | Code | 10 | Ölçü birimi kodu | 5400 |
| `Variant Code` | Code | 10 | Varyant kodu | 5700 |
| `Allow Line Disc.` | Boolean |  | Satır iskontosuna izin ver | 7001 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `Item No.` | [`Item`](08-stok.md#item) | No. ile eşleşir |
| `Sales Code` | [`Customer Price Group`](#customer-price-group) | Code ile eşleşir; Sales Type = Customer Price Group iken |
| `Sales Code` | [`Customer`](02-musteri.md#customer) | No. ile eşleşir; Sales Type = Customer iken |
| `Sales Code` | [`Campaign`](16-crm.md#campaign) | No. ile eşleşir; Sales Type = Campaign iken |
| `Currency Code` | [`Currency`](01-finans.md#currency) | Code ile eşleşir |
| `VAT Bus. Posting Gr. (Price)` | [`VAT Business Posting Group`](17-kdv-vergi.md#vat-business-posting-group) | Code ile eşleşir |
| `Unit of Measure Code` | [`Item Unit of Measure`](08-stok.md#item-unit-of-measure) | Code ile eşleşir; Item No. = Item No. |
| `Variant Code` | [`Item Variant`](08-stok.md#item-variant) | Code ile eşleşir; Item No. = Item No. |

## Sales Line Discount

Eski fiyat yapısındaki satış satır iskontoları

> Tablo numarası 7004. SQL adı: Business Central'da `[ŞİRKET ADI$Sales Line Discount$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$Sales Line Discount]`.

> Yeni fiyat yapısı açıldığında kullanılmaz; iskontolar `Price List Line` tablosundadır.

**Birincil anahtar:** `Type`, `Code`, `Sales Type`, `Sales Code`, `Starting Date`, `Currency Code`, `Variant Code`, `Unit of Measure Code`, `Minimum Quantity`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Code` | Code | 20 | Kod | 1 |
| `Sales Code` | Code | 20 | Satış kodu | 2 |
| `Currency Code` | Code | 10 | Para birimi kodu (boş: yerel para birimi) | 3 |
| `Starting Date` | Date |  | Başlangıç tarihi | 4 |
| `Line Discount %` | Decimal |  | Satır iskontosu (%) | 5 |
| `Sales Type` | Option |  | Satış türü (0 Müşteri, 1 Müşteri iskonto grubu, 2 Bütün müşteriler, 3 Kampanya) | 13 |
| `Minimum Quantity` | Decimal |  | En az miktar | 14 |
| `Ending Date` | Date |  | Bitiş tarihi | 15 |
| `Type` | Enum |  | Tür (0 Stok, 1 Stok iskonto grubu) | 21 |
| `Unit of Measure Code` | Code | 10 | Ölçü birimi kodu | 5400 |
| `Variant Code` | Code | 10 | Varyant kodu | 5700 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `Code` | [`Item`](08-stok.md#item) | No. ile eşleşir; Type = Item iken |
| `Code` | [`Item Discount Group`](#item-discount-group) | Code ile eşleşir; Type = Item Disc. Group iken |
| `Sales Code` | [`Customer Discount Group`](#customer-discount-group) | Code ile eşleşir; Sales Type = Customer Disc. Group iken |
| `Sales Code` | [`Customer`](02-musteri.md#customer) | No. ile eşleşir; Sales Type = Customer iken |
| `Sales Code` | [`Campaign`](16-crm.md#campaign) | No. ile eşleşir; Sales Type = Campaign iken |
| `Currency Code` | [`Currency`](01-finans.md#currency) | Code ile eşleşir |
| `Unit of Measure Code` | [`Item Unit of Measure`](08-stok.md#item-unit-of-measure) | Code ile eşleşir; Item No. = Code; Type = Item iken |
| `Variant Code` | [`Item Variant`](08-stok.md#item-variant) | Code ile eşleşir; Item No. = Code; Type = Item iken |

## Purchase Price

Eski fiyat yapısındaki alış fiyatları

> Tablo numarası 7012. SQL adı: Business Central'da `[ŞİRKET ADI$Purchase Price$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$Purchase Price]`.

> Yeni fiyat yapısı açıldığında kullanılmaz; fiyatlar `Price List Line` tablosundadır.

**Birincil anahtar:** `Item No.`, `Vendor No.`, `Starting Date`, `Currency Code`, `Variant Code`, `Unit of Measure Code`, `Minimum Quantity`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Item No.` | Code | 20 | Stok numarası | 1 |
| `Vendor No.` | Code | 20 | Satıcı numarası | 2 |
| `Currency Code` | Code | 10 | Para birimi kodu (boş: yerel para birimi) | 3 |
| `Starting Date` | Date |  | Başlangıç tarihi | 4 |
| `Direct Unit Cost` | Decimal |  | Doğrudan birim maliyet (alış fiyatı) | 5 |
| `Minimum Quantity` | Decimal |  | En az miktar | 14 |
| `Ending Date` | Date |  | Bitiş tarihi | 15 |
| `Unit of Measure Code` | Code | 10 | Ölçü birimi kodu | 5400 |
| `Variant Code` | Code | 10 | Varyant kodu | 5700 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `Item No.` | [`Item`](08-stok.md#item) | No. ile eşleşir |
| `Vendor No.` | [`Vendor`](03-satici.md#vendor) | No. ile eşleşir |
| `Currency Code` | [`Currency`](01-finans.md#currency) | Code ile eşleşir |
| `Unit of Measure Code` | [`Item Unit of Measure`](08-stok.md#item-unit-of-measure) | Code ile eşleşir; Item No. = Item No. |
| `Variant Code` | [`Item Variant`](08-stok.md#item-variant) | Code ile eşleşir; Item No. = Item No. |

## Purchase Line Discount

Eski fiyat yapısındaki alış satır iskontoları

> Tablo numarası 7014. SQL adı: Business Central'da `[ŞİRKET ADI$Purchase Line Discount$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$Purchase Line Discount]`.

> Yeni fiyat yapısı açıldığında kullanılmaz; iskontolar `Price List Line` tablosundadır.

**Birincil anahtar:** `Item No.`, `Vendor No.`, `Starting Date`, `Currency Code`, `Variant Code`, `Unit of Measure Code`, `Minimum Quantity`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Item No.` | Code | 20 | Stok numarası | 1 |
| `Vendor No.` | Code | 20 | Satıcı numarası | 2 |
| `Currency Code` | Code | 10 | Para birimi kodu (boş: yerel para birimi) | 3 |
| `Starting Date` | Date |  | Başlangıç tarihi | 4 |
| `Line Discount %` | Decimal |  | Satır iskontosu (%) | 5 |
| `Minimum Quantity` | Decimal |  | En az miktar | 11 |
| `Ending Date` | Date |  | Bitiş tarihi | 15 |
| `Unit of Measure Code` | Code | 10 | Ölçü birimi kodu | 5400 |
| `Variant Code` | Code | 10 | Varyant kodu | 5700 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `Item No.` | [`Item`](08-stok.md#item) | No. ile eşleşir |
| `Vendor No.` | [`Vendor`](03-satici.md#vendor) | No. ile eşleşir |
| `Currency Code` | [`Currency`](01-finans.md#currency) | Code ile eşleşir |
| `Unit of Measure Code` | [`Item Unit of Measure`](08-stok.md#item-unit-of-measure) | Code ile eşleşir; Item No. = Item No. |
| `Variant Code` | [`Item Variant`](08-stok.md#item-variant) | Code ile eşleşir; Item No. = Item No. |

## Customer Price Group

Müşteri fiyat grupları

> Tablo numarası 6. SQL adı: Business Central'da `[ŞİRKET ADI$Customer Price Group$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$Customer Price Group]`.

**Birincil anahtar:** `Code`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Code` | Code | 10 | Kod | 1 |
| `Price Includes VAT` | Boolean |  | Fiyat KDV dahil | 2 |
| `Allow Invoice Disc.` | Boolean |  | Fatura iskontosuna izin ver | 5 |
| `VAT Bus. Posting Gr. (Price)` | Code | 20 | Fiyatta kullanılacak KDV iş muhasebe grubu | 6 |
| `Description` | Text | 100 | Açıklama | 10 |
| `Coupled to Dataverse` | Boolean |  | Dataverse ile eşlendi; FlowField, SQL'de yok, kaynağı CRM Integration Record | 721 |
| `Price Calculation Method` | Enum |  | Fiyat hesaplama yöntemi (0 boş, 1 En düşük fiyat) | 7000 |
| `Allow Line Disc.` | Boolean |  | Satır iskontosuna izin ver | 7001 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `VAT Bus. Posting Gr. (Price)` | [`VAT Business Posting Group`](17-kdv-vergi.md#vat-business-posting-group) | Code ile eşleşir |

## Customer Discount Group

Müşteri iskonto grupları

> Tablo numarası 340. SQL adı: Business Central'da `[ŞİRKET ADI$Customer Discount Group$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$Customer Discount Group]`.

**Birincil anahtar:** `Code`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Code` | Code | 20 | Kod | 1 |
| `Description` | Text | 100 | Açıklama | 2 |

## Item Discount Group

Stok iskonto grupları

> Tablo numarası 341. SQL adı: Business Central'da `[ŞİRKET ADI$Item Discount Group$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$Item Discount Group]`.

**Birincil anahtar:** `Code`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Code` | Code | 20 | Kod | 1 |
| `Description` | Text | 100 | Açıklama | 2 |

## Sales Price Worksheet

Eski fiyat yapısında toplu satış fiyatı değişikliği sayfası

> Tablo numarası 7023. SQL adı: Business Central'da `[ŞİRKET ADI$Sales Price Worksheet$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$Sales Price Worksheet]`.

**Birincil anahtar:** `Starting Date`, `Ending Date`, `Sales Type`, `Sales Code`, `Currency Code`, `Item No.`, `Variant Code`, `Unit of Measure Code`, `Minimum Quantity`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Item No.` | Code | 20 | Stok numarası | 1 |
| `Sales Code` | Code | 20 | Satış kodu | 2 |
| `Currency Code` | Code | 10 | Para birimi kodu (boş: yerel para birimi) | 3 |
| `Starting Date` | Date |  | Başlangıç tarihi | 4 |
| `Current Unit Price` | Decimal |  | Geçerli birim fiyat | 5 |
| `New Unit Price` | Decimal |  | Yeni birim satış fiyatı | 6 |
| `Price Includes VAT` | Boolean |  | Fiyat KDV dahil | 7 |
| `Allow Invoice Disc.` | Boolean |  | Fatura iskontosuna izin ver | 10 |
| `VAT Bus. Posting Gr. (Price)` | Code | 20 | Fiyatta kullanılacak KDV iş muhasebe grubu | 11 |
| `Sales Type` | Enum |  | Satış türü (0 Müşteri, 1 Müşteri fiyat grubu, 2 Bütün müşteriler, 3 Kampanya) | 13 |
| `Minimum Quantity` | Decimal |  | En az miktar | 14 |
| `Ending Date` | Date |  | Bitiş tarihi | 15 |
| `Item Description` | Text | 100 | Stok açıklaması; FlowField, SQL'de yok, kaynağı Item | 20 |
| `Sales Description` | Text | 100 | Satış kodunun açıklaması | 21 |
| `Unit of Measure Code` | Code | 10 | Ölçü birimi kodu | 5400 |
| `Variant Code` | Code | 10 | Varyant kodu | 5700 |
| `Allow Line Disc.` | Boolean |  | Satır iskontosuna izin ver | 7001 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `Item No.` | [`Item`](08-stok.md#item) | No. ile eşleşir |
| `Sales Code` | [`Customer Price Group`](#customer-price-group) | Code ile eşleşir; Sales Type = Customer Price Group iken |
| `Sales Code` | [`Customer`](02-musteri.md#customer) | No. ile eşleşir; Sales Type = Customer iken |
| `Sales Code` | [`Campaign`](16-crm.md#campaign) | No. ile eşleşir; Sales Type = Campaign iken |
| `Currency Code` | [`Currency`](01-finans.md#currency) | Code ile eşleşir |
| `VAT Bus. Posting Gr. (Price)` | [`VAT Business Posting Group`](17-kdv-vergi.md#vat-business-posting-group) | Code ile eşleşir |
| `Unit of Measure Code` | [`Item Unit of Measure`](08-stok.md#item-unit-of-measure) | Code ile eşleşir; Item No. = Item No. |
| `Variant Code` | [`Item Variant`](08-stok.md#item-variant) | Code ile eşleşir; Item No. = Item No. |
