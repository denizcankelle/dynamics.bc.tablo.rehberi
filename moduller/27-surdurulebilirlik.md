# Sürdürülebilirlik Modülü

[← Ana sayfa](../README.md) · 38 tablo

| Tablo | Açıklama | Alan |
|---|---|---|
| [`Sustain. Account Category`](#sustain-account-category) | Sürdürülebilirlik hesabı kategorileri ve emisyon kapsamı | 15 |
| [`Sustain. Account Subcategory`](#sustain-account-subcategory) | Hesap alt kategorileri ve emisyon katsayıları | 15 |
| [`Sustainability Account`](#sustainability-account) | Sürdürülebilirlik hesap planı | 39 |
| [`Sustainability Carbon Pricing`](#sustainability-carbon-pricing) | Ülkelere göre karbon fiyatları | 7 |
| [`Sust. Certificate Area`](#sust-certificate-area) | Sürdürülebilirlik sertifikası alanları | 2 |
| [`Sust. Certificate Standard`](#sust-certificate-standard) | Sürdürülebilirlik sertifikası standartları | 2 |
| [`Sustainability Certificate`](#sustainability-certificate) | Stok ve satıcıların sürdürülebilirlik sertifikaları | 8 |
| [`Product Classification Code`](#product-classification-code) | Ürün sınıflama kodları | 4 |
| [`Sust. Item Mat. Comp. Header`](#sust-item-mat-comp-header) | Stokun malzeme bileşimi başlıkları | 7 |
| [`Sust. Item Mat. Comp. Line`](#sust-item-mat-comp-line) | Malzeme bileşimi satırları ve üretici sorumluluğu ücretleri | 11 |
| [`Sustainability EPR Material`](#sustainability-epr-material) | Üretici sorumluluğu kapsamındaki malzemeler | 5 |
| [`Sust. ESG Concept`](#sust-esg-concept) | ESG raporlama kavramları | 4 |
| [`Sust. ESG Range Period`](#sust-esg-range-period) | ESG raporlama dönemleri | 6 |
| [`Sust. ESG Reporting Line`](#sust-esg-reporting-line) | ESG raporu satır tanımları | 33 |
| [`Sust. ESG Reporting Name`](#sust-esg-reporting-name) | ESG raporları | 14 |
| [`Sust. ESG Reporting Template`](#sust-esg-reporting-template) | ESG raporu şablonları | 6 |
| [`Sust. ESG Reporting Unit`](#sust-esg-reporting-unit) | ESG raporlama birimleri | 6 |
| [`Sust. ESG Requirement Concept`](#sust-esg-requirement-concept) | ESG gerekliliği ile kavramın bağı | 6 |
| [`Sust. ESG Standard`](#sust-esg-standard) | ESG raporlama standartları | 5 |
| [`Sust. ESG Standard Requirement`](#sust-esg-standard-requirement) | ESG standardının gereklilikleri | 6 |
| [`Sust. Posted ESG Report Header`](#sust-posted-esg-report-header) | Kaydedilmiş ESG raporu başlıkları | 13 |
| [`Sust. Posted ESG Report Line`](#sust-posted-esg-report-line) | Kaydedilmiş ESG raporu satırları | 35 |
| [`Emission Fee`](#emission-fee) | Emisyon ücretleri ve karbon eşdeğeri katsayıları | 8 |
| [`Sustainability Energy Source`](#sustainability-energy-source) | Enerji kaynakları | 2 |
| [`Sust. Excise Jnl. Line`](#sust-excise-jnl-line) | CBAM ve üretici sorumluluğu günlüğü satırları | 59 |
| [`Sust. Excise Journal Batch`](#sust-excise-journal-batch) | CBAM ve üretici sorumluluğu günlüğü grupları | 9 |
| [`Sust. Excise Journal Template`](#sust-excise-journal-template) | CBAM ve üretici sorumluluğu günlüğü şablonları | 2 |
| [`Sust. Excise Taxes Trans. Log`](#sust-excise-taxes-trans-log) | CBAM ve üretici sorumluluğu işlem günlüğü | 61 |
| [`Sust. Jnl. Line G/L Entry`](#sust-jnl-line-gl-entry) | Emisyon hesabına katılan muhasebe kayıtları | 7 |
| [`Sustainability Jnl. Batch`](#sustainability-jnl-batch) | Sürdürülebilirlik günlüğü grupları | 9 |
| [`Sustainability Jnl. Line`](#sustainability-jnl-line) | Kaydedilmemiş sürdürülebilirlik günlüğü satırları | 44 |
| [`Sustainability Jnl. Template`](#sustainability-jnl-template) | Sürdürülebilirlik günlüğü şablonları | 3 |
| [`Sust. G/L - Sust. Ledger Rel.`](#sust-gl---sust-ledger-rel) | Muhasebe kaydı ile sürdürülebilirlik hareketinin bağı | 5 |
| [`Sustainability Ledger Entry`](#sustainability-ledger-entry) | Sürdürülebilirlik hareketleri (emisyon, su, atık) | 65 |
| [`Sustainability Value Entry`](#sustainability-value-entry) | Stok ve üretim hareketlerinin CO2 eşdeğeri değerleri | 41 |
| [`Sustainability Goal`](#sustainability-goal) | Sürdürülebilirlik hedefleri | 32 |
| [`Sustainability Scorecard`](#sustainability-scorecard) | Sürdürülebilirlik karneleri | 3 |
| [`Sustainability Setup`](#sustainability-setup) | Sürdürülebilirlik kurulumu (tek satır) | 35 |

## Sustain. Account Category

Sürdürülebilirlik hesabı kategorileri ve emisyon kapsamı

> Tablo numarası 6211. SQL adı: `[ŞİRKET ADI$Sustain_ Account Category$b3780cd9-f8f8-4a83-a4d5-0c2ad87b28af]` (Sustainability uygulaması).

**Birincil anahtar:** `Code`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Code` | Code | 20 | Kod | 1 |
| `Description` | Text | 100 | Açıklama | 2 |
| `Emission Scope` | Enum |  | Emisyon kapsamı (0 boş, 1 Kapsam 1, 2 Kapsam 2, 3 Kapsam 3, 4 Su/atık, 5 Kapsam dışı) | 3 |
| `CO2` | Boolean |  | Karbondioksit (CO2) izlenir | 4 |
| `CH4` | Boolean |  | Metan (CH4) izlenir | 5 |
| `N2O` | Boolean |  | Azot protoksit (N2O) izlenir | 6 |
| `Calculation Foundation` | Enum |  | Hesaplama dayanağı (0 boş, 1 Yakıt/elektrik, 2 Mesafe, 3 Tesisler, 4 Özel) | 7 |
| `Custom Value` | Text | 100 | Özel değerin adı | 8 |
| `Calculate from General Ledger` | Boolean |  | Muhasebe kayıtlarından hesapla | 9 |
| `G/L Account Filter` | Text | 250 | Ana hesap süzgeci | 10 |
| `Global Dimension 1 Filter` | Text | 250 | 1. genel boyut süzgeci | 11 |
| `Global Dimension 2 Filter` | Text | 250 | 2. genel boyut süzgeci | 12 |
| `Water Intensity` | Boolean |  | Su kullanımı izlenir | 13 |
| `Discharged Into Water` | Boolean |  | Suya deşarj izlenir | 14 |
| `Waste Intensity` | Boolean |  | Atık izlenir | 15 |

## Sustain. Account Subcategory

Hesap alt kategorileri ve emisyon katsayıları

> Tablo numarası 6212. SQL adı: `[ŞİRKET ADI$Sustain_ Account Subcategory$b3780cd9-f8f8-4a83-a4d5-0c2ad87b28af]` (Sustainability uygulaması).

**Birincil anahtar:** `Category Code`, `Code`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Code` | Code | 20 | Kod | 1 |
| `Description` | Text | 100 | Açıklama | 2 |
| `Category Code` | Code | 20 | Kategori kodu | 3 |
| `Emission Factor CO2` | Decimal |  | CO2 emisyon katsayısı | 4 |
| `Emission Factor CH4` | Decimal |  | CH4 emisyon katsayısı | 5 |
| `Emission Factor N2O` | Decimal |  | N2O emisyon katsayısı | 6 |
| `Import Data` | Boolean |  | Katsayıyı dışarıdan al | 7 |
| `Import From` | Text | 250 | Katsayının alınacağı kaynak | 8 |
| `Renewable Energy` | Boolean |  | Yenilenebilir enerji | 9 |
| `Water Intensity Factor` | Decimal |  | Su kullanım katsayısı | 10 |
| `Discharged Into Water Factor` | Decimal |  | Suya deşarj katsayısı | 11 |
| `Waste Intensity Factor` | Decimal |  | Atık katsayısı | 12 |
| `Energy Source Code` | Code | 20 | Enerji kaynağı kodu | 13 |
| `Energy Value Required` | Boolean |  | Enerji değeri zorunlu | 14 |
| `Energy Onsite` | Boolean |  | Enerji yerinde üretiliyor | 15 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `Category Code` | [`Sustain. Account Category`](#sustain-account-category) | Code ile eşleşir |
| `Energy Source Code` | [`Sustainability Energy Source`](#sustainability-energy-source) | No. ile eşleşir |

## Sustainability Account

Sürdürülebilirlik hesap planı

> Tablo numarası 6210. SQL adı: `[ŞİRKET ADI$Sustainability Account$b3780cd9-f8f8-4a83-a4d5-0c2ad87b28af]` (Sustainability uygulaması).

**Birincil anahtar:** `No.`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `No.` | Code | 20 | Numara | 1 |
| `No. 2` | Code | 20 | İkinci numara | 2 |
| `Name` | Text | 100 | Ad | 3 |
| `Name 2` | Text | 100 | Adın devamı | 4 |
| `Search Name` | Code | 100 | Arama adı | 5 |
| `Category` | Code | 20 | Kategori | 6 |
| `Subcategory` | Code | 20 | Alt kategori | 7 |
| `Emission Scope` | Enum |  | Emisyon kapsamı (0 boş, 1 Kapsam 1, 2 Kapsam 2, 3 Kapsam 3, 4 Su/atık, 5 Kapsam dışı); FlowField, SQL'de yok, kaynağı Sustain. Account Category | 8 |
| `Account Type` | Enum |  | Hesap türü (0 Kayıt, 1 Başlık, 2 Toplam, 3 Toplam başı, 4 Toplam sonu) | 9 |
| `Totaling` | Text | 250 | Toplanacak hesap aralığı | 10 |
| `Blocked` | Boolean |  | Bloke | 11 |
| `Direct Posting` | Boolean |  | Doğrudan kayda açık mı | 12 |
| `Indentation` | Integer |  | Girinti düzeyi | 13 |
| `Global Dimension 1 Code` | Code | 20 | 1. genel boyut değeri kodu | 14 |
| `Global Dimension 2 Code` | Code | 20 | 2. genel boyut değeri kodu | 15 |
| `Comment` | Boolean |  | Yorum var mı; FlowField, SQL'de yok, kaynağı Comment Line | 16 |
| `Net Change (CO2)` | Decimal |  | Dönem net değişimi (CO2); FlowField, SQL'de yok, kaynağı Sustainability Ledger Entry | 100 |
| `Balance at Date (CO2)` | Decimal |  | Tarih itibarıyla bakiye (CO2); FlowField, SQL'de yok, kaynağı Sustainability Ledger Entry | 101 |
| `Balance (CO2)` | Decimal |  | Bakiye (CO2); FlowField, SQL'de yok, kaynağı Sustainability Ledger Entry | 102 |
| `Net Change (CH4)` | Decimal |  | Dönem net değişimi (CH4); FlowField, SQL'de yok, kaynağı Sustainability Ledger Entry | 103 |
| `Balance at Date (CH4)` | Decimal |  | Tarih itibarıyla bakiye (CH4); FlowField, SQL'de yok, kaynağı Sustainability Ledger Entry | 104 |
| `Balance (CH4)` | Decimal |  | Bakiye (CH4); FlowField, SQL'de yok, kaynağı Sustainability Ledger Entry | 105 |
| `Net Change (N2O)` | Decimal |  | Dönem net değişimi (N2O); FlowField, SQL'de yok, kaynağı Sustainability Ledger Entry | 106 |
| `Balance at Date (N2O)` | Decimal |  | Tarih itibarıyla bakiye (N2O); FlowField, SQL'de yok, kaynağı Sustainability Ledger Entry | 107 |
| `Balance (N2O)` | Decimal |  | Bakiye (N2O); FlowField, SQL'de yok, kaynağı Sustainability Ledger Entry | 108 |
| `Net Change (Water)` | Decimal |  | Dönem net değişimi (su); FlowField, SQL'de yok, kaynağı Sustainability Ledger Entry | 109 |
| `Balance at Date (Water)` | Decimal |  | Tarih itibarıyla bakiye (su); FlowField, SQL'de yok, kaynağı Sustainability Ledger Entry | 110 |
| `Balance (Water)` | Decimal |  | Bakiye (su); FlowField, SQL'de yok, kaynağı Sustainability Ledger Entry | 111 |
| `Net Change (Disch. Water)` | Decimal |  | Dönem net değişimi (suya deşarj); FlowField, SQL'de yok, kaynağı Sustainability Ledger Entry | 112 |
| `Balance at Date (Disch. Water)` | Decimal |  | Tarih itibarıyla bakiye (suya deşarj); FlowField, SQL'de yok, kaynağı Sustainability Ledger Entry | 113 |
| `Balance (Disch. Water)` | Decimal |  | Bakiye (suya deşarj); FlowField, SQL'de yok, kaynağı Sustainability Ledger Entry | 114 |
| `Net Change (Waste)` | Decimal |  | Dönem net değişimi (atık); FlowField, SQL'de yok, kaynağı Sustainability Ledger Entry | 115 |
| `Balance at Date (Waste)` | Decimal |  | Tarih itibarıyla bakiye (atık); FlowField, SQL'de yok, kaynağı Sustainability Ledger Entry | 116 |
| `Balance (Waste)` | Decimal |  | Bakiye (atık); FlowField, SQL'de yok, kaynağı Sustainability Ledger Entry | 117 |
| `Responsibility Center Filter` | Code | 20 | Sorumluluk merkezi süzgeci; FlowFilter, SQL'de yok | 200 |
| `Date Filter` | Date |  | Tarih süzgeci; FlowFilter, SQL'de yok | 201 |
| `Global Dimension 1 Filter` | Code | 20 | 1. genel boyut süzgeci; FlowFilter, SQL'de yok | 202 |
| `Global Dimension 2 Filter` | Code | 20 | 2. genel boyut süzgeci; FlowFilter, SQL'de yok | 203 |
| `Dimension Set ID Filter` | Integer |  | Boyut kümesi numarası süzgeci; FlowFilter, SQL'de yok | 204 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `Category` | [`Sustain. Account Category`](#sustain-account-category) | Code ile eşleşir |
| `Subcategory` | [`Sustain. Account Subcategory`](#sustain-account-subcategory) | Code ile eşleşir; Category Code = Category |
| `Global Dimension 1 Code` | [`Dimension Value`](01-finans.md#dimension-value) | Code ile eşleşir; Global Dimension No. = 1 |
| `Global Dimension 2 Code` | [`Dimension Value`](01-finans.md#dimension-value) | Code ile eşleşir; Global Dimension No. = 2 |

## Sustainability Carbon Pricing

Ülkelere göre karbon fiyatları

> Tablo numarası 6234. SQL adı: `[ŞİRKET ADI$Sustainability Carbon Pricing$b3780cd9-f8f8-4a83-a4d5-0c2ad87b28af]` (Sustainability uygulaması).

**Birincil anahtar:** `Country/Region of Origin`, `Starting Date`, `Unit of Measure Code`, `Threshold Quantity`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Country/Region of Origin` | Code | 10 | Menşe ülke/bölge | 1 |
| `Starting Date` | Date |  | Başlangıç tarihi | 2 |
| `Ending Date` | Date |  | Bitiş tarihi | 3 |
| `Unit of Measure Code` | Code | 10 | Ölçü birimi kodu | 4 |
| `Rounding Type` | Option |  | Yuvarlama türü (0 En yakın, 1 Yukarı, 2 Aşağı, 3 Yok) | 5 |
| `Carbon Price` | Decimal |  | Karbon fiyatı | 6 |
| `Threshold Quantity` | Decimal |  | Eşik miktarı | 7 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `Country/Region of Origin` | [`Country/Region`](20-genel.md#countryregion) | Code ile eşleşir |
| `Unit of Measure Code` | [`Unit of Measure`](08-stok.md#unit-of-measure) | Code ile eşleşir |

## Sust. Certificate Area

Sürdürülebilirlik sertifikası alanları

> Tablo numarası 6224. SQL adı: `[ŞİRKET ADI$Sust_ Certificate Area$b3780cd9-f8f8-4a83-a4d5-0c2ad87b28af]` (Sustainability uygulaması).

**Birincil anahtar:** `No.`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `No.` | Code | 20 | Numara | 1 |
| `Name` | Text | 100 | Ad | 2 |

## Sust. Certificate Standard

Sürdürülebilirlik sertifikası standartları

> Tablo numarası 6223. SQL adı: `[ŞİRKET ADI$Sust_ Certificate Standard$b3780cd9-f8f8-4a83-a4d5-0c2ad87b28af]` (Sustainability uygulaması).

**Birincil anahtar:** `No.`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `No.` | Code | 20 | Numara | 1 |
| `Name` | Text | 100 | Ad | 2 |

## Sustainability Certificate

Stok ve satıcıların sürdürülebilirlik sertifikaları

> Tablo numarası 6222. SQL adı: `[ŞİRKET ADI$Sustainability Certificate$b3780cd9-f8f8-4a83-a4d5-0c2ad87b28af]` (Sustainability uygulaması).

**Birincil anahtar:** `Type`, `No.`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `No.` | Code | 50 | Numara | 1 |
| `Name` | Text | 100 | Ad | 2 |
| `Type` | Enum |  | Tür (0 Satıcı, 1 Stok) | 3 |
| `Area` | Code | 20 | Sertifika alanı | 4 |
| `Standard` | Code | 20 | Sertifika standardı | 5 |
| `Issuer` | Text | 50 | Veren kuruluş | 6 |
| `Has Value` | Boolean |  | Parasal değeri var | 7 |
| `Value` | Decimal |  | Sertifika değeri | 8 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `Area` | [`Sust. Certificate Area`](#sust-certificate-area) | No. ile eşleşir |
| `Standard` | [`Sust. Certificate Standard`](#sust-certificate-standard) | No. ile eşleşir |

## Product Classification Code

Ürün sınıflama kodları

> Tablo numarası 6320. SQL adı: `[ŞİRKET ADI$Product Classification Code$b3780cd9-f8f8-4a83-a4d5-0c2ad87b28af]` (Sustainability uygulaması).

**Birincil anahtar:** `Code`, `Type`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Code` | Code | 50 | Kod | 1 |
| `Type` | Enum |  | Tür (0 boş, 1 UNSPSC ürün ve hizmet kodu) | 2 |
| `Name` | Text | 250 | Ad | 3 |
| `Description` | Text | 500 | Açıklama | 4 |

## Sust. Item Mat. Comp. Header

Stokun malzeme bileşimi başlıkları

> Tablo numarası 6236. SQL adı: `[ŞİRKET ADI$Sust_ Item Mat_ Comp_ Header$b3780cd9-f8f8-4a83-a4d5-0c2ad87b28af]` (Sustainability uygulaması).

**Birincil anahtar:** `No.`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `No.` | Code | 20 | Numara | 1 |
| `Description` | Text | 100 | Açıklama | 10 |
| `Unit of Measure Code` | Code | 10 | Ölçü birimi kodu | 21 |
| `Creation Date` | Date |  | Oluşturma tarihi | 40 |
| `Last Date Modified` | Date |  | Son değişiklik tarihi | 43 |
| `Status` | Enum |  | Durum (0 Yeni, 1 Onaylandı, 2 Geliştiriliyor, 3 Kapandı) | 45 |
| `No. Series` | Code | 20 | Numara serisi | 51 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `Unit of Measure Code` | [`Unit of Measure`](08-stok.md#unit-of-measure) | Code ile eşleşir |
| `No. Series` | [`No. Series`](20-genel.md#no-series) | Code ile eşleşir |

## Sust. Item Mat. Comp. Line

Malzeme bileşimi satırları ve üretici sorumluluğu ücretleri

> Tablo numarası 6237. SQL adı: `[ŞİRKET ADI$Sust_ Item Mat_ Comp_ Line$b3780cd9-f8f8-4a83-a4d5-0c2ad87b28af]` (Sustainability uygulaması).

**Birincil anahtar:** `Item Material Composition No.`, `Line No.`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Item Material Composition No.` | Code | 20 | Malzeme bileşimi numarası | 1 |
| `Line No.` | Integer |  | Satır numarası | 2 |
| `Material Type No.` | Code | 20 | Malzeme türü numarası | 10 |
| `Description` | Text | 100 | Açıklama | 11 |
| `Weight` | Decimal |  | Ağırlık | 12 |
| `Unit of Measure Code` | Code | 10 | Ölçü birimi kodu | 13 |
| `EPR Fee Rate` | Decimal |  | Genişletilmiş üretici sorumluluğu ücret oranı | 14 |
| `Collection Fee` | Decimal |  | Toplama ücreti | 15 |
| `Sorting Fee` | Decimal |  | Ayrıştırma ücreti | 16 |
| `Admin Fee` | Decimal |  | Yönetim ücreti | 17 |
| `Environ. Fee` | Decimal |  | Çevre ücreti | 18 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `Item Material Composition No.` | [`Sust. Item Mat. Comp. Header`](#sust-item-mat-comp-header) | No. ile eşleşir |
| `Material Type No.` | [`Sustainability EPR Material`](#sustainability-epr-material) | No. ile eşleşir |
| `Unit of Measure Code` | [`Unit of Measure`](08-stok.md#unit-of-measure) | Code ile eşleşir |

## Sustainability EPR Material

Üretici sorumluluğu kapsamındaki malzemeler

> Tablo numarası 6235. SQL adı: `[ŞİRKET ADI$Sustainability EPR Material$b3780cd9-f8f8-4a83-a4d5-0c2ad87b28af]` (Sustainability uygulaması).

**Birincil anahtar:** `No.`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `No.` | Code | 20 | Numara | 1 |
| `Description` | Text | 100 | Açıklama | 2 |
| `Unit of Measure Code` | Code | 10 | Ölçü birimi kodu | 3 |
| `EPR Fee Rate` | Decimal |  | Genişletilmiş üretici sorumluluğu ücret oranı | 4 |
| `Effective Date` | Date |  | Yürürlük tarihi | 5 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `Unit of Measure Code` | [`Unit of Measure`](08-stok.md#unit-of-measure) | Code ile eşleşir |

## Sust. ESG Concept

ESG raporlama kavramları

> Tablo numarası 6257. SQL adı: `[ŞİRKET ADI$Sust_ ESG Concept$b3780cd9-f8f8-4a83-a4d5-0c2ad87b28af]` (Sustainability uygulaması).

**Birincil anahtar:** `No.`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `No.` | Guid |  | Numara | 1 |
| `Description` | Text | 400 | Açıklama | 2 |
| `Coupled to Dataverse` | Boolean |  | Dataverse ile eşlendi; FlowField, SQL'de yok, kaynağı CRM Integration Record | 20 |
| `Concept ID` | Guid |  | Kavram kimliği | 30 |

## Sust. ESG Range Period

ESG raporlama dönemleri

> Tablo numarası 6255. SQL adı: `[ŞİRKET ADI$Sust_ ESG Range Period$b3780cd9-f8f8-4a83-a4d5-0c2ad87b28af]` (Sustainability uygulaması).

**Birincil anahtar:** `No.`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `No.` | Guid |  | Numara | 1 |
| `Description` | Text | 100 | Açıklama | 2 |
| `Period Starting Date` | Date |  | Dönem başlangıcı | 8 |
| `Period Ending Date` | Date |  | Dönem bitişi | 9 |
| `Coupled to Dataverse` | Boolean |  | Dataverse ile eşlendi; FlowField, SQL'de yok, kaynağı CRM Integration Record | 20 |
| `Range Period ID` | Guid |  | Dönem kimliği | 30 |

## Sust. ESG Reporting Line

ESG raporu satır tanımları

> Tablo numarası 6230. SQL adı: `[ŞİRKET ADI$Sust_ ESG Reporting Line$b3780cd9-f8f8-4a83-a4d5-0c2ad87b28af]` (Sustainability uygulaması).

**Birincil anahtar:** `ESG Reporting Template Name`, `ESG Reporting Name`, `Line No.`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `ESG Reporting Template Name` | Code | 10 | ESG rapor şablonu adı | 1 |
| `ESG Reporting Name` | Code | 10 | ESG rapor adı | 2 |
| `Line No.` | Integer |  | Satır numarası | 4 |
| `Grouping` | Text | 100 | Gruplama | 5 |
| `Row No.` | Code | 10 | Satırın raporda görünen numarası | 6 |
| `Description` | Text | 500 | Açıklama | 7 |
| `Reporting Code` | Text | 100 | Raporlama kodu | 8 |
| `Field Type` | Enum |  | Alanın türü (0 Tablo alanı, 1 Formül, 2 Metin, 3 Başlık) | 9 |
| `Table No.` | Integer |  | Tablo numarası | 10 |
| `Field No.` | Integer |  | Alan numarası | 11 |
| `Source` | Text | 250 | Kaynak | 15 |
| `Field Caption` | Text | 250 | Alan adı | 16 |
| `Value Settings` | Enum |  | Değerin toplanma biçimi (0 boş, 1 Toplam, 2 Sayı) | 20 |
| `Account Filter` | Text | 250 | Hesap süzgeci | 21 |
| `Date Filter` | Date |  | Tarih süzgeci; FlowFilter, SQL'de yok | 22 |
| `Reporting Unit` | Code | 20 | Raporlama birimi | 25 |
| `Row Type` | Option |  | Satır türü (0 Net değişim, 1 Tarih itibarıyla bakiye, 2 Yıl başından bugüne, 3 Açılış bakiyesi) | 27 |
| `Row Totaling` | Text | 50 | Satır toplamı | 28 |
| `Calculate With` | Option |  | Hesaplama işareti (0 Aynı işaret, 1 Ters işaret) | 30 |
| `Show` | Boolean |  | Raporda göster | 31 |
| `Show With` | Option |  | Gösterim işareti (0 Aynı işaret, 1 Ters işaret) | 32 |
| `Rounding` | Enum |  | Yuvarlama | 33 |
| `Goal SystemID` | Guid |  | Hedefin SystemId değeri | 35 |
| `Concept Link` | Text | 840 | Kavram bağlantısı | 36 |
| `Concept` | Text | 400 | Kavram | 37 |
| `Coupled to Dataverse` | Boolean |  | Dataverse ile eşlendi; FlowField, SQL'de yok, kaynağı CRM Integration Record | 40 |
| `Derived From SystemId` | Guid |  | Türetildiği kaydın SystemId değeri | 55 |
| `Assessment ID` | Guid |  | Değerlendirme kimliği | 60 |
| `Standard Requirement ID` | Guid |  | Standart gereği kimliği | 61 |
| `Parent Standard Requirement ID` | Guid |  | Üst standart gereği kimliği | 62 |
| `Requirement Concept ID` | Guid |  | Gereklilik kavramı kimliği | 63 |
| `Concept ID` | Guid |  | Kavram kimliği | 64 |
| `Assessment Requirement ID` | Guid |  | Değerlendirme gereği kimliği | 65 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `ESG Reporting Template Name` | [`Sust. ESG Reporting Template`](#sust-esg-reporting-template) | Name ile eşleşir |
| `ESG Reporting Name` | [`Sust. ESG Reporting Name`](#sust-esg-reporting-name) | Name ile eşleşir; ESG Reporting Template Name = ESG Reporting Template Name |
| `Reporting Unit` | [`Sust. ESG Reporting Unit`](#sust-esg-reporting-unit) | Code ile eşleşir |
| `Derived From SystemId` | [`Sust. ESG Reporting Line`](#sust-esg-reporting-line) | SystemId ile eşleşir |

## Sust. ESG Reporting Name

ESG raporları

> Tablo numarası 6229. SQL adı: `[ŞİRKET ADI$Sust_ ESG Reporting Name$b3780cd9-f8f8-4a83-a4d5-0c2ad87b28af]` (Sustainability uygulaması).

**Birincil anahtar:** `ESG Reporting Template Name`, `Name`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `ESG Reporting Template Name` | Code | 10 | ESG rapor şablonu adı | 1 |
| `Name` | Code | 10 | Ad | 2 |
| `Description` | Text | 100 | Açıklama | 4 |
| `Date Filter` | Date |  | Tarih süzgeci; FlowFilter, SQL'de yok | 5 |
| `Standard` | Code | 20 | ESG standardı | 6 |
| `Period Name` | Text | 100 | Dönem adı | 7 |
| `Period Starting Date` | Date |  | Dönem başlangıcı | 8 |
| `Period Ending Date` | Date |  | Dönem bitişi | 9 |
| `Country/Region Code` | Code | 10 | Ülke/bölge kodu | 10 |
| `Posted` | Boolean |  | Kaydedildi | 15 |
| `Coupled to Dataverse` | Boolean |  | Dataverse ile eşlendi; FlowField, SQL'de yok, kaynağı CRM Integration Record | 20 |
| `Standard ID` | Guid |  | Standart kimliği | 30 |
| `Range Period ID` | Guid |  | Dönem kimliği | 31 |
| `Assessment ID` | Guid |  | Değerlendirme kimliği | 32 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `ESG Reporting Template Name` | [`Sust. ESG Reporting Template`](#sust-esg-reporting-template) | Name ile eşleşir |
| `Standard` | [`Sust. ESG Standard`](#sust-esg-standard) | No. ile eşleşir |
| `Country/Region Code` | [`Country/Region`](20-genel.md#countryregion) | Code ile eşleşir |

## Sust. ESG Reporting Template

ESG raporu şablonları

> Tablo numarası 6228. SQL adı: `[ŞİRKET ADI$Sust_ ESG Reporting Template$b3780cd9-f8f8-4a83-a4d5-0c2ad87b28af]` (Sustainability uygulaması).

**Birincil anahtar:** `Name`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Name` | Code | 10 | Ad | 1 |
| `Description` | Text | 80 | Açıklama | 2 |
| `Page ID` | Integer |  | Sayfa numarası | 6 |
| `ESG Reporting Report ID` | Integer |  | ESG raporu numarası | 7 |
| `Page Caption` | Text | 250 | Sayfa adı; FlowField, SQL'de yok, kaynağı AllObjWithCaption | 16 |
| `ESG Reporting Report Caption` | Text | 250 | ESG raporu adı; FlowField, SQL'de yok, kaynağı AllObjWithCaption | 17 |

## Sust. ESG Reporting Unit

ESG raporlama birimleri

> Tablo numarası 6252. SQL adı: `[ŞİRKET ADI$Sust_ ESG Reporting Unit$b3780cd9-f8f8-4a83-a4d5-0c2ad87b28af]` (Sustainability uygulaması).

**Birincil anahtar:** `Code`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Code` | Code | 20 | Kod | 1 |
| `Description` | Text | 100 | Açıklama | 2 |
| `Conversion Factor` | Decimal |  | Çevrim katsayısı | 3 |
| `Base Reporting Unit Code` | Code | 20 | Temel raporlama birimi | 4 |
| `Coupled to Dataverse` | Boolean |  | Dataverse ile eşlendi; FlowField, SQL'de yok, kaynağı CRM Integration Record | 20 |
| `Unit ID` | Guid |  | Birim kimliği | 30 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `Base Reporting Unit Code` | [`Sust. ESG Reporting Unit`](#sust-esg-reporting-unit) | Code ile eşleşir |

## Sust. ESG Requirement Concept

ESG gerekliliği ile kavramın bağı

> Tablo numarası 6258. SQL adı: `[ŞİRKET ADI$Sust_ ESG Requirement Concept$b3780cd9-f8f8-4a83-a4d5-0c2ad87b28af]` (Sustainability uygulaması).

**Birincil anahtar:** `No.`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `No.` | Guid |  | Numara | 1 |
| `Description` | Text | 840 | Açıklama | 2 |
| `Standard Requirement ID` | Guid |  | Standart gereği kimliği | 10 |
| `Concept ID` | Guid |  | Kavram kimliği | 11 |
| `Coupled to Dataverse` | Boolean |  | Dataverse ile eşlendi; FlowField, SQL'de yok, kaynağı CRM Integration Record | 20 |
| `Requirement Concept ID` | Guid |  | Gereklilik kavramı kimliği | 30 |

## Sust. ESG Standard

ESG raporlama standartları

> Tablo numarası 6253. SQL adı: `[ŞİRKET ADI$Sust_ ESG Standard$b3780cd9-f8f8-4a83-a4d5-0c2ad87b28af]` (Sustainability uygulaması).

**Birincil anahtar:** `No.`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `No.` | Code | 20 | Numara | 1 |
| `Description` | Text | 100 | Açıklama | 2 |
| `No. Series` | Code | 20 | Numara serisi | 10 |
| `Coupled to Dataverse` | Boolean |  | Dataverse ile eşlendi; FlowField, SQL'de yok, kaynağı CRM Integration Record | 20 |
| `Standard ID` | Guid |  | Standart kimliği | 30 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `No. Series` | [`No. Series`](20-genel.md#no-series) | Code ile eşleşir |

## Sust. ESG Standard Requirement

ESG standardının gereklilikleri

> Tablo numarası 6256. SQL adı: `[ŞİRKET ADI$Sust_ ESG Standard Requirement$b3780cd9-f8f8-4a83-a4d5-0c2ad87b28af]` (Sustainability uygulaması).

**Birincil anahtar:** `No.`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `No.` | Guid |  | Numara | 1 |
| `Description` | Text | 500 | Açıklama | 2 |
| `Name` | Text | 830 | Ad | 3 |
| `Parent Std. Requirement ID` | Guid |  | Üst standart gereği kimliği | 10 |
| `Coupled to Dataverse` | Boolean |  | Dataverse ile eşlendi; FlowField, SQL'de yok, kaynağı CRM Integration Record | 20 |
| `Standard Requirement ID` | Guid |  | Standart gereği kimliği | 30 |

## Sust. Posted ESG Report Header

Kaydedilmiş ESG raporu başlıkları

> Tablo numarası 6231. SQL adı: `[ŞİRKET ADI$Sust_ Posted ESG Report Header$b3780cd9-f8f8-4a83-a4d5-0c2ad87b28af]` (Sustainability uygulaması).

**Birincil anahtar:** `No.`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `ESG Reporting Template Name` | Code | 10 | ESG rapor şablonu adı | 1 |
| `Name` | Code | 10 | Ad | 2 |
| `No.` | Code | 20 | Numara | 3 |
| `Description` | Text | 100 | Açıklama | 4 |
| `Date Filter` | Date |  | Tarih süzgeci; FlowFilter, SQL'de yok | 5 |
| `Standard` | Code | 20 | ESG standardı | 6 |
| `Period Name` | Text | 100 | Dönem adı | 7 |
| `Period Starting Date` | Date |  | Dönem başlangıcı | 8 |
| `Period Ending Date` | Date |  | Dönem bitişi | 9 |
| `Country/Region Code` | Code | 10 | Ülke/bölge kodu | 10 |
| `Standard ID` | Guid |  | Standart kimliği | 30 |
| `Range Period ID` | Guid |  | Dönem kimliği | 31 |
| `Assessment ID` | Guid |  | Değerlendirme kimliği | 32 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `ESG Reporting Template Name` | [`Sust. ESG Reporting Template`](#sust-esg-reporting-template) | Name ile eşleşir |
| `Standard` | [`Sust. ESG Standard`](#sust-esg-standard) | No. ile eşleşir |
| `Country/Region Code` | [`Country/Region`](20-genel.md#countryregion) | Code ile eşleşir |

## Sust. Posted ESG Report Line

Kaydedilmiş ESG raporu satırları

> Tablo numarası 6232. SQL adı: `[ŞİRKET ADI$Sust_ Posted ESG Report Line$b3780cd9-f8f8-4a83-a4d5-0c2ad87b28af]` (Sustainability uygulaması).

**Birincil anahtar:** `Document No.`, `Line No.`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `ESG Reporting Template Name` | Code | 10 | ESG rapor şablonu adı | 1 |
| `ESG Reporting Name` | Code | 10 | ESG rapor adı | 2 |
| `Document No.` | Code | 20 | Belge numarası | 3 |
| `Line No.` | Integer |  | Satır numarası | 4 |
| `Grouping` | Text | 100 | Gruplama | 5 |
| `Row No.` | Code | 10 | Satırın raporda görünen numarası | 6 |
| `Description` | Text | 500 | Açıklama | 7 |
| `Reporting Code` | Text | 100 | Raporlama kodu | 8 |
| `Field Type` | Enum |  | Alanın türü (0 Tablo alanı, 1 Formül, 2 Metin, 3 Başlık) | 9 |
| `Table No.` | Integer |  | Tablo numarası | 10 |
| `Field No.` | Integer |  | Alan numarası | 11 |
| `Source` | Text | 250 | Kaynak | 15 |
| `Field Caption` | Text | 250 | Alan adı | 16 |
| `Value Settings` | Enum |  | Değerin toplanma biçimi (0 boş, 1 Toplam, 2 Sayı) | 20 |
| `Account Filter` | Text | 250 | Hesap süzgeci | 21 |
| `Date Filter` | Date |  | Tarih süzgeci; FlowFilter, SQL'de yok | 22 |
| `Reporting Unit` | Code | 20 | Raporlama birimi | 25 |
| `Row Type` | Option |  | Satır türü (0 Net değişim, 1 Tarih itibarıyla bakiye, 2 Yıl başından bugüne, 3 Açılış bakiyesi) | 27 |
| `Row Totaling` | Text | 50 | Satır toplamı | 28 |
| `Calculate With` | Option |  | Hesaplama işareti (0 Aynı işaret, 1 Ters işaret) | 30 |
| `Show` | Boolean |  | Raporda göster | 31 |
| `Show With` | Option |  | Gösterim işareti (0 Aynı işaret, 1 Ters işaret) | 32 |
| `Rounding` | Enum |  | Yuvarlama | 33 |
| `Goal SystemID` | Guid |  | Hedefin SystemId değeri | 35 |
| `Concept Link` | Text | 840 | Kavram bağlantısı | 36 |
| `Concept` | Text | 400 | Kavram | 37 |
| `Posted Amount` | Decimal |  | Kaydedilen tutar | 40 |
| `Coupled to Dataverse` | Boolean |  | Dataverse ile eşlendi; FlowField, SQL'de yok, kaynağı CRM Integration Record | 50 |
| `Derived From SystemId` | Guid |  | Türetildiği kaydın SystemId değeri | 55 |
| `Assessment ID` | Guid |  | Değerlendirme kimliği | 60 |
| `Standard Requirement ID` | Guid |  | Standart gereği kimliği | 61 |
| `Parent Standard Requirement ID` | Guid |  | Üst standart gereği kimliği | 62 |
| `Requirement Concept ID` | Guid |  | Gereklilik kavramı kimliği | 63 |
| `Concept ID` | Guid |  | Kavram kimliği | 64 |
| `Assessment Requirement ID` | Guid |  | Değerlendirme gereği kimliği | 65 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `ESG Reporting Template Name` | [`Sust. ESG Reporting Template`](#sust-esg-reporting-template) | Name ile eşleşir |
| `ESG Reporting Name` | [`Sust. ESG Reporting Name`](#sust-esg-reporting-name) | Name ile eşleşir; ESG Reporting Template Name = ESG Reporting Template Name |
| `Reporting Unit` | [`Sust. ESG Reporting Unit`](#sust-esg-reporting-unit) | Code ile eşleşir |
| `Derived From SystemId` | [`Sust. ESG Reporting Line`](#sust-esg-reporting-line) | SystemId ile eşleşir |

## Emission Fee

Emisyon ücretleri ve karbon eşdeğeri katsayıları

> Tablo numarası 6226. SQL adı: `[ŞİRKET ADI$Emission Fee$b3780cd9-f8f8-4a83-a4d5-0c2ad87b28af]` (Sustainability uygulaması).

**Birincil anahtar:** `Emission Type`, `Scope Type`, `Starting Date`, `Ending Date`, `Country/Region Code`, `Responsibility Center`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Emission Type` | Enum |  | Emisyon türü (0 boş, 1 CO2, 2 CH4, 3 N2O) | 1 |
| `Carbon Fee` | Decimal |  | Karbon ücreti | 3 |
| `Carbon Equivalent Factor` | Decimal |  | Karbon eşdeğeri katsayısı | 4 |
| `Starting Date` | Date |  | Başlangıç tarihi | 5 |
| `Ending Date` | Date |  | Bitiş tarihi | 6 |
| `Scope Type` | Enum |  | Kapsam türü (0 boş, 1 Kapsam 1, 2 Kapsam 2, 3 Kapsam 3, 4 Su/atık, 5 Kapsam dışı) | 7 |
| `Responsibility Center` | Code | 10 | Sorumluluk merkezi | 8 |
| `Country/Region Code` | Code | 10 | Ülke/bölge kodu | 35 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `Responsibility Center` | [`Responsibility Center`](08-stok.md#responsibility-center) | Code ile eşleşir |
| `Country/Region Code` | [`Country/Region`](20-genel.md#countryregion) | Code ile eşleşir |

## Sustainability Energy Source

Enerji kaynakları

> Tablo numarası 6233. SQL adı: `[ŞİRKET ADI$Sustainability Energy Source$b3780cd9-f8f8-4a83-a4d5-0c2ad87b28af]` (Sustainability uygulaması).

**Birincil anahtar:** `No.`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `No.` | Code | 20 | Numara | 1 |
| `Description` | Text | 30 | Açıklama | 2 |

## Sust. Excise Jnl. Line

CBAM ve üretici sorumluluğu günlüğü satırları

> Tablo numarası 6240. SQL adı: `[ŞİRKET ADI$Sust_ Excise Jnl_ Line$b3780cd9-f8f8-4a83-a4d5-0c2ad87b28af]` (Sustainability uygulaması).

> Resmî eklentilerin eklediği alanlar listenin sonundadır; yalnızca eklenti kuruluysa bulunur. SQL'de sütun adının sonuna eklenti numarası gelir: Excise Taxes `$a7bd3b4e-5469-4185-88b5-06745dd4c153`.

**Birincil anahtar:** `Journal Template Name`, `Journal Batch Name`, `Line No.`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Journal Template Name` | Code | 10 | Günlük şablonu adı | 1 |
| `Journal Batch Name` | Code | 10 | Günlük grubu adı | 2 |
| `Line No.` | Integer |  | Satır numarası | 3 |
| `Posting Date` | Date |  | Kayıt (muhasebeleştirme) tarihi | 4 |
| `Entry Type` | Enum |  | Hareket türü (0 boş, 1 Alış, 2 Satış) | 5 |
| `Document Type` | Enum |  | Belge türü (0 boş, 1 Fatura, 2 Alacak dekontu, 3 Günlük, 7412 Üretim emri, 7413 Montaj emri) | 6 |
| `Document No.` | Code | 20 | Belge numarası | 7 |
| `Account No.` | Code | 20 | Hesap numarası; kaldırılacak | 8 |
| `Account Name` | Text | 100 | Hesap adı; kaldırılacak | 9 |
| `Account Category` | Code | 20 | Hesap kategorisi; kaldırılacak | 10 |
| `Account Subcategory` | Code | 20 | Sürdürülebilirlik hesabı alt kategorisi; kaldırılacak | 11 |
| `Description` | Text | 100 | Açıklama | 12 |
| `Partner Type` | Enum |  | Taraf türü (0 boş, 1 Satıcı, 2 Müşteri) | 13 |
| `Partner No.` | Code | 20 | Müşteri veya satıcı numarası | 14 |
| `Source of Emission Data` | Enum |  | Emisyon verisinin kaynağı (0 boş, 1 Satıcı, 2 Hesaplama, 3 Diğer) | 17 |
| `Emission Verified` | Boolean |  | Emisyon doğrulandı | 18 |
| `CBAM Compliance` | Boolean |  | Sınırda karbon düzenlemesine (CBAM) uygun | 19 |
| `Source Type` | Enum |  | Kaynak türü (0 boş, 1 Stok, 2 Ana hesap, 3 Kaynak, 4 Ek maliyet, 5 Duran varlık, 6 Sertifika) | 20 |
| `Source No.` | Code | 20 | Kaynak numarası | 21 |
| `Source Description` | Text | 100 | Kaynağın açıklaması | 22 |
| `Source Unit of Measure Code` | Code | 10 | Kaynağın ölçü birimi | 23 |
| `Source Qty.` | Decimal |  | Kaynağın miktarı | 24 |
| `Material Breakdown No.` | Code | 20 | Malzeme dökümü numarası | 25 |
| `Material Breakdown Description` | Text | 100 | Malzeme dökümü açıklaması | 26 |
| `Material Breakdown UOM` | Code | 10 | Malzeme dökümü birimi | 27 |
| `Material Breakdown Weight` | Decimal |  | Malzeme dökümü ağırlığı | 28 |
| `CO2e Emission per Unit` | Decimal |  | Birim başına CO2 eşdeğeri emisyon | 29 |
| `CO2e Unit of Measure` | Code | 10 | CO2 eşdeğeri ölçü birimi | 30 |
| `Total Embedded CO2e Emission` | Decimal |  | Toplam gömülü CO2 eşdeğeri emisyon | 31 |
| `CBAM Certificates Required` | Boolean |  | Gereken CBAM sertifikası | 32 |
| `Emission Cost per Unit` | Decimal |  | Birim başına emisyon maliyeti | 35 |
| `Total Emission Cost` | Decimal |  | Toplam emisyon maliyeti | 36 |
| `Carbon Pricing Paid` | Boolean |  | Ödenmiş karbon bedeli | 40 |
| `Already Paid Emission` | Decimal |  | Bedeli ödenmiş emisyon | 41 |
| `Adjusted CBAM Cost` | Decimal |  | Düzeltilmiş CBAM maliyeti | 42 |
| `Certificate Amount` | Decimal |  | Sertifika tutarı | 43 |
| `Qty. per Unit of Measure` | Decimal |  | Ölçü birimindeki temel miktar | 45 |
| `Country/Region Code` | Code | 10 | Ülke/bölge kodu | 50 |
| `Source Document No.` | Code | 20 | Kaynak belge numarası | 55 |
| `Source Document Line No.` | Integer |  | Kaynak belge satır numarası | 56 |
| `Responsibility Center` | Code | 10 | Sorumluluk merkezi | 60 |
| `Shortcut Dimension 1 Code` | Code | 20 | 1. kısayol boyutu değeri kodu | 70 |
| `Shortcut Dimension 2 Code` | Code | 20 | 2. kısayol boyutu değeri kodu | 71 |
| `Source Code` | Code | 10 | Kaynak kodu | 80 |
| `Reason Code` | Code | 10 | Neden kodu | 90 |
| `Dimension Set ID` | Integer |  | Boyut kümesi numarası | 480 |
| `Item Ledger Entry No.` | Integer |  | Stok hareketi numarası | 500 |
| `Calculated Date` | Date |  | Hesaplama tarihi | 5170 |
| `Calculated By` | Code | 50 | Hesaplayan kullanıcı | 5171 |
| `Excise Tax Type` | Code | 20 | Özel tüketim vergisi türü; Excise Taxes eklentisi | 7412 |
| `Excise Entry Type` | Enum |  | Vergi doğuran stok hareketi türü (0 boş, 1 Alış, 2 Satış, 3 Artı düzeltme, 4 Eksi düzeltme, 5 Çıktı, 6 Montaj çıktısı, 7 Transfer sevkiyatı, 8 Transfer girişi, 9 Sarf); Excise Taxes eklentisi | 7413 |
| `Excise Unit of Measure Code` | Code | 10 | Vergiye esas ölçü birimi; Excise Taxes eklentisi | 7414 |
| `Quantity for Excise Tax` | Decimal |  | Vergiye esas miktar; Excise Taxes eklentisi | 7415 |
| `Excise Duty` | Decimal |  | Birim başına vergi tutarı; Excise Taxes eklentisi | 7416 |
| `Tax Amount` | Decimal |  | Vergi tutarı; Excise Taxes eklentisi | 7417 |
| `Excise Calculation Type` | Enum |  | Hesaplama yöntemi (0 Maktu (birim başına), 1 Nispi, 2 Karma); Excise Taxes eklentisi | 7418 |
| `Excise Duty %` | Decimal |  | Vergi oranı (%); Excise Taxes eklentisi | 7419 |
| `FA Ledger Entry No.` | Integer |  | Duran varlık hareketi numarası; Excise Taxes eklentisi | 7420 |
| `Item Category Code` | Code | 20 | Stok kategorisi kodu; Excise Taxes eklentisi | 7422 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `Journal Template Name` | [`Sust. Excise Journal Template`](#sust-excise-journal-template) | Name ile eşleşir |
| `Journal Batch Name` | [`Sust. Excise Journal Batch`](#sust-excise-journal-batch) | Name ile eşleşir; Journal Template Name = Journal Template Name |
| `Account No.` | [`Sustainability Account`](#sustainability-account) | No. ile eşleşir |
| `Account Category` | [`Sustain. Account Category`](#sustain-account-category) | Code ile eşleşir |
| `Account Subcategory` | [`Sustain. Account Subcategory`](#sustain-account-subcategory) | Code ile eşleşir; Category Code = Account Category |
| `Partner No.` | [`Vendor`](03-satici.md#vendor) | No. ile eşleşir; Partner Type = Vendor iken |
| `Partner No.` | [`Customer`](02-musteri.md#customer) | No. ile eşleşir; Partner Type = Customer iken |
| `Source No.` | [`Item`](08-stok.md#item) | No. ile eşleşir; Source Type = Item iken |
| `Source No.` | [`G/L Account`](01-finans.md#gl-account) | No. ile eşleşir; Source Type = G/L Account iken |
| `Source No.` | [`Fixed Asset`](13-duran-varlik.md#fixed-asset) | No. ile eşleşir; Source Type = Fixed Asset iken |
| `Source No.` | [`Item Charge`](08-stok.md#item-charge) | No. ile eşleşir; Source Type = Charge (Item) iken |
| `Source No.` | [`Resource`](12-proje-kaynak.md#resource) | No. ile eşleşir; Source Type = Resource iken |
| `Source No.` | [`Sustainability Certificate`](#sustainability-certificate) | No. ile eşleşir; Source Type = Certificate iken |
| `Source Unit of Measure Code` | [`Unit of Measure`](08-stok.md#unit-of-measure) | Code ile eşleşir |
| `Material Breakdown No.` | [`Sust. Item Mat. Comp. Header`](#sust-item-mat-comp-header) | No. ile eşleşir |
| `Material Breakdown UOM` | [`Unit of Measure`](08-stok.md#unit-of-measure) | Code ile eşleşir |
| `CO2e Unit of Measure` | [`Unit of Measure`](08-stok.md#unit-of-measure) | Code ile eşleşir |
| `Country/Region Code` | [`Country/Region`](20-genel.md#countryregion) | Code ile eşleşir |
| `Responsibility Center` | [`Responsibility Center`](08-stok.md#responsibility-center) | Code ile eşleşir |
| `Shortcut Dimension 1 Code` | [`Dimension Value`](01-finans.md#dimension-value) | Code ile eşleşir; Global Dimension No. = 1 |
| `Shortcut Dimension 2 Code` | [`Dimension Value`](01-finans.md#dimension-value) | Code ile eşleşir; Global Dimension No. = 2 |
| `Source Code` | [`Source Code`](20-genel.md#source-code) | Code ile eşleşir |
| `Reason Code` | [`Reason Code`](20-genel.md#reason-code) | Code ile eşleşir |
| `Dimension Set ID` | [`Dimension Set Entry`](01-finans.md#dimension-set-entry) | Dimension Set ID ile eşleşir |
| `Item Ledger Entry No.` | [`Item Ledger Entry`](08-stok.md#item-ledger-entry) | Entry No. ile eşleşir |
| `Calculated By` | [`User`](30-platform.md#user) | User Name ile eşleşir |
| `Excise Tax Type` | [`Excise Tax Type`](29-diger-eklentiler.md#excise-tax-type) | Code ile eşleşir |
| `Excise Unit of Measure Code` | [`Unit of Measure`](08-stok.md#unit-of-measure) | Code ile eşleşir |
| `FA Ledger Entry No.` | [`FA Ledger Entry`](13-duran-varlik.md#fa-ledger-entry) | Entry No. ile eşleşir |
| `Item Category Code` | [`Item Category`](08-stok.md#item-category) | Code ile eşleşir |

## Sust. Excise Journal Batch

CBAM ve üretici sorumluluğu günlüğü grupları

> Tablo numarası 6239. SQL adı: `[ŞİRKET ADI$Sust_ Excise Journal Batch$b3780cd9-f8f8-4a83-a4d5-0c2ad87b28af]` (Sustainability uygulaması).

> Resmî eklentilerin eklediği alanlar listenin sonundadır; yalnızca eklenti kuruluysa bulunur. SQL'de sütun adının sonuna eklenti numarası gelir: Excise Taxes `$a7bd3b4e-5469-4185-88b5-06745dd4c153`.

**Birincil anahtar:** `Journal Template Name`, `Name`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Journal Template Name` | Code | 10 | Günlük şablonu adı | 1 |
| `Name` | Code | 10 | Ad | 2 |
| `Description` | Text | 100 | Açıklama | 3 |
| `No Series` | Code | 20 | Numara serisi | 4 |
| `Type` | Enum |  | Tür (0 CBAM (sınırda karbon), 1 EPR (üretici sorumluluğu), 2 Özel tüketim vergisi) | 5 |
| `Source Code` | Code | 10 | Kaynak kodu | 6 |
| `Reason Code` | Code | 10 | Neden kodu | 7 |
| `No. of Lines` | Integer |  | Satır sayısı; FlowField, SQL'de yok, kaynağı Sust. Excise Jnl. Line | 40 |
| `Excise Tax Type Filter` | Code | 20 | Özel tüketim vergisi türü süzgeci; Excise Taxes eklentisi | 7412 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `Journal Template Name` | [`Sust. Excise Journal Template`](#sust-excise-journal-template) | Name ile eşleşir |
| `No Series` | [`No. Series`](20-genel.md#no-series) | Code ile eşleşir |
| `Source Code` | [`Source Code`](20-genel.md#source-code) | Code ile eşleşir |
| `Reason Code` | [`Reason Code`](20-genel.md#reason-code) | Code ile eşleşir |
| `Excise Tax Type Filter` | [`Excise Tax Type`](29-diger-eklentiler.md#excise-tax-type) | Code ile eşleşir |

## Sust. Excise Journal Template

CBAM ve üretici sorumluluğu günlüğü şablonları

> Tablo numarası 6238. SQL adı: `[ŞİRKET ADI$Sust_ Excise Journal Template$b3780cd9-f8f8-4a83-a4d5-0c2ad87b28af]` (Sustainability uygulaması).

**Birincil anahtar:** `Name`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Name` | Code | 10 | Ad | 1 |
| `Description` | Text | 80 | Açıklama | 2 |

## Sust. Excise Taxes Trans. Log

CBAM ve üretici sorumluluğu işlem günlüğü

> Tablo numarası 6241. SQL adı: `[ŞİRKET ADI$Sust_ Excise Taxes Trans_ Log$b3780cd9-f8f8-4a83-a4d5-0c2ad87b28af]` (Sustainability uygulaması).

> Resmî eklentilerin eklediği alanlar listenin sonundadır; yalnızca eklenti kuruluysa bulunur. SQL'de sütun adının sonuna eklenti numarası gelir: Excise Taxes `$a7bd3b4e-5469-4185-88b5-06745dd4c153`.

**Birincil anahtar:** `Entry No.`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Entry No.` | Integer |  | Kayıt numarası | 1 |
| `Journal Template Name` | Code | 10 | Günlük şablonu adı | 2 |
| `Journal Batch Name` | Code | 10 | Günlük grubu adı | 3 |
| `Log Type` | Enum |  | Günlük kaydı türü (0 CBAM (sınırda karbon), 1 EPR (üretici sorumluluğu), 2 Özel tüketim vergisi) | 5 |
| `Entry Type` | Enum |  | Hareket türü (0 boş, 1 Alış, 2 Satış) | 10 |
| `Posting Date` | Date |  | Kayıt (muhasebeleştirme) tarihi | 11 |
| `Document Type` | Enum |  | Belge türü (0 boş, 1 Fatura, 2 Alacak dekontu, 3 Günlük, 7412 Üretim emri, 7413 Montaj emri) | 12 |
| `Document No.` | Code | 20 | Belge numarası | 15 |
| `Account No.` | Code | 20 | Hesap numarası; kaldırılacak | 16 |
| `Account Name` | Text | 100 | Hesap adı; kaldırılacak | 17 |
| `Account Category` | Code | 20 | Hesap kategorisi; kaldırılacak | 18 |
| `Account Subcategory` | Code | 20 | Sürdürülebilirlik hesabı alt kategorisi; kaldırılacak | 19 |
| `Description` | Text | 100 | Açıklama | 20 |
| `Partner Type` | Enum |  | Taraf türü (0 boş, 1 Satıcı, 2 Müşteri) | 21 |
| `Partner No.` | Code | 20 | Müşteri veya satıcı numarası | 22 |
| `Source Type` | Enum |  | Kaynak türü (0 boş, 1 Stok, 2 Ana hesap, 3 Kaynak, 4 Ek maliyet, 5 Duran varlık, 6 Sertifika) | 25 |
| `Source No.` | Code | 20 | Kaynak numarası | 26 |
| `Source Description` | Text | 100 | Kaynağın açıklaması | 27 |
| `Source Unit of Measure Code` | Code | 10 | Kaynağın ölçü birimi | 28 |
| `Source Qty.` | Decimal |  | Kaynağın miktarı | 29 |
| `Material Breakdown No.` | Code | 20 | Malzeme dökümü numarası | 40 |
| `Material Breakdown Description` | Text | 100 | Malzeme dökümü açıklaması | 41 |
| `Material Breakdown Weight` | Decimal |  | Malzeme dökümü ağırlığı | 42 |
| `Material Breakdown UOM` | Code | 10 | Malzeme dökümü birimi | 43 |
| `Total Embedded CO2e Emission` | Decimal |  | Toplam gömülü CO2 eşdeğeri emisyon | 50 |
| `CO2e Unit of Measure` | Code | 10 | CO2 eşdeğeri ölçü birimi | 51 |
| `CBAM Certificates Required` | Boolean |  | Gereken CBAM sertifikası | 60 |
| `Total Emission Cost` | Decimal |  | Toplam emisyon maliyeti | 61 |
| `Carbon Pricing Paid` | Boolean |  | Ödenmiş karbon bedeli | 65 |
| `Already Paid Emission` | Decimal |  | Bedeli ödenmiş emisyon | 70 |
| `Adjusted CBAM Cost` | Decimal |  | Düzeltilmiş CBAM maliyeti | 80 |
| `Certificate Amount` | Decimal |  | Sertifika tutarı | 90 |
| `Qty. per Unit of Measure` | Decimal |  | Ölçü birimindeki temel miktar | 100 |
| `Country/Region Code` | Code | 10 | Ülke/bölge kodu | 110 |
| `Source Document No.` | Code | 20 | Kaynak belge numarası | 120 |
| `Source Document Line No.` | Integer |  | Kaynak belge satır numarası | 121 |
| `Responsibility Center` | Code | 10 | Sorumluluk merkezi | 130 |
| `Global Dimension 1 Code` | Code | 20 | 1. genel boyut değeri kodu | 140 |
| `Global Dimension 2 Code` | Code | 20 | 2. genel boyut değeri kodu | 150 |
| `Source Code` | Code | 10 | Kaynak kodu | 200 |
| `Reason Code` | Code | 10 | Neden kodu | 201 |
| `Dimension Set ID` | Integer |  | Boyut kümesi numarası | 480 |
| `Item Ledger Entry No.` | Integer |  | Stok hareketi numarası | 500 |
| `Shortcut Dimension 3 Code` | Code | 20 | 3. kısayol boyutu değeri kodu; FlowField, SQL'de yok, kaynağı Dimension Set Entry | 5156 |
| `Shortcut Dimension 4 Code` | Code | 20 | 4. kısayol boyutu değeri kodu; FlowField, SQL'de yok, kaynağı Dimension Set Entry | 5157 |
| `Shortcut Dimension 5 Code` | Code | 20 | 5. kısayol boyutu değeri kodu; FlowField, SQL'de yok, kaynağı Dimension Set Entry | 5158 |
| `Shortcut Dimension 6 Code` | Code | 20 | 6. kısayol boyutu değeri kodu; FlowField, SQL'de yok, kaynağı Dimension Set Entry | 5159 |
| `Shortcut Dimension 7 Code` | Code | 20 | 7. kısayol boyutu değeri kodu; FlowField, SQL'de yok, kaynağı Dimension Set Entry | 5160 |
| `Shortcut Dimension 8 Code` | Code | 20 | 8. kısayol boyutu değeri kodu; FlowField, SQL'de yok, kaynağı Dimension Set Entry | 5161 |
| `Calculated Date` | Date |  | Hesaplama tarihi | 5170 |
| `Calculated By` | Code | 50 | Hesaplayan kullanıcı | 5171 |
| `Excise Tax Type` | Code | 20 | Özel tüketim vergisi türü; Excise Taxes eklentisi | 7412 |
| `Excise Entry Type` | Enum |  | Vergi doğuran stok hareketi türü (0 boş, 1 Alış, 2 Satış, 3 Artı düzeltme, 4 Eksi düzeltme, 5 Çıktı, 6 Montaj çıktısı, 7 Transfer sevkiyatı, 8 Transfer girişi, 9 Sarf); Excise Taxes eklentisi | 7413 |
| `Excise Unit of Measure Code` | Code | 10 | Vergiye esas ölçü birimi; Excise Taxes eklentisi | 7414 |
| `Quantity for Excise Tax` | Decimal |  | Vergiye esas miktar; Excise Taxes eklentisi | 7415 |
| `Excise Duty` | Decimal |  | Birim başına vergi tutarı; Excise Taxes eklentisi | 7416 |
| `Tax Amount` | Decimal |  | Vergi tutarı; Excise Taxes eklentisi | 7417 |
| `Excise Calculation Type` | Enum |  | Hesaplama yöntemi (0 Maktu (birim başına), 1 Nispi, 2 Karma); Excise Taxes eklentisi | 7418 |
| `Excise Duty %` | Decimal |  | Vergi oranı (%); Excise Taxes eklentisi | 7419 |
| `FA Ledger Entry No.` | Integer |  | Duran varlık hareketi numarası; Excise Taxes eklentisi | 7420 |
| `Item Category Code` | Code | 20 | Stok kategorisi kodu; Excise Taxes eklentisi | 7422 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `Journal Template Name` | [`Sust. Excise Journal Template`](#sust-excise-journal-template) | Name ile eşleşir |
| `Journal Batch Name` | [`Sust. Excise Journal Batch`](#sust-excise-journal-batch) | Name ile eşleşir; Journal Template Name = Journal Template Name |
| `Account No.` | [`Sustainability Account`](#sustainability-account) | No. ile eşleşir |
| `Account Category` | [`Sustain. Account Category`](#sustain-account-category) | Code ile eşleşir |
| `Account Subcategory` | [`Sustain. Account Subcategory`](#sustain-account-subcategory) | Code ile eşleşir; Category Code = Account Category |
| `Partner No.` | [`Vendor`](03-satici.md#vendor) | No. ile eşleşir; Partner Type = Vendor iken |
| `Partner No.` | [`Customer`](02-musteri.md#customer) | No. ile eşleşir; Partner Type = Customer iken |
| `Source No.` | [`Item`](08-stok.md#item) | No. ile eşleşir; Source Type = Item iken |
| `Source No.` | [`G/L Account`](01-finans.md#gl-account) | No. ile eşleşir; Source Type = G/L Account iken |
| `Source No.` | [`Fixed Asset`](13-duran-varlik.md#fixed-asset) | No. ile eşleşir; Source Type = Fixed Asset iken |
| `Source No.` | [`Item Charge`](08-stok.md#item-charge) | No. ile eşleşir; Source Type = Charge (Item) iken |
| `Source No.` | [`Resource`](12-proje-kaynak.md#resource) | No. ile eşleşir; Source Type = Resource iken |
| `Source No.` | [`Sustainability Certificate`](#sustainability-certificate) | anahtarla eşleşir; Source Type = Certificate iken |
| `Source Unit of Measure Code` | [`Unit of Measure`](08-stok.md#unit-of-measure) | Code ile eşleşir |
| `Material Breakdown UOM` | [`Unit of Measure`](08-stok.md#unit-of-measure) | Code ile eşleşir |
| `CO2e Unit of Measure` | [`Unit of Measure`](08-stok.md#unit-of-measure) | Code ile eşleşir |
| `Country/Region Code` | [`Country/Region`](20-genel.md#countryregion) | Code ile eşleşir |
| `Responsibility Center` | [`Responsibility Center`](08-stok.md#responsibility-center) | Code ile eşleşir |
| `Global Dimension 1 Code` | [`Dimension Value`](01-finans.md#dimension-value) | Code ile eşleşir; Global Dimension No. = 1 |
| `Global Dimension 2 Code` | [`Dimension Value`](01-finans.md#dimension-value) | Code ile eşleşir; Global Dimension No. = 2 |
| `Source Code` | [`Source Code`](20-genel.md#source-code) | Code ile eşleşir |
| `Reason Code` | [`Reason Code`](20-genel.md#reason-code) | Code ile eşleşir |
| `Dimension Set ID` | [`Dimension Set Entry`](01-finans.md#dimension-set-entry) | Dimension Set ID ile eşleşir |
| `Item Ledger Entry No.` | [`Item Ledger Entry`](08-stok.md#item-ledger-entry) | Entry No. ile eşleşir |
| `Calculated By` | [`User`](30-platform.md#user) | User Name ile eşleşir |
| `Excise Tax Type` | [`Excise Tax Type`](29-diger-eklentiler.md#excise-tax-type) | Code ile eşleşir |
| `Excise Unit of Measure Code` | [`Unit of Measure`](08-stok.md#unit-of-measure) | Code ile eşleşir |
| `FA Ledger Entry No.` | [`FA Ledger Entry`](13-duran-varlik.md#fa-ledger-entry) | Entry No. ile eşleşir |
| `Item Category Code` | [`Item Category`](08-stok.md#item-category) | Code ile eşleşir |

## Sust. Jnl. Line G/L Entry

Emisyon hesabına katılan muhasebe kayıtları

> Tablo numarası 6260. SQL adı: `[ŞİRKET ADI$Sust_ Jnl_ Line G_L Entry$b3780cd9-f8f8-4a83-a4d5-0c2ad87b28af]` (Sustainability uygulaması).

**Birincil anahtar:** `Journal Template Name`, `Journal Batch Name`, `Line No.`, `G/L Entry No.`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Journal Template Name` | Code | 10 | Günlük şablonu adı | 1 |
| `Journal Batch Name` | Code | 10 | Günlük grubu adı | 2 |
| `Line No.` | Integer |  | Satır numarası | 3 |
| `G/L Entry No.` | Integer |  | Muhasebe kaydı numarası | 4 |
| `Account Category` | Code | 20 | Hesap kategorisi | 5 |
| `Posting Date` | Date |  | Kayıt (muhasebeleştirme) tarihi | 6 |
| `Collected Amount` | Decimal |  | Alınan tutar | 7 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `Journal Template Name` | [`Sustainability Jnl. Template`](#sustainability-jnl-template) | Name ile eşleşir |
| `Journal Batch Name` | [`Sustainability Jnl. Batch`](#sustainability-jnl-batch) | Name ile eşleşir; Journal Template Name = Journal Template Name |
| `G/L Entry No.` | [`G/L Entry`](01-finans.md#gl-entry) | Entry No. ile eşleşir |
| `Account Category` | [`Sustain. Account Category`](#sustain-account-category) | Code ile eşleşir |

## Sustainability Jnl. Batch

Sürdürülebilirlik günlüğü grupları

> Tablo numarası 6213. SQL adı: `[ŞİRKET ADI$Sustainability Jnl_ Batch$b3780cd9-f8f8-4a83-a4d5-0c2ad87b28af]` (Sustainability uygulaması).

**Birincil anahtar:** `Journal Template Name`, `Name`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Journal Template Name` | Code | 10 | Günlük şablonu adı | 1 |
| `Name` | Code | 10 | Ad | 2 |
| `Description` | Text | 100 | Açıklama | 3 |
| `No Series` | Code | 20 | Numara serisi | 4 |
| `Emission Scope` | Enum |  | Emisyon kapsamı (0 boş, 1 Kapsam 1, 2 Kapsam 2, 3 Kapsam 3, 4 Su/atık, 5 Kapsam dışı) | 5 |
| `Source Code` | Code | 10 | Kaynak kodu | 6 |
| `Reason Code` | Code | 10 | Neden kodu | 7 |
| `Recurring` | Boolean |  | Yinelenen; FlowField, SQL'de yok, kaynağı Sustainability Jnl. Template | 22 |
| `No. of Lines` | Integer |  | Satır sayısı; FlowField, SQL'de yok, kaynağı Sustainability Jnl. Line | 40 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `Journal Template Name` | [`Sustainability Jnl. Template`](#sustainability-jnl-template) | Name ile eşleşir |
| `No Series` | [`No. Series`](20-genel.md#no-series) | Code ile eşleşir |
| `Source Code` | [`Source Code`](20-genel.md#source-code) | Code ile eşleşir |
| `Reason Code` | [`Reason Code`](20-genel.md#reason-code) | Code ile eşleşir |

## Sustainability Jnl. Line

Kaydedilmemiş sürdürülebilirlik günlüğü satırları

> Tablo numarası 6214. SQL adı: `[ŞİRKET ADI$Sustainability Jnl_ Line$b3780cd9-f8f8-4a83-a4d5-0c2ad87b28af]` (Sustainability uygulaması).

**Birincil anahtar:** `Journal Template Name`, `Journal Batch Name`, `Line No.`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Journal Template Name` | Code | 10 | Günlük şablonu adı | 1 |
| `Journal Batch Name` | Code | 10 | Günlük grubu adı | 2 |
| `Line No.` | Integer |  | Satır numarası | 3 |
| `Posting Date` | Date |  | Kayıt (muhasebeleştirme) tarihi | 4 |
| `Document No.` | Code | 20 | Belge numarası | 5 |
| `Document Type` | Enum |  | Belge türü (0 boş, 1 Fatura, 2 Alacak dekontu, 3 Karbon kredisi) | 6 |
| `Account No.` | Code | 20 | Hesap numarası | 7 |
| `Account Name` | Text | 100 | Hesap adı | 8 |
| `Account Category` | Code | 20 | Hesap kategorisi | 9 |
| `Account Subcategory` | Code | 20 | Sürdürülebilirlik hesabı alt kategorisi | 10 |
| `Description` | Text | 100 | Açıklama | 11 |
| `Manual Input` | Boolean |  | Elle giriş | 12 |
| `Unit of Measure` | Code | 10 | Ölçü birimi | 13 |
| `Fuel/Electricity` | Decimal |  | Yakıt/elektrik miktarı | 14 |
| `Distance` | Decimal |  | Uzaklık | 15 |
| `Custom Amount` | Decimal |  | Özel miktar | 16 |
| `Installation Multiplier` | Decimal |  | Kurulum çarpanı | 17 |
| `Time Factor` | Decimal |  | Süre katsayısı | 18 |
| `Emission CO2` | Decimal |  | CO2 emisyonu | 19 |
| `Emission CH4` | Decimal |  | CH4 emisyonu | 20 |
| `Emission N2O` | Decimal |  | N2O emisyonu | 21 |
| `Country/Region Code` | Code | 10 | Ülke/bölge kodu | 22 |
| `Responsibility Center` | Code | 10 | Sorumluluk merkezi | 23 |
| `Recurring Method` | Enum |  | Yineleme yöntemi (0 boş, 1 Sabit, 2 Değişken) | 24 |
| `Recurring Frequency` | DateFormula |  | Yineleme sıklığı | 25 |
| `Expiration Date` | Date |  | Bitiş veya son kullanma tarihi | 26 |
| `Water Intensity` | Decimal |  | Su miktarı | 34 |
| `Discharged Into Water` | Decimal |  | Suya deşarj miktarı | 35 |
| `Waste Intensity` | Decimal |  | Atık miktarı | 36 |
| `Water/Waste Intensity Type` | Enum |  | Su/atık türü (0 boş, 1 Çekilen, 2 Deşarj edilen, 3 Tüketilen, 4 Geri dönüştürülen, 5 Oluşan, 6 Bertaraf edilen, 7 Geri kazanılan) | 37 |
| `Water Type` | Enum |  | Su türü (0 boş, 1 Yüzey suyu, 2 Deniz suyu, 3 Yer altı suyu, 4 Başkasından alınan su, 5 Üretilen su) | 38 |
| `Dimension Set ID` | Integer |  | Boyut kümesi numarası | 480 |
| `Shortcut Dimension 1 Code` | Code | 20 | 1. kısayol boyutu değeri kodu | 28 |
| `Shortcut Dimension 2 Code` | Code | 20 | 2. kısayol boyutu değeri kodu | 29 |
| `Source Code` | Code | 10 | Kaynak kodu | 30 |
| `Reason Code` | Code | 10 | Neden kodu | 31 |
| `CO2e Emission` | Decimal |  | CO2 eşdeğeri emisyon | 32 |
| `Energy Source Code` | Code | 20 | Enerji kaynağı kodu | 40 |
| `Energy Consumption` | Decimal |  | Enerji tüketimi | 42 |
| `Collected from G/L Entries` | Boolean |  | Muhasebe kayıtlarından toplanan tutar | 43 |
| `Collect From Date` | Date |  | Toplanacak kayıtların ilk tarihi | 44 |
| `Collect To Date` | Date |  | Toplanacak kayıtların son tarihi | 45 |
| `Renewable Energy` | Boolean |  | Yenilenebilir enerji | 5154 |
| `Correction` | Boolean |  | Düzeltme kaydı (borç/alacak eksi tutarla) | 5817 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `Journal Template Name` | [`Sustainability Jnl. Template`](#sustainability-jnl-template) | Name ile eşleşir |
| `Journal Batch Name` | [`Sustainability Jnl. Batch`](#sustainability-jnl-batch) | Name ile eşleşir; Journal Template Name = Journal Template Name |
| `Account No.` | [`Sustainability Account`](#sustainability-account) | No. ile eşleşir |
| `Account Category` | [`Sustain. Account Category`](#sustain-account-category) | Code ile eşleşir |
| `Account Subcategory` | [`Sustain. Account Subcategory`](#sustain-account-subcategory) | Code ile eşleşir; Category Code = Account Category |
| `Unit of Measure` | [`Unit of Measure`](08-stok.md#unit-of-measure) | Code ile eşleşir |
| `Country/Region Code` | [`Country/Region`](20-genel.md#countryregion) | Code ile eşleşir |
| `Responsibility Center` | [`Responsibility Center`](08-stok.md#responsibility-center) | Code ile eşleşir |
| `Dimension Set ID` | [`Dimension Set Entry`](01-finans.md#dimension-set-entry) | Dimension Set ID ile eşleşir |
| `Shortcut Dimension 1 Code` | [`Dimension Value`](01-finans.md#dimension-value) | Code ile eşleşir; Global Dimension No. = 1 |
| `Shortcut Dimension 2 Code` | [`Dimension Value`](01-finans.md#dimension-value) | Code ile eşleşir; Global Dimension No. = 2 |
| `Source Code` | [`Source Code`](20-genel.md#source-code) | Code ile eşleşir |
| `Reason Code` | [`Reason Code`](20-genel.md#reason-code) | Code ile eşleşir |
| `Energy Source Code` | [`Sustainability Energy Source`](#sustainability-energy-source) | No. ile eşleşir |

## Sustainability Jnl. Template

Sürdürülebilirlik günlüğü şablonları

> Tablo numarası 6215. SQL adı: `[ŞİRKET ADI$Sustainability Jnl_ Template$b3780cd9-f8f8-4a83-a4d5-0c2ad87b28af]` (Sustainability uygulaması).

**Birincil anahtar:** `Name`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Name` | Code | 10 | Ad | 1 |
| `Description` | Text | 80 | Açıklama | 2 |
| `Recurring` | Boolean |  | Yinelenen | 3 |

## Sust. G/L - Sust. Ledger Rel.

Muhasebe kaydı ile sürdürülebilirlik hareketinin bağı

> Tablo numarası 6261. SQL adı: `[ŞİRKET ADI$Sust_ G_L - Sust_ Ledger Rel_$b3780cd9-f8f8-4a83-a4d5-0c2ad87b28af]` (Sustainability uygulaması).

**Birincil anahtar:** `G/L Entry No.`, `Sust. Ledger Entry No.`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `G/L Entry No.` | Integer |  | Muhasebe kaydı numarası | 1 |
| `Sust. Ledger Entry No.` | Integer |  | Sürdürülebilirlik hareketi numarası | 2 |
| `Account Category` | Code | 20 | Hesap kategorisi | 3 |
| `Posting Date` | Date |  | Kayıt (muhasebeleştirme) tarihi | 4 |
| `Collected Amount` | Decimal |  | Alınan tutar | 5 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `G/L Entry No.` | [`G/L Entry`](01-finans.md#gl-entry) | Entry No. ile eşleşir |
| `Sust. Ledger Entry No.` | [`Sustainability Ledger Entry`](#sustainability-ledger-entry) | Entry No. ile eşleşir |
| `Account Category` | [`Sustain. Account Category`](#sustain-account-category) | Code ile eşleşir |

## Sustainability Ledger Entry

Sürdürülebilirlik hareketleri (emisyon, su, atık)

> Tablo numarası 6216. SQL adı: `[ŞİRKET ADI$Sustainability Ledger Entry$b3780cd9-f8f8-4a83-a4d5-0c2ad87b28af]` (Sustainability uygulaması).

**Birincil anahtar:** `Entry No.`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Journal Template Name` | Code | 10 | Günlük şablonu adı | 1 |
| `Journal Batch Name` | Code | 10 | Günlük grubu adı | 2 |
| `Line No.` | Integer |  | Satır numarası | 3 |
| `Posting Date` | Date |  | Kayıt (muhasebeleştirme) tarihi | 4 |
| `Document No.` | Code | 20 | Belge numarası | 5 |
| `Document Type` | Enum |  | Belge türü (0 boş, 1 Fatura, 2 Alacak dekontu, 3 Karbon kredisi) | 6 |
| `Account No.` | Code | 20 | Hesap numarası | 7 |
| `Account Name` | Text | 100 | Hesap adı | 8 |
| `Account Category` | Code | 20 | Hesap kategorisi | 9 |
| `Account Subcategory` | Code | 20 | Sürdürülebilirlik hesabı alt kategorisi | 10 |
| `Description` | Text | 100 | Açıklama | 11 |
| `Manual Input` | Boolean |  | Elle giriş | 12 |
| `Unit of Measure` | Code | 10 | Ölçü birimi | 13 |
| `Fuel/Electricity` | Decimal |  | Yakıt/elektrik miktarı | 14 |
| `Distance` | Decimal |  | Uzaklık | 15 |
| `Custom Amount` | Decimal |  | Özel miktar | 16 |
| `Installation Multiplier` | Decimal |  | Kurulum çarpanı | 17 |
| `Time Factor` | Decimal |  | Süre katsayısı | 18 |
| `Emission CO2` | Decimal |  | CO2 emisyonu | 19 |
| `Emission CH4` | Decimal |  | CH4 emisyonu | 20 |
| `Emission N2O` | Decimal |  | N2O emisyonu | 21 |
| `Country/Region Code` | Code | 10 | Ülke/bölge kodu | 22 |
| `Responsibility Center` | Code | 10 | Sorumluluk merkezi | 23 |
| `Recurring Method` | Enum |  | Yineleme yöntemi (0 boş, 1 Sabit, 2 Değişken) | 24 |
| `Recurring Frequency` | DateFormula |  | Yineleme sıklığı | 25 |
| `Expiration Date` | Date |  | Bitiş veya son kullanma tarihi | 26 |
| `Dimension Set ID` | Integer |  | Boyut kümesi numarası | 480 |
| `Global Dimension 1 Code` | Code | 20 | 1. genel boyut değeri kodu | 28 |
| `Global Dimension 2 Code` | Code | 20 | 2. genel boyut değeri kodu | 29 |
| `Source Code` | Code | 10 | Kaynak kodu | 30 |
| `Reason Code` | Code | 10 | Neden kodu | 31 |
| `CO2e Emission` | Decimal |  | CO2 eşdeğeri emisyon | 32 |
| `Carbon Fee` | Decimal |  | Karbon ücreti | 33 |
| `Water Intensity` | Decimal |  | Su miktarı | 34 |
| `Discharged Into Water` | Decimal |  | Suya deşarj miktarı | 35 |
| `Waste Intensity` | Decimal |  | Atık miktarı | 36 |
| `Water/Waste Intensity Type` | Enum |  | Su/atık türü (0 boş, 1 Çekilen, 2 Deşarj edilen, 3 Tüketilen, 4 Geri dönüştürülen, 5 Oluşan, 6 Bertaraf edilen, 7 Geri kazanılan) | 37 |
| `Water Type` | Enum |  | Su türü (0 boş, 1 Yüzey suyu, 2 Deniz suyu, 3 Yer altı suyu, 4 Başkasından alınan su, 5 Üretilen su) | 38 |
| `Energy Source Code` | Code | 20 | Enerji kaynağı kodu | 40 |
| `Energy Consumption` | Decimal |  | Enerji tüketimi | 42 |
| `Collected from G/L Entries` | Boolean |  | Muhasebe kayıtlarından toplanan tutar | 43 |
| `Collect From Date` | Date |  | Toplanacak kayıtların ilk tarihi | 44 |
| `Collect To Date` | Date |  | Toplanacak kayıtların son tarihi | 45 |
| `Emission Scope` | Enum |  | Emisyon kapsamı (0 boş, 1 Kapsam 1, 2 Kapsam 2, 3 Kapsam 3, 4 Su/atık, 5 Kapsam dışı) | 5146 |
| `CO2` | Boolean |  | Karbondioksit (CO2) izlenir | 5147 |
| `CH4` | Boolean |  | Metan (CH4) izlenir | 5148 |
| `N2O` | Boolean |  | Azot protoksit (N2O) izlenir | 5149 |
| `Calculation Foundation` | Enum |  | Hesaplama dayanağı (0 boş, 1 Yakıt/elektrik, 2 Mesafe, 3 Tesisler, 4 Özel) | 5150 |
| `Emission Factor CO2` | Decimal |  | CO2 emisyon katsayısı | 5151 |
| `Emission Factor CH4` | Decimal |  | CH4 emisyon katsayısı | 5152 |
| `Emission Factor N2O` | Decimal |  | N2O emisyon katsayısı | 5153 |
| `Renewable Energy` | Boolean |  | Yenilenebilir enerji | 5154 |
| `Entry No.` | Integer |  | Kayıt numarası | 5155 |
| `Shortcut Dimension 3 Code` | Code | 20 | 3. kısayol boyutu değeri kodu; FlowField, SQL'de yok, kaynağı Dimension Set Entry | 5156 |
| `Shortcut Dimension 4 Code` | Code | 20 | 4. kısayol boyutu değeri kodu; FlowField, SQL'de yok, kaynağı Dimension Set Entry | 5157 |
| `Shortcut Dimension 5 Code` | Code | 20 | 5. kısayol boyutu değeri kodu; FlowField, SQL'de yok, kaynağı Dimension Set Entry | 5158 |
| `Shortcut Dimension 6 Code` | Code | 20 | 6. kısayol boyutu değeri kodu; FlowField, SQL'de yok, kaynağı Dimension Set Entry | 5159 |
| `Shortcut Dimension 7 Code` | Code | 20 | 7. kısayol boyutu değeri kodu; FlowField, SQL'de yok, kaynağı Dimension Set Entry | 5160 |
| `Shortcut Dimension 8 Code` | Code | 20 | 8. kısayol boyutu değeri kodu; FlowField, SQL'de yok, kaynağı Dimension Set Entry | 5161 |
| `User ID` | Code | 50 | Kullanıcı | 5162 |
| `Correction` | Boolean |  | Düzeltme kaydı (borç/alacak eksi tutarla) | 5817 |
| `Reversed` | Boolean |  | Ters kaydı yapıldı | 5818 |
| `Reversed by Entry No.` | Integer |  | Bu kaydı ters çeviren kayıt numarası | 5819 |
| `Reversed Entry No.` | Integer |  | Ters çevrilen kayıt numarası | 5820 |
| `G/L Entry No.` | Integer |  | Muhasebe kaydı numarası | 5821 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `Journal Template Name` | [`Sustainability Jnl. Template`](#sustainability-jnl-template) | Name ile eşleşir |
| `Journal Batch Name` | [`Sustainability Jnl. Batch`](#sustainability-jnl-batch) | Name ile eşleşir; Journal Template Name = Journal Template Name |
| `Account No.` | [`Sustainability Account`](#sustainability-account) | No. ile eşleşir |
| `Account Category` | [`Sustain. Account Category`](#sustain-account-category) | Code ile eşleşir |
| `Account Subcategory` | [`Sustain. Account Subcategory`](#sustain-account-subcategory) | Code ile eşleşir; Category Code = Account Category |
| `Unit of Measure` | [`Unit of Measure`](08-stok.md#unit-of-measure) | Code ile eşleşir |
| `Country/Region Code` | [`Country/Region`](20-genel.md#countryregion) | Code ile eşleşir |
| `Responsibility Center` | [`Responsibility Center`](08-stok.md#responsibility-center) | Code ile eşleşir |
| `Dimension Set ID` | [`Dimension Set Entry`](01-finans.md#dimension-set-entry) | Dimension Set ID ile eşleşir |
| `Global Dimension 1 Code` | [`Dimension Value`](01-finans.md#dimension-value) | Code ile eşleşir; Global Dimension No. = 1 |
| `Global Dimension 2 Code` | [`Dimension Value`](01-finans.md#dimension-value) | Code ile eşleşir; Global Dimension No. = 2 |
| `Source Code` | [`Source Code`](20-genel.md#source-code) | Code ile eşleşir |
| `Reason Code` | [`Reason Code`](20-genel.md#reason-code) | Code ile eşleşir |
| `Energy Source Code` | [`Sustainability Energy Source`](#sustainability-energy-source) | No. ile eşleşir |
| `User ID` | [`User`](30-platform.md#user) | User Name ile eşleşir |
| `Reversed by Entry No.` | [`Sustainability Ledger Entry`](#sustainability-ledger-entry) | Entry No. ile eşleşir |
| `Reversed Entry No.` | [`Sustainability Ledger Entry`](#sustainability-ledger-entry) | Entry No. ile eşleşir |

## Sustainability Value Entry

Stok ve üretim hareketlerinin CO2 eşdeğeri değerleri

> Tablo numarası 6227. SQL adı: `[ŞİRKET ADI$Sustainability Value Entry$b3780cd9-f8f8-4a83-a4d5-0c2ad87b28af]` (Sustainability uygulaması).

**Birincil anahtar:** `Entry No.`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Entry No.` | Integer |  | Kayıt numarası | 1 |
| `Item No.` | Code | 20 | Stok numarası | 2 |
| `Posting Date` | Date |  | Kayıt (muhasebeleştirme) tarihi | 3 |
| `Item Ledger Entry Type` | Enum |  | Stok hareketi türü (0 Alış, 1 Satış, 2 Artı düzeltme, 3 Eksi düzeltme, 4 Transfer, 5 Sarf, 6 Çıktı, 7 boş, 8 Montaj sarfı, 9 Montaj çıktısı) | 4 |
| `Document No.` | Code | 20 | Belge numarası | 5 |
| `Item Ledger Entry No.` | Integer |  | Stok hareketi numarası | 6 |
| `Valued Quantity` | Decimal |  | Değerlenen miktar | 7 |
| `Item Ledger Entry Quantity` | Decimal |  | Stok hareketinin miktarı | 8 |
| `Invoiced Quantity` | Decimal |  | Faturalanan miktar | 9 |
| `CO2e per Unit` | Decimal |  | Birim başına CO2 eşdeğeri | 10 |
| `User ID` | Code | 50 | Kullanıcı | 11 |
| `Source Code` | Code | 10 | Kaynak kodu | 12 |
| `Applies-to Entry` | Integer |  | Kapattığı giriş hareketinin numarası | 13 |
| `Global Dimension 1 Code` | Code | 20 | 1. genel boyut değeri kodu | 14 |
| `Global Dimension 2 Code` | Code | 20 | 2. genel boyut değeri kodu | 15 |
| `Expected Emission` | Boolean |  | Beklenen (kesinleşmemiş) emisyon | 16 |
| `CO2e Amount (Actual)` | Decimal |  | CO2 eşdeğeri tutarı (gerçekleşen) | 17 |
| `CO2e Amount (Expected)` | Decimal |  | CO2 eşdeğeri tutarı (beklenen) | 18 |
| `Journal Batch Name` | Code | 10 | Günlük grubu adı | 19 |
| `Document Date` | Date |  | Belge tarihi | 20 |
| `External Document No.` | Code | 35 | Dış belge numarası | 21 |
| `Document Type` | Enum |  | Belge türü | 22 |
| `Document Line No.` | Integer |  | Belge satır numarası | 23 |
| `Account No.` | Code | 20 | Hesap numarası | 30 |
| `Account Name` | Text | 100 | Hesap adı | 31 |
| `Account Category` | Code | 20 | Hesap kategorisi | 32 |
| `Account Subcategory` | Code | 20 | Sürdürülebilirlik hesabı alt kategorisi | 33 |
| `Entry Type` | Enum |  | Hareket türü (0 Doğrudan maliyet, 1 Yeniden değerleme, 2 Yuvarlama, 3 Dolaylı maliyet, 4 Sapma, 5 Toplam, 10 Stok dışı doğrudan maliyet) | 105 |
| `Dimension Set ID` | Integer |  | Boyut kümesi numarası | 480 |
| `Job No.` | Code | 20 | Proje numarası | 1000 |
| `Job Task No.` | Code | 20 | Proje görevi numarası | 1001 |
| `Capacity Ledger Entry No.` | Integer |  | Kapasite hareketi numarası | 5831 |
| `Type` | Enum |  | Tür (0 boş, 1 İş merkezi, 2 Makine, 3 Kaynak, 4 Stok, 5 Ana hesap, 6 Ek maliyet, 7 Duran varlık) | 5832 |
| `No.` | Code | 20 | Numara | 5834 |
| `Adjustment` | Boolean |  | Maliyet düzeltme kaydı | 5818 |
| `Shortcut Dimension 3 Code` | Code | 20 | 3. kısayol boyutu değeri kodu; FlowField, SQL'de yok, kaynağı Dimension Set Entry | 5156 |
| `Shortcut Dimension 4 Code` | Code | 20 | 4. kısayol boyutu değeri kodu; FlowField, SQL'de yok, kaynağı Dimension Set Entry | 5157 |
| `Shortcut Dimension 5 Code` | Code | 20 | 5. kısayol boyutu değeri kodu; FlowField, SQL'de yok, kaynağı Dimension Set Entry | 5158 |
| `Shortcut Dimension 6 Code` | Code | 20 | 6. kısayol boyutu değeri kodu; FlowField, SQL'de yok, kaynağı Dimension Set Entry | 5159 |
| `Shortcut Dimension 7 Code` | Code | 20 | 7. kısayol boyutu değeri kodu; FlowField, SQL'de yok, kaynağı Dimension Set Entry | 5160 |
| `Shortcut Dimension 8 Code` | Code | 20 | 8. kısayol boyutu değeri kodu; FlowField, SQL'de yok, kaynağı Dimension Set Entry | 5161 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `Item No.` | [`Item`](08-stok.md#item) | No. ile eşleşir |
| `Item Ledger Entry No.` | [`Item Ledger Entry`](08-stok.md#item-ledger-entry) | Entry No. ile eşleşir |
| `User ID` | [`User`](30-platform.md#user) | User Name ile eşleşir |
| `Source Code` | [`Source Code`](20-genel.md#source-code) | Code ile eşleşir |
| `Global Dimension 1 Code` | [`Dimension Value`](01-finans.md#dimension-value) | Code ile eşleşir; Global Dimension No. = 1 |
| `Global Dimension 2 Code` | [`Dimension Value`](01-finans.md#dimension-value) | Code ile eşleşir; Global Dimension No. = 2 |
| `Account No.` | [`Sustainability Account`](#sustainability-account) | No. ile eşleşir |
| `Account Category` | [`Sustain. Account Category`](#sustain-account-category) | Code ile eşleşir |
| `Account Subcategory` | [`Sustain. Account Subcategory`](#sustain-account-subcategory) | Code ile eşleşir; Category Code = Account Category |
| `Dimension Set ID` | [`Dimension Set Entry`](01-finans.md#dimension-set-entry) | Dimension Set ID ile eşleşir |
| `Job No.` | [`Job`](12-proje-kaynak.md#job) | No. ile eşleşir |
| `Job Task No.` | [`Job Task`](12-proje-kaynak.md#job-task) | Job Task No. ile eşleşir; Job No. = Job No. |
| `Capacity Ledger Entry No.` | [`Capacity Ledger Entry`](10-uretim.md#capacity-ledger-entry) | Entry No. ile eşleşir |
| `No.` | [`Machine Center`](10-uretim.md#machine-center) | No. ile eşleşir; Type = Machine Center iken |
| `No.` | [`Work Center`](10-uretim.md#work-center) | No. ile eşleşir; Type = Work Center iken |
| `No.` | [`Resource`](12-proje-kaynak.md#resource) | No. ile eşleşir; Type = Resource iken |
| `No.` | [`Item`](08-stok.md#item) | No. ile eşleşir; Type = Item iken |
| `No.` | [`Item Charge`](08-stok.md#item-charge) | No. ile eşleşir; Type = Charge (Item) iken |
| `No.` | [`G/L Account`](01-finans.md#gl-account) | No. ile eşleşir; Type = G/L Account iken |
| `No.` | [`Fixed Asset`](13-duran-varlik.md#fixed-asset) | No. ile eşleşir; Type = Fixed Asset iken |

## Sustainability Goal

Sürdürülebilirlik hedefleri

> Tablo numarası 6219. SQL adı: `[ŞİRKET ADI$Sustainability Goal$b3780cd9-f8f8-4a83-a4d5-0c2ad87b28af]` (Sustainability uygulaması).

**Birincil anahtar:** `Scorecard No.`, `No.`, `Line No.`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `No.` | Code | 20 | Numara | 1 |
| `Scorecard No.` | Code | 20 | Karne numarası | 2 |
| `Line No.` | Integer |  | Satır numarası | 3 |
| `Name` | Text | 100 | Ad | 4 |
| `Owner` | Code | 50 | Sorumlu kullanıcı | 5 |
| `Country/Region Code` | Code | 10 | Ülke/bölge kodu | 6 |
| `Responsibility Center` | Code | 10 | Sorumluluk merkezi | 7 |
| `Start Date` | Date |  | Başlangıç tarihi | 8 |
| `End Date` | Date |  | Bitiş tarihi | 9 |
| `Baseline Period` | Date |  | Karşılaştırma dönemi; FlowFilter, SQL'de yok | 10 |
| `Current Period Filter` | Date |  | Geçerli dönem süzgeci; FlowFilter, SQL'de yok | 11 |
| `Baseline for CO2` | Decimal |  | CO2 başlangıç değeri; FlowField, SQL'de yok, kaynağı Sustainability Ledger Entry | 12 |
| `Baseline for CH4` | Decimal |  | CH4 başlangıç değeri; FlowField, SQL'de yok, kaynağı Sustainability Ledger Entry | 13 |
| `Baseline for N2O` | Decimal |  | N2O başlangıç değeri; FlowField, SQL'de yok, kaynağı Sustainability Ledger Entry | 14 |
| `Current Value for CO2` | Decimal |  | Güncel CO2 değeri; FlowField, SQL'de yok, kaynağı Sustainability Ledger Entry | 15 |
| `Current Value for CH4` | Decimal |  | Güncel CH4 değeri; FlowField, SQL'de yok, kaynağı Sustainability Ledger Entry | 16 |
| `Current Value for N2O` | Decimal |  | Güncel N2O değeri; FlowField, SQL'de yok, kaynağı Sustainability Ledger Entry | 17 |
| `Unit of Measure` | Code | 10 | Ölçü birimi | 18 |
| `Target Value for CO2` | Decimal |  | CO2 hedefi | 19 |
| `Target Value for CH4` | Decimal |  | CH4 hedefi | 20 |
| `Target Value for N2O` | Decimal |  | N2O hedefi | 21 |
| `Main Goal` | Boolean |  | Ana hedef | 22 |
| `Baseline Start Date` | Date |  | Karşılaştırma dönemi başlangıcı | 23 |
| `Baseline End Date` | Date |  | Karşılaştırma dönemi bitişi | 24 |
| `Country/Region Code Filter` | Code | 10 | Ülke/bölge kodu süzgeci; FlowFilter, SQL'de yok | 25 |
| `Responsibility Center Filter` | Code | 10 | Sorumluluk merkezi süzgeci; FlowFilter, SQL'de yok | 26 |
| `Baseline for Water Intensity` | Decimal |  | Su kullanımı başlangıç değeri; FlowField, SQL'de yok, kaynağı Sustainability Ledger Entry | 27 |
| `Baseline for Waste Intensity` | Decimal |  | Atık başlangıç değeri; FlowField, SQL'de yok, kaynağı Sustainability Ledger Entry | 28 |
| `Current Value for Water Int.` | Decimal |  | Güncel su kullanımı değeri; FlowField, SQL'de yok, kaynağı Sustainability Ledger Entry | 29 |
| `Current Value for Waste Int.` | Decimal |  | Güncel atık değeri; FlowField, SQL'de yok, kaynağı Sustainability Ledger Entry | 30 |
| `Target Value for Water Int.` | Decimal |  | Su kullanımı hedefi | 31 |
| `Target Value for Waste Int.` | Decimal |  | Atık hedefi | 32 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `Scorecard No.` | [`Sustainability Scorecard`](#sustainability-scorecard) | No. ile eşleşir |
| `Owner` | [`User Setup`](21-sistem.md#user-setup) | User ID ile eşleşir |
| `Country/Region Code` | [`Country/Region`](20-genel.md#countryregion) | Code ile eşleşir |
| `Responsibility Center` | [`Responsibility Center`](08-stok.md#responsibility-center) | Code ile eşleşir |
| `Unit of Measure` | [`Unit of Measure`](08-stok.md#unit-of-measure) | Code ile eşleşir |

## Sustainability Scorecard

Sürdürülebilirlik karneleri

> Tablo numarası 6218. SQL adı: `[ŞİRKET ADI$Sustainability Scorecard$b3780cd9-f8f8-4a83-a4d5-0c2ad87b28af]` (Sustainability uygulaması).

**Birincil anahtar:** `No.`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `No.` | Code | 20 | Numara | 1 |
| `Name` | Text | 100 | Ad | 2 |
| `Owner` | Code | 50 | Sorumlu kullanıcı | 3 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `Owner` | [`User Setup`](21-sistem.md#user-setup) | User ID ile eşleşir |

## Sustainability Setup

Sürdürülebilirlik kurulumu (tek satır)

> Tablo numarası 6217. SQL adı: `[ŞİRKET ADI$Sustainability Setup$b3780cd9-f8f8-4a83-a4d5-0c2ad87b28af]` (Sustainability uygulaması).

**Birincil anahtar:** `Primary Key`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Primary Key` | Code | 10 | Birincil anahtar (tabloda tek satır vardır, değeri boştur) | 1 |
| `Emission Unit of Measure Code` | Code | 10 | Emisyon ölçü birimi | 2 |
| `Emission Reporting UOM Code` | Code | 10 | Emisyon raporlama birimi | 3 |
| `Reporting UOM Factor` | Decimal |  | Raporlama birimi katsayısı | 4 |
| `Emission Decimal Places` | Text | 5 | Emisyonun ondalık basamağı | 5 |
| `Emission Rounding Precision` | Decimal |  | Emisyon yuvarlama hassasiyeti | 6 |
| `Emission Rounding Type` | Enum |  | Emisyon yuvarlama türü (0 En yakın, 1 Yukarı, 2 Aşağı) | 7 |
| `Fuel/El. Decimal Places` | Text | 5 | Yakıt/elektrik ondalık basamağı | 8 |
| `Distance Decimal Places` | Text | 5 | Uzaklık ondalık basamağı | 9 |
| `Custom Amt. Decimal Places` | Text | 5 | Özel miktar ondalık basamağı | 10 |
| `CSRD Reporting Link` | Text | 250 | CSRD raporlama bağlantısı | 11 |
| `Country/Region Mandatory` | Boolean |  | Ülke/bölge zorunlu | 12 |
| `Resp. Center Mandatory` | Boolean |  | Sorumluluk merkezi zorunlu | 13 |
| `Block Change If Entry Exists` | Boolean |  | Hareketi olan hesabın değişmesini engelle | 14 |
| `Enable Background Error Check` | Boolean |  | Arka planda hata denetimi | 15 |
| `Use Emissions In Purch. Doc.` | Boolean |  | Satınalma belgelerinde emisyon kullan | 16 |
| `Waste Unit of Measure Code` | Code | 10 | Atık ölçü birimi | 17 |
| `Water Unit of Measure Code` | Code | 10 | Su ölçü birimi | 18 |
| `Disch. Into Water Unit of Meas` | Code | 10 | Suya deşarj ölçü birimi | 19 |
| `G/L Account Emissions` | Boolean |  | Ana hesaplarda emisyon kullan | 20 |
| `Item Emissions` | Boolean |  | Stoklarda emisyon kullan | 21 |
| `Item Charge Emissions` | Boolean |  | Ek maliyetlerde emisyon kullan | 22 |
| `Resource Emissions` | Boolean |  | Kaynaklarda emisyon kullan | 23 |
| `Work/Machine Center Emissions` | Boolean |  | İş merkezi ve makinelerde emisyon kullan | 24 |
| `Enable Value Chain Tracking` | Boolean |  | Değer zinciri izlemesi açık | 25 |
| `Energy Unit of Measure Code` | Code | 10 | Enerji ölçü birimi | 26 |
| `Energy Reporting UOM Code` | Code | 10 | Enerji raporlama birimi | 27 |
| `Energy Reporting UOM Factor` | Decimal |  | Enerji raporlama birimi katsayısı | 28 |
| `Use All Gases As CO2e` | Boolean |  | Bütün gazları CO2 eşdeğeri say | 29 |
| `Posted ESG Reporting Nos.` | Code | 20 | Kaydedilmiş ESG raporu numara serisi | 30 |
| `Item Material Composition Nos.` | Code | 20 | Malzeme bileşimi numara serisi | 31 |
| `ESG Standard Reporting Nos.` | Code | 20 | ESG standart raporu numara serisi | 32 |
| `Is Dataverse Int. Enabled` | Boolean |  | Dataverse bütünleşmesi açık | 40 |
| `Use Formulas In Purch. Docs` | Boolean |  | Satınalma belgelerinde formül kullan | 41 |
| `Fixed Asset Emissions` | Boolean |  | Duran varlıklarda emisyon kullan | 50 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `Emission Unit of Measure Code` | [`Unit of Measure`](08-stok.md#unit-of-measure) | Code ile eşleşir |
| `Emission Reporting UOM Code` | [`Unit of Measure`](08-stok.md#unit-of-measure) | Code ile eşleşir |
| `Waste Unit of Measure Code` | [`Unit of Measure`](08-stok.md#unit-of-measure) | Code ile eşleşir |
| `Water Unit of Measure Code` | [`Unit of Measure`](08-stok.md#unit-of-measure) | Code ile eşleşir |
| `Disch. Into Water Unit of Meas` | [`Unit of Measure`](08-stok.md#unit-of-measure) | Code ile eşleşir |
| `Energy Unit of Measure Code` | [`Unit of Measure`](08-stok.md#unit-of-measure) | Code ile eşleşir |
| `Energy Reporting UOM Code` | [`Unit of Measure`](08-stok.md#unit-of-measure) | Code ile eşleşir |
| `Posted ESG Reporting Nos.` | [`No. Series`](20-genel.md#no-series) | Code ile eşleşir |
| `Item Material Composition Nos.` | [`No. Series`](20-genel.md#no-series) | Code ile eşleşir |
| `ESG Standard Reporting Nos.` | [`No. Series`](20-genel.md#no-series) | Code ile eşleşir |
